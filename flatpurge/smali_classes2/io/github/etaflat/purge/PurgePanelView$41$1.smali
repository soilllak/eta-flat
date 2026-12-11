.class Lio/github/etaflat/purge/PurgePanelView$41$1;
.super Ljava/lang/Object;
.source "PurgePanelView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/etaflat/purge/PurgePanelView$41;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/github/etaflat/purge/PurgePanelView$41;

.field final synthetic val$out:Ljava/lang/String;


# direct methods
.method constructor <init>(Lio/github/etaflat/purge/PurgePanelView$41;Ljava/lang/String;)V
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

    .line 1289
    iput-object p2, p0, Lio/github/etaflat/purge/PurgePanelView$41$1;->val$out:Ljava/lang/String;

    iput-object p1, p0, Lio/github/etaflat/purge/PurgePanelView$41$1;->this$1:Lio/github/etaflat/purge/PurgePanelView$41;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1291
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView$41$1;->this$1:Lio/github/etaflat/purge/PurgePanelView$41;

    iget-object v1, v1, Lio/github/etaflat/purge/PurgePanelView$41;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {v1}, Lio/github/etaflat/purge/PurgePanelView;->access$000(Lio/github/etaflat/purge/PurgePanelView;)Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "\u4e00\u952e\u4f53\u68c0"

    .line 1292
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView$41$1;->val$out:Ljava/lang/String;

    .line 1293
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lio/github/etaflat/purge/PurgePanelView$41$1$2;

    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView$41$1;->val$out:Ljava/lang/String;

    invoke-direct {v1, p0, v2}, Lio/github/etaflat/purge/PurgePanelView$41$1$2;-><init>(Lio/github/etaflat/purge/PurgePanelView$41$1;Ljava/lang/String;)V

    .line 1294
    const-string v2, "\u590d\u5236\u7ed3\u679c"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lio/github/etaflat/purge/PurgePanelView$41$1$1;

    invoke-direct {v1, p0}, Lio/github/etaflat/purge/PurgePanelView$41$1$1;-><init>(Lio/github/etaflat/purge/PurgePanelView$41$1;)V

    .line 1297
    const-string v2, "\u8865\u9f50\u6587\u4ef6"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u5173\u95ed"

    const/4 v2, 0x0

    .line 1300
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1301
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method
