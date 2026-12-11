.class Lio/github/etaflat/purge/PlainHook$6;
.super Ljava/lang/Object;
.source "PlainHook.java"

# interfaces
.implements Landroid/os/MessageQueue$IdleHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/etaflat/purge/PlainHook;->scheduleClientVersion(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private attempts:I

.field final synthetic val$pkg:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 119
    iput-object p1, p0, Lio/github/etaflat/purge/PlainHook$6;->val$pkg:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public queueIdle()Z
    .locals 3

    .line 122
    iget-object v0, p0, Lio/github/etaflat/purge/PlainHook$6;->val$pkg:Ljava/lang/String;

    invoke-static {v0}, Lio/github/etaflat/purge/PlainHook;->access$000(Ljava/lang/String;)V

    .line 123
    iget v0, p0, Lio/github/etaflat/purge/PlainHook$6;->attempts:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lio/github/etaflat/purge/PlainHook$6;->attempts:I

    const/4 v2, 0x3

    if-ge v0, v2, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    return v0
.end method
