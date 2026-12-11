.class Lio/github/etaflat/purge/PurgePanelView$35$1;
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

    .line 1149
    iput-object p2, p0, Lio/github/etaflat/purge/PurgePanelView$35$1;->val$info:Lio/github/etaflat/purge/UpdateChecker$ReleaseInfo;

    iput-object p1, p0, Lio/github/etaflat/purge/PurgePanelView$35$1;->this$1:Lio/github/etaflat/purge/PurgePanelView$35;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 1151
    iget-object p1, p0, Lio/github/etaflat/purge/PurgePanelView$35$1;->val$info:Lio/github/etaflat/purge/UpdateChecker$ReleaseInfo;

    iget-object p1, p1, Lio/github/etaflat/purge/UpdateChecker$ReleaseInfo;->passcode:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lio/github/etaflat/purge/PurgePanelView$35$1;->this$1:Lio/github/etaflat/purge/PurgePanelView$35;

    iget-object p1, p1, Lio/github/etaflat/purge/PurgePanelView$35;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    iget-object p2, p0, Lio/github/etaflat/purge/PurgePanelView$35$1;->val$info:Lio/github/etaflat/purge/UpdateChecker$ReleaseInfo;

    iget-object p2, p2, Lio/github/etaflat/purge/UpdateChecker$ReleaseInfo;->passcode:Ljava/lang/String;

    const-string v0, "\u63d0\u53d6\u7801\u5df2\u590d\u5236"

    invoke-static {p1, p2, v0}, Lio/github/etaflat/purge/PurgePanelView;->access$4400(Lio/github/etaflat/purge/PurgePanelView;Ljava/lang/String;Ljava/lang/String;)V

    .line 1153
    :cond_0
    :try_start_0
    new-instance p1, Landroid/content/Intent;

    const-string p2, "android.intent.action.VIEW"

    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView$35$1;->val$info:Lio/github/etaflat/purge/UpdateChecker$ReleaseInfo;

    iget-object v0, v0, Lio/github/etaflat/purge/UpdateChecker$ReleaseInfo;->downloadUrl:Ljava/lang/String;

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-direct {p1, p2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const/high16 p2, 0x10000000

    .line 1154
    invoke-virtual {p1, p2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1155
    iget-object p2, p0, Lio/github/etaflat/purge/PurgePanelView$35$1;->this$1:Lio/github/etaflat/purge/PurgePanelView$35;

    iget-object p2, p2, Lio/github/etaflat/purge/PurgePanelView$35;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {p2}, Lio/github/etaflat/purge/PurgePanelView;->access$000(Lio/github/etaflat/purge/PurgePanelView;)Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    .line 1157
    :catchall_0
    iget-object p1, p0, Lio/github/etaflat/purge/PurgePanelView$35$1;->this$1:Lio/github/etaflat/purge/PurgePanelView$35;

    iget-object p1, p1, Lio/github/etaflat/purge/PurgePanelView$35;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    iget-object p2, p0, Lio/github/etaflat/purge/PurgePanelView$35$1;->val$info:Lio/github/etaflat/purge/UpdateChecker$ReleaseInfo;

    iget-object p2, p2, Lio/github/etaflat/purge/UpdateChecker$ReleaseInfo;->downloadUrl:Ljava/lang/String;

    const-string v0, "\u65e0\u6cd5\u76f4\u63a5\u62c9\u8d77\u6d4f\u89c8\u5668\uff0c\u5df2\u590d\u5236\u4e0b\u8f7d\u94fe\u63a5"

    invoke-static {p1, p2, v0}, Lio/github/etaflat/purge/PurgePanelView;->access$4400(Lio/github/etaflat/purge/PurgePanelView;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
