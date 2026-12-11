.class Lio/github/etaflat/purge/PurgePanelView$39$1$1;
.super Ljava/lang/Object;
.source "PurgePanelView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/etaflat/purge/PurgePanelView$39$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lio/github/etaflat/purge/PurgePanelView$39$1;


# direct methods
.method constructor <init>(Lio/github/etaflat/purge/PurgePanelView$39$1;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1241
    iput-object p1, p0, Lio/github/etaflat/purge/PurgePanelView$39$1$1;->this$2:Lio/github/etaflat/purge/PurgePanelView$39$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1242
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView$39$1$1;->this$2:Lio/github/etaflat/purge/PurgePanelView$39$1;

    iget-object v0, v0, Lio/github/etaflat/purge/PurgePanelView$39$1;->this$1:Lio/github/etaflat/purge/PurgePanelView$39;

    iget-object v0, v0, Lio/github/etaflat/purge/PurgePanelView$39;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {v0}, Lio/github/etaflat/purge/PurgePanelView;->access$000(Lio/github/etaflat/purge/PurgePanelView;)Landroid/content/Context;

    move-result-object v0

    const-string v1, "\u8bfb\u53d6\u5931\u8d25\u6216\u6587\u4ef6\u4e3a\u7a7a"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method
