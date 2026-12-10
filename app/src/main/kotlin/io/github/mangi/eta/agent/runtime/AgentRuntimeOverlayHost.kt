package io.github.mangi.eta.agent.runtime

import android.content.Context
import android.graphics.PixelFormat
import android.graphics.Point
import android.graphics.Rect
import android.hardware.display.DisplayManager
import android.os.Handler
import android.provider.Settings
import android.view.Display
import android.view.Gravity
import android.view.RoundedCorner
import android.view.View
import android.view.WindowInsets
import android.view.WindowManager
import android.window.OnBackInvokedCallback
import android.window.OnBackInvokedDispatcher
import androidx.compose.runtime.Composable
import androidx.compose.runtime.CompositionLocalProvider
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.ui.platform.ComposeView
import androidx.lifecycle.LifecycleOwner
import androidx.lifecycle.compose.collectAsStateWithLifecycle
import androidx.lifecycle.setViewTreeLifecycleOwner
import androidx.savedstate.SavedStateRegistryOwner
import androidx.savedstate.setViewTreeSavedStateRegistryOwner
import io.github.mangi.eta.agent.accessibility.AgentAccessibilityService
import io.github.mangi.eta.agent.overlay.AgentOverlayClearance
import io.github.mangi.eta.agent.overlay.AgentOverlayPhase
import io.github.mangi.eta.agent.overlay.AgentOverlayState
import io.github.mangi.eta.agent.overlay.ui.AgentOverlayGlow
import io.github.mangi.eta.agent.overlay.ui.AgentOverlayIsland
import io.github.mangi.eta.agent.overlay.ui.AgentResultCard
import io.github.mangi.eta.agent.overlay.ui.AgentVirtualDisplayWindow
import io.github.mangi.eta.agent.overlay.ui.ScreenCornerRadii
import io.github.mangi.eta.agent.overlay.ui.overlayPhaseAccent
import io.github.mangi.eta.agent.virtualdisplay.VirtualDisplayController
import io.github.mangi.eta.agent.virtualdisplay.VirtualDisplaySnapshot
import io.github.mangi.eta.core.AndroidAgentLogger
import io.github.mangi.eta.core.safeLogType
import io.github.mangi.eta.data.model.AppearanceSettings
import io.github.mangi.eta.data.repository.AppearanceSettingsRepository
import io.github.mangi.eta.ui.app.AgentAppTheme
import kotlin.concurrent.thread
import top.yukonga.miuix.kmp.squircle.LocalSquircleEnabled

/**
 * 托管 Agent Runtime 运行期的系统浮窗，统一封装 WindowManager 窗口生命周期与系统返回拦截。
 *
 * v4.4 起布局改为：
 * - [glowView]   全屏氛围光 / 破壁动画（触摸穿透）
 * - [islandView] HyperOS 4 超级岛：收起为顶部居中小药丸，展开显示「暂停/查看」
 * - [virtualDisplayView] 独立虚拟屏悬浮小窗（可拖动、全屏、关闭），由超级岛「查看」开关
 * - [resultCardView] 任务结束后的底部结果卡片
 */
