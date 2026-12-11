.class Lio/github/etaflat/purge/PlainHook$9;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "PlainHook.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/etaflat/purge/PlainHook;->hookReasoning(Ljava/lang/ClassLoader;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$offValue:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ljava/lang/Object;)V
    .locals 0

    .line 241
    iput-object p1, p0, Lio/github/etaflat/purge/PlainHook$9;->val$offValue:Ljava/lang/Object;

    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected beforeHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 1

    .line 244
    :try_start_0
    const-string v0, "safety"

    invoke-static {v0}, Lio/github/etaflat/purge/Config;->get(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "killReasoning"

    invoke-static {v0}, Lio/github/etaflat/purge/Config;->get(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 245
    iget-object v0, p0, Lio/github/etaflat/purge/PlainHook$9;->val$offValue:Ljava/lang/Object;

    invoke-virtual {p1, v0}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->setResult(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method
