.class Lio/github/etaflat/purge/PurgePanelView$39;
.super Ljava/lang/Object;
.source "PurgePanelView.java"

# interfaces
.implements Lio/github/etaflat/purge/FilePicker$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/etaflat/purge/PurgePanelView;->pickAndImport(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/etaflat/purge/PurgePanelView;

.field final synthetic val$targetName:Ljava/lang/String;


# direct methods
.method constructor <init>(Lio/github/etaflat/purge/PurgePanelView;Ljava/lang/String;)V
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

    .line 1235
    iput-object p2, p0, Lio/github/etaflat/purge/PurgePanelView$39;->val$targetName:Ljava/lang/String;

    iput-object p1, p0, Lio/github/etaflat/purge/PurgePanelView$39;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel()V
    .locals 0

    return-void
.end method

.method public onPicked(Landroid/net/Uri;Ljava/lang/String;)V
    .locals 2

    .line 1237
    new-instance p2, Ljava/lang/Thread;

    new-instance v0, Lio/github/etaflat/purge/PurgePanelView$39$1;

    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView$39;->val$targetName:Ljava/lang/String;

    invoke-direct {v0, p0, p1, v1}, Lio/github/etaflat/purge/PurgePanelView$39$1;-><init>(Lio/github/etaflat/purge/PurgePanelView$39;Landroid/net/Uri;Ljava/lang/String;)V

    invoke-direct {p2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1255
    invoke-virtual {p2}, Ljava/lang/Thread;->start()V

    return-void
.end method
