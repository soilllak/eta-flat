.class Lio/github/etaflat/purge/PurgePanelView$26;
.super Ljava/lang/Object;
.source "PurgePanelView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/etaflat/purge/PurgePanelView;->buildSettingsTab()V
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

    .line 931
    iput-object p1, p0, Lio/github/etaflat/purge/PurgePanelView$26;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 932
    iget-object p1, p0, Lio/github/etaflat/purge/PurgePanelView$26;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    const-string v0, "\u66f4\u65b0\u6e90 URL\uff08\u6307\u5411\u9759\u6001 version.json\uff09"

    const/4 v1, 0x0

    const-string v2, "update_url.txt"

    invoke-static {p1, v2, v0, v1}, Lio/github/etaflat/purge/PurgePanelView;->access$2400(Lio/github/etaflat/purge/PurgePanelView;Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method
