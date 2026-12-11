.class Lio/github/etaflat/purge/PurgePanelView$46;
.super Ljava/lang/Object;
.source "PurgePanelView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/etaflat/purge/PurgePanelView;->checkRoot()V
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

    .line 1408
    iput-object p1, p0, Lio/github/etaflat/purge/PurgePanelView$46;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1410
    const-string v0, "id -u"

    invoke-static {v0}, Lio/github/etaflat/purge/FileIO;->suSync(Ljava/lang/String;)Lio/github/etaflat/purge/FileIO$SuResult;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1411
    iget v1, v0, Lio/github/etaflat/purge/FileIO$SuResult;->code:I

    if-nez v1, :cond_0

    iget-object v0, v0, Lio/github/etaflat/purge/FileIO$SuResult;->out:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, "0"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 1412
    :goto_0
    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView$46;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    new-instance v2, Lio/github/etaflat/purge/PurgePanelView$46$1;

    invoke-direct {v2, p0, v0}, Lio/github/etaflat/purge/PurgePanelView$46$1;-><init>(Lio/github/etaflat/purge/PurgePanelView$46;Z)V

    invoke-virtual {v1, v2}, Lio/github/etaflat/purge/PurgePanelView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
