package io.github.mangi.eta.agent.runtime

import android.content.Context
import android.graphics.PixelFormat
import android.graphics.Point
import android.graphics.Rect
import android.hardware.display.DisplayManager
import android.os.Handler
import android.os.SystemClock
import android.provider.Settings
import android.view.Display
import android.view.Gravity
import android.view.RoundedCorner
import android.view.View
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
import io.github.mangi.eta.agent.overlay.ui.AgentResultCard
import io.github.mangi.eta.agent.overlay.ui.AgentVirtualDisplaySidebarBar
import io.github.mangi.eta.agent.overlay.ui.AgentVirtualDisplayWindow
import io.github.mangi.eta.agent.overlay.ui.rememberAgentOverlaySurfaceStyle
import io.github.mangi.eta.agent.overlay.ui.ScreenCornerRadii
import io.github.mangi.eta.agent.overlay.ui.overlayPhaseAccent
import io.github.mangi.eta.agent.virtualdisplay.VirtualDisplayController
import io.github.mangi.eta.agent.virtualdisplay.VirtualDisplaySnapshot
import io.github.mangi.eta.config.Prefs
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
 * v4.5 起：顶部运行态指示交给系统通知（HyperOS 超级岛 / Android 16 Live Update），
 * 不再绘制自绘状态胶囊。本平台浮窗只剩：
 * - [glowView]   全屏氛围光 / 破壁动画（触摸穿透，虚拟屏运行时隐藏）
 * - [virtualDisplayView] 独立虚拟屏悬浮小窗（可拖动、全屏、关闭），虚拟屏激活时自动弹出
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
    private var virtualDisplayParams: WindowManager.LayoutParams? = null
    private var resultCardParams: WindowManager.LayoutParams? = null
    private var resultCardBack: Pair<OnBackInvokedDispatcher, OnBackInvokedCallback>? = null

    /** 窗口只投影当前手机控制者；各运行的状态保留在自己的记录中。 */
    private val state = mutableStateOf(AgentOverlayState.Initial)
    private val virtualDisplayState = mutableStateOf(VirtualDisplaySnapshot.Inactive)
    /** 独立虚拟屏小窗是否处于展开可见状态（由超级岛「查看」控制）。 */
    private val virtualDisplayWindowShown = mutableStateOf(false)
    private val virtualDisplayWindowDragged = mutableStateOf(false)
    /** 用户通过右下角手柄拖动后的窗口宽/高（像素）；0 表示用默认尺寸。宽高各自独立，不锁比例。 */
    private var virtualDisplayUserWidthPx = Prefs.localAgentPreferences()
        ?.getInt(Prefs.Keys.AGENT_VIRTUAL_DISPLAY_WINDOW_WIDTH, 0) ?: 0
    private var virtualDisplayUserHeightPx = Prefs.localAgentPreferences()
        ?.getInt(Prefs.Keys.AGENT_VIRTUAL_DISPLAY_WINDOW_HEIGHT, 0) ?: 0
    /**
     * 用户最后一次摆放的窗口左上角（像素）。[NO_SAVED_WINDOW_POSITION] 表示从未摆放，新建时用默认居中布局。
     * 任务结束会走 resetExpansion() → removeVirtualDisplayWindow()，随后虚拟屏仍激活时窗口会被重建；
     * 没有这份记忆，重建就会重新套用默认居中坐标，表现成「任务一结束窗口跳到屏幕正中央」。
     */
    private var virtualDisplayLastX = Prefs.localAgentPreferences()
        ?.getInt(Prefs.Keys.AGENT_VIRTUAL_DISPLAY_WINDOW_X, NO_SAVED_WINDOW_POSITION)
        ?: NO_SAVED_WINDOW_POSITION
    private var virtualDisplayLastY = Prefs.localAgentPreferences()
        ?.getInt(Prefs.Keys.AGENT_VIRTUAL_DISPLAY_WINDOW_Y, NO_SAVED_WINDOW_POSITION)
        ?: NO_SAVED_WINDOW_POSITION
    /** 收起态：窗口缩成右侧窄条，点它展开。 */
    private val virtualDisplayCollapsed = mutableStateOf(false)
    /** 用户按下「×」主动关闭：抑制当前会话的自动弹出，直到虚拟屏出现新会话（displayId 变化或重新激活）。 */
    private var virtualDisplayDismissed = false
    /** 上一次看到的虚拟屏 displayId，用于识别新会话。 */
    private var virtualDisplayLastDisplayId = Int.MIN_VALUE
    /** 上次尝试创建小窗的时间；失败后进入冷却，避免每帧重建 ComposeView 拖垮主线程。 */
    private var virtualDisplayLastShowAttemptMs = 0L
    /** 展开态的位置，收起/展开时用于还原。 */
    private var virtualDisplayExpandedX = 0
    private var virtualDisplayExpandedY = 0
    /** 贴边吸附态：0 无，-1 左边缘，1 右边缘。 */
    private val virtualDisplayEdgeDocked = mutableStateOf(0)
    /** 上一次已知的屏幕尺寸，用于识别横竖屏切换并重排窗口。 */
    private var lastScreenWidthPx = 0
    private var lastScreenHeightPx = 0
    private var displayListener: DisplayManager.DisplayListener? = null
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
        get() = false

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
        val previousDisplayId = virtualDisplayLastDisplayId
        virtualDisplayState.value = snapshot
        if (snapshot.active) virtualDisplayLastDisplayId = snapshot.displayId
        // 新会话：虚拟屏从停止重新激活，或换了一个 displayId。此时解除用户「×」的抑制。
        val newSession = snapshot.active &&
            (!wasActive || (previousDisplayId != Int.MIN_VALUE && previousDisplayId != snapshot.displayId))
        if (newSession) virtualDisplayDismissed = false

        if (!snapshot.active) {
            VirtualDisplayController.setStageExpanded(false)
            if (virtualDisplayWindowShown.value) {
                virtualDisplayWindowShown.value = false
                removeVirtualDisplayWindow()
            }
        } else if (!virtualDisplayDismissed && virtualDisplayView == null) {
            // 虚拟屏 active 但窗口缺失，且非用户主动关闭 → 补建。
            // 关键：加冷却，避免 addView 失败/无 windowManager 时每帧重试重建 ComposeView（会卡死主线程）。
            val now = SystemClock.uptimeMillis()
            if (now - virtualDisplayLastShowAttemptMs >= VIRTUAL_DISPLAY_SHOW_COOLDOWN_MS) {
                virtualDisplayLastShowAttemptMs = now
                virtualDisplayWindowShown.value = true
                val ok = showVirtualDisplayWindow()
                if (!ok) virtualDisplayWindowShown.value = false
            }
        } else if (virtualDisplayWindowShown.value) {
            updateVirtualDisplayWindowBounds()
        }
        return wasActive != snapshot.active
    }

    fun resetExpansion() {
        virtualDisplayWindowShown.value = false
        virtualDisplayDismissed = false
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
        // 顶部视觉位由系统通知承担，这里只保证氛围光与虚拟屏小窗存在。
        if (glowView != null) return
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

        // 监听屏幕尺寸变化（横竖屏切换），重排虚拟屏小窗，避免贴边态跑到屏外或展开态错位。
        ensureDisplayListener()

        // 顶部视觉位改由系统通知（HyperOS 超级岛 / Android 16 Live Update）承担，
        // 不再创建自绘的顶部状态胶囊/超级岛浮窗，避免与系统岛重复出现。
        // 虚拟屏激活时，独立小窗由 updateVirtualDisplay 自动弹出。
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

    private fun showVirtualDisplayWindow(): Boolean {
        val wm = windowManager ?: return false
        if (virtualDisplayView != null) {
            updateVirtualDisplayWindowBounds()
            return true
        }
        val view = createOverlayComposeView {
            val accent = overlayPhaseAccent(state.value.phase)
            if (virtualDisplayCollapsed.value) {
                // 收起态：完全不读取 virtualDisplayState，避免订阅虚拟屏每帧画面更新
                // （否则每帧重组重绘窄条边框 → 闪烁）。这里只画一个静态窄条。
                AgentVirtualDisplaySidebarBar(
                    accent = accent,
                    surfaceStyle = rememberAgentOverlaySurfaceStyle(),
                    onExpand = ::expandVirtualDisplayWindow,
                    onDragVertical = { dy -> dragVirtualDisplayWindow(0f, dy) },
                )
            } else {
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
                onExpand = ::expandVirtualDisplayWindow,
                collapsed = virtualDisplayCollapsed.value,
                edgeDockedSide = virtualDisplayEdgeDocked.value,
                onUndock = ::undockVirtualDisplayWindow,
                onDragEnd = ::settleVirtualDisplayEdgeDock,
                onDrag = ::dragVirtualDisplayWindow,
                onResize = ::resizeVirtualDisplayWindow,
                onTapCanvas = { nx, ny, longPress ->
                    VirtualDisplayController.dispatchUserTapOnCanvas(nx, ny, longPress)
                },
                onSwipeCanvas = { sx, sy, ex, ey, durationMs ->
                    VirtualDisplayController.dispatchUserSwipeOnCanvas(sx, sy, ex, ey, durationMs)
                },
            )
            }
        }
        val lp = virtualDisplayLayoutParams()
        runCatching { wm.addView(view, lp) }.onFailure { throwable ->
            AndroidAgentLogger.warnThrottled("runtime_virtual_display_add_view_failed") {
                "Agent runtime virtual display addView failed: type=${throwable.safeLogType()}"
            }
            virtualDisplayWindowShown.value = false
            return false
        }
        virtualDisplayView = view
        virtualDisplayParams = lp
        return true
    }

    private fun removeVirtualDisplayWindow() {
        // 销毁前先记下当前位置：任务结束的 resetExpansion()、全屏交接、服务销毁都会走到这里，
        // 下次重建必须沿用用户摆好的位置，而不是 virtualDisplayLayoutParams() 的默认居中坐标。
        rememberVirtualDisplayPositionBeforeRemoval()
        virtualDisplayView?.let { view -> runCatching { windowManager?.removeView(view) } }
        virtualDisplayView = null
        virtualDisplayParams = null
        virtualDisplayWindowDragged.value = false
        virtualDisplayCollapsed.value = false
        virtualDisplayEdgeDocked.value = 0
    }

    /** 销毁前把「展开态」坐标存下来；收起/贴边时存的是收起前的展开位置，不是窄条坐标。 */
    private fun rememberVirtualDisplayPositionBeforeRemoval() {
        val lp = virtualDisplayParams ?: return
        val collapsedOrDocked = virtualDisplayCollapsed.value || virtualDisplayEdgeDocked.value != 0
        if (collapsedOrDocked) {
            // 收起/贴边时 lp 是窄条或半隐藏坐标；expandedY <= 0 说明还没记过展开位置，别覆盖。
            if (virtualDisplayExpandedY <= 0) return
            rememberVirtualDisplayPosition(virtualDisplayExpandedX, virtualDisplayExpandedY)
        } else {
            rememberVirtualDisplayPosition(lp.x, lp.y)
        }
    }

    /** 记住（并持久化）最后一次的窗口位置，跨进程/重启也能还原。 */
    private fun rememberVirtualDisplayPosition(x: Int, y: Int) {
        if (x == NO_SAVED_WINDOW_POSITION || y == NO_SAVED_WINDOW_POSITION) return
        if (virtualDisplayLastX == x && virtualDisplayLastY == y) return
        virtualDisplayLastX = x
        virtualDisplayLastY = y
        runCatching {
            Prefs.localAgentPreferences()?.edit()
                ?.putInt(Prefs.Keys.AGENT_VIRTUAL_DISPLAY_WINDOW_X, x)
                ?.putInt(Prefs.Keys.AGENT_VIRTUAL_DISPLAY_WINDOW_Y, y)
                ?.apply()
        }
    }

    private fun updateVirtualDisplayWindowBounds() {
        // 收起为侧边栏条 / 贴边吸附期间不按内容刷新尺寸，保持收起形态。
        if (virtualDisplayCollapsed.value || virtualDisplayEdgeDocked.value != 0) return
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
        val metrics = (overlayContext().getSystemService(Context.WINDOW_SERVICE) as? WindowManager)
            ?.currentWindowMetrics
        val screenWidth = metrics?.bounds?.width() ?: serviceContext.resources.displayMetrics.widthPixels
        val screenHeight = metrics?.bounds?.height() ?: serviceContext.resources.displayMetrics.heightPixels
        // 允许窗口拖出屏幕最多一半：中心越过屏幕边缘时才触发收起。
        val halfWidth = lp.width / 2
        val nextX = (lp.x + dx.toInt()).coerceIn(-halfWidth, (screenWidth - halfWidth))
        val nextY = (lp.y + dy.toInt()).coerceIn(0, (screenHeight - lp.height).coerceAtLeast(0))
        if (nextX == lp.x && nextY == lp.y) return
        lp.x = nextX
        lp.y = nextY
        // 用户拖动就是在定位置：每次都记住，任务结束窗口销毁重建时按这个坐标还原。
        rememberVirtualDisplayPosition(nextX, nextY)
        runCatching { wm.updateViewLayout(view, lp) }.onFailure { throwable ->
            AndroidAgentLogger.warnThrottled("runtime_virtual_display_drag_failed") {
                "Agent runtime virtual display drag failed: type=${throwable.safeLogType()}"
            }
        }
    }

    /** 持久化上次的窗口宽高，下次打开虚拟屏小窗时还原。 */
    private fun persistVirtualDisplaySize(width: Int, height: Int) {
        runCatching {
            Prefs.localAgentPreferences()?.edit()
                ?.putInt(Prefs.Keys.AGENT_VIRTUAL_DISPLAY_WINDOW_WIDTH, width)
                ?.putInt(Prefs.Keys.AGENT_VIRTUAL_DISPLAY_WINDOW_HEIGHT, height)
                ?.apply()
        }
    }

    /** 右下角缩放手柄拖动：宽、高各自独立增减，不锁宽高比。 */
    private fun resizeVirtualDisplayWindow(dx: Float, dy: Float) {
        val wm = windowManager ?: return
        val view = virtualDisplayView ?: return
        val lp = virtualDisplayParams ?: return
        val metrics = (overlayContext().getSystemService(Context.WINDOW_SERVICE) as? WindowManager)
            ?.currentWindowMetrics
        val screenWidth = metrics?.bounds?.width() ?: serviceContext.resources.displayMetrics.widthPixels
        val screenHeight = metrics?.bounds?.height() ?: serviceContext.resources.displayMetrics.heightPixels
        val minWidth = dpToPx(VIRTUAL_DISPLAY_ABS_MIN_WIDTH_DP)
        val maxWidth = (screenWidth * VIRTUAL_DISPLAY_MAX_WIDTH_RATIO).toInt()
        val minHeight = dpToPx(VIRTUAL_DISPLAY_ABS_MIN_HEIGHT_DP)
        val maxHeight = (screenHeight * VIRTUAL_DISPLAY_MAX_HEIGHT_RATIO).toInt()
        // 宽、高分别用「当前尺寸 + 本次增量」，各自夹到合法区间，互不影响（允许任意长宽比）。
        val width = (lp.width + dx.toInt()).coerceIn(minWidth, maxWidth)
        val height = (lp.height + dy.toInt()).coerceIn(minHeight, maxHeight)
        virtualDisplayUserWidthPx = width
        virtualDisplayUserHeightPx = height
        persistVirtualDisplaySize(width, height)
        if (lp.width == width && lp.height == height) return
        lp.width = width
        lp.height = height
        // 放大后窗口可能顶出屏幕：夹回屏内，并把最终落点记住。
        lp.x = lp.x.coerceIn(0, (screenWidth - width).coerceAtLeast(0))
        lp.y = lp.y.coerceIn(0, (screenHeight - height).coerceAtLeast(0))
        rememberVirtualDisplayPosition(lp.x, lp.y)
        runCatching { wm.updateViewLayout(view, lp) }.onFailure { throwable ->
            AndroidAgentLogger.warnThrottled("runtime_virtual_display_resize_handle_failed") {
                "Agent runtime virtual display resize failed: type=${throwable.safeLogType()}"
            }
        }
    }

    /**
     * 收起为侧边栏条：把窗口缩成右侧窄条并贴边，保留现场（不销毁视图），
     * 再次点击窄条即展开回原尺寸与位置。
     */
    private fun collapseVirtualDisplayWindow() {
        val wm = windowManager ?: return
        val view = virtualDisplayView ?: return
        val lp = virtualDisplayParams ?: return
        val metrics = (overlayContext().getSystemService(Context.WINDOW_SERVICE) as? WindowManager)
            ?.currentWindowMetrics
        val screenWidth = metrics?.bounds?.width() ?: serviceContext.resources.displayMetrics.widthPixels
        val screenHeight = metrics?.bounds?.height() ?: serviceContext.resources.displayMetrics.heightPixels
        virtualDisplayEdgeDocked.value = 0
        // 记住展开态的位置，展开时还原。
        virtualDisplayExpandedX = lp.x
        virtualDisplayExpandedY = lp.y
        virtualDisplayCollapsed.value = true
        // 侧边栏宽度约为展开默认宽(62% 屏宽)的四分之一，即屏宽 15.5%。
        val barWidth = (screenWidth * VIRTUAL_DISPLAY_SIDEBAR_WIDTH_RATIO).toInt()
        val barHeight = (screenHeight * VIRTUAL_DISPLAY_SIDEBAR_HEIGHT_RATIO).toInt()
        lp.width = barWidth
        lp.height = barHeight
        // 贴右侧竖向居中，避开顶部超级岛与底部导航。
        lp.x = screenWidth - barWidth - dpToPx(6)
        lp.y = ((screenHeight - barHeight) / 2)
        runCatching { wm.updateViewLayout(view, lp) }.onFailure { throwable ->
            AndroidAgentLogger.warnThrottled("runtime_virtual_display_collapse_failed") {
                "Agent runtime virtual display collapse failed: type=${throwable.safeLogType()}"
            }
        }
    }

    /**
     * 拖动结束后判断是否贴边：靠近左/右边缘则吸附成半隐藏小图标。
     * 只有一个边缘的 1/6 厚度内才吸附，避免误触。
     */
    private fun settleVirtualDisplayEdgeDock() {
        val lp = virtualDisplayParams ?: return
        if (virtualDisplayCollapsed.value) return
        if (virtualDisplayEdgeDocked.value != 0) return
        val metrics = (overlayContext().getSystemService(Context.WINDOW_SERVICE) as? WindowManager)
            ?.currentWindowMetrics
        val screenWidth = metrics?.bounds?.width() ?: serviceContext.resources.displayMetrics.widthPixels
        // 判定放宽：窗口任一横坐标进入屏幕两侧的「触发带」即收起，不用拖到过界。
        // 左侧：窗口右边界进入左侧触发带；右侧：窗口左边界进入右侧触发带。
        val triggerBand = (screenWidth * VIRTUAL_DISPLAY_EDGE_TRIGGER_RATIO).toInt()
        val side = when {
            lp.x + lp.width <= triggerBand -> -1
            lp.x >= screenWidth - triggerBand -> 1
            else -> 0
        }
        if (side != 0) dockVirtualDisplayToEdge(side)
    }

    /** 把窗口吸附成贴边半隐藏图标。[side] -1 左边缘，1 右边缘。 */
    private fun dockVirtualDisplayToEdge(side: Int) {
        val wm = windowManager ?: return
        val view = virtualDisplayView ?: return
        val lp = virtualDisplayParams ?: return
        if (side == 0) return
        val metrics = (overlayContext().getSystemService(Context.WINDOW_SERVICE) as? WindowManager)
            ?.currentWindowMetrics
        val screenWidth = metrics?.bounds?.width() ?: serviceContext.resources.displayMetrics.widthPixels
        val screenHeight = metrics?.bounds?.height() ?: serviceContext.resources.displayMetrics.heightPixels
        // 记录展开态位置，供撤销吸附时还原。
        val (expandedWidth, _) = virtualDisplayWindowSizePx()
        virtualDisplayExpandedX = if (side < 0) {
            dpToPx(VIRTUAL_DISPLAY_EDGE_INSET_DP)
        } else {
            (screenWidth - expandedWidth - dpToPx(VIRTUAL_DISPLAY_EDGE_INSET_DP)).coerceAtLeast(0)
        }
        virtualDisplayExpandedY = lp.y
        virtualDisplayEdgeDocked.value = side
        val miniWidth = dpToPx(VIRTUAL_DISPLAY_MINI_WIDTH_DP)
        val miniHeight = dpToPx(VIRTUAL_DISPLAY_MINI_HEIGHT_DP)
        lp.width = miniWidth
        lp.height = miniHeight
        // 一半探出屏幕外：左侧 x = -宽/2，右侧 x = 屏宽 - 宽/2。
        lp.x = if (side < 0) -(miniWidth / 2) else screenWidth - (miniWidth / 2)
        lp.y = lp.y.coerceIn(0, (screenHeight - miniHeight).coerceAtLeast(0))
        runCatching { wm.updateViewLayout(view, lp) }.onFailure { throwable ->
            AndroidAgentLogger.warnThrottled("runtime_virtual_display_edge_dock_failed") {
                "Agent runtime virtual display edge dock failed: type=${throwable.safeLogType()}"
            }
        }
    }

    /** 左上角横线点击：直接收起成贴边半图标，贴靠离窗口更近的一侧。 */
    private fun dockVirtualDisplayFromButton() {
        val lp = virtualDisplayParams ?: return
        val metrics = (overlayContext().getSystemService(Context.WINDOW_SERVICE) as? WindowManager)
            ?.currentWindowMetrics
        val screenWidth = metrics?.bounds?.width() ?: serviceContext.resources.displayMetrics.widthPixels
        val centerX = lp.x + lp.width / 2
        dockVirtualDisplayToEdge(if (centerX < screenWidth / 2) -1 else 1)
    }

    /** 撤销贴边吸附：恢复到吸附前的窗口尺寸与位置。 */
    private fun undockVirtualDisplayWindow() {
        val wm = windowManager ?: return
        val view = virtualDisplayView ?: return
        val lp = virtualDisplayParams ?: return
        if (virtualDisplayEdgeDocked.value == 0) return
        virtualDisplayEdgeDocked.value = 0
        val (width, height) = virtualDisplayWindowSizePx()
        lp.width = width
        lp.height = height
        val metrics = (overlayContext().getSystemService(Context.WINDOW_SERVICE) as? WindowManager)
            ?.currentWindowMetrics
        val screenWidth = metrics?.bounds?.width() ?: serviceContext.resources.displayMetrics.widthPixels
        val screenHeight = metrics?.bounds?.height() ?: serviceContext.resources.displayMetrics.heightPixels
        lp.x = virtualDisplayExpandedX.coerceIn(0, (screenWidth - width).coerceAtLeast(0))
        lp.y = virtualDisplayExpandedY.coerceIn(0, (screenHeight - height).coerceAtLeast(0))
        runCatching { wm.updateViewLayout(view, lp) }.onFailure { throwable ->
            AndroidAgentLogger.warnThrottled("runtime_virtual_display_undock_failed") {
                "Agent runtime virtual display undock failed: type=${throwable.safeLogType()}"
            }
        }
    }

    /** 从侧边栏条展开：恢复展开态尺寸与位置。 */
    private fun expandVirtualDisplayWindow() {
        val wm = windowManager ?: return
        val view = virtualDisplayView ?: return
        val lp = virtualDisplayParams ?: return
        virtualDisplayCollapsed.value = false
        val (width, height) = virtualDisplayWindowSizePx()
        lp.width = width
        lp.height = height
        if (virtualDisplayExpandedY > 0) {
            lp.x = virtualDisplayExpandedX
            lp.y = virtualDisplayExpandedY
        }
        runCatching { wm.updateViewLayout(view, lp) }.onFailure { throwable ->
            AndroidAgentLogger.warnThrottled("runtime_virtual_display_expand_failed") {
                "Agent runtime virtual display expand failed: type=${throwable.safeLogType()}"
            }
        }
    }

    private fun requestFullscreenVirtualDisplay() {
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
                WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN or
                // 贴边吸附时窗口有一半在屏幕外，需要允许超出屏幕边界。
                WindowManager.LayoutParams.FLAG_LAYOUT_NO_LIMITS,
            PixelFormat.TRANSLUCENT,
        ).apply {
            gravity = Gravity.TOP or Gravity.START
            val maxX = (screenWidth - width).coerceAtLeast(0)
            val maxY = (screenHeight - height).coerceAtLeast(0)
            if (virtualDisplayLastX != NO_SAVED_WINDOW_POSITION && virtualDisplayLastY != NO_SAVED_WINDOW_POSITION) {
                // 重建（任务结束销毁后补建、服务重启）沿用用户最后摆放的位置，并夹回当前屏幕内。
                x = virtualDisplayLastX.coerceIn(0, maxX)
                y = virtualDisplayLastY.coerceIn(0, maxY)
            } else {
                // 首次出现才用默认位置：水平居中，垂直落在状态栏下方一段距离，避开顶部超级岛。
                x = ((screenWidth - width) / 2)
                y = (screenHeight * 0.18f).toInt()
            }
            windowAnimations = 0
            softInputMode = WindowManager.LayoutParams.SOFT_INPUT_ADJUST_NOTHING
        }
    }

    /**
     * 小窗尺寸：默认宽 62% 屏宽、高按虚拟屏比例算初值；
     * 用户拖过缩放手柄后宽高各自独立生效，不再互相绑定比例。
     */
    /** 注册屏幕尺寸监听（横竖屏切换时重排窗口）。 */
    private fun ensureDisplayListener() {
        if (displayListener != null) return
        val dm = overlayContext().getSystemService(Context.DISPLAY_SERVICE) as? DisplayManager ?: return
        val metrics = (overlayContext().getSystemService(Context.WINDOW_SERVICE) as? WindowManager)?.currentWindowMetrics
        lastScreenWidthPx = metrics?.bounds?.width() ?: serviceContext.resources.displayMetrics.widthPixels
        lastScreenHeightPx = metrics?.bounds?.height() ?: serviceContext.resources.displayMetrics.heightPixels
        val listener = object : DisplayManager.DisplayListener {
            override fun onDisplayAdded(displayId: Int) = Unit
            override fun onDisplayRemoved(displayId: Int) = Unit
            override fun onDisplayChanged(displayId: Int) {
                if (displayId != Display.DEFAULT_DISPLAY) return
                // 尺寸真正变化时才处理（旋转会触发这里，亮度变化也会，需要过滤）。
                val m = (overlayContext().getSystemService(Context.WINDOW_SERVICE) as? WindowManager)
                    ?.currentWindowMetrics ?: return
                val w = m.bounds.width()
                val h = m.bounds.height()
                if (w == lastScreenWidthPx && h == lastScreenHeightPx) return
                lastScreenWidthPx = w
                lastScreenHeightPx = h
                mainHandler.removeCallbacks(relayoutAfterRotation)
                mainHandler.postDelayed(relayoutAfterRotation, ROTATION_RELAYOUT_DELAY_MS)
            }
        }
        runCatching { dm.registerDisplayListener(listener, mainHandler) }
        displayListener = listener
    }

    private val relayoutAfterRotation = Runnable { relayoutVirtualDisplay() }

    /**
     * 横竖屏切换后重排窗口：
     * - 贴边吸附态：按新屏宽重新贴边（否则会跑到屏外或停在屏幕中间）。
     * - 展开 / 侧边栏态：按新屏宽高重新计算尺寸，并把位置夹回屏幕内。
     */
    private fun relayoutVirtualDisplay() {
        val wm = windowManager ?: return
        val view = virtualDisplayView ?: return
        val lp = virtualDisplayParams ?: return
        val metrics = (overlayContext().getSystemService(Context.WINDOW_SERVICE) as? WindowManager)
            ?.currentWindowMetrics ?: return
        val screenWidth = metrics.bounds.width()
        val screenHeight = metrics.bounds.height()
        when {
            virtualDisplayEdgeDocked.value != 0 -> {
                val side = virtualDisplayEdgeDocked.value
                val miniWidth = dpToPx(VIRTUAL_DISPLAY_MINI_WIDTH_DP)
                val miniHeight = dpToPx(VIRTUAL_DISPLAY_MINI_HEIGHT_DP)
                lp.width = miniWidth
                lp.height = miniHeight
                lp.x = if (side < 0) -(miniWidth / 2) else screenWidth - (miniWidth / 2)
                lp.y = lp.y.coerceIn(0, (screenHeight - miniHeight).coerceAtLeast(0))
                runCatching { wm.updateViewLayout(view, lp) }
            }
            virtualDisplayCollapsed.value -> {
                val barWidth = (screenWidth * VIRTUAL_DISPLAY_SIDEBAR_WIDTH_RATIO).toInt()
                val barHeight = (screenHeight * VIRTUAL_DISPLAY_SIDEBAR_HEIGHT_RATIO).toInt()
                lp.width = barWidth
                lp.height = barHeight
                lp.x = screenWidth - barWidth - dpToPx(6)
                lp.y = ((screenHeight - barHeight) / 2)
                runCatching { wm.updateViewLayout(view, lp) }
            }
            else -> {
                val (width, height) = virtualDisplayWindowSizePx()
                lp.width = width
                lp.height = height
                lp.x = lp.x.coerceIn(0, (screenWidth - width).coerceAtLeast(0))
                lp.y = lp.y.coerceIn(0, (screenHeight - height).coerceAtLeast(0))
                runCatching { wm.updateViewLayout(view, lp) }
            }
        }
    }

    /** 注销屏幕尺寸监听。 */
    private fun releaseDisplayListener() {
        val dm = overlayContext().getSystemService(Context.DISPLAY_SERVICE) as? DisplayManager ?: return
        displayListener?.let { runCatching { dm.unregisterDisplayListener(it) } }
        displayListener = null
        mainHandler.removeCallbacks(relayoutAfterRotation)
    }

    /**
     * 小窗尺寸：严格按虚拟屏画面比例计算，保证画面填满边框（FillBounds）且不拉伸。
     *
     * 关键：不再对宽/高做独立的 min/max 夹取——那样会把按比例算出的尺寸强行撑大或压缩，
     * 使窗口比例与画面比例不一致，FillBounds 就会把画面拉变形。
     * 只保留一个整体约束：不超过屏幕可用区域。
     */
    /**
     * 小窗尺寸：使用**绝对 dp 尺寸**，不随屏幕百分比变化。
     *
     * 这样横竖屏切换时窗口形状完全一致；横屏屏幕矮放不下时整体等比缩小（形状不变），
     * 切回竖屏自动恢复原尺寸。
     *
     * 画面用 FillBounds 填满，允许拉伸（用户已确认）。
     */
    private fun virtualDisplayWindowSizePx(): Pair<Int, Int> {
        val metrics = (overlayContext().getSystemService(Context.WINDOW_SERVICE) as? WindowManager)
            ?.currentWindowMetrics
        val screenWidth = metrics?.bounds?.width() ?: serviceContext.resources.displayMetrics.widthPixels
        val screenHeight = metrics?.bounds?.height() ?: serviceContext.resources.displayMetrics.heightPixels

        // 基准尺寸：用户手动缩放过的优先，否则用固定 dp 默认值。
        val baseWidth: Float
        val baseHeight: Float
        if (virtualDisplayUserWidthPx > 0 && virtualDisplayUserHeightPx > 0) {
            baseWidth = virtualDisplayUserWidthPx.toFloat()
            baseHeight = virtualDisplayUserHeightPx.toFloat()
        } else {
            baseWidth = dpToPx(VIRTUAL_DISPLAY_ABS_WIDTH_DP).toFloat()
            baseHeight = dpToPx(VIRTUAL_DISPLAY_ABS_HEIGHT_DP).toFloat()
        }

        // 放不下时整体等比缩小（保持形状，不拉伸也不变形），只影响显示，不改动基准尺寸。
        val maxWidth = screenWidth * VIRTUAL_DISPLAY_MAX_WIDTH_RATIO
        val maxHeight = screenHeight * VIRTUAL_DISPLAY_MAX_HEIGHT_RATIO
        val scale = minOf(1f, maxWidth / baseWidth, maxHeight / baseHeight)
        return (baseWidth * scale).toInt() to (baseHeight * scale).toInt()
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
        glowParams = null
    }

    fun removeAllWindows() {
        releaseDisplayListener()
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
        glowParams = null
        windowManager = null
    }

    /**
     * 让路时同步切换触摸穿透：标志位立刻生效保证手势不被截走，视觉过渡交给岛内动画。
     */
    private fun setCapsuleYielded(yielded: Boolean) {
        if (!yielded) mainHandler.removeCallbacks(restoreCapsule)
        capsuleYielded.value = yielded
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


        /** 独立虚拟屏小窗：默认宽度占屏宽比例、缩放手柄的尺寸区间、最大高度占屏高比例、标题栏+底栏总高。 */
        /** 默认窗口绝对尺寸（dp），不随屏幕百分比变化。 */
        const val VIRTUAL_DISPLAY_ABS_WIDTH_DP = 300
        const val VIRTUAL_DISPLAY_ABS_HEIGHT_DP = 600
        /** 手动尺寸允许的最大高宽比；超过视为旧版遗留的细长尺寸，改用默认值。 */
        const val VIRTUAL_DISPLAY_MAX_USER_ASPECT = 1.75f
        const val VIRTUAL_DISPLAY_MAX_WIDTH_RATIO = 0.96f
        const val VIRTUAL_DISPLAY_MAX_HEIGHT_RATIO = 0.82f
        /** 手动缩放允许的最小窗口尺寸（绝对值，不随屏幕比例变化）。 */
        const val VIRTUAL_DISPLAY_ABS_MIN_WIDTH_DP = 120
        const val VIRTUAL_DISPLAY_ABS_MIN_HEIGHT_DP = 160
        /** 小窗重建冷却，避免失败时每帧重建 ComposeView 卡死主线程。 */
        const val VIRTUAL_DISPLAY_SHOW_COOLDOWN_MS = 500L
        /** 尚未记录过窗口位置：新建时用默认居中布局。 */
        const val NO_SAVED_WINDOW_POSITION = Int.MIN_VALUE
        /** 标题栏 34 + 底栏 32 + 内边距 + 外投影留白(上下各 12) 的总高。 */
        const val VIRTUAL_DISPLAY_CHROME_DP = 114
        /** 收起为侧边栏时的窄条比例（宽≈默认宽的 1/4，高约占屏高 1/3）。 */
        const val VIRTUAL_DISPLAY_SIDEBAR_WIDTH_RATIO = 0.05f
        const val VIRTUAL_DISPLAY_SIDEBAR_HEIGHT_RATIO = 0.16f
        /** 贴边吸附判定距离、迷你图标尺寸、贴边内缩、拖动探出量。 */
        const val VIRTUAL_DISPLAY_EDGE_SNAP_DP = 24
        /** 贴边触发的横向范围：屏幕两侧各占屏宽的比例（越大越容易触发）。 */
        const val VIRTUAL_DISPLAY_EDGE_TRIGGER_RATIO = 0.30f
        const val VIRTUAL_DISPLAY_MINI_WIDTH_DP = 40
        const val VIRTUAL_DISPLAY_MINI_HEIGHT_DP = 80
        const val VIRTUAL_DISPLAY_EDGE_INSET_DP = 12
        const val VIRTUAL_DISPLAY_EDGE_OVERSHOOT_DP = 8
        /** 旋转后等待窗口度量稳定再重排。 */
        const val ROTATION_RELAYOUT_DELAY_MS = 200L

        /** 注入点击只是一个点，目标控件常贴着岛边缘，判定范围向外多留一点。 */
        const val CAPSULE_CLEARANCE_SLOP_DP = 8
        const val FALLBACK_SCREEN_CORNER_DP = 28
    }
}