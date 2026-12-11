.class Lio/github/etaflat/purge/FileIO$1$1;
.super Ljava/lang/Object;
.source "FileIO.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/etaflat/purge/FileIO$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/etaflat/purge/FileIO$1;

.field final synthetic val$callback:Lio/github/etaflat/purge/FileIO$ReadCallback;

.field final synthetic val$content:Ljava/lang/String;


# direct methods
.method constructor <init>(Lio/github/etaflat/purge/FileIO$1;Lio/github/etaflat/purge/FileIO$ReadCallback;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 132
    iput-object p2, p0, Lio/github/etaflat/purge/FileIO$1$1;->val$callback:Lio/github/etaflat/purge/FileIO$ReadCallback;

    iput-object p3, p0, Lio/github/etaflat/purge/FileIO$1$1;->val$content:Ljava/lang/String;

    iput-object p1, p0, Lio/github/etaflat/purge/FileIO$1$1;->this$0:Lio/github/etaflat/purge/FileIO$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 134
    iget-object v0, p0, Lio/github/etaflat/purge/FileIO$1$1;->val$callback:Lio/github/etaflat/purge/FileIO$ReadCallback;

    iget-object v1, p0, Lio/github/etaflat/purge/FileIO$1$1;->val$content:Ljava/lang/String;

    if-eqz v1, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    invoke-interface {v0, v1, v2}, Lio/github/etaflat/purge/FileIO$ReadCallback;->onResult(Ljava/lang/String;Z)V

    return-void
.end method
