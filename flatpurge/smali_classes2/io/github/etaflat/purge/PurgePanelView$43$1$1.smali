.class Lio/github/etaflat/purge/PurgePanelView$43$1$1;
.super Ljava/lang/Object;
.source "PurgePanelView.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/etaflat/purge/PurgePanelView$43$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lio/github/etaflat/purge/PurgePanelView$43$1;


# direct methods
.method constructor <init>(Lio/github/etaflat/purge/PurgePanelView$43$1;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1357
    iput-object p1, p0, Lio/github/etaflat/purge/PurgePanelView$43$1$1;->this$2:Lio/github/etaflat/purge/PurgePanelView$43$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1358
    iget-object p1, p0, Lio/github/etaflat/purge/PurgePanelView$43$1$1;->this$2:Lio/github/etaflat/purge/PurgePanelView$43$1;

    iget-object p1, p1, Lio/github/etaflat/purge/PurgePanelView$43$1;->this$1:Lio/github/etaflat/purge/PurgePanelView$43;

    iget-object p1, p1, Lio/github/etaflat/purge/PurgePanelView$43;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {p1}, Lio/github/etaflat/purge/PurgePanelView;->access$2000(Lio/github/etaflat/purge/PurgePanelView;)V

    return-void
.end method
