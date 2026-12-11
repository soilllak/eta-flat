.class Lio/github/etaflat/purge/PurgePanelView$47;
.super Ljava/lang/Object;
.source "PurgePanelView.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/etaflat/purge/PurgePanelView;->maybeShowDisclaimer()V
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

    .line 1457
    iput-object p1, p0, Lio/github/etaflat/purge/PurgePanelView$47;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1459
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 1460
    iget-object p1, p0, Lio/github/etaflat/purge/PurgePanelView$47;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {p1}, Lio/github/etaflat/purge/PurgePanelView;->access$000(Lio/github/etaflat/purge/PurgePanelView;)Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lio/github/etaflat/purge/FileIO;->isInEtaProcess(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    .line 1461
    :try_start_0
    invoke-static {p1}, Ljava/lang/System;->exit(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method
