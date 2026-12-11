.class Lio/github/etaflat/purge/PurgePanelView$22;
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

    .line 671
    iput-object p1, p0, Lio/github/etaflat/purge/PurgePanelView$22;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 672
    iget-object p1, p0, Lio/github/etaflat/purge/PurgePanelView$22;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    const-string v0, "prompt-before.json"

    invoke-static {p1, v0}, Lio/github/etaflat/purge/PurgePanelView;->access$2100(Lio/github/etaflat/purge/PurgePanelView;Ljava/lang/String;)V

    return-void
.end method
