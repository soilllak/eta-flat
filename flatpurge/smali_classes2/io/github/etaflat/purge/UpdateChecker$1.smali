.class Lio/github/etaflat/purge/UpdateChecker$1;
.super Ljava/lang/Object;
.source "UpdateChecker.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/etaflat/purge/UpdateChecker;->checkAsync(Landroid/content/Context;Lio/github/etaflat/purge/UpdateChecker$Callback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$cb:Lio/github/etaflat/purge/UpdateChecker$Callback;

.field final synthetic val$ctx:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;Lio/github/etaflat/purge/UpdateChecker$Callback;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 115
    iput-object p1, p0, Lio/github/etaflat/purge/UpdateChecker$1;->val$ctx:Landroid/content/Context;

    iput-object p2, p0, Lio/github/etaflat/purge/UpdateChecker$1;->val$cb:Lio/github/etaflat/purge/UpdateChecker$Callback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 117
    iget-object v0, p0, Lio/github/etaflat/purge/UpdateChecker$1;->val$ctx:Landroid/content/Context;

    invoke-static {v0}, Lio/github/etaflat/purge/UpdateChecker;->checkSync(Landroid/content/Context;)Lio/github/etaflat/purge/UpdateChecker$CheckResult;

    move-result-object v0

    .line 118
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v2, Lio/github/etaflat/purge/UpdateChecker$1$1;

    iget-object v3, p0, Lio/github/etaflat/purge/UpdateChecker$1;->val$cb:Lio/github/etaflat/purge/UpdateChecker$Callback;

    invoke-direct {v2, p0, v3, v0}, Lio/github/etaflat/purge/UpdateChecker$1$1;-><init>(Lio/github/etaflat/purge/UpdateChecker$1;Lio/github/etaflat/purge/UpdateChecker$Callback;Lio/github/etaflat/purge/UpdateChecker$CheckResult;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
