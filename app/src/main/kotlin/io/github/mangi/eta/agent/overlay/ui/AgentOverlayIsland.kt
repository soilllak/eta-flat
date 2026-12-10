package io.github.mangi.eta.agent.overlay.ui

import androidx.compose.animation.AnimatedVisibility
import androidx.compose.animation.animateColorAsState
import androidx.compose.animation.core.CubicBezierEasing
import androidx.compose.animation.core.FastOutLinearInEasing
import androidx.compose.animation.core.FastOutSlowInEasing
import androidx.compose.animation.core.LinearEasing
import androidx.compose.animation.core.RepeatMode
import androidx.compose.animation.core.animateDpAsState
import androidx.compose.animation.core.animateFloat
import androidx.compose.animation.core.animateFloatAsState
import androidx.compose.animation.core.infiniteRepeatable
import androidx.compose.animation.core.rememberInfiniteTransition
import androidx.compose.animation.core.tween
import androidx.compose.animation.fadeIn
import androidx.compose.animation.fadeOut
import androidx.compose.animation.slideInVertically
import androidx.compose.animation.slideOutVertically
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.clickable
import androidx.compose.foundation.interaction.MutableInteractionSource
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxHeight
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.rounded.Pause
import androidx.compose.material.icons.rounded.PlayArrow
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.draw.drawBehind
import androidx.compose.ui.draw.shadow
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.StrokeCap
import androidx.compose.ui.graphics.TransformOrigin
import androidx.compose.ui.graphics.drawscope.Stroke
import androidx.compose.ui.graphics.graphicsLayer
import androidx.compose.ui.graphics.vector.ImageVector
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.semantics.Role
import androidx.compose.ui.semantics.contentDescription
import androidx.compose.ui.semantics.semantics
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import io.github.mangi.eta.R
import io.github.mangi.eta.agent.overlay.AgentOverlayPhase
import io.github.mangi.eta.agent.overlay.AgentOverlayState
import io.github.mangi.eta.agent.overlay.localizedText
import io.github.mangi.eta.agent.virtualdisplay.VirtualDisplaySnapshot
import top.yukonga.miuix.kmp.basic.Icon
import top.yukonga.miuix.kmp.basic.Text

/**
 * HyperOS 4 灵动岛式超级岛。
 *
 * 取代原顶部状态胶囊悬浮窗：
 * - 收起态：贴在状态栏下方居中的近黑玻璃药丸，左侧阶段指示点 + 单行状态文字；
 *   后台虚拟屏运行时右侧点一颗强调色小圆点，提示有可查看的画布。
 * - 展开态：药丸向两侧拉开，显示阶段 + 思考尾句 + 「暂停/继续」与「查看」两枚操作按钮。
 *
 * 与胶囊的关键差异：岛不再内嵌虚拟屏画廊视窗 —— 画布改由独立的悬浮小窗呈现，
 * 点「查看」即可弹出/收起那个小窗，岛本身只承担状态与两个核心动作。
 */
