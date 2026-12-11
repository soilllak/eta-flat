.class Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch$1;
.super Ljava/lang/Object;
.source "PurgePanelView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;-><init>(Landroid/content/Context;Lio/github/etaflat/purge/ColorOSStyle;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;


# direct methods
.method constructor <init>(Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1651
    iput-object p1, p0, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch$1;->this$0:Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 1653
    iget-object p1, p0, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch$1;->this$0:Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    invoke-static {p1}, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;->access$4700(Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-static {p1, v0}, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;->access$4702(Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;Z)Z

    .line 1654
    iget-object p1, p0, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch$1;->this$0:Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    invoke-static {p1}, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;->access$4800(Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;)V

    return-void
.end method
