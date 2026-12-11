.class Lio/github/etaflat/purge/PurgePanelView$41;
.super Ljava/lang/Object;
.source "PurgePanelView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/etaflat/purge/PurgePanelView;->runHealthCheck()V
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

    .line 1284
    iput-object p1, p0, Lio/github/etaflat/purge/PurgePanelView$41;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1287
    :try_start_0
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView$41;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {v0}, Lio/github/etaflat/purge/PurgePanelView;->access$000(Lio/github/etaflat/purge/PurgePanelView;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lio/github/etaflat/purge/HealthCheck;->run(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u4f53\u68c0\u5f02\u5e38\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1289
    :goto_0
    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView$41;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    new-instance v2, Lio/github/etaflat/purge/PurgePanelView$41$1;

    invoke-direct {v2, p0, v0}, Lio/github/etaflat/purge/PurgePanelView$41$1;-><init>(Lio/github/etaflat/purge/PurgePanelView$41;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lio/github/etaflat/purge/PurgePanelView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