@Composable
internal fun AgentOverlayIsland(
    state: AgentOverlayState,
    expanded: Boolean,
    yielded: Boolean,
    virtualDisplay: VirtualDisplaySnapshot = VirtualDisplaySnapshot.Inactive,
    onToggleExpanded: () -> Unit = {},
    onCollapsedSettled: () -> Unit = {},
    onPause: () -> Unit = {},
    onResume: () -> Unit = {},
    onViewVirtualDisplay: () -> Unit = {},
) {
    var visible by remember { mutableStateOf(false) }
    LaunchedEffect(Unit) { visible = true }

    // 为 Agent 注入手势让路：平滑减速淡出，不用弹簧回弹。
    val clearance by animateFloatAsState(
        targetValue = if (yielded) 1f else 0f,
        animationSpec = if (yielded) {
            tween(durationMillis = 180, easing = FastOutLinearInEasing)
        } else {
            tween(durationMillis = 240, easing = IslandEase)
        },
        label = "island_clearance",
    )
    val accent by animateColorAsState(overlayPhaseAccent(state.phase), tween(240), label = "island_accent")
    val statusText = state.status.localizedText()
    val expandDescription = stringResource(R.string.overlay_capsule_toggle, statusText)

    // 展开进度只驱动内容层透明度与微位移，不参与测量；宽度/圆角由 dp 动画驱动绘制。
    val expansion by animateFloatAsState(
        targetValue = if (expanded) 1f else 0f,
        animationSpec = tween(durationMillis = 260, easing = IslandEase),
        label = "island_expansion",
        finishedListener = { value -> if (value == 0f) onCollapsedSettled() },
    )
    val contentWidth by animateDpAsState(
        targetValue = if (expanded) IslandExpandedWidth else IslandCollapsedWidth,
        animationSpec = tween(durationMillis = 300, easing = IslandEase),
        label = "island_width",
    )
    val corner by animateDpAsState(
        targetValue = if (expanded) IslandExpandedCorner else IslandCollapsedCorner,
        animationSpec = tween(durationMillis = 300, easing = IslandEase),
        label = "island_corner",
    )

    AnimatedVisibility(
        visible = visible && !virtualDisplay.materializingToMain,
        enter = slideInVertically(tween(durationMillis = 260, easing = IslandEase)) { -it } +
            fadeIn(tween(180)),
        exit = slideOutVertically(tween(durationMillis = 200, easing = FastOutSlowInEasing)) { -it } +
            fadeOut(tween(140)),
    ) {
        Box(modifier = Modifier.fillMaxSize(), contentAlignment = Alignment.TopCenter) {
            val shape = RoundedCornerShape(corner)
            Column(
                modifier = Modifier
                    .padding(horizontal = 12.dp, vertical = 4.dp)
                    .width(contentWidth)
                    .fillMaxHeight()
                    .graphicsLayer {
                        val shrink = 1f - 0.06f * clearance
                        scaleX = shrink
                        scaleY = shrink
                        translationY = -10.dp.toPx() * clearance
                        alpha = 1f - clearance
                        transformOrigin = TransformOrigin(0.5f, 0f)
                    }
                    .shadow(
                        elevation = if (expanded) 12.dp else 7.dp,
                        shape = shape,
                        ambientColor = Color.Black,
                        spotColor = Color.Black,
                    )
                    .clip(shape)
                    .background(IslandFill, shape)
                    .border(IslandBorderWidth, IslandBorder, shape)
                    .clickable(
                        interactionSource = remember { MutableInteractionSource() },
                        indication = null,
                        onClick = onToggleExpanded,
                    )
                    .semantics { contentDescription = expandDescription },
                horizontalAlignment = Alignment.CenterHorizontally,
                verticalArrangement = Arrangement.Center,
            ) {
                if (!expanded) {
                    CollapsedIslandRow(
                        phase = state.phase,
                        statusText = statusText,
                        accent = accent,
                        virtualDisplayActive = virtualDisplay.active,
                    )
                } else {
                    ExpandedIslandContent(
                        state = state,
                        statusText = statusText,
                        accent = accent,
                        expansion = expansion,
                        onPause = onPause,
                        onResume = onResume,
                        onViewVirtualDisplay = onViewVirtualDisplay,
                    )
                }
            }
        }
    }
}

/** 收起态：阶段点 + 单行状态；后台画布存在时右侧点亮一颗小圆点。 */
@Composable
private fun CollapsedIslandRow(
    phase: AgentOverlayPhase,
    statusText: String,
    accent: Color,
    virtualDisplayActive: Boolean,
) {
    Row(
        modifier = Modifier
            .fillMaxSize()
            .padding(horizontal = 14.dp),
        verticalAlignment = Alignment.CenterVertically,
    ) {
        IslandPhaseDot(phase = phase, accent = accent)
        Spacer(Modifier.width(8.dp))
        Text(
            text = statusText,
            color = IslandTextPrimary,
            fontSize = 12.5.sp,
            fontWeight = FontWeight.Medium,
            maxLines = 1,
            overflow = TextOverflow.Ellipsis,
            modifier = Modifier.weight(1f),
        )
        if (virtualDisplayActive) {
            Spacer(Modifier.width(6.dp))
            Box(
                modifier = Modifier
                    .size(6.dp)
                    .clip(CircleShape)
                    .background(accent),
            )
        }
    }
}

/** 展开态：左状态摘要，右两枚操作按钮（暂停/继续 + 查看）。 */
@Composable
private fun ExpandedIslandContent(
    state: AgentOverlayState,
    statusText: String,
    accent: Color,
    expansion: Float,
    onPause: () -> Unit,
    onResume: () -> Unit,
    onViewVirtualDisplay: () -> Unit,
) {
    Column(
        modifier = Modifier
            .fillMaxSize()
            .padding(horizontal = 18.dp, vertical = 12.dp)
            .graphicsLayer { translationY = (1f - expansion) * -4.dp.toPx() },
        verticalArrangement = Arrangement.Center,
    ) {
        Row(verticalAlignment = Alignment.CenterVertically) {
            IslandPhaseDot(phase = state.phase, accent = accent)
            Spacer(Modifier.width(9.dp))
            Column(modifier = Modifier.weight(1f)) {
                Text(
                    text = statusText,
                    color = IslandTextPrimary,
                    fontSize = 13.5.sp,
                    fontWeight = FontWeight.SemiBold,
                    maxLines = 1,
                    overflow = TextOverflow.Ellipsis,
                )
                val thought = state.thought.takeIf { state.phase == AgentOverlayPhase.RUNNING }.orEmpty()
                if (thought.isNotBlank()) {
                    Text(
                        text = thought,
                        color = IslandTextSecondary,
                        fontSize = 11.sp,
                        lineHeight = 14.sp,
                        maxLines = 1,
                        overflow = TextOverflow.StartEllipsis,
                    )
                }
            }
        }
        Spacer(Modifier.height(12.dp))
        Row(
            modifier = Modifier.fillMaxWidth(),
            horizontalArrangement = Arrangement.spacedBy(10.dp, Alignment.CenterHorizontally),
            verticalAlignment = Alignment.CenterVertically,
        ) {
            when (state.phase) {
                AgentOverlayPhase.RUNNING -> IslandActionButton(
                    label = stringResource(R.string.overlay_pause),
                    icon = Icons.Rounded.Pause,
                    tint = IslandTextPrimary,
                    onClick = onPause,
                )

                AgentOverlayPhase.PAUSED -> IslandActionButton(
                    label = stringResource(R.string.overlay_resume),
                    icon = Icons.Rounded.PlayArrow,
                    tint = accent,
                    highlighted = true,
                    accent = accent,
                    onClick = onResume,
                )

                else -> Unit
            }
            IslandActionButton(
                label = stringResource(R.string.overlay_island_view),
                icon = null,
                tint = IslandTextPrimary,
                onClick = onViewVirtualDisplay,
            )
        }
    }
}

