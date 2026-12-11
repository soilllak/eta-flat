.class Lio/github/etaflat/purge/PurgePanelView$32$1$1;
.super Ljava/lang/Object;
.source "PurgePanelView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/etaflat/purge/PurgePanelView$32$1;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lio/github/etaflat/purge/PurgePanelView$32$1;

.field final synthetic val$backupFirst:Z

.field final synthetic val$fileName:Ljava/lang/String;

.field final synthetic val$text:Ljava/lang/String;


# direct methods
.method constructor <init>(Lio/github/etaflat/purge/PurgePanelView$32$1;ZLjava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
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

    .line 1046
    iput-boolean p2, p0, Lio/github/etaflat/purge/PurgePanelView$32$1$1;->val$backupFirst:Z

    iput-object p3, p0, Lio/github/etaflat/purge/PurgePanelView$32$1$1;->val$fileName:Ljava/lang/String;

    iput-object p4, p0, Lio/github/etaflat/purge/PurgePanelView$32$1$1;->val$text:Ljava/lang/String;

    iput-object p1, p0, Lio/github/etaflat/purge/PurgePanelView$32$1$1;->this$2:Lio/github/etaflat/purge/PurgePanelView$32$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 1048
    iget-boolean v0, p0, Lio/github/etaflat/purge/PurgePanelView$32$1$1;->val$backupFirst:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView$32$1$1;->this$2:Lio/github/etaflat/purge/PurgePanelView$32$1;

    iget-object v0, v0, Lio/github/etaflat/purge/PurgePanelView$32$1;->this$1:Lio/github/etaflat/purge/PurgePanelView$32;

    iget-object v0, v0, Lio/github/etaflat/purge/PurgePanelView$32;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {v0}, Lio/github/etaflat/purge/PurgePanelView;->access$000(Lio/github/etaflat/purge/PurgePanelView;)Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView$32$1$1;->val$fileName:Ljava/lang/String;

    invoke-static {v0, v1}, Lio/github/etaflat/purge/FileIO;->backup(Landroid/content/Context;Ljava/lang/String;)V

    .line 1049
    :cond_0
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView$32$1$1;->this$2:Lio/github/etaflat/purge/PurgePanelView$32$1;

    iget-object v0, v0, Lio/github/etaflat/purge/PurgePanelView$32$1;->this$1:Lio/github/etaflat/purge/PurgePanelView$32;

    iget-object v0, v0, Lio/github/etaflat/purge/PurgePanelView$32;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {v0}, Lio/github/etaflat/purge/PurgePanelView;->access$000(Lio/github/etaflat/purge/PurgePanelView;)Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView$32$1$1;->val$fileName:Ljava/lang/String;

    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView$32$1$1;->val$text:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lio/github/etaflat/purge/FileIO;->writeFileSync(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    .line 1050
    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView$32$1$1;->this$2:Lio/github/etaflat/purge/PurgePanelView$32$1;

    iget-object v1, v1, Lio/github/etaflat/purge/PurgePanelView$32$1;->this$1:Lio/github/etaflat/purge/PurgePanelView$32;

    iget-object v1, v1, Lio/github/etaflat/purge/PurgePanelView$32;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    new-instance v2, Lio/github/etaflat/purge/PurgePanelView$32$1$1$1;

    iget-object v3, p0, Lio/github/etaflat/purge/PurgePanelView$32$1$1;->val$fileName:Ljava/lang/String;

    invoke-direct {v2, p0, v0, v3}, Lio/github/etaflat/purge/PurgePanelView$32$1$1$1;-><init>(Lio/github/etaflat/purge/PurgePanelView$32$1$1;ZLjava/lang/String;)V

    invoke-virtual {v1, v2}, Lio/github/etaflat/purge/PurgePanelView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
