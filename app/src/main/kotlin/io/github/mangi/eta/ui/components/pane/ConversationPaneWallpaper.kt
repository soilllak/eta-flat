package io.github.mangi.eta.ui.components.pane

import androidx.compose.foundation.Image
import androidx.compose.foundation.background
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.runtime.Composable
import androidx.compose.runtime.compositionLocalOf
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.graphicsLayer
import androidx.compose.ui.layout.ContentScale
import androidx.compose.ui.res.painterResource
import io.github.mangi.eta.R

/** 侧栏展开进度：0 关闭，1 完全展开。供聊天页在侧栏打开时切换到壁纸背景。 */
val LocalConversationPaneRevealProgress = compositionLocalOf { 0f }

/** 侧栏展开时聊天页使用的默认壁纸层，随展开进度淡入。 */
@Composable
internal fun ConversationPaneWallpaperLayer(
    progress: Float,
    modifier: Modifier = Modifier,
) {
    val alpha = progress.coerceIn(0f, 1f)
    if (alpha <= 0.001f) return
    Box(
        modifier = modifier
            .fillMaxSize()
            .graphicsLayer { this.alpha = alpha },
    ) {
        Image(
            painter = painterResource(R.drawable.sidebar_chat_wallpaper),
            contentDescription = null,
            contentScale = ContentScale.Crop,
            modifier = Modifier.fillMaxSize(),
        )
        Box(
            modifier = Modifier
                .fillMaxSize()
                .background(Color.Black.copy(alpha = 0.22f)),
        )
    }
}
