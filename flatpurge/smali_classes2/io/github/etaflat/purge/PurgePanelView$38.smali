.class Lio/github/etaflat/purge/PurgePanelView$38;
.super Ljava/lang/Object;
.source "PurgePanelView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/etaflat/purge/PurgePanelView;->applyLauncherIcon(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/etaflat/purge/PurgePanelView;

.field final synthetic val$show:Z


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

    .line 1218
    iput-boolean p2, p0, Lio/github/etaflat/purge/PurgePanelView$38;->val$show:Z

    iput-object p1, p0, Lio/github/etaflat/purge/PurgePanelView$38;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 1220
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "pm "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lio/github/etaflat/purge/PurgePanelView$38;->val$show:Z

    if-eqz v1, :cond_0

    const-string v1, "enable "

    goto :goto_0

    :cond_0
    const-string v1, "disable "

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "io.github.etaflat.purge/.LauncherAlias"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lio/github/etaflat/purge/FileIO;->suSync(Ljava/lang/String;)Lio/github/etaflat/purge/FileIO$SuResult;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1221
    iget v0, v0, Lio/github/etaflat/purge/FileIO$SuResult;->code:I

    if-nez v0, :cond_1

    const/4 v0, 0x1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    .line 1222
    :goto_1
    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView$38;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    new-instance v2, Lio/github/etaflat/purge/PurgePanelView$38$1;

    iget-boolean v3, p0, Lio/github/etaflat/purge/PurgePanelView$38;->val$show:Z

    invoke-direct {v2, p0, v0, v3}, Lio/github/etaflat/purge/PurgePanelView$38$1;-><init>(Lio/github/etaflat/purge/PurgePanelView$38;ZZ)V

    invoke-virtual {v1, v2}, Lio/github/etaflat/purge/PurgePanelView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
