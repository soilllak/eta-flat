package io.github.mangi.eta.agent.overlay.ui

import android.os.SystemClock
import androidx.compose.animation.core.CubicBezierEasing
import androidx.compose.animation.core.animateFloatAsState
import androidx.compose.animation.core.tween
import androidx.compose.foundation.Canvas
import androidx.compose.foundation.Image
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.clickable
import androidx.compose.foundation.gestures.awaitEachGesture
import androidx.compose.foundation.gestures.awaitFirstDown
import androidx.compose.foundation.gestures.detectDragGestures
import androidx.compose.ui.input.pointer.pointerInput
import androidx.compose.foundation.interaction.MutableInteractionSource
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxHeight
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.rounded.Close
import androidx.compose.material.icons.rounded.OpenInFull
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.draw.shadow
import androidx.compose.ui.zIndex
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.StrokeCap
import androidx.compose.ui.graphics.drawscope.Stroke
import androidx.compose.ui.graphics.graphicsLayer
import androidx.compose.ui.layout.ContentScale
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import io.github.mangi.eta.R
import io.github.mangi.eta.agent.virtualdisplay.VirtualDisplaySnapshot
import io.github.mangi.eta.agent.virtualdisplay.VirtualTouchEffect
import kotlin.math.hypot
import top.yukonga.miuix.kmp.basic.Icon
import top.yukonga.miuix.kmp.basic.Text
import top.yukonga.miuix.kmp.theme.MiuixTheme

/**
 * HyperOS 风格独立虚拟屏悬浮小窗。
 *
 * 原本虚拟屏画布内嵌在顶部胶囊的展开面板里；这里把它拆成一个可以自由拖动、
 * 可一键全屏、可单独关闭的独立悬浮窗，行为对齐 HyperOS / 系统级小窗：
 * - 顶部标题栏：应用名 + 接管状态，右侧「全屏」「关闭」按钮；整条标题栏可拖动。
 * - 中部画布：与虚拟屏等比例，手指可直接点按/滑动接管，点击光效保留。
 * - 底部操作栏：接管/继续 一键切换。
 */
