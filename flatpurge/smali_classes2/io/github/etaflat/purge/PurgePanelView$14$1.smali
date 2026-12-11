.class Lio/github/etaflat/purge/PurgePanelView$14$1;
.super Ljava/lang/Object;
.source "PurgePanelView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/etaflat/purge/PurgePanelView$14;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/github/etaflat/purge/PurgePanelView$14;

.field final synthetic val$entry:Lio/github/etaflat/purge/SkillManager$SkillEntry;


# direct methods
.method constructor <init>(Lio/github/etaflat/purge/PurgePanelView$14;Lio/github/etaflat/purge/SkillManager$SkillEntry;)V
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

    .line 563
    iput-object p2, p0, Lio/github/etaflat/purge/PurgePanelView$14$1;->val$entry:Lio/github/etaflat/purge/SkillManager$SkillEntry;

    iput-object p1, p0, Lio/github/etaflat/purge/PurgePanelView$14$1;->this$1:Lio/github/etaflat/purge/PurgePanelView$14;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 565
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView$14$1;->this$1:Lio/github/etaflat/purge/PurgePanelView$14;

    iget-object v0, v0, Lio/github/etaflat/purge/PurgePanelView$14;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {v0}, Lio/github/etaflat/purge/PurgePanelView;->access$000(Lio/github/etaflat/purge/PurgePanelView;)Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView$14$1;->val$entry:Lio/github/etaflat/purge/SkillManager$SkillEntry;

    iget-object v1, v1, Lio/github/etaflat/purge/SkillManager$SkillEntry;->id:Ljava/lang/String;

    invoke-static {v0, v1}, Lio/github/etaflat/purge/SkillManager;->deleteSkill(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    .line 566
    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView$14$1;->this$1:Lio/github/etaflat/purge/PurgePanelView$14;

    iget-object v1, v1, Lio/github/etaflat/purge/PurgePanelView$14;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    new-instance v2, Lio/github/etaflat/purge/PurgePanelView$14$1$1;

    invoke-direct {v2, p0, v0}, Lio/github/etaflat/purge/PurgePanelView$14$1$1;-><init>(Lio/github/etaflat/purge/PurgePanelView$14$1;Z)V

    invoke-virtual {v1, v2}, Lio/github/etaflat/purge/PurgePanelView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
