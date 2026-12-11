.class Lio/github/etaflat/purge/PurgePanelView$32$1;
.super Ljava/lang/Object;
.source "PurgePanelView.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/etaflat/purge/PurgePanelView$32;->onResult(Ljava/lang/String;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/github/etaflat/purge/PurgePanelView$32;

.field final synthetic val$backupFirst:Z

.field final synthetic val$et:Landroid/widget/EditText;

.field final synthetic val$fileName:Ljava/lang/String;


# direct methods
.method constructor <init>(Lio/github/etaflat/purge/PurgePanelView$32;Landroid/widget/EditText;ZLjava/lang/String;)V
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

    .line 1043
    iput-object p2, p0, Lio/github/etaflat/purge/PurgePanelView$32$1;->val$et:Landroid/widget/EditText;

    iput-boolean p3, p0, Lio/github/etaflat/purge/PurgePanelView$32$1;->val$backupFirst:Z

    iput-object p4, p0, Lio/github/etaflat/purge/PurgePanelView$32$1;->val$fileName:Ljava/lang/String;

    iput-object p1, p0, Lio/github/etaflat/purge/PurgePanelView$32$1;->this$1:Lio/github/etaflat/purge/PurgePanelView$32;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .line 1045
    iget-object p1, p0, Lio/github/etaflat/purge/PurgePanelView$32$1;->val$et:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1046
    new-instance p2, Ljava/lang/Thread;

    new-instance v0, Lio/github/etaflat/purge/PurgePanelView$32$1$1;

    iget-boolean v1, p0, Lio/github/etaflat/purge/PurgePanelView$32$1;->val$backupFirst:Z

    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView$32$1;->val$fileName:Ljava/lang/String;

    invoke-direct {v0, p0, v1, v2, p1}, Lio/github/etaflat/purge/PurgePanelView$32$1$1;-><init>(Lio/github/etaflat/purge/PurgePanelView$32$1;ZLjava/lang/String;Ljava/lang/String;)V

    invoke-direct {p2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1056
    invoke-virtual {p2}, Ljava/lang/Thread;->start()V

    return-void
.end method