@Composable
internal fun AgentVirtualDisplayWindow(
    snapshot: VirtualDisplaySnapshot,
    accent: Color,
    isPaused: Boolean,
    onTakeOver: () -> Unit,
    onResumeAuto: () -> Unit,
    onFullscreen: () -> Unit,
    onCollapse: () -> Unit,
    onClose: () -> Unit,
    onExpand: () -> Unit,
    collapsed: Boolean,
    /** 贴边吸附态：0 无，-1 左边缘，1 右边缘。 */
    edgeDockedSide: Int = 0,
    onUndock: () -> Unit = {},
    onDragEnd: () -> Unit = {},
    onDrag: (Float, Float) -> Unit,
    onResize: (Float, Float) -> Unit,
    onTapCanvas: (Float, Float, Boolean) -> Unit,
    onSwipeCanvas: (Float, Float, Float, Float, Int) -> Unit,
) {
    val frameShape = RoundedCornerShape(WindowFrameCorner)
    val surfaceStyle = rememberAgentOverlaySurfaceStyle()
    val borderColor = if (snapshot.userControlling || isPaused) {
        accent.copy(alpha = 0.42f)
    } else {
        surfaceStyle.stageFrameBorder
    }
    var dragging by remember { mutableStateOf(false) }
    var resizing by remember { mutableStateOf(false) }

    Box(modifier = Modifier.fillMaxSize()) {
    if (edgeDockedSide != 0) {
        // ── 贴边吸附态：只露半个小图标，点击/拖离边缘即展开 ──────────────
        EdgeDockIcon(
            accent = accent,
            surfaceStyle = surfaceStyle,
            side = edgeDockedSide,
            onUndock = onUndock,
        )
    } else if (collapsed) {
        // ── 收起态：右侧竖长条，点任意处展开 ───────────────────────────
        AgentVirtualDisplaySidebarBar(
            accent = accent,
            surfaceStyle = surfaceStyle,
            onExpand = onExpand,
            onDragVertical = { dy -> onDrag(0f, dy) },
        )
    } else {
    Column(
        modifier = Modifier
            .fillMaxSize()
            // 外留 12.dp 给投影留出绘制空间（窗口本身透明，阴影画在窗口内）。
            .padding(horizontal = 12.dp, vertical = 12.dp)
            .shadow(
                elevation = if (dragging) 20.dp else 14.dp,
                shape = frameShape,
                ambientColor = Color.Black.copy(alpha = 0.30f),
                spotColor = Color.Black.copy(alpha = 0.42f),
            )
            .clip(frameShape)
            .background(surfaceStyle.stageFrameFill)
            // 顶部玻璃反光：只是薄薄一层渐变，不影响内容可读性。
            .background(
                Brush.verticalGradient(
                    0f to Color.White.copy(alpha = if (surfaceStyle.isDark) 0.06f else 0.30f),
                    0.18f to Color.Transparent,
                ),
                frameShape,
            )
            .border(
                width = if (dragging) 1.2.dp else 0.85.dp,
                color = if (dragging) accent.copy(alpha = 0.55f) else borderColor,
                shape = frameShape,
            ),
    ) {
        // ── 可拖动标题栏 ─────────────────────────────────────────────────
        Row(
            modifier = Modifier
                .fillMaxWidth()
                .height(34.dp)
                .background(
                    Brush.verticalGradient(
                        0f to Color.White.copy(alpha = if (surfaceStyle.isDark) 0.05f else 0.16f),
                        1f to Color.Transparent,
                    ),
                )
                .draggableTitleBar(
                    onDrag = onDrag,
                    onChangeDragging = { dragging = it },
                    onDragEnd = onDragEnd,
                )
                .padding(start = 10.dp, end = 4.dp),
            verticalAlignment = Alignment.CenterVertically,
        ) {
            // 左侧横线：按下收起为侧边栏条（不再只是拖动把手）。
            Box(
                modifier = Modifier
                    .size(width = 26.dp, height = 26.dp)
                    .clip(RoundedCornerShape(8.dp))
                    .clickable(
                        interactionSource = remember { MutableInteractionSource() },
                        indication = null,
                        onClick = onCollapse,
                    ),
                contentAlignment = Alignment.Center,
            ) {
                Box(
                    modifier = Modifier
                        .width(16.dp)
                        .height(3.dp)
                        .clip(RoundedCornerShape(2.dp))
                        .background(accent.copy(alpha = 0.6f)),
                )
            }
            Spacer(Modifier.width(6.dp))
            val title = if (snapshot.appName.isNotBlank()) {
                snapshot.appName
            } else {
                stringResource(R.string.overlay_virtual_canvas_auto)
            }
            Text(
                text = title,
                color = MiuixTheme.colorScheme.onSurface,
                fontSize = 11.5.sp,
                fontWeight = FontWeight.Medium,
                maxLines = 1,
                overflow = TextOverflow.Ellipsis,
                modifier = Modifier.weight(1f),
            )
            WindowIconButton(
                icon = Icons.Rounded.OpenInFull,
                label = stringResource(R.string.overlay_virtual_fullscreen),
                tint = MiuixTheme.colorScheme.onSurface,
                onClick = onFullscreen,
            )
            // 「×」为真正关闭（销毁小窗）；收起为侧边栏请按左侧横线。
            WindowIconButton(
                icon = Icons.Rounded.Close,
                label = stringResource(R.string.overlay_virtual_close),
                tint = MiuixTheme.colorScheme.error,
                onClick = onClose,
            )
        }

        // ── 画布 ────────────────────────────────────────────────────────
        Box(
            modifier = Modifier
                .weight(1f)
                .fillMaxWidth()
                .padding(horizontal = CanvasInset, vertical = CanvasInset)
                .clip(RoundedCornerShape(WindowCanvasCorner))
                .background(surfaceStyle.stageFrameFill)
                .border(0.6.dp, borderColor, RoundedCornerShape(WindowCanvasCorner))
                .canvasGestureHandler(
                    snapshot = snapshot,
                    isPaused = isPaused,
                    onTakeOver = onTakeOver,
                    onTapCanvas = onTapCanvas,
                    onSwipeCanvas = onSwipeCanvas,
                ),
            contentAlignment = Alignment.Center,
        ) {
            val frame = snapshot.frame
            if (frame != null) {
                Image(
                    bitmap = frame,
                    contentDescription = snapshot.appName.ifBlank {
                        stringResource(R.string.overlay_virtual_canvas_auto)
                    },
                    contentScale = ContentScale.FillBounds,
                    modifier = Modifier.fillMaxSize(),
                )
            } else {
                Text(
                    text = snapshot.appName.ifBlank {
                        stringResource(R.string.overlay_virtual_canvas_auto)
                    },
                    color = MiuixTheme.colorScheme.onSurfaceVariantSummary.copy(alpha = 0.6f),
                    fontSize = 12.sp,
                )
            }
            WindowTouchEffectOverlay(effect = snapshot.touchEffect, accent = accent)
        }

        // ── 底部接管栏 ───────────────────────────────────────────────────
        Row(
            modifier = Modifier
                .fillMaxWidth()
                .height(32.dp)
                .padding(horizontal = 8.dp),
            verticalAlignment = Alignment.CenterVertically,
        ) {
            val modeLabel = stringResource(
                if (snapshot.userControlling || isPaused) {
                    R.string.overlay_virtual_canvas_takeover
                } else {
                    R.string.overlay_virtual_canvas_auto
                },
            )
            Text(
                text = modeLabel,
                color = MiuixTheme.colorScheme.onSurfaceVariantSummary,
                fontSize = 10.5.sp,
                maxLines = 1,
                overflow = TextOverflow.Ellipsis,
                modifier = Modifier.weight(1f),
            )
            WindowTextPill(
                label = stringResource(
                    if (snapshot.userControlling || isPaused) {
                        R.string.overlay_virtual_continue
                    } else {
                        R.string.overlay_virtual_takeover
                    },
                ),
                highlighted = snapshot.userControlling || isPaused,
                accent = accent,
                onClick = {
                    if (snapshot.userControlling || isPaused) onResumeAuto() else onTakeOver()
                },
            )
        }
    }

        // ── 右下角缩放手柄 ───────────────────────────────────────────────
        ResizeHandle(
            resizing = resizing,
            accent = accent,
            modifier = Modifier
                .align(Alignment.BottomEnd)
                .zIndex(1f)
                .pointerInput(Unit) {
                    // 只回传水平位移增量，由宿主用「当前窗口宽度 + 增量」计算目标宽度。
                    // 不能用本作用域的 size.width：那是手柄自身尺寸，不是窗口宽度。
                    detectDragGestures(
                        onDragStart = { resizing = true },
                        onDragEnd = { resizing = false },
                        onDragCancel = { resizing = false },
                        onDrag = { change, dragAmount ->
                            change.consume()
                            // 宽高各自独立回传，宿主分别增减。
                            onResize(dragAmount.x, dragAmount.y)
                        },
                    )
                },
        )
    }
    }
}

