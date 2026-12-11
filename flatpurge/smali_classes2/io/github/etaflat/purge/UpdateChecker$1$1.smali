.class Lio/github/etaflat/purge/UpdateChecker$1$1;
.super Ljava/lang/Object;
.source "UpdateChecker.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/etaflat/purge/UpdateChecker$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/etaflat/purge/UpdateChecker$1;

.field final synthetic val$cb:Lio/github/etaflat/purge/UpdateChecker$Callback;

.field final synthetic val$res:Lio/github/etaflat/purge/UpdateChecker$CheckResult;


# direct methods
.method constructor <init>(Lio/github/etaflat/purge/UpdateChecker$1;Lio/github/etaflat/purge/UpdateChecker$Callback;Lio/github/etaflat/purge/UpdateChecker$CheckResult;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 118
    iput-object p2, p0, Lio/github/etaflat/purge/UpdateChecker$1$1;->val$cb:Lio/github/etaflat/purge/UpdateChecker$Callback;

    iput-object p3, p0, Lio/github/etaflat/purge/UpdateChecker$1$1;->val$res:Lio/github/etaflat/purge/UpdateChecker$CheckResult;

    iput-object p1, p0, Lio/github/etaflat/purge/UpdateChecker$1$1;->this$0:Lio/github/etaflat/purge/UpdateChecker$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 120
    iget-object v0, p0, Lio/github/etaflat/purge/UpdateChecker$1$1;->val$cb:Lio/github/etaflat/purge/UpdateChecker$Callback;

    iget-object v1, p0, Lio/github/etaflat/purge/UpdateChecker$1$1;->val$res:Lio/github/etaflat/purge/UpdateChecker$CheckResult;

    invoke-interface {v0, v1}, Lio/github/etaflat/purge/UpdateChecker$Callback;->onResult(Lio/github/etaflat/purge/UpdateChecker$CheckResult;)V

    return-void
.end method
