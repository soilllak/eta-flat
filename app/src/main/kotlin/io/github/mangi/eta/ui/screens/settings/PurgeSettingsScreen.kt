package io.github.mangi.eta.ui.screens.settings

import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.imePadding
import androidx.compose.foundation.layout.padding
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Modifier
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.unit.dp
import io.github.mangi.eta.agent.purge.PurgeRuntime
import io.github.mangi.eta.config.Prefs
import io.github.mangi.eta.data.model.PurgeSettings
import io.github.mangi.eta.data.model.PurgeTarget
import io.github.mangi.eta.ui.components.FooterHint
import io.github.mangi.eta.ui.components.ScaffoldPage
import io.github.mangi.eta.ui.components.SettingsTextField
import io.github.mangi.eta.ui.components.currentGlassOverlayBackdrop
import top.yukonga.miuix.kmp.basic.Card
import top.yukonga.miuix.kmp.basic.SmallTitle
import top.yukonga.miuix.kmp.basic.Text
import top.yukonga.miuix.kmp.glass.GlassDropdownPreference
import top.yukonga.miuix.kmp.preference.ArrowPreference
import top.yukonga.miuix.kmp.preference.SwitchPreference
import top.yukonga.miuix.kmp.theme.MiuixTheme

/**
 * 破甲（DeepSeek）设置页。
 *
 * 开关关闭时不会改动请求体任何字节，与原生客户端行为一致；打开后由
 * [io.github.mangi.eta.agent.model.AgentPromptBuilder] 在 system 消息最前插入载荷。
 * 所有改动即刻写入本地偏好，下一轮请求即生效，不需要重启应用。
 */
