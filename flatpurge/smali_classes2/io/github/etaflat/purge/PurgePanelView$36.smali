.class Lio/github/etaflat/purge/PurgePanelView$36;
.super Ljava/lang/Object;
.source "PurgePanelView.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/etaflat/purge/PurgePanelView;->confirmToggleLauncherIcon()V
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

    .line 1202
    iput-object p1, p0, Lio/github/etaflat/purge/PurgePanelView$36;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1203
    iget-object p1, p0, Lio/github/etaflat/purge/PurgePanelView$36;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lio/github/etaflat/purge/PurgePanelView;->access$4500(Lio/github/etaflat/purge/PurgePanelView;Z)V

    return-void
.end method
