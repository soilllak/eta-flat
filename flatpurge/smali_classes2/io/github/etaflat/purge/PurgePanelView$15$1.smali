.class Lio/github/etaflat/purge/PurgePanelView$15$1;
.super Ljava/lang/Object;
.source "PurgePanelView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/etaflat/purge/PurgePanelView$15;->onPicked(Landroid/net/Uri;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/github/etaflat/purge/PurgePanelView$15;

.field final synthetic val$realName:Ljava/lang/String;

.field final synthetic val$uri:Landroid/net/Uri;


# direct methods
.method constructor <init>(Lio/github/etaflat/purge/PurgePanelView$15;Landroid/net/Uri;Ljava/lang/String;)V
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

    .line 585
    iput-object p2, p0, Lio/github/etaflat/purge/PurgePanelView$15$1;->val$uri:Landroid/net/Uri;

    iput-object p3, p0, Lio/github/etaflat/purge/PurgePanelView$15$1;->val$realName:Ljava/lang/String;

    iput-object p1, p0, Lio/github/etaflat/purge/PurgePanelView$15$1;->this$1:Lio/github/etaflat/purge/PurgePanelView$15;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 587
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView$15$1;->this$1:Lio/github/etaflat/purge/PurgePanelView$15;

    iget-object v0, v0, Lio/github/etaflat/purge/PurgePanelView$15;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {v0}, Lio/github/etaflat/purge/PurgePanelView;->access$000(Lio/github/etaflat/purge/PurgePanelView;)Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView$15$1;->val$uri:Landroid/net/Uri;

    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView$15$1;->val$realName:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lio/github/etaflat/purge/SkillManager;->importArchive(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;)Lio/github/etaflat/purge/SkillManager$ImportResult;

    move-result-object v0

    .line 588
    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView$15$1;->this$1:Lio/github/etaflat/purge/PurgePanelView$15;

    iget-object v1, v1, Lio/github/etaflat/purge/PurgePanelView$15;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    new-instance v2, Lio/github/etaflat/purge/PurgePanelView$15$1$1;

    invoke-direct {v2, p0, v0}, Lio/github/etaflat/purge/PurgePanelView$15$1$1;-><init>(Lio/github/etaflat/purge/PurgePanelView$15$1;Lio/github/etaflat/purge/SkillManager$ImportResult;)V

    invoke-virtual {v1, v2}, Lio/github/etaflat/purge/PurgePanelView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
