.class Lio/github/etaflat/purge/PurgePanelView$38$1;
.super Ljava/lang/Object;
.source "PurgePanelView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/etaflat/purge/PurgePanelView$38;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/github/etaflat/purge/PurgePanelView$38;

.field final synthetic val$ok:Z

.field final synthetic val$show:Z


# direct methods
.method constructor <init>(Lio/github/etaflat/purge/PurgePanelView$38;ZZ)V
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

    .line 1222
    iput-boolean p2, p0, Lio/github/etaflat/purge/PurgePanelView$38$1;->val$ok:Z

    iput-boolean p3, p0, Lio/github/etaflat/purge/PurgePanelView$38$1;->val$show:Z

    iput-object p1, p0, Lio/github/etaflat/purge/PurgePanelView$38$1;->this$1:Lio/github/etaflat/purge/PurgePanelView$38;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1224
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView$38$1;->this$1:Lio/github/etaflat/purge/PurgePanelView$38;

    iget-object v0, v0, Lio/github/etaflat/purge/PurgePanelView$38;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {v0}, Lio/github/etaflat/purge/PurgePanelView;->access$000(Lio/github/etaflat/purge/PurgePanelView;)Landroid/content/Context;

    move-result-object v0

    .line 1225
    iget-boolean v1, p0, Lio/github/etaflat/purge/PurgePanelView$38$1;->val$ok:Z

    if-eqz v1, :cond_1

    iget-boolean v1, p0, Lio/github/etaflat/purge/PurgePanelView$38$1;->val$show:Z

    if-eqz v1, :cond_0

    const-string v1, "\u5df2\u6062\u590d\u684c\u9762\u56fe\u6807"

    goto :goto_0

    :cond_0
    const-string v1, "\u5df2\u9690\u85cf\u684c\u9762\u56fe\u6807"

    goto :goto_0

    :cond_1
    const-string v1, "\u64cd\u4f5c\u5931\u8d25\uff0c\u8bf7\u6388\u4e88 Root"

    :goto_0
    const/4 v2, 0x1

    .line 1224
    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 1226
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 1227
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView$38$1;->this$1:Lio/github/etaflat/purge/PurgePanelView$38;

    iget-object v0, v0, Lio/github/etaflat/purge/PurgePanelView$38;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    const/4 v1, 0x3

    invoke-static {v0, v1}, Lio/github/etaflat/purge/PurgePanelView;->access$100(Lio/github/etaflat/purge/PurgePanelView;I)V

    return-void
.end method
