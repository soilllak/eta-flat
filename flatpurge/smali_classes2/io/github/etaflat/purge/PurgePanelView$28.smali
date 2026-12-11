.class Lio/github/etaflat/purge/PurgePanelView$28;
.super Ljava/lang/Object;
.source "PurgePanelView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/etaflat/purge/PurgePanelView;->createFileActionRow(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/etaflat/purge/PurgePanelView;

.field final synthetic val$fileName:Ljava/lang/String;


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

    .line 965
    iput-object p2, p0, Lio/github/etaflat/purge/PurgePanelView$28;->val$fileName:Ljava/lang/String;

    iput-object p1, p0, Lio/github/etaflat/purge/PurgePanelView$28;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 966
    iget-object p1, p0, Lio/github/etaflat/purge/PurgePanelView$28;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView$28;->val$fileName:Ljava/lang/String;

    const/4 v1, 0x1

    invoke-static {p1, v0, v0, v1}, Lio/github/etaflat/purge/PurgePanelView;->access$2400(Lio/github/etaflat/purge/PurgePanelView;Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method