/**
 * 贴边吸附态：窗口缩成一个半露屏幕外的小图标（只露一半），
 * 点击或往屏幕内侧拖动即展开回原窗口。
 *
 * [side] -1 表示吸在左边缘（露出右半），1 表示吸在右边缘（露出左半）。
 */
@Composable
private fun EdgeDockIcon(
    accent: Color,
    surfaceStyle: AgentOverlaySurfaceStyle,
    side: Int,
    onUndock: () -> Unit,
) {
    // 窗口宽度即图标宽度的一半在屏幕外；内容填满窗口，露出的那半正好是图标。
    val alignX = if (side < 0) Alignment.CenterStart else Alignment.CenterEnd
    Box(
        modifier = Modifier
            .fillMaxSize()
            .pointerInput(Unit) {
                awaitEachGesture {
                    val down = awaitFirstDown(requireUnconsumed = false)
                    down.consume()
                    var moved = 0f
                    var last = down.position
                    var pulledIn = false
                    do {
                        val event = awaitPointerEvent()
                        val change = event.changes.firstOrNull { it.id == down.id } ?: break
                        val delta = change.position - last
                        last = change.position
                        moved += kotlin.math.abs(delta.x) + kotlin.math.abs(delta.y)
                        // 朝屏幕内侧（远离所贴边）拖动时立即展开
                        if (!pulledIn && moved > viewConfiguration.touchSlop) {
                            val inward = if (side < 0) delta.x > 0 || change.position.x > down.position.x + viewConfiguration.touchSlop
                            else delta.x < 0 || change.position.x < down.position.x - viewConfiguration.touchSlop
                            if (inward) {
                                pulledIn = true
                                onUndock()
                            }
                        }
                        change.consume()
                    } while (event.changes.any { it.pressed })
                    // 轻点（几乎没移动）也展开
                    if (!pulledIn && moved <= viewConfiguration.touchSlop) onUndock()
                }
            },
        contentAlignment = alignX,
    ) {
        // 图标本体：只画露出屏幕的那一半，另一半在屏幕外自然裁剪。
        Box(
            modifier = Modifier
                .fillMaxSize()
                // 正方形小图标：露出的那一半带圆角，屏幕内侧边缘保持齐直。
                .clip(
                    if (side < 0) RoundedCornerShape(topEnd = 12.dp, bottomEnd = 12.dp)
                    else RoundedCornerShape(topStart = 12.dp, bottomStart = 12.dp),
                )
                .background(surfaceStyle.stageFrameFill)
                .border(
                    width = 0.85.dp,
                    color = accent.copy(alpha = 0.5f),
                    shape = if (side < 0) RoundedCornerShape(topEnd = 12.dp, bottomEnd = 12.dp)
                    else RoundedCornerShape(topStart = 12.dp, bottomStart = 12.dp),
                ),
            contentAlignment = Alignment.Center,
        ) {
            // 横向小箭头（指向屏幕内侧），暗示可拉出
            Canvas(modifier = Modifier.size(12.dp)) {
                val w = size.width
                val h = size.height
                val stroke = 1.7.dp.toPx()
                val path = androidx.compose.ui.graphics.Path().apply {
                    if (side < 0) {
                        moveTo(w * 0.32f, h * 0.18f)
                        lineTo(w * 0.68f, h * 0.5f)
                        lineTo(w * 0.32f, h * 0.82f)
                    } else {
                        moveTo(w * 0.68f, h * 0.18f)
                        lineTo(w * 0.32f, h * 0.5f)
                        lineTo(w * 0.68f, h * 0.82f)
                    }
                }
                drawPath(path, color = accent.copy(alpha = 0.85f), style = Stroke(stroke, cap = StrokeCap.Round))
            }
        }
    }
}

