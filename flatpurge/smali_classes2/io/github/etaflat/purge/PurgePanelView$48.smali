.class Lio/github/etaflat/purge/PurgePanelView$48;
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

    .line 1447
    iput-object p1, p0, Lio/github/etaflat/purge/PurgePanelView$48;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 1449
    new-instance p2, Ljava/lang/Thread;

    new-instance v0, Lio/github/etaflat/purge/PurgePanelView$48$1;

    invoke-direct {v0, p0}, Lio/github/etaflat/purge/PurgePanelView$48$1;-><init>(Lio/github/etaflat/purge/PurgePanelView$48;)V

    invoke-direct {p2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1453
    invoke-virtual {p2}, Ljava/lang/Thread;->start()V

    .line 1454
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method
