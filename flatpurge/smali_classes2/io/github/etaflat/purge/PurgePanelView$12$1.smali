.class Lio/github/etaflat/purge/PurgePanelView$12$1;
.super Ljava/lang/Object;
.source "PurgePanelView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/etaflat/purge/PurgePanelView$12;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/github/etaflat/purge/PurgePanelView$12;

.field final synthetic val$entry:Lio/github/etaflat/purge/SkillManager$SkillEntry;

.field final synthetic val$next:Z


# direct methods
.method constructor <init>(Lio/github/etaflat/purge/PurgePanelView$12;Lio/github/etaflat/purge/SkillManager$SkillEntry;Z)V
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

    .line 513
    iput-object p2, p0, Lio/github/etaflat/purge/PurgePanelView$12$1;->val$entry:Lio/github/etaflat/purge/SkillManager$SkillEntry;

    iput-boolean p3, p0, Lio/github/etaflat/purge/PurgePanelView$12$1;->val$next:Z

    iput-object p1, p0, Lio/github/etaflat/purge/PurgePanelView$12$1;->this$1:Lio/github/etaflat/purge/PurgePanelView$12;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 515
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView$12$1;->this$1:Lio/github/etaflat/purge/PurgePanelView$12;

    iget-object v0, v0, Lio/github/etaflat/purge/PurgePanelView$12;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {v0}, Lio/github/etaflat/purge/PurgePanelView;->access$000(Lio/github/etaflat/purge/PurgePanelView;)Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView$12$1;->val$entry:Lio/github/etaflat/purge/SkillManager$SkillEntry;

    iget-object v1, v1, Lio/github/etaflat/purge/SkillManager$SkillEntry;->id:Ljava/lang/String;

    iget-boolean v2, p0, Lio/github/etaflat/purge/PurgePanelView$12$1;->val$next:Z

    invoke-static {v0, v1, v2}, Lio/github/etaflat/purge/SkillManager;->setEnabled(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v0

    .line 516
    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView$12$1;->this$1:Lio/github/etaflat/purge/PurgePanelView$12;

    iget-object v1, v1, Lio/github/etaflat/purge/PurgePanelView$12;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    new-instance v2, Lio/github/etaflat/purge/PurgePanelView$12$1$1;

    invoke-direct {v2, p0, v0}, Lio/github/etaflat/purge/PurgePanelView$12$1$1;-><init>(Lio/github/etaflat/purge/PurgePanelView$12$1;Z)V

    invoke-virtual {v1, v2}, Lio/github/etaflat/purge/PurgePanelView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
