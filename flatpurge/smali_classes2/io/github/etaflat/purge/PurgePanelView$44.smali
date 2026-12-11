.class Lio/github/etaflat/purge/PurgePanelView$44;
.super Ljava/lang/Object;
.source "PurgePanelView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/etaflat/purge/PurgePanelView;->runBootstrap()V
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

    .line 1368
    iput-object p1, p0, Lio/github/etaflat/purge/PurgePanelView$44;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1372
    :try_start_0
    const-string v0, "io.github.etaflat.purge.Bootstrap"

    const-class v1, Lio/github/etaflat/purge/PurgePanelView;

    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v0, v2, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 1373
    const-string v1, "ensure"

    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 1374
    const-string v0, "\u5df2\u8865\u9f50\u7f3a\u5931\u6587\u4ef6\uff08\u5df2\u6709\u5185\u5bb9\u672a\u6539\u52a8\uff09"
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 1376
    :catchall_0
    const-string v0, "\u4ec5\u5728 Eta Flat \u5bbf\u4e3b\u5185\u652f\u6301\u4e00\u952e\u81ea\u4e3e\uff08\u6216\u8bf7\u91cd\u542f\u4e00\u6b21\u5bbf\u4e3b\u89e6\u53d1\u81ea\u52a8\u8865\u9f50\uff09"

    .line 1379
    :goto_0
    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView$44;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    new-instance v2, Lio/github/etaflat/purge/PurgePanelView$44$1;

    invoke-direct {v2, p0, v0}, Lio/github/etaflat/purge/PurgePanelView$44$1;-><init>(Lio/github/etaflat/purge/PurgePanelView$44;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lio/github/etaflat/purge/PurgePanelView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
