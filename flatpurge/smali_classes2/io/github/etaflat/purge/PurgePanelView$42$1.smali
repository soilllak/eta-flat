.class Lio/github/etaflat/purge/PurgePanelView$42$1;
.super Ljava/lang/Object;
.source "PurgePanelView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/etaflat/purge/PurgePanelView$42;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/github/etaflat/purge/PurgePanelView$42;

.field final synthetic val$body:Ljava/lang/String;


# direct methods
.method constructor <init>(Lio/github/etaflat/purge/PurgePanelView$42;Ljava/lang/String;)V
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

    .line 1314
    iput-object p2, p0, Lio/github/etaflat/purge/PurgePanelView$42$1;->val$body:Ljava/lang/String;

    iput-object p1, p0, Lio/github/etaflat/purge/PurgePanelView$42$1;->this$1:Lio/github/etaflat/purge/PurgePanelView$42;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 1316
    new-instance v0, Landroid/widget/ScrollView;

    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView$42$1;->this$1:Lio/github/etaflat/purge/PurgePanelView$42;

    iget-object v1, v1, Lio/github/etaflat/purge/PurgePanelView$42;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {v1}, Lio/github/etaflat/purge/PurgePanelView;->access$000(Lio/github/etaflat/purge/PurgePanelView;)Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 1317
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView$42$1;->this$1:Lio/github/etaflat/purge/PurgePanelView$42;

    iget-object v2, v2, Lio/github/etaflat/purge/PurgePanelView$42;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {v2}, Lio/github/etaflat/purge/PurgePanelView;->access$000(Lio/github/etaflat/purge/PurgePanelView;)Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1318
    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView$42$1;->val$body:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1319
    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView$42$1;->this$1:Lio/github/etaflat/purge/PurgePanelView$42;

    iget-object v2, v2, Lio/github/etaflat/purge/PurgePanelView$42;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {v2}, Lio/github/etaflat/purge/PurgePanelView;->access$600(Lio/github/etaflat/purge/PurgePanelView;)Lio/github/etaflat/purge/ColorOSStyle;

    move-result-object v2

    const/high16 v3, 0x41300000    # 11.0f

    invoke-virtual {v2, v1, v3}, Lio/github/etaflat/purge/ColorOSStyle;->setTextSp(Landroid/widget/TextView;F)V

    const v2, -0xe3e1df

    .line 1320
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1321
    sget-object v2, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1322
    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView$42$1;->this$1:Lio/github/etaflat/purge/PurgePanelView$42;

    iget-object v2, v2, Lio/github/etaflat/purge/PurgePanelView$42;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {v2}, Lio/github/etaflat/purge/PurgePanelView;->access$600(Lio/github/etaflat/purge/PurgePanelView;)Lio/github/etaflat/purge/ColorOSStyle;

    move-result-object v2

    const/16 v3, 0xe

    invoke-virtual {v2, v3}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v2

    .line 1323
    invoke-virtual {v1, v2, v2, v2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    const/4 v2, 0x1

    .line 1324
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 1325
    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 1326
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView$42$1;->this$1:Lio/github/etaflat/purge/PurgePanelView$42;

    iget-object v2, v2, Lio/github/etaflat/purge/PurgePanelView$42;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {v2}, Lio/github/etaflat/purge/PurgePanelView;->access$000(Lio/github/etaflat/purge/PurgePanelView;)Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "\u4e8b\u4ef6\u65e5\u5fd7"

    .line 1327
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 1328
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lio/github/etaflat/purge/PurgePanelView$42$1$1;

    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView$42$1;->val$body:Ljava/lang/String;

    invoke-direct {v1, p0, v2}, Lio/github/etaflat/purge/PurgePanelView$42$1$1;-><init>(Lio/github/etaflat/purge/PurgePanelView$42$1;Ljava/lang/String;)V

    .line 1329
    const-string v2, "\u590d\u5236\u5168\u90e8"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u5173\u95ed"

    const/4 v2, 0x0

    .line 1332
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1333
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method
