.class Lio/github/etaflat/purge/FileIO$1;
.super Ljava/lang/Object;
.source "FileIO.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/etaflat/purge/FileIO;->readFileAsync(Landroid/content/Context;Ljava/lang/String;Lio/github/etaflat/purge/FileIO$ReadCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$callback:Lio/github/etaflat/purge/FileIO$ReadCallback;

.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$fileName:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;Lio/github/etaflat/purge/FileIO$ReadCallback;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 129
    iput-object p1, p0, Lio/github/etaflat/purge/FileIO$1;->val$ctx:Landroid/content/Context;

    iput-object p2, p0, Lio/github/etaflat/purge/FileIO$1;->val$fileName:Ljava/lang/String;

    iput-object p3, p0, Lio/github/etaflat/purge/FileIO$1;->val$callback:Lio/github/etaflat/purge/FileIO$ReadCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 131
    iget-object v0, p0, Lio/github/etaflat/purge/FileIO$1;->val$ctx:Landroid/content/Context;

    iget-object v1, p0, Lio/github/etaflat/purge/FileIO$1;->val$fileName:Ljava/lang/String;

    invoke-static {v0, v1}, Lio/github/etaflat/purge/FileIO;->readFileSync(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 132
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v2, Lio/github/etaflat/purge/FileIO$1$1;

    iget-object v3, p0, Lio/github/etaflat/purge/FileIO$1;->val$callback:Lio/github/etaflat/purge/FileIO$ReadCallback;

    invoke-direct {v2, p0, v3, v0}, Lio/github/etaflat/purge/FileIO$1$1;-><init>(Lio/github/etaflat/purge/FileIO$1;Lio/github/etaflat/purge/FileIO$ReadCallback;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
