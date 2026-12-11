.class Lio/github/etaflat/purge/PurgePanelView$35$2;
.super Ljava/lang/Object;
.source "PurgePanelView.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/etaflat/purge/PurgePanelView$35;->onResult(Lio/github/etaflat/purge/UpdateChecker$CheckResult;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/github/etaflat/purge/PurgePanelView$35;

.field final synthetic val$info:Lio/github/etaflat/purge/UpdateChecker$ReleaseInfo;


# direct methods
.method constructor <init>(Lio/github/etaflat/purge/PurgePanelView$35;Lio/github/etaflat/purge/UpdateChecker$ReleaseInfo;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1161
    iput-object p2, p0, Lio/github/etaflat/purge/PurgePanelView$35$2;->val$info:Lio/github/etaflat/purge/UpdateChecker$ReleaseInfo;

    iput-object p1, p0, Lio/github/etaflat/purge/PurgePanelView$35$2;->this$1:Lio/github/etaflat/purge/PurgePanelView$35;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 1163
    iget-object p1, p0, Lio/github/etaflat/purge/PurgePanelView$35$2;->this$1:Lio/github/etaflat/purge/PurgePanelView$35;

    iget-object p1, p1, Lio/github/etaflat/purge/PurgePanelView$35;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView$35$2;->val$info:Lio/github/etaflat/purge/UpdateChecker$ReleaseInfo;

    iget-object v0, v0, Lio/github/etaflat/purge/UpdateChecker$ReleaseInfo;->downloadUrl:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView$35$2;->val$info:Lio/github/etaflat/purge/UpdateChecker$ReleaseInfo;

    iget-object v0, v0, Lio/github/etaflat/purge/UpdateChecker$ReleaseInfo;->passcode:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, " \u63d0\u53d6\u7801: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView$35$2;->val$info:Lio/github/etaflat/purge/UpdateChecker$ReleaseInfo;

    iget-object v1, v1, Lio/github/etaflat/purge/UpdateChecker$ReleaseInfo;->passcode:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "\u5df2\u590d\u5236\u94fe\u63a5\u4fe1\u606f"

    invoke-static {p1, p2, v0}, Lio/github/etaflat/purge/PurgePanelView;->access$4400(Lio/github/etaflat/purge/PurgePanelView;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
