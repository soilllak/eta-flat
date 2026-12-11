.class Lio/github/etaflat/purge/PurgePanelView$39$1;
.super Ljava/lang/Object;
.source "PurgePanelView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/etaflat/purge/PurgePanelView$39;->onPicked(Landroid/net/Uri;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/github/etaflat/purge/PurgePanelView$39;

.field final synthetic val$targetName:Ljava/lang/String;

.field final synthetic val$uri:Landroid/net/Uri;


# direct methods
.method constructor <init>(Lio/github/etaflat/purge/PurgePanelView$39;Landroid/net/Uri;Ljava/lang/String;)V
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

    .line 1237
    iput-object p2, p0, Lio/github/etaflat/purge/PurgePanelView$39$1;->val$uri:Landroid/net/Uri;

    iput-object p3, p0, Lio/github/etaflat/purge/PurgePanelView$39$1;->val$targetName:Ljava/lang/String;

    iput-object p1, p0, Lio/github/etaflat/purge/PurgePanelView$39$1;->this$1:Lio/github/etaflat/purge/PurgePanelView$39;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 1239
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView$39$1;->this$1:Lio/github/etaflat/purge/PurgePanelView$39;

    iget-object v0, v0, Lio/github/etaflat/purge/PurgePanelView$39;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {v0}, Lio/github/etaflat/purge/PurgePanelView;->access$000(Lio/github/etaflat/purge/PurgePanelView;)Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView$39$1;->val$uri:Landroid/net/Uri;

    invoke-static {v0, v1}, Lio/github/etaflat/purge/FilePicker;->readText(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1240
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 1246
    :cond_0
    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView$39$1;->this$1:Lio/github/etaflat/purge/PurgePanelView$39;

    iget-object v1, v1, Lio/github/etaflat/purge/PurgePanelView$39;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {v1}, Lio/github/etaflat/purge/PurgePanelView;->access$000(Lio/github/etaflat/purge/PurgePanelView;)Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView$39$1;->val$targetName:Ljava/lang/String;

    invoke-static {v1, v2}, Lio/github/etaflat/purge/FileIO;->backup(Landroid/content/Context;Ljava/lang/String;)V

    .line 1247
    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView$39$1;->this$1:Lio/github/etaflat/purge/PurgePanelView$39;

    iget-object v1, v1, Lio/github/etaflat/purge/PurgePanelView$39;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {v1}, Lio/github/etaflat/purge/PurgePanelView;->access$000(Lio/github/etaflat/purge/PurgePanelView;)Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView$39$1;->val$targetName:Ljava/lang/String;

    invoke-static {v1, v2, v0}, Lio/github/etaflat/purge/FileIO;->writeFileSync(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    .line 1248
    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView$39$1;->this$1:Lio/github/etaflat/purge/PurgePanelView$39;

    iget-object v1, v1, Lio/github/etaflat/purge/PurgePanelView$39;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    new-instance v2, Lio/github/etaflat/purge/PurgePanelView$39$1$2;

    iget-object v3, p0, Lio/github/etaflat/purge/PurgePanelView$39$1;->val$targetName:Ljava/lang/String;

    invoke-direct {v2, p0, v0, v3}, Lio/github/etaflat/purge/PurgePanelView$39$1$2;-><init>(Lio/github/etaflat/purge/PurgePanelView$39$1;ZLjava/lang/String;)V

    invoke-virtual {v1, v2}, Lio/github/etaflat/purge/PurgePanelView;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 1241
    :cond_1
    :goto_0
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView$39$1;->this$1:Lio/github/etaflat/purge/PurgePanelView$39;

    iget-object v0, v0, Lio/github/etaflat/purge/PurgePanelView$39;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    new-instance v1, Lio/github/etaflat/purge/PurgePanelView$39$1$1;

    invoke-direct {v1, p0}, Lio/github/etaflat/purge/PurgePanelView$39$1$1;-><init>(Lio/github/etaflat/purge/PurgePanelView$39$1;)V

    invoke-virtual {v0, v1}, Lio/github/etaflat/purge/PurgePanelView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