/** 右下角缩放手柄：斜纹三角，触摸区比视觉更大。 */
@Composable
private fun ResizeHandle(
    resizing: Boolean,
    accent: Color,
    modifier: Modifier = Modifier,
) {
    Box(
        modifier = modifier
            .size(40.dp)
            .clip(RoundedCornerShape(10.dp)),
        contentAlignment = Alignment.Center,
    ) {
        val color = if (resizing) accent else accent.copy(alpha = 0.55f)
        Canvas(modifier = Modifier.size(16.dp)) {
            val stroke = 1.8.dp.toPx()
            val step = size.minDimension / 4f
            for (i in 1..3) {
                val offset = i * step
                drawLine(
                    color = color,
                    start = Offset(size.width - offset, size.height - stroke),
                    end = Offset(size.width - stroke, size.height - offset),
                    strokeWidth = stroke,
                    cap = StrokeCap.Round,
                )
            }
        }
    }
}

/**
 * 收起态侧边栏条：窄竖条，展示应用名与实时画面的极小取景，点击即展开。
 */
@Composable
internal fun AgentVirtualDisplaySidebarBar(
    accent: Color,
    surfaceStyle: AgentOverlaySurfaceStyle,
    onExpand: () -> Unit,
    onDragVertical: (Float) -> Unit,
) {
    val shape = RoundedCornerShape(12.dp)
    Box(
        modifier = Modifier
            .fillMaxSize()
            .padding(2.dp)
            .clip(shape)
            .background(surfaceStyle.stageFrameFill)
            .border(0.75.dp, accent.copy(alpha = 0.4f), shape)
            .pointerInput(Unit) {
                val touchSlop = viewConfiguration.touchSlop
                awaitEachGesture {
                    val down = awaitFirstDown(requireUnconsumed = false)
                    down.consume()
                    // 局部变量而非 compose state：拖动中不触发重组，避免闪烁。
                    var moved = 0f
                    var lastY = down.position.y
                    do {
                        val event = awaitPointerEvent()
                        val change = event.changes.firstOrNull { it.id == down.id } ?: break
                        val dy = change.position.y - lastY
                        lastY = change.position.y
                        moved += kotlin.math.abs(dy)
                        if (moved > touchSlop) onDragVertical(dy)
                        change.consume()
                    } while (event.changes.any { it.pressed })
                    if (moved <= touchSlop) onExpand()
                }
            },
        contentAlignment = Alignment.Center,
    ) {
        // 窄条空间有限：只保留顶部状态点与一个提示箭头，避免文字被挤压。
        Column(
            modifier = Modifier.fillMaxSize().padding(vertical = 7.dp, horizontal = 1.dp),
            horizontalAlignment = Alignment.CenterHorizontally,
        ) {
            Box(
                modifier = Modifier
                    .size(6.dp)
                    .clip(CircleShape)
                    .background(accent),
            )
            Spacer(Modifier.weight(1f))
            Canvas(modifier = Modifier.size(10.dp)) {
                val w = size.width
                val h = size.height
                val stroke = 1.6.dp.toPx()
                val path = androidx.compose.ui.graphics.Path().apply {
                    moveTo(w * 0.15f, h * 0.6f)
                    lineTo(w * 0.5f, h * 0.3f)
                    lineTo(w * 0.85f, h * 0.6f)
                }
                drawPath(path, color = accent.copy(alpha = 0.8f), style = Stroke(stroke, cap = StrokeCap.Round))
            }
        }
    }
}

