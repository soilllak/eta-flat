.class Lio/github/etaflat/purge/PurgePanelView$30;
.super Ljava/lang/Object;
.source "PurgePanelView.java"

# interfaces
.implements Lio/github/etaflat/purge/FileIO$ReadCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/etaflat/purge/PurgePanelView;->loadCurrentConfig()V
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

    .line 983
    iput-object p1, p0, Lio/github/etaflat/purge/PurgePanelView$30;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResult(Ljava/lang/String;Z)V
    .locals 3

    if-eqz p2, :cond_0

    if-eqz p1, :cond_0

    goto :goto_0

    .line 985
    :cond_0
    const-string p1, "{}"

    .line 986
    :goto_0
    iget-object p2, p0, Lio/github/etaflat/purge/PurgePanelView$30;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {p2}, Lio/github/etaflat/purge/PurgePanelView;->access$2800(Lio/github/etaflat/purge/PurgePanelView;)Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    move-result-object p2

    const-string v0, "sensitive"

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Lio/github/etaflat/purge/PurgePanelView;->access$2700(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {p2, v0}, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;->setChecked(Z)V

    .line 987
    iget-object p2, p0, Lio/github/etaflat/purge/PurgePanelView$30;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {p2}, Lio/github/etaflat/purge/PurgePanelView;->access$2900(Lio/github/etaflat/purge/PurgePanelView;)Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    move-result-object p2

    const-string v0, "enabled"

    invoke-static {p1, v0, v1}, Lio/github/etaflat/purge/PurgePanelView;->access$2700(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {p2, v0}, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;->setChecked(Z)V

    .line 988
    iget-object p2, p0, Lio/github/etaflat/purge/PurgePanelView$30;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {p2}, Lio/github/etaflat/purge/PurgePanelView;->access$3000(Lio/github/etaflat/purge/PurgePanelView;)Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    move-result-object p2

    const-string v0, "unavailable"

    invoke-static {p1, v0, v1}, Lio/github/etaflat/purge/PurgePanelView;->access$2700(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {p2, v0}, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;->setChecked(Z)V

    .line 989
    iget-object p2, p0, Lio/github/etaflat/purge/PurgePanelView$30;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {p2}, Lio/github/etaflat/purge/PurgePanelView;->access$3100(Lio/github/etaflat/purge/PurgePanelView;)Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    move-result-object p2

    const-string v0, "inject"

    invoke-static {p1, v0, v1}, Lio/github/etaflat/purge/PurgePanelView;->access$2700(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {p2, v0}, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;->setChecked(Z)V

    .line 990
    iget-object p2, p0, Lio/github/etaflat/purge/PurgePanelView$30;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {p2}, Lio/github/etaflat/purge/PurgePanelView;->access$3200(Lio/github/etaflat/purge/PurgePanelView;)Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    move-result-object p2

    const-string v0, "contentFilter"

    invoke-static {p1, v0, v1}, Lio/github/etaflat/purge/PurgePanelView;->access$2700(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {p2, v0}, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;->setChecked(Z)V

    .line 991
    iget-object p2, p0, Lio/github/etaflat/purge/PurgePanelView$30;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {p2}, Lio/github/etaflat/purge/PurgePanelView;->access$3300(Lio/github/etaflat/purge/PurgePanelView;)Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    move-result-object p2

    const-string v0, "unredact"

    invoke-static {p1, v0, v1}, Lio/github/etaflat/purge/PurgePanelView;->access$2700(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {p2, v0}, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;->setChecked(Z)V

    .line 992
    iget-object p2, p0, Lio/github/etaflat/purge/PurgePanelView$30;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {p2}, Lio/github/etaflat/purge/PurgePanelView;->access$3400(Lio/github/etaflat/purge/PurgePanelView;)Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    move-result-object p2

    const-string v0, "neutralizeRefusal"

    invoke-static {p1, v0, v1}, Lio/github/etaflat/purge/PurgePanelView;->access$2700(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {p2, v0}, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;->setChecked(Z)V

    .line 993
    iget-object p2, p0, Lio/github/etaflat/purge/PurgePanelView$30;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {p2}, Lio/github/etaflat/purge/PurgePanelView;->access$3500(Lio/github/etaflat/purge/PurgePanelView;)Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    move-result-object p2

    const-string v0, "patchTools"

    invoke-static {p1, v0, v1}, Lio/github/etaflat/purge/PurgePanelView;->access$2700(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {p2, v0}, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;->setChecked(Z)V

    .line 994
    iget-object p2, p0, Lio/github/etaflat/purge/PurgePanelView$30;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {p2}, Lio/github/etaflat/purge/PurgePanelView;->access$3600(Lio/github/etaflat/purge/PurgePanelView;)Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    move-result-object p2

    const-string v0, "killReasoning"

    const/4 v2, 0x0

    invoke-static {p1, v0, v2}, Lio/github/etaflat/purge/PurgePanelView;->access$2700(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {p2, v0}, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;->setChecked(Z)V

    .line 995
    iget-object p2, p0, Lio/github/etaflat/purge/PurgePanelView$30;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {p2}, Lio/github/etaflat/purge/PurgePanelView;->access$3700(Lio/github/etaflat/purge/PurgePanelView;)Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    move-result-object p2

    const-string v0, "refusalProbe"

    invoke-static {p1, v0, v1}, Lio/github/etaflat/purge/PurgePanelView;->access$2700(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {p2, v0}, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;->setChecked(Z)V

    .line 996
    iget-object p2, p0, Lio/github/etaflat/purge/PurgePanelView$30;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {p2}, Lio/github/etaflat/purge/PurgePanelView;->access$3800(Lio/github/etaflat/purge/PurgePanelView;)Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    move-result-object p2

    const-string v0, "autoRetry"

    invoke-static {p1, v0, v1}, Lio/github/etaflat/purge/PurgePanelView;->access$2700(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {p2, v0}, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;->setChecked(Z)V

    .line 997
    iget-object p2, p0, Lio/github/etaflat/purge/PurgePanelView$30;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {p2}, Lio/github/etaflat/purge/PurgePanelView;->access$3900(Lio/github/etaflat/purge/PurgePanelView;)Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    move-result-object p2

    const-string v0, "modelOverride"

    invoke-static {p1, v0, v2}, Lio/github/etaflat/purge/PurgePanelView;->access$2700(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {p2, v0}, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;->setChecked(Z)V

    .line 998
    iget-object p2, p0, Lio/github/etaflat/purge/PurgePanelView$30;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {p2}, Lio/github/etaflat/purge/PurgePanelView;->access$4000(Lio/github/etaflat/purge/PurgePanelView;)Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    move-result-object p2

    const-string v0, "entryLongPress"

    invoke-static {p1, v0, v1}, Lio/github/etaflat/purge/PurgePanelView;->access$2700(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {p2, v0}, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;->setChecked(Z)V

    .line 999
    iget-object p2, p0, Lio/github/etaflat/purge/PurgePanelView$30;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {p2}, Lio/github/etaflat/purge/PurgePanelView;->access$4100(Lio/github/etaflat/purge/PurgePanelView;)Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    move-result-object p2

    const-string v0, "safety"

    invoke-static {p1, v0, v2}, Lio/github/etaflat/purge/PurgePanelView;->access$2700(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p1

    invoke-virtual {p2, p1}, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;->setChecked(Z)V

    return-void
.end method