internal class AgentRuntimeOverlayHost(
    private val serviceContext: Context,
    private val lifecycleOwner: LifecycleOwner,
    private val savedStateRegistryOwner: SavedStateRegistryOwner,
    private val mainHandler: Handler,
    private val currentDisplayedRun: () -> RuntimeRunRegistry.Run?,
    private val isKeepScreenOn: () -> Boolean,
    private val onPause: (String?) -> Unit,
    private val onResume: () -> Unit,
    private val onStop: (String?) -> Unit,
    private val onSupplement: (String?, String) -> Unit,
    private val onDismissResult: (RuntimeRunRegistry.Run?) -> Unit,
    private val onOpenEtaFromResult: (RuntimeRunRegistry.Run?) -> Unit,
) {

    private var windowManager: WindowManager? = null
    private var glowView: ComposeView? = null
    internal var islandView: ComposeView? = null
    private var virtualDisplayView: ComposeView? = null
    private var resultCardView: ComposeView? = null
    private var glowParams: WindowManager.LayoutParams? = null
    private var islandParams: WindowManager.LayoutParams? = null
    private var virtualDisplayParams: WindowManager.LayoutParams? = null
    private var resultCardParams: WindowManager.LayoutParams? = null
    private var resultCardBack: Pair<OnBackInvokedDispatcher, OnBackInvokedCallback>? = null

    /** 窗口只投影当前手机控制者；各运行的状态保留在自己的记录中。 */
    private val state = mutableStateOf(AgentOverlayState.Initial)
    private val virtualDisplayState = mutableStateOf(VirtualDisplaySnapshot.Inactive)
    private val islandExpanded = mutableStateOf(false)
    /** 独立虚拟屏小窗是否处于展开可见状态（由超级岛「查看」控制）。 */
    private val virtualDisplayWindowShown = mutableStateOf(false)
    private val virtualDisplayWindowDragged = mutableStateOf(false)
    /** Agent 手势穿过超级岛时为 true：窗口不可触摸，岛淡出让路。 */
    private val capsuleYielded = mutableStateOf(false)
    private val restoreCapsule = Runnable { setCapsuleYielded(false) }

    private val clearanceHost = object : AgentOverlayClearance.Host {
        override fun capsuleTouchBounds(): Rect? {
            val view = islandView?.takeIf { it.isAttachedToWindow } ?: return null
            val location = IntArray(2).also(view::getLocationOnScreen)
            val slop = dpToPx(CAPSULE_CLEARANCE_SLOP_DP)
            return Rect(
                location[0] - slop,
                location[1] - slop,
                location[0] + view.width + slop,
                location[1] + view.height + slop,
            )
        }

        override fun yieldCapsule() = setCapsuleYielded(true)

        override fun scheduleCapsuleRestore(delayMs: Long) {
            mainHandler.removeCallbacks(restoreCapsule)
            mainHandler.postDelayed(restoreCapsule, delayMs)
        }

        override fun cancelRestore() = mainHandler.removeCallbacks(restoreCapsule)
    }

    var overlayState: AgentOverlayState
        get() = state.value
        set(value) {
            state.value = value
        }

    val virtualDisplayActive: Boolean
        get() = virtualDisplayState.value.active

    val isCapsuleVisible: Boolean
        get() = islandView != null

    val isResultCardVisible: Boolean
        get() = resultCardView != null

    fun attach() {
        AgentOverlayClearance.attach(clearanceHost)
    }

    fun detachAndDestroy() {
        AgentOverlayClearance.detach(clearanceHost)
        removeAllWindows()
    }

    fun updateVirtualDisplay(snapshot: VirtualDisplaySnapshot): Boolean {
        val wasActive = virtualDisplayState.value.active
        virtualDisplayState.value = snapshot
        // 独立小窗只在虚拟屏有画面时保留；虚拟屏停止则先收起小窗。
        if (!snapshot.active) {
            VirtualDisplayController.setStageExpanded(false)
            if (virtualDisplayWindowShown.value) {
                virtualDisplayWindowShown.value = false
                removeVirtualDisplayWindow()
            }
        } else if (virtualDisplayWindowShown.value) {
            updateVirtualDisplayWindowBounds()
        }
        if (wasActive != snapshot.active) {
            updateIslandWindowBounds()
            return true
        }
        return false
    }

    fun resetExpansion() {
        islandExpanded.value = false
        virtualDisplayWindowShown.value = false
        removeVirtualDisplayWindow()
    }

    fun setKeepScreenOn(enabled: Boolean) {
        islandView?.keepScreenOn = enabled
        virtualDisplayView?.keepScreenOn = enabled
    }

    /**
     * 兼容旧调用：原胶囊的补充输入需要窗口临时可获焦。
     * 超级岛不再内嵌输入框，这里保留签名但仅在输入面板存在时调整焦点。
     */
    fun setCapsuleInputMode(focusable: Boolean) {
        // 超级岛没有补充输入面板，无需切换焦点；保留方法以兼容调用点。
    }

    fun showAmbient() {
        if (islandView != null) return
        // TYPE_ACCESSIBILITY_OVERLAY 免 SYSTEM_ALERT_WINDOW 权限；仅回退态（无障碍未启用）才需检查
        if (AgentAccessibilityService.current() == null && !Settings.canDrawOverlays(serviceContext)) return
        val wm = overlayContext().getSystemService(Context.WINDOW_SERVICE) as? WindowManager ?: return
        windowManager = wm

        // ── 氛围光窗口：全屏触摸穿透（后台虚拟屏运行时隐藏流光，仅承载全屏破壁动画） ─
        val glow = createOverlayComposeView {
            AgentOverlayGlow(
                state = state.value,
                corners = screenCornerRadii(),
                virtualDisplay = virtualDisplayState.value,
            )
        }
        val glowLp = glowLayoutParams()
        runCatching { wm.addView(glow, glowLp) }.onFailure { throwable ->
            AndroidAgentLogger.warnThrottled("runtime_glow_add_view_failed") {
                "Agent runtime glow addView failed: type=${throwable.safeLogType()}"
            }
        }
        glowView = glow
        glowParams = glowLp

        // ── HyperOS 4 超级岛：顶部居中药丸，收起一句状态，展开暂停/查看 ─────────
        val island = createOverlayComposeView {
            val controlRunId = currentDisplayedRun()?.runId
            AgentOverlayIsland(
                state = state.value,
                expanded = islandExpanded.value,
                yielded = capsuleYielded.value,
                virtualDisplay = virtualDisplayState.value,
                onToggleExpanded = ::toggleIsland,
                onCollapsedSettled = ::onIslandCollapsedSettled,
                onPause = {
                    VirtualDisplayController.setUserControlling(false)
                    onPause(controlRunId)
                },
                onResume = {
                    VirtualDisplayController.setUserControlling(false)
                    onResume()
                },
                onViewVirtualDisplay = ::toggleVirtualDisplayWindow,
            )
        }
        val islandLp = islandLayoutParams()
        island.keepScreenOn = isKeepScreenOn()
        runCatching { wm.addView(island, islandLp) }.onFailure { throwable ->
            AndroidAgentLogger.warnThrottled("runtime_island_add_view_failed") {
                "Agent runtime island addView failed: type=${throwable.safeLogType()}"
            }
            return
        }
        islandView = island
        islandParams = islandLp
    }

    fun showResultCard(): Boolean {
        if (windowManager == null && (AgentAccessibilityService.current() != null || Settings.canDrawOverlays(serviceContext))) {
            windowManager = overlayContext().getSystemService(Context.WINDOW_SERVICE) as? WindowManager
        }
        val wm = windowManager ?: return false
        if (resultCardView != null) return true
        val card = createOverlayComposeView {
            val resultRun = currentDisplayedRun()
            AgentResultCard(
                state = state.value,
                onClose = { onDismissResult(resultRun) },
                onOpenEta = { onOpenEtaFromResult(resultRun) },
                hasVirtualDisplayApp = virtualDisplayState.value.active &&
                    virtualDisplayState.value.packageName.isNotBlank(),
                onOpenVirtualApp = {
                    thread(name = "eta-vd-result-handoff", isDaemon = true) {
                        VirtualDisplayController.handoffToMainDisplay(serviceContext)
                        mainHandler.post { onDismissResult(resultRun) }
                    }
                },
            )
        }
        val lp = resultCardLayoutParams()
        runCatching { wm.addView(card, lp) }.onFailure { throwable ->
            AndroidAgentLogger.warnThrottled("runtime_result_card_add_view_failed") {
                "Agent runtime result card addView failed: type=${throwable.safeLogType()}"
            }
            return true
        }
        resultCardView = card
        resultCardParams = lp
        registerResultCardBack(card)
        card.requestFocus()
        return true
    }

    // ── 超级岛展开/收起 ────────────────────────────────────────────────

    private fun toggleIsland() {
        val expand = !islandExpanded.value
        if (expand) updateIslandWindowBounds(expanding = true)
        islandExpanded.value = expand
    }

    private fun onIslandCollapsedSettled() {
        if (!islandExpanded.value) updateIslandWindowBounds(expanding = false)
    }

    private fun updateIslandWindowBounds(expanding: Boolean = islandExpanded.value) {
        val widthDp = if (expanding) {
            ISLAND_STAGE_WINDOW_WIDTH_DP
        } else {
            ISLAND_WINDOW_WIDTH_DP
        }
        val heightDp = if (expanding) ISLAND_EXPANDED_HEIGHT_DP else ISLAND_COLLAPSED_HEIGHT_DP
        setIslandWindowSize(widthDp, heightDp)
    }

    private fun setIslandWindowSize(widthDp: Int, heightDp: Int) {
        val wm = windowManager ?: return
        val island = islandView ?: return
        val lp = islandParams ?: return
        val width = dpToPx(widthDp)
        val height = dpToPx(heightDp)
        if (lp.width == width && lp.height == height) return
        lp.width = width
        lp.height = height
        runCatching { wm.updateViewLayout(island, lp) }.onFailure { throwable ->
            AndroidAgentLogger.warnThrottled("runtime_island_resize_failed") {
                "Agent runtime island resize failed: type=${throwable.safeLogType()}"
            }
        }
    }

    // ── 独立虚拟屏悬浮小窗 ─────────────────────────────────────────────

    private fun toggleVirtualDisplayWindow() {
        if (virtualDisplayWindowShown.value) {
            virtualDisplayWindowShown.value = false
            removeVirtualDisplayWindow()
        } else {
            if (!virtualDisplayState.value.active) return
            virtualDisplayWindowShown.value = true
            showVirtualDisplayWindow()
        }
    }

    private fun showVirtualDisplayWindow() {
        val wm = windowManager ?: return
        if (virtualDisplayView != null) {
            updateVirtualDisplayWindowBounds()
            return
        }
        val view = createOverlayComposeView {
            val accent = overlayPhaseAccent(state.value.phase)
            AgentVirtualDisplayWindow(
                snapshot = virtualDisplayState.value,
                accent = accent,
                isPaused = state.value.phase == AgentOverlayPhase.PAUSED,
                onTakeOver = {
                    VirtualDisplayController.setUserControlling(true)
                    onPause(currentDisplayedRun()?.runId)
                },
                onResumeAuto = {
                    VirtualDisplayController.setUserControlling(false)
                    onResume()
                },
                onFullscreen = ::requestFullscreenVirtualDisplay,
                onClose = {
                    virtualDisplayWindowShown.value = false
                    removeVirtualDisplayWindow()
                },
                onDrag = ::dragVirtualDisplayWindow,
                onTapCanvas = { nx, ny, longPress ->
                    VirtualDisplayController.dispatchUserTapOnCanvas(nx, ny, longPress)
                },
                onSwipeCanvas = { sx, sy, ex, ey, durationMs ->
                    VirtualDisplayController.dispatchUserSwipeOnCanvas(sx, sy, ex, ey, durationMs)
                },
            )
        }
        val lp = virtualDisplayLayoutParams()
        runCatching { wm.addView(view, lp) }.onFailure { throwable ->
            AndroidAgentLogger.warnThrottled("runtime_virtual_display_add_view_failed") {
                "Agent runtime virtual display addView failed: type=${throwable.safeLogType()}"
            }
            virtualDisplayWindowShown.value = false
            return
        }
        virtualDisplayView = view
        virtualDisplayParams = lp
    }

    private fun removeVirtualDisplayWindow() {
        virtualDisplayView?.let { view -> runCatching { windowManager?.removeView(view) } }
        virtualDisplayView = null
        virtualDisplayParams = null
        virtualDisplayWindowDragged.value = false
    }

    private fun updateVirtualDisplayWindowBounds() {
        val wm = windowManager ?: return
        val view = virtualDisplayView ?: return
        val lp = virtualDisplayParams ?: return
        val size = virtualDisplayWindowSizePx()
        if (lp.width == size.first && lp.height == size.second) return
        lp.width = size.first
        lp.height = size.second
        runCatching { wm.updateViewLayout(view, lp) }.onFailure { throwable ->
            AndroidAgentLogger.warnThrottled("runtime_virtual_display_resize_failed") {
                "Agent runtime virtual display resize failed: type=${throwable.safeLogType()}"
            }
        }
    }

    /** 拖动小窗：收到 Compose 拖动增量后更新窗口 x/y。 */
    private fun dragVirtualDisplayWindow(dx: Float, dy: Float) {
        val wm = windowManager ?: return
        val view = virtualDisplayView ?: return
        val lp = virtualDisplayParams ?: return
        lp.x = (lp.x + dx.toInt())
        lp.y = (lp.y + dy.toInt())
        runCatching { wm.updateViewLayout(view, lp) }.onFailure { throwable ->
            AndroidAgentLogger.warnThrottled("runtime_virtual_display_drag_failed") {
                "Agent runtime virtual display drag failed: type=${throwable.safeLogType()}"
            }
        }
    }

    private fun requestFullscreenVirtualDisplay() {
        islandExpanded.value = false
        virtualDisplayWindowShown.value = false
        removeVirtualDisplayWindow()
        VirtualDisplayController.setStageExpanded(false)
        thread(name = "eta-vd-fullscreen-handoff", isDaemon = true) {
            VirtualDisplayController.handoffToMainDisplay(serviceContext)
        }
    }

    /**
     * 结果卡片是任务结束后的停留界面，系统返回应先关闭它，而不是退回底下的应用。
     * 窗口需可获焦才能收到返回；卡片外仍是 FLAG_NOT_TOUCH_MODAL，触摸照常穿透到下层。
     */
    private fun registerResultCardBack(view: View) {
        unregisterResultCardBack()
        val dispatcher = view.findOnBackInvokedDispatcher() ?: run {
            AndroidAgentLogger.warn("Agent runtime result card back dispatcher unavailable")
            return
        }
        val resultRun = currentDisplayedRun()
        val callback = OnBackInvokedCallback { onDismissResult(resultRun) }
        dispatcher.registerOnBackInvokedCallback(OnBackInvokedDispatcher.PRIORITY_OVERLAY, callback)
        resultCardBack = dispatcher to callback
    }

    private fun unregisterResultCardBack() {
        val (dispatcher, callback) = resultCardBack ?: return
        resultCardBack = null
        runCatching { dispatcher.unregisterOnBackInvokedCallback(callback) }
    }

    private fun createOverlayComposeView(content: @Composable () -> Unit): ComposeView =
        ComposeView(overlayContext()).apply {
            setViewTreeLifecycleOwner(lifecycleOwner)
            setViewTreeSavedStateRegistryOwner(savedStateRegistryOwner)
            setContent {
                val appearance by AppearanceSettingsRepository.settingsFlow()
                    .collectAsStateWithLifecycle(initialValue = AppearanceSettings())
                AgentAppTheme(
                    appearance = appearance,
                    applyInterfaceScale = false,
                ) {
                    // 部分 ROM 会给 TYPE_ACCESSIBILITY_OVERLAY 分配软件 Canvas；Miuix 的
                    // RuntimeShader 只检查系统版本，因此系统浮层统一使用无 RuntimeShader 的圆角回退。
                    CompositionLocalProvider(
                        LocalSquircleEnabled provides false,
                    ) {
                        content()
                    }
                }
            }
        }

    /**
     * 超级岛窗口：固定宽度 + 分档高度，动画只在窗口内进行（避免逐帧重排窗口）。
     * 收起/展开切换时由 updateIslandWindowBounds 改窗口尺寸，透明区域不吞触摸。
     */
    private fun islandLayoutParams(): WindowManager.LayoutParams =
        WindowManager.LayoutParams(
            dpToPx(ISLAND_WINDOW_WIDTH_DP),
            dpToPx(ISLAND_COLLAPSED_HEIGHT_DP),
            overlayType(),
            WindowManager.LayoutParams.FLAG_HARDWARE_ACCELERATED or
                WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE or
                WindowManager.LayoutParams.FLAG_NOT_TOUCH_MODAL or
                WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN,
            PixelFormat.TRANSLUCENT,
        ).apply {
            // 贴状态栏下方居中：远离多数应用的主要点击区，与系统灵动岛/流体云位置习惯一致。
            gravity = Gravity.TOP or Gravity.CENTER_HORIZONTAL
            y = statusBarHeightPx()
            windowAnimations = 0
            softInputMode = WindowManager.LayoutParams.SOFT_INPUT_ADJUST_NOTHING
        }

    /** 独立虚拟屏小窗：固定尺寸、可拖动；初始落在屏幕中上部偏右。 */
    private fun virtualDisplayLayoutParams(): WindowManager.LayoutParams {
        val (width, height) = virtualDisplayWindowSizePx()
        val metrics = (overlayContext().getSystemService(Context.WINDOW_SERVICE) as? WindowManager)
            ?.currentWindowMetrics
        val screenWidth = metrics?.bounds?.width() ?: serviceContext.resources.displayMetrics.widthPixels
        val screenHeight = metrics?.bounds?.height() ?: serviceContext.resources.displayMetrics.heightPixels
        return WindowManager.LayoutParams(
            width,
            height,
            overlayType(),
            WindowManager.LayoutParams.FLAG_HARDWARE_ACCELERATED or
                WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE or
                WindowManager.LayoutParams.FLAG_NOT_TOUCH_MODAL or
                WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN,
            PixelFormat.TRANSLUCENT,
        ).apply {
            gravity = Gravity.TOP or Gravity.START
            // 初始位置：水平居中偏右，垂直落在状态栏下方一段距离，避开顶部超级岛。
            x = ((screenWidth - width) / 2)
            y = (screenHeight * 0.18f).toInt()
            windowAnimations = 0
            softInputMode = WindowManager.LayoutParams.SOFT_INPUT_ADJUST_NOTHING
        }
    }

    /** 小窗尺寸：宽度为屏宽的 62%，高度按虚拟屏宽高比推算（16:9 及更长的竖屏都成立）。 */
    private fun virtualDisplayWindowSizePx(): Pair<Int, Int> {
        val metrics = (overlayContext().getSystemService(Context.WINDOW_SERVICE) as? WindowManager)
            ?.currentWindowMetrics
        val screenWidth = metrics?.bounds?.width() ?: serviceContext.resources.displayMetrics.widthPixels
        val width = (screenWidth * VIRTUAL_DISPLAY_WIDTH_RATIO).toInt()
        val aspect = virtualDisplayState.value.aspectRatio.takeIf { it > 0.1f } ?: (1080f / 2400f)
        // 顶端标题栏 34dp + 底部接管栏 32dp + 画布内外留白，转为像素后并入高度。
        val chromePx = dpToPx(VIRTUAL_DISPLAY_CHROME_DP)
        val canvasHeight = (width / aspect).toInt()
        val height = (canvasHeight + chromePx).coerceAtMost((screenWidth * VIRTUAL_DISPLAY_MAX_HEIGHT_RATIO).toInt())
        return width to height
    }

    private fun statusBarHeightPx(): Int {
        val metrics = (overlayContext().getSystemService(Context.WINDOW_SERVICE) as? WindowManager)
            ?.currentWindowMetrics ?: return dpToPx(28)
        return metrics.windowInsets
            .getInsetsIgnoringVisibility(WindowInsets.Type.statusBars() or WindowInsets.Type.displayCutout())
            .top
            .takeIf { it > 0 } ?: dpToPx(28)
    }

    private fun resultCardLayoutParams(): WindowManager.LayoutParams =
        WindowManager.LayoutParams(
            WindowManager.LayoutParams.MATCH_PARENT,
            resultCardWindowHeightPx(),
            overlayType(),
            WindowManager.LayoutParams.FLAG_HARDWARE_ACCELERATED or
                WindowManager.LayoutParams.FLAG_NOT_TOUCH_MODAL or
                WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN,
            PixelFormat.TRANSLUCENT,
        ).apply {
            // 半屏底部居中，窗口外触摸穿透
            gravity = Gravity.BOTTOM or Gravity.CENTER_HORIZONTAL
            x = 0
            y = 0
            softInputMode = WindowManager.LayoutParams.SOFT_INPUT_ADJUST_PAN
        }

    private fun overlayType(): Int =
        // 无障碍服务可用时用 TYPE_ACCESSIBILITY_OVERLAY（免 SYSTEM_ALERT_WINDOW 权限，且截图
        // filterValidWindows 可过滤）；需用无障碍服务 context 创建，否则 BadTokenException
        if (AgentAccessibilityService.current() != null) {
            WindowManager.LayoutParams.TYPE_ACCESSIBILITY_OVERLAY
        } else {
            WindowManager.LayoutParams.TYPE_APPLICATION_OVERLAY
        }

    private fun overlayContext(): Context =
        AgentAccessibilityService.current() ?: serviceContext

    fun removeAmbientWindows() {
        mainHandler.removeCallbacks(restoreCapsule)
        capsuleYielded.value = false
        islandView?.keepScreenOn = false
        removeVirtualDisplayWindow()
        virtualDisplayWindowShown.value = false
        islandView?.let { view -> runCatching { windowManager?.removeView(view) } }
        glowView?.let { view -> runCatching { windowManager?.removeView(view) } }
        islandView = null
        glowView = null
        islandParams = null
        glowParams = null
    }

    fun removeAllWindows() {
        mainHandler.removeCallbacks(restoreCapsule)
        capsuleYielded.value = false
        islandView?.keepScreenOn = false
        unregisterResultCardBack()
        resultCardView?.let { view -> runCatching { windowManager?.removeView(view) } }
        removeVirtualDisplayWindow()
        virtualDisplayWindowShown.value = false
        islandView?.let { view -> runCatching { windowManager?.removeView(view) } }
        glowView?.let { view -> runCatching { windowManager?.removeView(view) } }
        resultCardView = null
        islandView = null
        glowView = null
        resultCardParams = null
        islandParams = null
        glowParams = null
        windowManager = null
    }

    /**
     * 让路时同步切换触摸穿透：标志位立刻生效保证手势不被截走，视觉过渡交给岛内动画。
     */
    private fun setCapsuleYielded(yielded: Boolean) {
        if (!yielded) mainHandler.removeCallbacks(restoreCapsule)
        capsuleYielded.value = yielded
        val wm = windowManager ?: return
        val island = islandView ?: return
        val lp = islandParams ?: return
        val nextFlags = if (yielded) {
            lp.flags or WindowManager.LayoutParams.FLAG_NOT_TOUCHABLE
        } else {
            lp.flags and WindowManager.LayoutParams.FLAG_NOT_TOUCHABLE.inv()
        }
        if (lp.flags == nextFlags) return
        lp.flags = nextFlags
        runCatching { wm.updateViewLayout(island, lp) }.onFailure { throwable ->
            AndroidAgentLogger.warnThrottled("runtime_island_clearance_failed") {
                "Agent runtime island clearance update failed: type=${throwable.safeLogType()}"
            }
        }
    }

    @Suppress("DEPRECATION")
    private fun glowLayoutParams(): WindowManager.LayoutParams {
        // 真实屏幕高度（含状态栏 + 导航栏），MATCH_PARENT 在部分设备不含系统栏
        val realHeight = runCatching {
            val point = Point()
            @Suppress("DEPRECATION")
            windowManager?.defaultDisplay?.getRealSize(point)
            point.y
        }.getOrDefault(WindowManager.LayoutParams.MATCH_PARENT)
        return WindowManager.LayoutParams(
            WindowManager.LayoutParams.MATCH_PARENT,
            realHeight,
            overlayType(),
            WindowManager.LayoutParams.FLAG_HARDWARE_ACCELERATED or
                WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE or
                WindowManager.LayoutParams.FLAG_NOT_TOUCHABLE or
                WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN or
                WindowManager.LayoutParams.FLAG_LAYOUT_NO_LIMITS,
            PixelFormat.TRANSLUCENT,
        ).apply {
            // 全屏覆盖（含状态栏/导航栏），触摸穿透不拦截页面操作；
            // TYPE_ACCESSIBILITY_OVERLAY 让 takeScreenshotOfWindow 过滤掉，对 Agent 透明
            gravity = Gravity.TOP or Gravity.START
            x = 0
            y = 0
            // 非应用窗口默认按系统栏与挖孔收缩窗口框，光带画出的圆角就会整体下移，和物理屏幕角错位。
            // 显式不避让任何 inset，窗口原点才与屏幕原点重合，Display 上报的圆角半径才对得上。
            setFitInsetsTypes(0)
            layoutInDisplayCutoutMode = WindowManager.LayoutParams.LAYOUT_IN_DISPLAY_CUTOUT_MODE_ALWAYS
        }
    }

    /**
     * 屏幕四角的物理圆角半径。光效窗口覆盖整屏，直接取 Display 上报的值；
     * 部分 ROM 不上报时用 0，兜底按常见大圆角机型估一个保守值。
     */
    private fun screenCornerRadii(): ScreenCornerRadii {
        val display = (overlayContext().getSystemService(Context.DISPLAY_SERVICE) as? DisplayManager)
            ?.getDisplay(Display.DEFAULT_DISPLAY)
        val fallback = dpToPx(FALLBACK_SCREEN_CORNER_DP).toFloat()
        fun radius(position: Int): Float =
            display?.getRoundedCorner(position)?.radius?.takeIf { it > 0 }?.toFloat() ?: fallback
        return ScreenCornerRadii(
            topLeft = radius(RoundedCorner.POSITION_TOP_LEFT),
            topRight = radius(RoundedCorner.POSITION_TOP_RIGHT),
            bottomRight = radius(RoundedCorner.POSITION_BOTTOM_RIGHT),
            bottomLeft = radius(RoundedCorner.POSITION_BOTTOM_LEFT),
        )
    }

    private fun resultCardWindowHeightPx(): Int =
        (serviceContext.resources.displayMetrics.heightPixels * RESULT_CARD_HEIGHT_RATIO).toInt()

    private fun dpToPx(dp: Int): Int =
        (dp * serviceContext.resources.displayMetrics.density).toInt()

    private companion object {
        const val RESULT_CARD_HEIGHT_RATIO = 0.5f

        /** 超级岛窗口宽度（内容宽度 + 左右 12.dp 内边距）；收起态。 */
        const val ISLAND_WINDOW_WIDTH_DP = 156
        /** 超级岛展开档窗口宽度（内容 320.dp + 左右各 12.dp）。 */
        const val ISLAND_STAGE_WINDOW_WIDTH_DP = 344
        const val ISLAND_COLLAPSED_HEIGHT_DP = 40
        const val ISLAND_EXPANDED_HEIGHT_DP = 104

        /** 独立虚拟屏小窗：宽度占屏宽比例、最大高度占屏宽比例、标题栏+底栏总高。 */
        const val VIRTUAL_DISPLAY_WIDTH_RATIO = 0.62f
        const val VIRTUAL_DISPLAY_MAX_HEIGHT_RATIO = 1.28f
        const val VIRTUAL_DISPLAY_CHROME_DP = 90

        /** 注入点击只是一个点，目标控件常贴着岛边缘，判定范围向外多留一点。 */
        const val CAPSULE_CLEARANCE_SLOP_DP = 8
        const val FALLBACK_SCREEN_CORNER_DP = 28
    }
}