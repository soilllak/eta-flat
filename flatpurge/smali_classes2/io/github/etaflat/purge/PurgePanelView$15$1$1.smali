.class Lio/github/etaflat/purge/PurgePanelView$15$1$1;
.super Ljava/lang/Object;
.source "PurgePanelView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/etaflat/purge/PurgePanelView$15$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lio/github/etaflat/purge/PurgePanelView$15$1;

.field final synthetic val$res:Lio/github/etaflat/purge/SkillManager$ImportResult;


# direct methods
.method constructor <init>(Lio/github/etaflat/purge/PurgePanelView$15$1;Lio/github/etaflat/purge/SkillManager$ImportResult;)V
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

    .line 588
    iput-object p2, p0, Lio/github/etaflat/purge/PurgePanelView$15$1$1;->val$res:Lio/github/etaflat/purge/SkillManager$ImportResult;

    iput-object p1, p0, Lio/github/etaflat/purge/PurgePanelView$15$1$1;->this$2:Lio/github/etaflat/purge/PurgePanelView$15$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 590
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView$15$1$1;->this$2:Lio/github/etaflat/purge/PurgePanelView$15$1;

    iget-object v0, v0, Lio/github/etaflat/purge/PurgePanelView$15$1;->this$1:Lio/github/etaflat/purge/PurgePanelView$15;

    iget-object v0, v0, Lio/github/etaflat/purge/PurgePanelView$15;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {v0}, Lio/github/etaflat/purge/PurgePanelView;->access$000(Lio/github/etaflat/purge/PurgePanelView;)Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView$15$1$1;->val$res:Lio/github/etaflat/purge/SkillManager$ImportResult;

    iget-object v1, v1, Lio/github/etaflat/purge/SkillManager$ImportResult;->message:Ljava/lang/String;

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 591
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView$15$1$1;->this$2:Lio/github/etaflat/purge/PurgePanelView$15$1;

    iget-object v0, v0, Lio/github/etaflat/purge/PurgePanelView$15$1;->this$1:Lio/github/etaflat/purge/PurgePanelView$15;

    iget-object v0, v0, Lio/github/etaflat/purge/PurgePanelView$15;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {v0}, Lio/github/etaflat/purge/PurgePanelView;->access$1500(Lio/github/etaflat/purge/PurgePanelView;)V

    return-void
.end method
