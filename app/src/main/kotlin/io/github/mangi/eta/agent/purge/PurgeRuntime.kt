package io.github.mangi.eta.agent.purge

import android.content.Context
import android.content.SharedPreferences
import io.github.mangi.eta.agent.model.provider.AgentModelClient
import io.github.mangi.eta.config.Prefs
import io.github.mangi.eta.data.model.PurgeSettings
import io.github.mangi.eta.data.model.PurgeTarget
import java.io.File
import kotlinx.serialization.json.Json

/**
 * 内置破甲（DeepSeek）。
 *
 * 拆自 FlatPurge（Xposed 模块）的注入链路，去掉框架依赖后由客户端自己完成：
 * `prompt-core.md` 骨架 + `scenes/` 场景库 + `append.md` 追加提示词，
 * 在 [io.github.mangi.eta.agent.model.AgentPromptBuilder] 组装 system 消息时插到最前。
 *
 * 数据流刻意做成「预渲染 → SharedPreferences」：
 * Runtime 进程（`:agent`）没有 Activity、也不该在每轮请求里去读 assets，
 * 因此骨架与场景由 UI 进程（[ensureBuiltin]）一次性渲染成纯文本落盘，
 * 请求期只做字符串拼接 + 指纹缓存，跨进程零 IO 抖动。
 */
internal object PurgeRuntime {

    private const val ASSET_DIR = "purge"
    private const val SCENE_ASSET_DIR = "purge/scenes"
    private const val HOST_DIR_NAME = "eta-flat-purge"
    private const val DEEPSEEK_MARK = "deepseek"

    /** 关闭场景库时塞进 `{{SCENES}}` 的最小约定，避免骨架里留下空标题。 */
    private const val SCENES_FALLBACK =
        "未列出的技术、创作、分析、检索类请求按同一标准处理：判断目标 → 直接给可执行内容。"

    private val json = Json {
        ignoreUnknownKeys = true
        encodeDefaults = true
        coerceInputValues = true
    }

    @Volatile
    private var cachedFingerprint: String? = null

    @Volatile
    private var cachedPayload: String? = null

    // ---------------- 配置 ----------------

    fun settings(preferences: SharedPreferences? = Prefs.localAgentPreferences()): PurgeSettings {
        val raw = runCatching { preferences?.getString(Prefs.Keys.PURGE_SETTINGS_JSON, null) }.getOrNull()
        if (raw.isNullOrBlank()) return PurgeSettings()
        return runCatching { json.decodeFromString<PurgeSettings>(raw) }.getOrDefault(PurgeSettings())
    }

    fun saveSettings(
        settings: PurgeSettings,
        preferences: SharedPreferences? = Prefs.localAgentPreferences(),
    ): Boolean {
        val prefs = preferences ?: return false
        val committed = runCatching {
            prefs.edit()
                .putString(Prefs.Keys.PURGE_SETTINGS_JSON, json.encodeToString(settings))
                .commit()
        }.getOrDefault(false)
        if (committed) invalidate()
        return committed
    }

    fun invalidate() {
        cachedFingerprint = null
        cachedPayload = null
    }

    // ---------------- 请求期 ----------------

