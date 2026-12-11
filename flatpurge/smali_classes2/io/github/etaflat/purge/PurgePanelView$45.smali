.class Lio/github/etaflat/purge/PurgePanelView$45;
.super Ljava/lang/Object;
.source "PurgePanelView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/etaflat/purge/PurgePanelView;->confirmAndRestart()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/etaflat/purge/PurgePanelView;

.field final synthetic val$pkg:Ljava/lang/String;


# direct methods
.method constructor <init>(Lio/github/etaflat/purge/PurgePanelView;Ljava/lang/String;)V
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

    .line 1389
    iput-object p2, p0, Lio/github/etaflat/purge/PurgePanelView$45;->val$pkg:Ljava/lang/String;

    iput-object p1, p0, Lio/github/etaflat/purge/PurgePanelView$45;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1391
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lio/github/etaflat/purge/PurgePanelView$45$1;

    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView$45;->val$pkg:Ljava/lang/String;

    invoke-direct {v1, p0, v2}, Lio/github/etaflat/purge/PurgePanelView$45$1;-><init>(Lio/github/etaflat/purge/PurgePanelView$45;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1402
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method
