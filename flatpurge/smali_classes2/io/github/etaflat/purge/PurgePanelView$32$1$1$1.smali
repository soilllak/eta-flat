.class Lio/github/etaflat/purge/PurgePanelView$32$1$1$1;
.super Ljava/lang/Object;
.source "PurgePanelView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/etaflat/purge/PurgePanelView$32$1$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$3:Lio/github/etaflat/purge/PurgePanelView$32$1$1;

.field final synthetic val$fileName:Ljava/lang/String;

.field final synthetic val$ok:Z


# direct methods
.method constructor <init>(Lio/github/etaflat/purge/PurgePanelView$32$1$1;ZLjava/lang/String;)V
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

    .line 1050
    iput-boolean p2, p0, Lio/github/etaflat/purge/PurgePanelView$32$1$1$1;->val$ok:Z

    iput-object p3, p0, Lio/github/etaflat/purge/PurgePanelView$32$1$1$1;->val$fileName:Ljava/lang/String;

    iput-object p1, p0, Lio/github/etaflat/purge/PurgePanelView$32$1$1$1;->this$3:Lio/github/etaflat/purge/PurgePanelView$32$1$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1052
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView$32$1$1$1;->this$3:Lio/github/etaflat/purge/PurgePanelView$32$1$1;

    iget-object v0, v0, Lio/github/etaflat/purge/PurgePanelView$32$1$1;->this$2:Lio/github/etaflat/purge/PurgePanelView$32$1;

    iget-object v0, v0, Lio/github/etaflat/purge/PurgePanelView$32$1;->this$1:Lio/github/etaflat/purge/PurgePanelView$32;

    iget-object v0, v0, Lio/github/etaflat/purge/PurgePanelView$32;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {v0}, Lio/github/etaflat/purge/PurgePanelView;->access$000(Lio/github/etaflat/purge/PurgePanelView;)Landroid/content/Context;

    move-result-object v0

    iget-boolean v1, p0, Lio/github/etaflat/purge/PurgePanelView$32$1$1$1;->val$ok:Z

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u5df2\u4fdd\u5b58 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView$32$1$1$1;->val$fileName:Ljava/lang/String;

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u5199\u5165\u5931\u8d25\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Lio/github/etaflat/purge/FileIO;->lastWriteError:Ljava/lang/String;

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method
