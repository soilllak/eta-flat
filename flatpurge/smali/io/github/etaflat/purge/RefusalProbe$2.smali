.class Lio/github/etaflat/purge/RefusalProbe$2;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "RefusalProbe.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/etaflat/purge/RefusalProbe;->install(Ljava/lang/ClassLoader;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$contentField:Ljava/lang/reflect/Field;

.field final synthetic val$messagesField:Ljava/lang/reflect/Field;

.field final synthetic val$resultClass:Ljava/lang/Class;


# direct methods
.method constructor <init>(Ljava/lang/Class;Ljava/lang/reflect/Field;Ljava/lang/reflect/Field;)V
    .locals 0

    .line 94
    iput-object p1, p0, Lio/github/etaflat/purge/RefusalProbe$2;->val$resultClass:Ljava/lang/Class;

    iput-object p2, p0, Lio/github/etaflat/purge/RefusalProbe$2;->val$contentField:Ljava/lang/reflect/Field;

    iput-object p3, p0, Lio/github/etaflat/purge/RefusalProbe$2;->val$messagesField:Ljava/lang/reflect/Field;

    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 9

    const-string v0, "\"depth\":"

    const-string v1, "[EtaFlatPurge] response hook miss: "

    .line 96
    invoke-static {}, Lio/github/etaflat/purge/RefusalProbe;->access$000()Ljava/lang/ThreadLocal;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/github/etaflat/purge/RefusalProbe$State;

    const/4 v3, 0x1

    if-nez v2, :cond_0

    if-eqz v2, :cond_4

    .line 119
    iget p1, v2, Lio/github/etaflat/purge/RefusalProbe$State;->depth:I

    if-lez p1, :cond_4

    :goto_0
    iget p1, v2, Lio/github/etaflat/purge/RefusalProbe$State;->depth:I

    sub-int/2addr p1, v3

    iput p1, v2, Lio/github/etaflat/purge/RefusalProbe$State;->depth:I

    return-void

    .line 99
    :cond_0
    :try_start_0
    invoke-virtual {p1}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->getResult()Ljava/lang/Object;

    move-result-object v4

    .line 100
    iget-object v5, p0, Lio/github/etaflat/purge/RefusalProbe$2;->val$resultClass:Ljava/lang/Class;

    iget-object v6, p0, Lio/github/etaflat/purge/RefusalProbe$2;->val$contentField:Ljava/lang/reflect/Field;

    invoke-static {v4, v5, v6}, Lio/github/etaflat/purge/RefusalProbe;->access$200(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/reflect/Field;)Ljava/lang/String;

    move-result-object v4

    .line 101
    const-string v5, "refusalProbe"

    invoke-static {v5}, Lio/github/etaflat/purge/Config;->get(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    if-eqz v4, :cond_1

    invoke-static {v4}, Lio/github/etaflat/purge/RefusalProbe;->access$300(Ljava/lang/String;)V

    :cond_1
    if-eqz v4, :cond_3

    .line 102
    invoke-static {v4}, Lio/github/etaflat/purge/RefusalProbe;->suspectedRefusal(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 103
    iget-boolean v5, v2, Lio/github/etaflat/purge/RefusalProbe$State;->retried:Z

    .line 104
    const-string v6, "autoRetry"

    invoke-static {v6}, Lio/github/etaflat/purge/Config;->get(Ljava/lang/String;)Z

    move-result v6

    .line 105
    const-string v7, "safety"

    invoke-static {v7}, Lio/github/etaflat/purge/Config;->get(Ljava/lang/String;)Z

    move-result v7

    xor-int/lit8 v8, v7, 0x1

    if-nez v5, :cond_2

    if-eqz v6, :cond_2

    if-nez v7, :cond_2

    .line 107
    iput-boolean v3, v2, Lio/github/etaflat/purge/RefusalProbe$State;->retried:Z

    .line 108
    iget-object v0, p0, Lio/github/etaflat/purge/RefusalProbe$2;->val$resultClass:Ljava/lang/Class;

    iget-object v5, p0, Lio/github/etaflat/purge/RefusalProbe$2;->val$contentField:Ljava/lang/reflect/Field;

    iget-object v6, p0, Lio/github/etaflat/purge/RefusalProbe$2;->val$messagesField:Ljava/lang/reflect/Field;

    invoke-static {p1, v0, v5, v6, v4}, Lio/github/etaflat/purge/RefusalProbe;->access$400(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;Ljava/lang/Class;Ljava/lang/reflect/Field;Ljava/lang/reflect/Field;Ljava/lang/String;)V

    goto :goto_1

    .line 110
    :cond_2
    const-string p1, "retry_skip"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, v2, Lio/github/etaflat/purge/RefusalProbe$State;->depth:I

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ",\"retried\":"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v0, v2, Lio/github/etaflat/purge/RefusalProbe$State;->retried:Z

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ",\"auto\":"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ",\"safetyOff\":"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lio/github/etaflat/purge/Diag;->event(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_3
    :goto_1
    if-eqz v2, :cond_4

    .line 119
    iget p1, v2, Lio/github/etaflat/purge/RefusalProbe$State;->depth:I

    if-lez p1, :cond_4

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 117
    :try_start_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz v2, :cond_4

    .line 119
    iget p1, v2, Lio/github/etaflat/purge/RefusalProbe$State;->depth:I

    if-lez p1, :cond_4

    iget p1, v2, Lio/github/etaflat/purge/RefusalProbe$State;->depth:I

    sub-int/2addr p1, v3

    iput p1, v2, Lio/github/etaflat/purge/RefusalProbe$State;->depth:I

    :cond_4
    return-void

    :catchall_1
    move-exception p1

    if-eqz v2, :cond_5

    iget v0, v2, Lio/github/etaflat/purge/RefusalProbe$State;->depth:I

    if-lez v0, :cond_5

    iget v0, v2, Lio/github/etaflat/purge/RefusalProbe$State;->depth:I

    sub-int/2addr v0, v3

    iput v0, v2, Lio/github/etaflat/purge/RefusalProbe$State;->depth:I

    .line 120
    :cond_5
    throw p1
.end method
