.class Lio/github/etaflat/purge/FileIO$2;
.super Ljava/lang/Object;
.source "FileIO.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/etaflat/purge/FileIO;->writeFileAsync(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lio/github/etaflat/purge/FileIO$WriteCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$callback:Lio/github/etaflat/purge/FileIO$WriteCallback;

.field final synthetic val$content:Ljava/lang/String;

.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$fileName:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lio/github/etaflat/purge/FileIO$WriteCallback;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 303
    iput-object p1, p0, Lio/github/etaflat/purge/FileIO$2;->val$ctx:Landroid/content/Context;

    iput-object p2, p0, Lio/github/etaflat/purge/FileIO$2;->val$fileName:Ljava/lang/String;

    iput-object p3, p0, Lio/github/etaflat/purge/FileIO$2;->val$content:Ljava/lang/String;

    iput-object p4, p0, Lio/github/etaflat/purge/FileIO$2;->val$callback:Lio/github/etaflat/purge/FileIO$WriteCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 305
    iget-object v0, p0, Lio/github/etaflat/purge/FileIO$2;->val$ctx:Landroid/content/Context;

    iget-object v1, p0, Lio/github/etaflat/purge/FileIO$2;->val$fileName:Ljava/lang/String;

    iget-object v2, p0, Lio/github/etaflat/purge/FileIO$2;->val$content:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lio/github/etaflat/purge/FileIO;->writeFileSync(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 306
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u5df2\u4fdd\u5b58 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lio/github/etaflat/purge/FileIO$2;->val$fileName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lio/github/etaflat/purge/FileIO$2;->val$content:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " B)"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 307
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u5199\u5165 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lio/github/etaflat/purge/FileIO$2;->val$fileName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " \u5931\u8d25"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 308
    :goto_0
    new-instance v2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v3, Lio/github/etaflat/purge/FileIO$2$1;

    iget-object v4, p0, Lio/github/etaflat/purge/FileIO$2;->val$callback:Lio/github/etaflat/purge/FileIO$WriteCallback;

    invoke-direct {v3, p0, v4, v0, v1}, Lio/github/etaflat/purge/FileIO$2$1;-><init>(Lio/github/etaflat/purge/FileIO$2;Lio/github/etaflat/purge/FileIO$WriteCallback;ZLjava/lang/String;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
