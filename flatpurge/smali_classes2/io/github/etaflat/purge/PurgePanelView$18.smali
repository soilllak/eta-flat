.class Lio/github/etaflat/purge/PurgePanelView$18;
.super Ljava/lang/Object;
.source "PurgePanelView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/etaflat/purge/PurgePanelView;->buildDiagTab()V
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

    .line 623
    iput-object p1, p0, Lio/github/etaflat/purge/PurgePanelView$18;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 625
    iget-object p1, p0, Lio/github/etaflat/purge/PurgePanelView$18;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {p1}, Lio/github/etaflat/purge/PurgePanelView;->access$000(Lio/github/etaflat/purge/PurgePanelView;)Landroid/content/Context;

    move-result-object p1

    new-instance v0, Lio/github/etaflat/purge/PurgePanelView$18$1;

    invoke-direct {v0, p0}, Lio/github/etaflat/purge/PurgePanelView$18$1;-><init>(Lio/github/etaflat/purge/PurgePanelView$18;)V

    invoke-static {p1, v0}, Lio/github/etaflat/purge/FileIO;->exportDiagAsync(Landroid/content/Context;Lio/github/etaflat/purge/FileIO$WriteCallback;)V

    return-void
.end method
