.class Lio/github/etaflat/purge/PurgePanelView$45$1;
.super Ljava/lang/Object;
.source "PurgePanelView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/etaflat/purge/PurgePanelView$45;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/github/etaflat/purge/PurgePanelView$45;

.field final synthetic val$pkg:Ljava/lang/String;


# direct methods
.method constructor <init>(Lio/github/etaflat/purge/PurgePanelView$45;Ljava/lang/String;)V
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

    .line 1391
    iput-object p2, p0, Lio/github/etaflat/purge/PurgePanelView$45$1;->val$pkg:Ljava/lang/String;

    iput-object p1, p0, Lio/github/etaflat/purge/PurgePanelView$45$1;->this$1:Lio/github/etaflat/purge/PurgePanelView$45;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1393
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "am force-stop "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView$45$1;->val$pkg:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lio/github/etaflat/purge/FileIO;->suSync(Ljava/lang/String;)Lio/github/etaflat/purge/FileIO$SuResult;

    .line 1394
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "monkey -p "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView$45$1;->val$pkg:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " -c android.intent.category.LAUNCHER 1"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lio/github/etaflat/purge/FileIO;->suSync(Ljava/lang/String;)Lio/github/etaflat/purge/FileIO$SuResult;

    .line 1395
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView$45$1;->this$1:Lio/github/etaflat/purge/PurgePanelView$45;

    iget-object v0, v0, Lio/github/etaflat/purge/PurgePanelView$45;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    new-instance v1, Lio/github/etaflat/purge/PurgePanelView$45$1$1;

    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView$45$1;->val$pkg:Ljava/lang/String;

    invoke-direct {v1, p0, v2}, Lio/github/etaflat/purge/PurgePanelView$45$1$1;-><init>(Lio/github/etaflat/purge/PurgePanelView$45$1;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lio/github/etaflat/purge/PurgePanelView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
