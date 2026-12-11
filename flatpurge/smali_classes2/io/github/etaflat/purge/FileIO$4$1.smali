.class Lio/github/etaflat/purge/FileIO$4$1;
.super Ljava/lang/Object;
.source "FileIO.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/etaflat/purge/FileIO$4;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/etaflat/purge/FileIO$4;

.field final synthetic val$callback:Lio/github/etaflat/purge/FileIO$WriteCallback;

.field final synthetic val$msg:Ljava/lang/String;

.field final synthetic val$ok:Z


# direct methods
.method constructor <init>(Lio/github/etaflat/purge/FileIO$4;Lio/github/etaflat/purge/FileIO$WriteCallback;ZLjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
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

    .line 351
    iput-object p2, p0, Lio/github/etaflat/purge/FileIO$4$1;->val$callback:Lio/github/etaflat/purge/FileIO$WriteCallback;

    iput-boolean p3, p0, Lio/github/etaflat/purge/FileIO$4$1;->val$ok:Z

    iput-object p4, p0, Lio/github/etaflat/purge/FileIO$4$1;->val$msg:Ljava/lang/String;

    iput-object p1, p0, Lio/github/etaflat/purge/FileIO$4$1;->this$0:Lio/github/etaflat/purge/FileIO$4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 353
    iget-object v0, p0, Lio/github/etaflat/purge/FileIO$4$1;->val$callback:Lio/github/etaflat/purge/FileIO$WriteCallback;

    iget-boolean v1, p0, Lio/github/etaflat/purge/FileIO$4$1;->val$ok:Z

    iget-object v2, p0, Lio/github/etaflat/purge/FileIO$4$1;->val$msg:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Lio/github/etaflat/purge/FileIO$WriteCallback;->onResult(ZLjava/lang/String;)V

    return-void
.end method
