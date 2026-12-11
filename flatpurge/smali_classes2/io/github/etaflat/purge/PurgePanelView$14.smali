.class Lio/github/etaflat/purge/PurgePanelView$14;
.super Ljava/lang/Object;
.source "PurgePanelView.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/etaflat/purge/PurgePanelView;->confirmDeleteSkill(Lio/github/etaflat/purge/SkillManager$SkillEntry;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/etaflat/purge/PurgePanelView;

.field final synthetic val$entry:Lio/github/etaflat/purge/SkillManager$SkillEntry;


# direct methods
.method constructor <init>(Lio/github/etaflat/purge/PurgePanelView;Lio/github/etaflat/purge/SkillManager$SkillEntry;)V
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

    .line 561
    iput-object p2, p0, Lio/github/etaflat/purge/PurgePanelView$14;->val$entry:Lio/github/etaflat/purge/SkillManager$SkillEntry;

    iput-object p1, p0, Lio/github/etaflat/purge/PurgePanelView$14;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 563
    new-instance p1, Ljava/lang/Thread;

    new-instance p2, Lio/github/etaflat/purge/PurgePanelView$14$1;

    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView$14;->val$entry:Lio/github/etaflat/purge/SkillManager$SkillEntry;

    invoke-direct {p2, p0, v0}, Lio/github/etaflat/purge/PurgePanelView$14$1;-><init>(Lio/github/etaflat/purge/PurgePanelView$14;Lio/github/etaflat/purge/SkillManager$SkillEntry;)V

    invoke-direct {p1, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 573
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    return-void
.end method
