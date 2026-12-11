.class Lio/github/etaflat/purge/PurgePanelView$13;
.super Ljava/lang/Object;
.source "PurgePanelView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/etaflat/purge/PurgePanelView;->batchToggleSkills(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/etaflat/purge/PurgePanelView;

.field final synthetic val$enable:Z


# direct methods
.method constructor <init>(Lio/github/etaflat/purge/PurgePanelView;Z)V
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

    .line 544
    iput-boolean p2, p0, Lio/github/etaflat/purge/PurgePanelView$13;->val$enable:Z

    iput-object p1, p0, Lio/github/etaflat/purge/PurgePanelView$13;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 546
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView$13;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {v0}, Lio/github/etaflat/purge/PurgePanelView;->access$000(Lio/github/etaflat/purge/PurgePanelView;)Landroid/content/Context;

    move-result-object v0

    iget-boolean v1, p0, Lio/github/etaflat/purge/PurgePanelView$13;->val$enable:Z

    invoke-static {v0, v1}, Lio/github/etaflat/purge/SkillManager;->setAllEnabled(Landroid/content/Context;Z)I

    move-result v0

    .line 547
    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView$13;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    new-instance v2, Lio/github/etaflat/purge/PurgePanelView$13$1;

    invoke-direct {v2, p0, v0}, Lio/github/etaflat/purge/PurgePanelView$13$1;-><init>(Lio/github/etaflat/purge/PurgePanelView$13;I)V

    invoke-virtual {v1, v2}, Lio/github/etaflat/purge/PurgePanelView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
