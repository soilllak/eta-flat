.class Lio/github/etaflat/purge/PurgePanelView$24$1;
.super Ljava/lang/Object;
.source "PurgePanelView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/etaflat/purge/PurgePanelView$24;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/github/etaflat/purge/PurgePanelView$24;

.field final synthetic val$fc:Ljava/lang/String;


# direct methods
.method constructor <init>(Lio/github/etaflat/purge/PurgePanelView$24;Ljava/lang/String;)V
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

    .line 713
    iput-object p2, p0, Lio/github/etaflat/purge/PurgePanelView$24$1;->val$fc:Ljava/lang/String;

    iput-object p1, p0, Lio/github/etaflat/purge/PurgePanelView$24$1;->this$1:Lio/github/etaflat/purge/PurgePanelView$24;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 714
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView$24$1;->this$1:Lio/github/etaflat/purge/PurgePanelView$24;

    iget-object v0, v0, Lio/github/etaflat/purge/PurgePanelView$24;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView$24$1;->val$fc:Ljava/lang/String;

    invoke-static {v0, v1}, Lio/github/etaflat/purge/PurgePanelView;->access$2200(Lio/github/etaflat/purge/PurgePanelView;Ljava/lang/String;)V

    return-void
.end method
