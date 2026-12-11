.class Lio/github/etaflat/purge/PlainHook$8;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "PlainHook.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/etaflat/purge/PlainHook;->hookBsm(Ljava/lang/ClassLoader;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 170
    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 4

    .line 173
    const-string v0, "inject"

    :try_start_0
    invoke-static {v0}, Lio/github/etaflat/purge/Config;->get(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 174
    :cond_0
    invoke-virtual {p1}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->getResult()Ljava/lang/Object;

    move-result-object v1

    .line 175
    instance-of v2, v1, Lorg/json/JSONArray;

    if-nez v2, :cond_1

    goto :goto_0

    .line 176
    :cond_1
    const-string v2, "before"

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lio/github/etaflat/purge/Diag;->promptSnapshot(Ljava/lang/String;Ljava/lang/String;)V

    .line 177
    invoke-static {p1}, Lio/github/etaflat/purge/Shield;->tryPrepend(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v3, "after"

    if-eqz v2, :cond_3

    .line 178
    :try_start_1
    invoke-virtual {p1}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->getResult()Ljava/lang/Object;

    move-result-object p1

    .line 179
    instance-of v0, p1, Lorg/json/JSONArray;

    if-eqz v0, :cond_2

    .line 180
    check-cast p1, Lorg/json/JSONArray;

    .line 181
    invoke-virtual {p1}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lio/github/etaflat/purge/Diag;->promptSnapshot(Ljava/lang/String;Ljava/lang/String;)V

    .line 182
    invoke-static {p1}, Lio/github/etaflat/purge/PlainHook;->access$100(Lorg/json/JSONArray;)I

    move-result v0

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result p1

    invoke-static {v0, p1}, Lio/github/etaflat/purge/Diag;->inject(II)V

    return-void

    :cond_2
    const/4 p1, 0x0

    .line 184
    invoke-static {p1, p1}, Lio/github/etaflat/purge/Diag;->inject(II)V

    return-void

    .line 188
    :cond_3
    check-cast v1, Lorg/json/JSONArray;

    .line 189
    const-string p1, "\"state\":\"legacy-fallback\""

    invoke-static {v0, p1}, Lio/github/etaflat/purge/Diag;->event(Ljava/lang/String;Ljava/lang/String;)V

    .line 190
    invoke-static {v1}, Lio/github/etaflat/purge/PlainHook;->access$200(Lorg/json/JSONArray;)V

    .line 191
    invoke-virtual {v1}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Lio/github/etaflat/purge/Diag;->promptSnapshot(Ljava/lang/String;Ljava/lang/String;)V

    .line 192
    invoke-static {v1}, Lio/github/etaflat/purge/PlainHook;->access$100(Lorg/json/JSONArray;)I

    move-result p1

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v0

    invoke-static {p1, v0}, Lio/github/etaflat/purge/Diag;->inject(II)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 194
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "[EtaFlatPurge] inject miss: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    :goto_0
    return-void
.end method