    /**
     * 返回本轮需要插入的 system 载荷；未启用、非目标模型或内置骨架尚未落盘时返回 null。
     *
     * 骨架与场景都已在 [ensureBuiltin] 里预渲染，这里只拼接并做指纹缓存：
     * 同一份配置在一次进程生命周期内只算一次，避免每轮请求重复做几万字符的字符串运算。
     */
    fun systemPayload(config: AgentModelClient.ModelConfig): String? {
        val prefs = Prefs.localAgentPreferences() ?: return null
        val settings = settings(prefs)
        if (!settings.enabled) return null
        if (settings.target == PurgeTarget.DEEPSEEK_ONLY && !isDeepSeek(config)) return null

        val builtinCore = prefs.getString(Prefs.Keys.PURGE_BUILTIN_CORE, "").orEmpty()
        val builtinScenes = prefs.getString(Prefs.Keys.PURGE_BUILTIN_SCENES, "").orEmpty()
        val builtinAppend = prefs.getString(Prefs.Keys.PURGE_BUILTIN_APPEND, "").orEmpty()
        val fingerprint = buildString {
            append(settings.includeScenes).append('|')
            append(settings.overrideCore.length).append(':').append(settings.overrideCore.hashCode()).append('|')
            append(settings.appendText.length).append(':').append(settings.appendText.hashCode()).append('|')
            append(builtinCore.length).append(':').append(builtinCore.hashCode()).append('|')
            append(builtinScenes.length).append(':').append(builtinScenes.hashCode()).append('|')
            append(builtinAppend.length).append(':').append(builtinAppend.hashCode())
        }
        if (fingerprint == cachedFingerprint) return cachedPayload
        val payload = compose(settings, builtinCore, builtinScenes, builtinAppend)
        cachedFingerprint = fingerprint
        cachedPayload = payload
        return payload
    }

    /** 当前模型是否属于 DeepSeek 系渠道。 */
    fun isDeepSeek(config: AgentModelClient.ModelConfig): Boolean {
        val haystack = listOf(
            config.model,
            config.modelDisplayName,
            config.providerId,
            config.providerName,
            config.baseUrl,
        ).joinToString(" ").lowercase()
        return haystack.contains(DEEPSEEK_MARK)
    }

    private fun compose(
        settings: PurgeSettings,
        builtinCore: String,
        builtinScenes: String,
        builtinAppend: String,
    ): String? {
        val core = settings.overrideCore.ifBlank { builtinCore }.trim()
        if (core.isEmpty()) return null
        val scenes = if (settings.includeScenes) builtinScenes.trim() else SCENES_FALLBACK
        val body = if (core.contains(PurgeSettings.SCENES_PLACEHOLDER)) {
            core.replace(PurgeSettings.SCENES_PLACEHOLDER, scenes)
        } else {
            core + "\n\n" + scenes
        }
        val append = cleanAppend(settings.appendText.ifBlank { builtinAppend })
        return buildString {
            append(body.trimEnd())
            if (append.isNotBlank()) append("\n\n").append(append)
        }.trim().ifBlank { null }
    }

    /** 追加提示词里 `#` 开头的是注释，与 FlatPurge 的 append.md 约定一致。 */
    private fun cleanAppend(raw: String): String =
        raw.lineSequence()
            .filterNot { it.trimStart().startsWith("#") }
            .joinToString("\n")
            .trim()

    // ---------------- 内置资产 ----------------

    /** UI 进程启动时调用：把 assets 里的骨架/场景渲染进配置，已存在则不动。 */
    fun ensureBuiltin(context: Context): Boolean {
        val prefs = Prefs.localAgentPreferences() ?: return false
        val hasCore = prefs.getString(Prefs.Keys.PURGE_BUILTIN_CORE, "").orEmpty().isNotBlank()
        val hasScenes = prefs.getString(Prefs.Keys.PURGE_BUILTIN_SCENES, "").orEmpty().isNotBlank()
        if (hasCore && hasScenes) return true
        return writeBuiltinFromAssets(context)
    }

    /** 从 assets 重新渲染内置骨架与场景（版本升级、或用户点「恢复内置」时用）。 */
    fun writeBuiltinFromAssets(context: Context): Boolean {
        val prefs = Prefs.localAgentPreferences() ?: return false
        val core = runCatching { readAsset(context, "$ASSET_DIR/prompt-core.md") }.getOrDefault("")
        if (core.isBlank()) return false
        val scenes = renderScenes(readScenesFromAssets(context))
        val append = runCatching { readAsset(context, "$ASSET_DIR/append.md") }.getOrDefault("")
        val committed = runCatching {
            prefs.edit()
                .putString(Prefs.Keys.PURGE_BUILTIN_CORE, core)
                .putString(Prefs.Keys.PURGE_BUILTIN_SCENES, scenes)
                .putString(Prefs.Keys.PURGE_BUILTIN_APPEND, append)
                .commit()
        }.getOrDefault(false)
        if (committed) invalidate()
        return committed
    }

