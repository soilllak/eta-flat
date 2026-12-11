.class Lio/github/etaflat/purge/PurgePanelView$13$1;
.super Ljava/lang/Object;
.source "PurgePanelView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/etaflat/purge/PurgePanelView$13;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/github/etaflat/purge/PurgePanelView$13;

.field final synthetic val$n:I


# direct methods
.method constructor <init>(Lio/github/etaflat/purge/PurgePanelView$13;I)V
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

    .line 547
    iput p2, p0, Lio/github/etaflat/purge/PurgePanelView$13$1;->val$n:I

    iput-object p1, p0, Lio/github/etaflat/purge/PurgePanelView$13$1;->this$1:Lio/github/etaflat/purge/PurgePanelView$13;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 549
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView$13$1;->this$1:Lio/github/etaflat/purge/PurgePanelView$13;

    iget-object v0, v0, Lio/github/etaflat/purge/PurgePanelView$13;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {v0}, Lio/github/etaflat/purge/PurgePanelView;->access$000(Lio/github/etaflat/purge/PurgePanelView;)Landroid/content/Context;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u5df2\u5904\u7406 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lio/github/etaflat/purge/PurgePanelView$13$1;->val$n:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " \u4e2a\u6280\u80fd\uff08\u91cd\u542f\u5bbf\u4e3b\u751f\u6548\uff09"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 550
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView$13$1;->this$1:Lio/github/etaflat/purge/PurgePanelView$13;

    iget-object v0, v0, Lio/github/etaflat/purge/PurgePanelView$13;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {v0}, Lio/github/etaflat/purge/PurgePanelView;->access$1500(Lio/github/etaflat/purge/PurgePanelView;)V

    return-void
.end method
