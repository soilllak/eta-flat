package io.github.mangi.eta.ui.components

import androidx.compose.foundation.background
import androidx.compose.foundation.layout.Box
import androidx.compose.runtime.Composable
import androidx.compose.runtime.remember
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.drawWithContent
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.graphicsLayer
import androidx.compose.ui.graphics.RectangleShape
import androidx.compose.ui.unit.dp
import io.github.mangi.eta.ui.app.LocalAppearanceSettings
import io.github.mangi.eta.ui.layout.TopBarBackdropLayout
import top.yukonga.miuix.kmp.blur.Backdrop
import top.yukonga.miuix.kmp.blur.BlendColorEntry
import top.yukonga.miuix.kmp.blur.BlurDefaults
import top.yukonga.miuix.kmp.blur.ProgressiveBlur
import top.yukonga.miuix.kmp.blur.progressiveTextureBlur
import top.yukonga.miuix.kmp.glass.GlassTopAppBarDefaults
import top.yukonga.miuix.kmp.material.isRuntimeShaderSupported

@Composable
internal fun progressiveTopBarBackdrop(backdrop: Backdrop?): Backdrop? =
    backdrop.takeIf { LocalAppearanceSettings.current.progressiveBlurEnabled && isRuntimeShaderSupported() }

@Composable
internal fun TopBarBackdrop(
    progressiveBackdrop: Backdrop?,
    backgroundColor: Color,
    fallbackBrush: Brush,
    modifier: Modifier = Modifier,
    captureModifier: Modifier = Modifier,
    scrimAlphaScale: Float = 1f,
    backdropAlpha: (() -> Float)? = null,
    content: @Composable () -> Unit,
) {
    val alphaModifier = if (backdropAlpha != null) {
        Modifier.graphicsLayer { alpha = backdropAlpha().coerceIn(0f, 1f) }
    } else {
        Modifier
    }
    val background = if (progressiveBackdrop != null) {
        val scale = scrimAlphaScale.coerceIn(0f, 1f)
        val tint = remember(backgroundColor, scale) {
            listOf(BlendColorEntry(backgroundColor.copy(alpha = 0.2f * scale)))
        }
        val scrimBrush = remember(backgroundColor, scale) {
            Brush.verticalGradient(
                0f to backgroundColor.copy(alpha = 0.50f * scale),
                0.25f to backgroundColor.copy(alpha = 0.44f * scale),
                0.5f to backgroundColor.copy(alpha = 0.32f * scale),
                0.75f to backgroundColor.copy(alpha = 0.16f * scale),
                0.9f to backgroundColor.copy(alpha = 0.05f * scale),
                1f to Color.Transparent,
            )
        }
        captureModifier
            .then(alphaModifier)
            .progressiveTextureBlur(
                backdrop = progressiveBackdrop,
                shape = RectangleShape,
                gradient = ProgressiveBlur.Top.copy(curve = 0.25f),
                blurRadius = GlassTopAppBarDefaults.ProgressiveBlurRadius.value,
                colors = BlurDefaults.blurColors(blendColors = tint),
            )
            .drawWithContent {
                drawContent()
                drawRect(brush = scrimBrush)
            }
    } else {
        alphaModifier.background(fallbackBrush)
    }
    TopBarBackdropLayout(
        modifier = modifier,
        backgroundHeight = { height ->
            if (progressiveBackdrop != null) height + 20.dp.roundToPx()
            else height + GlassTopAppBarDefaults.BandOverhang.roundToPx()
        },
        backgroundModifier = background,
        content = content,
    )
}

/**
 * 底部工具条的统一玻璃背景。
 *
 * 上游把顶栏与底栏的背板拆成两个入口；本分支原先只有顶栏，这里补一个轻量版本，
 * 复用同一套渐变与可选的整体透明度，保证多选态切换时底栏能跟着顶栏一起淡出。
 */
@Composable
internal fun BottomBarBackdrop(
    progressiveBackdrop: Backdrop?,
    backgroundColor: Color,
    fallbackBrush: Brush,
    modifier: Modifier = Modifier,
    captureModifier: Modifier = Modifier,
    backdropAlpha: (() -> Float)? = null,
    content: @Composable () -> Unit,
) {
    val alphaModifier = if (backdropAlpha != null) {
        Modifier.graphicsLayer { alpha = backdropAlpha().coerceIn(0f, 1f) }
    } else {
        Modifier
    }
    Box(
        modifier = modifier
            .then(captureModifier),
    ) {
        Box(
            modifier = Modifier
                .matchParentSize()
                .then(alphaModifier)
                .background(fallbackBrush),
        )
        content()
    }
}
