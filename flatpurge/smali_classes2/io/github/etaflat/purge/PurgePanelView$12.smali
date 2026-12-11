.class Lio/github/etaflat/purge/PurgePanelView$12;
.super Ljava/lang/Object;
.source "PurgePanelView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/etaflat/purge/PurgePanelView;->createSkillRow(Lio/github/etaflat/purge/SkillManager$SkillEntry;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/etaflat/purge/PurgePanelView;

.field final synthetic val$entry:Lio/github/etaflat/purge/SkillManager$SkillEntry;

.field final synthetic val$sw:Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;


# direct methods
.method constructor <init>(Lio/github/etaflat/purge/PurgePanelView;Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;Lio/github/etaflat/purge/SkillManager$SkillEntry;)V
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

    .line 509
    iput-object p2, p0, Lio/github/etaflat/purge/PurgePanelView$12;->val$sw:Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    iput-object p3, p0, Lio/github/etaflat/purge/PurgePanelView$12;->val$entry:Lio/github/etaflat/purge/SkillManager$SkillEntry;

    iput-object p1, p0, Lio/github/etaflat/purge/PurgePanelView$12;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 511
    iget-object p1, p0, Lio/github/etaflat/purge/PurgePanelView$12;->val$sw:Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    invoke-virtual {p1}, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;->isChecked()Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    .line 512
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView$12;->val$sw:Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    invoke-virtual {v0, p1}, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;->setChecked(Z)V

    .line 513
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lio/github/etaflat/purge/PurgePanelView$12$1;

    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView$12;->val$entry:Lio/github/etaflat/purge/SkillManager$SkillEntry;

    invoke-direct {v1, p0, v2, p1}, Lio/github/etaflat/purge/PurgePanelView$12$1;-><init>(Lio/github/etaflat/purge/PurgePanelView$12;Lio/github/etaflat/purge/SkillManager$SkillEntry;Z)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 525
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method
