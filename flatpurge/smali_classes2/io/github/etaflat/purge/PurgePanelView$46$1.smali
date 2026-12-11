.class Lio/github/etaflat/purge/PurgePanelView$46$1;
.super Ljava/lang/Object;
.source "PurgePanelView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/etaflat/purge/PurgePanelView$46;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/github/etaflat/purge/PurgePanelView$46;

.field final synthetic val$isRoot:Z


# direct methods
.method constructor <init>(Lio/github/etaflat/purge/PurgePanelView$46;Z)V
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

    .line 1412
    iput-boolean p2, p0, Lio/github/etaflat/purge/PurgePanelView$46$1;->val$isRoot:Z

    iput-object p1, p0, Lio/github/etaflat/purge/PurgePanelView$46$1;->this$1:Lio/github/etaflat/purge/PurgePanelView$46;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 1414
    iget-boolean v0, p0, Lio/github/etaflat/purge/PurgePanelView$46$1;->val$isRoot:Z

    const v1, -0x2b1226

    const/16 v2, 0xc

    if-eqz v0, :cond_0

    .line 1415
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView$46$1;->this$1:Lio/github/etaflat/purge/PurgePanelView$46;

    iget-object v0, v0, Lio/github/etaflat/purge/PurgePanelView$46;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {v0}, Lio/github/etaflat/purge/PurgePanelView;->access$4600(Lio/github/etaflat/purge/PurgePanelView;)Landroid/widget/TextView;

    move-result-object v0

    const-string v3, "\u2713 Root \u5df2\u5c31\u7eea"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1416
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView$46$1;->this$1:Lio/github/etaflat/purge/PurgePanelView$46;

    iget-object v0, v0, Lio/github/etaflat/purge/PurgePanelView$46;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {v0}, Lio/github/etaflat/purge/PurgePanelView;->access$4600(Lio/github/etaflat/purge/PurgePanelView;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v3, p0, Lio/github/etaflat/purge/PurgePanelView$46$1;->this$1:Lio/github/etaflat/purge/PurgePanelView$46;

    iget-object v3, v3, Lio/github/etaflat/purge/PurgePanelView$46;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {v3}, Lio/github/etaflat/purge/PurgePanelView;->access$600(Lio/github/etaflat/purge/PurgePanelView;)Lio/github/etaflat/purge/ColorOSStyle;

    move-result-object v3

    invoke-virtual {v3, v1, v2}, Lio/github/etaflat/purge/ColorOSStyle;->createRoundRect(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void

    .line 1417
    :cond_0
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView$46$1;->this$1:Lio/github/etaflat/purge/PurgePanelView$46;

    iget-object v0, v0, Lio/github/etaflat/purge/PurgePanelView$46;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {v0}, Lio/github/etaflat/purge/PurgePanelView;->access$000(Lio/github/etaflat/purge/PurgePanelView;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lio/github/etaflat/purge/FileIO;->isInEtaProcess(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1418
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView$46$1;->this$1:Lio/github/etaflat/purge/PurgePanelView$46;

    iget-object v0, v0, Lio/github/etaflat/purge/PurgePanelView$46;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {v0}, Lio/github/etaflat/purge/PurgePanelView;->access$4600(Lio/github/etaflat/purge/PurgePanelView;)Landroid/widget/TextView;

    move-result-object v0

    const-string v3, "\u2713 \u5bbf\u4e3b\u5185\u76f4\u5199\u6a21\u5f0f"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1419
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView$46$1;->this$1:Lio/github/etaflat/purge/PurgePanelView$46;

    iget-object v0, v0, Lio/github/etaflat/purge/PurgePanelView$46;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {v0}, Lio/github/etaflat/purge/PurgePanelView;->access$4600(Lio/github/etaflat/purge/PurgePanelView;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v3, p0, Lio/github/etaflat/purge/PurgePanelView$46$1;->this$1:Lio/github/etaflat/purge/PurgePanelView$46;

    iget-object v3, v3, Lio/github/etaflat/purge/PurgePanelView$46;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {v3}, Lio/github/etaflat/purge/PurgePanelView;->access$600(Lio/github/etaflat/purge/PurgePanelView;)Lio/github/etaflat/purge/ColorOSStyle;

    move-result-object v3

    invoke-virtual {v3, v1, v2}, Lio/github/etaflat/purge/ColorOSStyle;->createRoundRect(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void

    .line 1421
    :cond_1
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView$46$1;->this$1:Lio/github/etaflat/purge/PurgePanelView$46;

    iget-object v0, v0, Lio/github/etaflat/purge/PurgePanelView$46;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {v0}, Lio/github/etaflat/purge/PurgePanelView;->access$4600(Lio/github/etaflat/purge/PurgePanelView;)Landroid/widget/TextView;

    move-result-object v0

    const-string v1, "\u26a0 \u672a\u83b7 Root"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1422
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView$46$1;->this$1:Lio/github/etaflat/purge/PurgePanelView$46;

    iget-object v0, v0, Lio/github/etaflat/purge/PurgePanelView$46;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {v0}, Lio/github/etaflat/purge/PurgePanelView;->access$4600(Lio/github/etaflat/purge/PurgePanelView;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView$46$1;->this$1:Lio/github/etaflat/purge/PurgePanelView$46;

    iget-object v1, v1, Lio/github/etaflat/purge/PurgePanelView$46;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {v1}, Lio/github/etaflat/purge/PurgePanelView;->access$600(Lio/github/etaflat/purge/PurgePanelView;)Lio/github/etaflat/purge/ColorOSStyle;

    move-result-object v1

    const v3, -0x72826

    invoke-virtual {v1, v3, v2}, Lio/github/etaflat/purge/ColorOSStyle;->createRoundRect(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method