/** 标题栏拖动：位移实时回调给宿主，由宿主更新窗口 LayoutParams。 */
private fun Modifier.draggableTitleBar(
    onDrag: (Float, Float) -> Unit,
    onChangeDragging: (Boolean) -> Unit,
    onDragEnd: () -> Unit = {},
): Modifier = this.pointerInput(Unit) {
    detectDragGestures(
        onDragStart = { onChangeDragging(true) },
        onDragEnd = {
            onChangeDragging(false)
            onDragEnd()
        },
        onDragCancel = { onChangeDragging(false) },
        onDrag = { change, dragAmount ->
            change.consume()
            onDrag(dragAmount.x, dragAmount.y)
        },
    )
}

/** 画布手势：点按 / 滑动 / 长按，交给宿主换算归一化坐标后注入。 */
private fun Modifier.canvasGestureHandler(
    snapshot: VirtualDisplaySnapshot,
    isPaused: Boolean,
    onTakeOver: () -> Unit,
    onTapCanvas: (Float, Float, Boolean) -> Unit,
    onSwipeCanvas: (Float, Float, Float, Float, Int) -> Unit,
): Modifier = this.then(
    Modifier.pointerInput(snapshot.displayId, snapshot.userControlling, isPaused) {
        val touchSlopPx = viewConfiguration.touchSlop
        val longPressTimeoutMs = viewConfiguration.longPressTimeoutMillis
        awaitEachGesture {
            val down = awaitFirstDown(requireUnconsumed = false)
            down.consume()
            val startPos = down.position
            val downAt = SystemClock.uptimeMillis()
            var lastPos = startPos
            var dragged = false

            do {
                val event = awaitPointerEvent()
                val change = event.changes.firstOrNull { it.id == down.id } ?: event.changes.firstOrNull()
                if (change != null) {
                    lastPos = change.position
                    if (hypot(lastPos.x - startPos.x, lastPos.y - startPos.y) > touchSlopPx) {
                        dragged = true
                    }
                    change.consume()
                }
            } while (event.changes.any { it.pressed })

            val w = size.width.toFloat().coerceAtLeast(1f)
            val h = size.height.toFloat().coerceAtLeast(1f)
            if (!snapshot.userControlling && !isPaused) {
                onTakeOver()
            }
            val elapsed = (SystemClock.uptimeMillis() - downAt).toInt()
            if (dragged) {
                onSwipeCanvas(
                    (startPos.x / w).coerceIn(0f, 1f),
                    (startPos.y / h).coerceIn(0f, 1f),
                    (lastPos.x / w).coerceIn(0f, 1f),
                    (lastPos.y / h).coerceIn(0f, 1f),
                    elapsed.coerceIn(180, 900),
                )
            } else {
                onTapCanvas(
                    (lastPos.x / w).coerceIn(0f, 1f),
                    (lastPos.y / h).coerceIn(0f, 1f),
                    elapsed >= longPressTimeoutMs,
                )
            }
        }
    },
)

@Composable
private fun WindowIconButton(
    icon: androidx.compose.ui.graphics.vector.ImageVector,
    label: String,
    tint: Color,
    onClick: () -> Unit,
) {
    Box(
        modifier = Modifier
            .size(30.dp)
            .clip(CircleShape)
            .clickable(
                interactionSource = remember { MutableInteractionSource() },
                indication = null,
                onClick = onClick,
            ),
        contentAlignment = Alignment.Center,
    ) {
        Icon(
            imageVector = icon,
            contentDescription = label,
            modifier = Modifier.size(15.dp),
            tint = tint,
        )
    }
}

