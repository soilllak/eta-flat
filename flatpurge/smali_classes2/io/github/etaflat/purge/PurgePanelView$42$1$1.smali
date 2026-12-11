.class Lio/github/etaflat/purge/PurgePanelView$42$1$1;
.super Ljava/lang/Object;
.source "PurgePanelView.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/etaflat/purge/PurgePanelView$42$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lio/github/etaflat/purge/PurgePanelView$42$1;

.field final synthetic val$body:Ljava/lang/String;


# direct methods
.method constructor <init>(Lio/github/etaflat/purge/PurgePanelView$42$1;Ljava/lang/String;)V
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

    .line 1329
    iput-object p2, p0, Lio/github/etaflat/purge/PurgePanelView$42$1$1;->val$body:Ljava/lang/String;

    iput-object p1, p0, Lio/github/etaflat/purge/PurgePanelView$42$1$1;->this$2:Lio/github/etaflat/purge/PurgePanelView$42$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 1330
    iget-object p1, p0, Lio/github/etaflat/purge/PurgePanelView$42$1$1;->this$2:Lio/github/etaflat/purge/PurgePanelView$42$1;

    iget-object p1, p1, Lio/github/etaflat/purge/PurgePanelView$42$1;->this$1:Lio/github/etaflat/purge/PurgePanelView$42;

    iget-object p1, p1, Lio/github/etaflat/purge/PurgePanelView$42;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    iget-object p2, p0, Lio/github/etaflat/purge/PurgePanelView$42$1$1;->val$body:Ljava/lang/String;

    const-string v0, "\u5df2\u590d\u5236"

    invoke-static {p1, p2, v0}, Lio/github/etaflat/purge/PurgePanelView;->access$4400(Lio/github/etaflat/purge/PurgePanelView;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
