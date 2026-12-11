.class Lio/github/etaflat/purge/PurgePanelView$45$1$1;
.super Ljava/lang/Object;
.source "PurgePanelView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/etaflat/purge/PurgePanelView$45$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lio/github/etaflat/purge/PurgePanelView$45$1;

.field final synthetic val$pkg:Ljava/lang/String;


# direct methods
.method constructor <init>(Lio/github/etaflat/purge/PurgePanelView$45$1;Ljava/lang/String;)V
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

    .line 1395
    iput-object p2, p0, Lio/github/etaflat/purge/PurgePanelView$45$1$1;->val$pkg:Ljava/lang/String;

    iput-object p1, p0, Lio/github/etaflat/purge/PurgePanelView$45$1$1;->this$2:Lio/github/etaflat/purge/PurgePanelView$45$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1397
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView$45$1$1;->this$2:Lio/github/etaflat/purge/PurgePanelView$45$1;

    iget-object v0, v0, Lio/github/etaflat/purge/PurgePanelView$45$1;->this$1:Lio/github/etaflat/purge/PurgePanelView$45;

    iget-object v0, v0, Lio/github/etaflat/purge/PurgePanelView$45;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {v0}, Lio/github/etaflat/purge/PurgePanelView;->access$000(Lio/github/etaflat/purge/PurgePanelView;)Landroid/content/Context;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u5df2\u91cd\u542f "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView$45$1$1;->val$pkg:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 1398
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView$45$1$1;->this$2:Lio/github/etaflat/purge/PurgePanelView$45$1;

    iget-object v0, v0, Lio/github/etaflat/purge/PurgePanelView$45$1;->this$1:Lio/github/etaflat/purge/PurgePanelView$45;

    iget-object v0, v0, Lio/github/etaflat/purge/PurgePanelView$45;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {v0, v2}, Lio/github/etaflat/purge/PurgePanelView;->access$100(Lio/github/etaflat/purge/PurgePanelView;I)V

    return-void
.end method
