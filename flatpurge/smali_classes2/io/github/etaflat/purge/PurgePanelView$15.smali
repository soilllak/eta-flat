.class Lio/github/etaflat/purge/PurgePanelView$15;
.super Ljava/lang/Object;
.source "PurgePanelView.java"

# interfaces
.implements Lio/github/etaflat/purge/FilePicker$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/etaflat/purge/PurgePanelView;->pickAndImportSkill()V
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

    .line 581
    iput-object p1, p0, Lio/github/etaflat/purge/PurgePanelView$15;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel()V
    .locals 0

    return-void
.end method

.method public onPicked(Landroid/net/Uri;Ljava/lang/String;)V
    .locals 3

    .line 583
    iget-object p2, p0, Lio/github/etaflat/purge/PurgePanelView$15;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {p2}, Lio/github/etaflat/purge/PurgePanelView;->access$000(Lio/github/etaflat/purge/PurgePanelView;)Landroid/content/Context;

    move-result-object p2

    invoke-static {p2, p1}, Lio/github/etaflat/purge/FilePicker;->resolveDisplayName(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p2

    .line 584
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView$15;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {v0}, Lio/github/etaflat/purge/PurgePanelView;->access$000(Lio/github/etaflat/purge/PurgePanelView;)Landroid/content/Context;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u6b63\u5728\u89e3\u538b\u5e76\u5b89\u88c5 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\u2026"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 585
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lio/github/etaflat/purge/PurgePanelView$15$1;

    invoke-direct {v1, p0, p1, p2}, Lio/github/etaflat/purge/PurgePanelView$15$1;-><init>(Lio/github/etaflat/purge/PurgePanelView$15;Landroid/net/Uri;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 595
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method