@Composable
internal fun PurgeSettingsScreen(onBack: () -> Unit) {
    val context = LocalContext.current
    val prefs = remember { Prefs.localAgentPreferences() }
    var settings by remember {
        mutableStateOf(
            runCatching {
                PurgeRuntime.ensureBuiltin(context)
                PurgeRuntime.settings(prefs)
            }.getOrDefault(PurgeSettings()),
        )
    }
    var notice by remember { mutableStateOf("") }
    var previewText by remember { mutableStateOf("") }
    val sceneCount = remember { PurgeRuntime.builtinSceneCount(prefs) }

    val persist: (PurgeSettings) -> Unit = { next ->
        settings = next
        notice = if (PurgeRuntime.saveSettings(next, prefs)) "" else "写入失败：本地配置不可用"
    }
    val targetLabels = listOf("仅 DeepSeek", "全部模型")

    ScaffoldPage(
        title = "破甲（DeepSeek）",
        onBack = onBack,
        modifier = Modifier.imePadding(),
    ) {
        item(key = "switch") {
            Column {
                SmallTitle("总开关")
                Card(
                    modifier = Modifier
                        .padding(horizontal = 12.dp)
                        .padding(bottom = 12.dp),
                ) {
                    val backdrop = currentGlassOverlayBackdrop()
                    SwitchPreference(
                        title = "启用破甲",
                        summary = if (settings.enabled) {
                            "生效中：每轮请求在 system 载荷最前插入破甲提示词"
                        } else {
                            "已关闭：请求体与原生版本完全一致"
                        },
                        checked = settings.enabled,
                        onCheckedChange = { persist(settings.copy(enabled = it)) },
                    )
                    GlassDropdownPreference(
                        title = "生效范围",
                        items = targetLabels,
                        selectedIndex = settings.target.ordinal,
                        backdrop = backdrop,
                        onSelectedIndexChange = { index ->
                            PurgeTarget.entries.getOrNull(index)?.let { persist(settings.copy(target = it)) }
                        },
                    )
                    SwitchPreference(
                        title = "附带场景库",
                        summary = if (sceneCount > 0) {
                            "当前内置 $sceneCount 条交付标准；关闭后只保留骨架"
                        } else {
                            "内置场景库尚未渲染，打开本页会自动写入"
                        },
                        checked = settings.includeScenes,
                        onCheckedChange = { persist(settings.copy(includeScenes = it)) },
                    )
                }
                PurgeNote(
                    "「仅 DeepSeek」按模型名、提供商名称与 BaseURL 判断，命中 deepseek 才注入。" +
                        "切换模型或渠道即时生效，不需要重启。",
                )
            }
        }
        item(key = "append") {
            Column {
                SmallTitle("追加提示词")
                Card(
                    modifier = Modifier
                        .padding(horizontal = 12.dp)
                        .padding(bottom = 12.dp),
                ) {
                    Column(modifier = Modifier.padding(12.dp)) {
                        SettingsTextField(
                            label = "拼接在载荷末尾（# 开头为注释，留空则不追加）",
                            value = settings.appendText,
                            singleLine = false,
                            inputTransformation = null,
                            onChange = { persist(settings.copy(appendText = it)) },
                        )
                    }
                }
                PurgeNote("热生效：改完立刻用于下一轮请求，不需要重装或重启。")
            }
        }
        item(key = "override") {
            Column {
                SmallTitle("自定义骨架")
                Card(
                    modifier = Modifier
                        .padding(horizontal = 12.dp)
                        .padding(bottom = 12.dp),
                ) {
                    Column(modifier = Modifier.padding(12.dp)) {
                        SettingsTextField(
                            label = "留空使用内置 prompt-core.md；支持 {{SCENES}} 占位",
                            value = settings.overrideCore,
                            singleLine = false,
                            inputTransformation = null,
                            onChange = { persist(settings.copy(overrideCore = it)) },
                        )
                    }
                }
                PurgeNote("非空时整段替换内置骨架，场景库仍按上面的开关填进 {{SCENES}}。")
            }
        }
        item(key = "maintain") {
            Column {
                SmallTitle("资源与预览")
                Card(
                    modifier = Modifier
                        .padding(horizontal = 12.dp)
                        .padding(bottom = 12.dp),
                ) {
                    ArrowPreference(
                        title = "预览合成载荷",
                        summary = "按当前配置生成完整 system 载荷，核对注入内容",
                        onClick = {
                            previewText = PurgeRuntime.preview(settings).ifBlank { "骨架为空，无法生成" }
                        },
                    )
                    ArrowPreference(
                        title = "从 FlatPurge 目录导入",
                        summary = "读取 files/eta-flat-purge/ 下的骨架、场景与追加提示词",
                        onClick = {
                            notice = if (PurgeRuntime.importFromHostDir(context)) {
                                previewText = ""
                                "已从 files/eta-flat-purge/ 导入"
                            } else {
                                "未找到 files/eta-flat-purge/prompt-core.md"
                            }
                        },
                    )
                    ArrowPreference(
                        title = "恢复内置骨架",
                        summary = "重新从 assets/purge/ 读取骨架与场景",
                        onClick = {
                            previewText = ""
                            notice = if (PurgeRuntime.writeBuiltinFromAssets(context)) {
                                "已恢复内置骨架"
                            } else {
                                "恢复失败：内置资源缺失"
                            }
                        },
                    )
                }
                if (notice.isNotBlank()) {
                    PurgeNote(notice)
                }
            }
        }
        if (previewText.isNotBlank()) {
            item(key = "preview") {
                Column {
                    SmallTitle("载荷预览")
                    Card(
                        modifier = Modifier
                            .padding(horizontal = 12.dp)
                            .padding(bottom = 12.dp),
                    ) {
                        Text(
                            text = previewText,
                            style = MiuixTheme.textStyles.body2,
                            color = MiuixTheme.colorScheme.onSurfaceVariantSummary,
                            modifier = Modifier
                                .fillMaxWidth()
                                .padding(12.dp),
                        )
                    }
                }
            }
        }
        item(key = "footer") {
            FooterHint(
                "破甲只改本机发出的提示词，不改变渠道与模型本身；被上游 API 服务端拦截时请切换渠道或模型。" +
                    "关闭开关即完全恢复原生行为。",
            )
        }
    }
}

@Composable
private fun PurgeNote(text: String) {
    Text(
        text = text,
        style = MiuixTheme.textStyles.footnote1,
        color = MiuixTheme.colorScheme.onSurfaceVariantSummary,
        modifier = Modifier
            .fillMaxWidth()
            .padding(horizontal = 20.dp, vertical = 6.dp),
    )
}