/** 单枚操作按钮：白玻璃药丸，高亮时叠加强调色。 */
@Composable
private fun IslandActionButton(
    label: String,
    icon: ImageVector?,
    tint: Color,
    highlighted: Boolean = false,
    accent: Color = Color.White,
    onClick: () -> Unit,
) {
    val shape = RoundedCornerShape(16.dp)
    val fill = if (highlighted) accent.copy(alpha = 0.18f) else IslandControlFill
    val borderColor = if (highlighted) accent.copy(alpha = 0.30f) else IslandControlBorder
    Row(
        modifier = Modifier
            .height(32.dp)
            .clip(shape)
            .background(fill)
            .border(0.6.dp, borderColor, shape)
            .clickable(role = Role.Button, onClick = onClick)
            .padding(horizontal = 14.dp),
        verticalAlignment = Alignment.CenterVertically,
    ) {
        if (icon != null) {
            Icon(
                imageVector = icon,
                contentDescription = null,
                modifier = Modifier.size(15.dp),
                tint = tint,
            )
            Spacer(Modifier.width(6.dp))
        }
        Text(
            text = label,
            color = tint,
            fontSize = 12.5.sp,
            fontWeight = FontWeight.Medium,
            maxLines = 1,
        )
    }
}

/** 阶段指示点：运行中为旋转流光弧，暂停为静止描边环，结束为实心点。 */
@Composable
private fun IslandPhaseDot(phase: AgentOverlayPhase, accent: Color) {
    val size = 11.dp
    if (phase != AgentOverlayPhase.RUNNING) {
        Box(
            modifier = Modifier
                .size(size)
                .drawBehind {
                    val radius = this.size.minDimension / 2f
                    if (phase == AgentOverlayPhase.PAUSED) {
                        drawCircle(accent, radius * 0.78f, style = Stroke(radius * 0.32f))
                    } else {
                        drawCircle(accent, radius * 0.62f)
                    }
                },
        )
        return
    }
    val transition = rememberInfiniteTransition(label = "island_dot")
    val rotation by transition.animateFloat(
        initialValue = 0f,
        targetValue = 360f,
        animationSpec = infiniteRepeatable(tween(1100, easing = LinearEasing)),
        label = "island_dot_rotation",
    )
    val breathe by transition.animateFloat(
        initialValue = 0.55f,
        targetValue = 1f,
        animationSpec = infiniteRepeatable(tween(900), RepeatMode.Reverse),
        label = "island_dot_breathe",
    )
    Box(
        modifier = Modifier
            .size(size)
            .graphicsLayer { rotationZ = rotation }
            .drawBehind {
                val radius = this.size.minDimension / 2f
                val center = Offset(radius, radius)
                drawCircle(accent.copy(alpha = 0.18f), radius)
                drawArc(
                    brush = Brush.sweepGradient(listOf(Color.Transparent, accent), center),
                    startAngle = 0f,
                    sweepAngle = 300f,
                    useCenter = false,
                    style = Stroke(radius * 0.34f, cap = StrokeCap.Round),
                )
                drawCircle(accent.copy(alpha = breathe), radius * 0.28f, center)
            },
    )
}

// ── 超级岛尺寸与配色（近黑玻璃，贴近 HyperOS 4 灵动岛视觉） ─────────────────

/** 收起态内容宽度；宿主窗口宽度 = 该值 + 左右各 12.dp 内边距。 */
private val IslandCollapsedWidth = 132.dp

/** 展开态内容宽度；宿主窗口宽度 = 该值 + 左右各 12.dp 内边距。 */
private val IslandExpandedWidth = 320.dp

private val IslandCollapsedCorner = 19.dp
private val IslandExpandedCorner = 26.dp

private val IslandFill = Color(0xF00A0A0C)
private val IslandBorderWidth = 0.75.dp
private val IslandBorder = Brush.verticalGradient(
    listOf(Color.White.copy(alpha = 0.16f), Color.White.copy(alpha = 0.05f)),
)
private val IslandControlFill = Color.White.copy(alpha = 0.13f)
private val IslandControlBorder = Color.White.copy(alpha = 0.16f)
private val IslandTextPrimary = Color.White
private val IslandTextSecondary = Color.White.copy(alpha = 0.55f)

private val IslandEase = CubicBezierEasing(0.2f, 0f, 0f, 1f)