@Composable
private fun WindowTextPill(
    label: String,
    highlighted: Boolean,
    accent: Color,
    onClick: () -> Unit,
) {
    val shape = RoundedCornerShape(13.5.dp)
    val bg = if (highlighted) {
        accent.copy(alpha = 0.16f)
    } else {
        MiuixTheme.colorScheme.onSurface.copy(alpha = 0.06f)
    }
    val borderColor = if (highlighted) {
        accent.copy(alpha = 0.30f)
    } else {
        MiuixTheme.colorScheme.onSurface.copy(alpha = 0.10f)
    }
    val textColor = if (highlighted) accent else MiuixTheme.colorScheme.onSurface
    Box(
        modifier = Modifier
            .height(24.dp)
            .clip(shape)
            .background(bg)
            .border(0.6.dp, borderColor, shape)
            .clickable(
                interactionSource = remember { MutableInteractionSource() },
                indication = null,
                onClick = onClick,
            )
            .padding(horizontal = 10.dp),
        contentAlignment = Alignment.Center,
    ) {
        Text(
            text = label,
            color = textColor,
            fontSize = 11.sp,
            fontWeight = FontWeight.Medium,
            maxLines = 1,
        )
    }
}

/** 画布内触控光效：点击水波纹，滑动流光尾迹。 */
@Composable
private fun WindowTouchEffectOverlay(
    effect: VirtualTouchEffect?,
    accent: Color,
) {
    if (effect == null) return
    val progress = remember(effect.sequence) { androidx.compose.animation.core.Animatable(0f) }
    androidx.compose.runtime.LaunchedEffect(effect.sequence) {
        val duration = when (effect) {
            is VirtualTouchEffect.Tap -> if (effect.longPress) 540 else 380
            is VirtualTouchEffect.Swipe -> effect.durationMs.coerceIn(240, 900)
        }
        progress.snapTo(0f)
        progress.animateTo(
            targetValue = 1f,
            animationSpec = tween(
                durationMillis = duration,
                easing = if (effect is VirtualTouchEffect.Tap) {
                    CubicBezierEasing(0.4f, 0f, 0.2f, 1f)
                } else {
                    androidx.compose.animation.core.LinearEasing
                },
            ),
        )
    }

    val p = progress.value
    if (p >= 0.99f) return

    Canvas(modifier = Modifier.fillMaxSize()) {
        when (effect) {
            is VirtualTouchEffect.Tap -> {
                val center = Offset(effect.normalizedX * size.width, effect.normalizedY * size.height)
                val maxRadius = (if (effect.longPress) 20.dp else 15.dp).toPx()
                val minRadius = 3.5.dp.toPx()
                val radius = minRadius + (maxRadius - minRadius) * p
                val fade = (1f - p).coerceIn(0f, 1f)
                drawCircle(accent.copy(alpha = 0.18f * fade), radius, center)
                drawCircle(
                    accent.copy(alpha = 0.88f * fade),
                    radius,
                    center,
                    style = Stroke(1.6.dp.toPx(), cap = StrokeCap.Round),
                )
            }

            is VirtualTouchEffect.Swipe -> {
                val start = Offset(effect.startX * size.width, effect.startY * size.height)
                val end = Offset(effect.endX * size.width, effect.endY * size.height)
                val fade = (1f - p).coerceIn(0f, 1f)
                val tail = 0.35f
                val from = Offset(
                    start.x + (end.x - start.x) * (p * (1f - tail)).coerceIn(0f, 1f),
                    start.y + (end.y - start.y) * (p * (1f - tail)).coerceIn(0f, 1f),
                )
                val to = Offset(
                    start.x + (end.x - start.x) * p.coerceIn(0f, 1f),
                    start.y + (end.y - start.y) * p.coerceIn(0f, 1f),
                )
                drawLine(
                    color = accent.copy(alpha = 0.75f * fade),
                    start = from,
                    end = to,
                    strokeWidth = 3.dp.toPx(),
                    cap = StrokeCap.Round,
                )
            }
        }
    }
}

private val WindowFrameCorner = 26.dp
private val WindowCanvasCorner = 18.dp
private val CanvasInset = 6.dp