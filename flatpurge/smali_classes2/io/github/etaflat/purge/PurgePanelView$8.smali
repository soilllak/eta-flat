.class Lio/github/etaflat/purge/PurgePanelView$8;
.super Ljava/lang/Object;
.source "PurgePanelView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/etaflat/purge/PurgePanelView;->buildSkillsTab()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/etaflat/purge/PurgePanelView;


# direct methods
.method constructor <init>(Lio/github/etaflat/purge/PurgePanelView;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 411
    iput-object p1, p0, Lio/github/etaflat/purge/PurgePanelView$8;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 412
    iget-object p1, p0, Lio/github/etaflat/purge/PurgePanelView$8;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lio/github/etaflat/purge/PurgePanelView;->access$1200(Lio/github/etaflat/purge/PurgePanelView;Z)V

    return-void
.end method
