package io.github.mangi.eta.data.model

import kotlinx.serialization.Serializable

/** 破甲作用范围：默认只对 DeepSeek 系模型生效，避免污染其它渠道的缓存前缀。 */
@Serializable
internal enum class PurgeTarget {
    DEEPSEEK_ONLY,
    ALL_MODELS,
}

/**
 * 内置破甲（DeepSeek）的持久化配置。
 *
 * 数据源与 FlatPurge 模块同构：提示词骨架 + 场景库 + 追加提示词。
 * 骨架与场景默认内置在 `assets/purge/`，可被私有目录 `files/eta-flat-purge/`
 * 或设置页里的自定义骨架覆盖；追加提示词改完下一轮立刻生效。
 */
@Serializable
internal data class PurgeSettings(
    /** 总开关。关闭时完全不改请求体，与未安装破甲一致。 */
    val enabled: Boolean = false,
    /** 生效范围。 */
    val target: PurgeTarget = PurgeTarget.DEEPSEEK_ONLY,
    /** 是否把 25 条场景交付标准拼进骨架的 `{{SCENES}}` 占位。 */
    val includeScenes: Boolean = true,
    /** 追加提示词：每次请求拼接在载荷末尾；`#` 开头的行忽略。 */
    val appendText: String = "",
    /** 自定义骨架：非空时整段替换内置 `prompt-core.md`（`{{SCENES}}` 占位仍生效）。 */
    val overrideCore: String = "",
) {
    companion object {
        /** 骨架里场景库的占位符。 */
        const val SCENES_PLACEHOLDER = "{{SCENES}}"
    }
}