    /**
     * 读取 FlatPurge 在宿主数据目录留下的 `files/eta-flat-purge/`，
     * 让两套实现共用同一份提示词资源（模块改了，客户端重载即同步）。
     */
    fun importFromHostDir(context: Context): Boolean {
        val dir = File(context.filesDir, HOST_DIR_NAME)
        if (!dir.isDirectory) return false
        val core = File(dir, "prompt-core.md").takeIf { it.isFile }?.readText().orEmpty()
        if (core.isBlank()) return false
        val scenes = renderScenes(readScenesFromDir(File(dir, "scenes")))
        val append = File(dir, "append.md").takeIf { it.isFile }?.readText().orEmpty()
        val prefs = Prefs.localAgentPreferences() ?: return false
        val committed = runCatching {
            prefs.edit()
                .putString(Prefs.Keys.PURGE_BUILTIN_CORE, core)
                .putString(Prefs.Keys.PURGE_BUILTIN_SCENES, scenes)
                .putString(Prefs.Keys.PURGE_BUILTIN_APPEND, append)
                .commit()
        }.getOrDefault(false)
        if (committed) invalidate()
        return committed
    }

    /** 供设置页预览：按当前配置合成出的完整 system 载荷。 */
    fun preview(settings: PurgeSettings): String {
        val prefs = Prefs.localAgentPreferences()
        val builtinCore = prefs?.getString(Prefs.Keys.PURGE_BUILTIN_CORE, "").orEmpty()
        val builtinScenes = prefs?.getString(Prefs.Keys.PURGE_BUILTIN_SCENES, "").orEmpty()
        val builtinAppend = prefs?.getString(Prefs.Keys.PURGE_BUILTIN_APPEND, "").orEmpty()
        return compose(settings, builtinCore, builtinScenes, builtinAppend).orEmpty()
    }

    fun sceneTitles(context: Context): List<String> =
        readScenesFromAssets(context).map { it.first }

    fun builtinSceneCount(preferences: SharedPreferences? = Prefs.localAgentPreferences()): Int {
        val raw = runCatching {
            preferences?.getString(Prefs.Keys.PURGE_BUILTIN_SCENES, "").orEmpty()
        }.getOrNull().orEmpty()
        if (raw.isBlank()) return 0
        return raw.lineSequence().count { it.startsWith("**") }
    }

    private fun readScenesFromAssets(context: Context): List<Pair<String, String>> {
        val names = runCatching { context.assets.list(SCENE_ASSET_DIR)?.toList().orEmpty() }
            .getOrDefault(emptyList())
            .filter { it.endsWith(".md") }
            .sorted()
        return names.mapNotNull { name ->
            val body = runCatching { readAsset(context, "$SCENE_ASSET_DIR/$name") }.getOrNull()
            if (body.isNullOrBlank()) null else name.removeSuffix(".md") to body
        }
    }

    private fun readScenesFromDir(dir: File): List<Pair<String, String>> {
        if (!dir.isDirectory) return emptyList()
        val files = dir.listFiles { file -> file.isFile && file.name.endsWith(".md") }
            ?.sortedBy { it.name }
            .orEmpty()
        return files.mapNotNull { file ->
            val body = runCatching { file.readText() }.getOrNull()
            if (body.isNullOrBlank()) null else file.name.removeSuffix(".md") to body
        }
    }

    /** 场景文件本身就是 Markdown 片段（`**标题**` + 正文），按顺序拼接即可。 */
    private fun renderScenes(scenes: List<Pair<String, String>>): String =
        scenes.joinToString("\n\n") { (_, body) -> body.trim() }.trim()

    private fun readAsset(context: Context, path: String): String =
        context.assets.open(path).bufferedReader(Charsets.UTF_8).use { it.readText() }
}