.class Lio/github/etaflat/purge/PurgePanelView$48$1;
.super Ljava/lang/Object;
.source "PurgePanelView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/etaflat/purge/PurgePanelView$48;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/github/etaflat/purge/PurgePanelView$48;


# direct methods
.method constructor <init>(Lio/github/etaflat/purge/PurgePanelView$48;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1449
    iput-object p1, p0, Lio/github/etaflat/purge/PurgePanelView$48$1;->this$1:Lio/github/etaflat/purge/PurgePanelView$48;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1451
    :try_start_0
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView$48$1;->this$1:Lio/github/etaflat/purge/PurgePanelView$48;

    iget-object v0, v0, Lio/github/etaflat/purge/PurgePanelView$48;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {v0}, Lio/github/etaflat/purge/PurgePanelView;->access$000(Lio/github/etaflat/purge/PurgePanelView;)Landroid/content/Context;

    move-result-object v0

    const-string v1, ".disclaimer-ack"

    const-string v2, "1"

    invoke-static {v0, v1, v2}, Lio/github/etaflat/purge/FileIO;->writeFileSync(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
