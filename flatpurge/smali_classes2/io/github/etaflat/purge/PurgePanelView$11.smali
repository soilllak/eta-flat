.class Lio/github/etaflat/purge/PurgePanelView$11;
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

    .line 501
    iput-object p2, p0, Lio/github/etaflat/purge/PurgePanelView$11;->val$entry:Lio/github/etaflat/purge/SkillManager$SkillEntry;

    iput-object p1, p0, Lio/github/etaflat/purge/PurgePanelView$11;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 502
    iget-object p1, p0, Lio/github/etaflat/purge/PurgePanelView$11;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView$11;->val$entry:Lio/github/etaflat/purge/SkillManager$SkillEntry;

    invoke-static {p1, v0}, Lio/github/etaflat/purge/PurgePanelView;->access$1400(Lio/github/etaflat/purge/PurgePanelView;Lio/github/etaflat/purge/SkillManager$SkillEntry;)V

    return-void
.end method
