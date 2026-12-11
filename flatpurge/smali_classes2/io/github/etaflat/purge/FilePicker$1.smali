.class Lio/github/etaflat/purge/FilePicker$1;
.super Ljava/lang/Object;
.source "FilePicker.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/etaflat/purge/FilePicker;->notifyCancel()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$cb:Lio/github/etaflat/purge/FilePicker$Callback;


# direct methods
.method constructor <init>(Lio/github/etaflat/purge/FilePicker$Callback;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 147
    iput-object p1, p0, Lio/github/etaflat/purge/FilePicker$1;->val$cb:Lio/github/etaflat/purge/FilePicker$Callback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 148
    iget-object v0, p0, Lio/github/etaflat/purge/FilePicker$1;->val$cb:Lio/github/etaflat/purge/FilePicker$Callback;

    invoke-interface {v0}, Lio/github/etaflat/purge/FilePicker$Callback;->onCancel()V

    return-void
.end method
