.class Lio/github/etaflat/purge/PurgePanelView$32;
.super Ljava/lang/Object;
.source "PurgePanelView.java"

# interfaces
.implements Lio/github/etaflat/purge/FileIO$ReadCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/etaflat/purge/PurgePanelView;->editTextFileDialog(Ljava/lang/String;Ljava/lang/String;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/etaflat/purge/PurgePanelView;

.field final synthetic val$backupFirst:Z

.field final synthetic val$fileName:Ljava/lang/String;

.field final synthetic val$title:Ljava/lang/String;


# direct methods
.method constructor <init>(Lio/github/etaflat/purge/PurgePanelView;Ljava/lang/String;ZLjava/lang/String;)V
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

    .line 1027
    iput-object p2, p0, Lio/github/etaflat/purge/PurgePanelView$32;->val$title:Ljava/lang/String;

    iput-boolean p3, p0, Lio/github/etaflat/purge/PurgePanelView$32;->val$backupFirst:Z

    iput-object p4, p0, Lio/github/etaflat/purge/PurgePanelView$32;->val$fileName:Ljava/lang/String;

    iput-object p1, p0, Lio/github/etaflat/purge/PurgePanelView$32;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResult(Ljava/lang/String;Z)V
    .locals 3

    .line 1029
    new-instance p2, Landroid/widget/EditText;

    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView$32;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {v0}, Lio/github/etaflat/purge/PurgePanelView;->access$000(Lio/github/etaflat/purge/PurgePanelView;)Landroid/content/Context;

    move-result-object v0

    invoke-direct {p2, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    if-nez p1, :cond_0

    .line 1030
    const-string p1, ""

    :cond_0
    invoke-virtual {p2, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const p1, 0x800033

    .line 1031
    invoke-virtual {p2, p1}, Landroid/widget/EditText;->setGravity(I)V

    .line 1032
    sget-object p1, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {p2, p1}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1033
    iget-object p1, p0, Lio/github/etaflat/purge/PurgePanelView$32;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {p1}, Lio/github/etaflat/purge/PurgePanelView;->access$600(Lio/github/etaflat/purge/PurgePanelView;)Lio/github/etaflat/purge/ColorOSStyle;

    move-result-object p1

    const/high16 v0, 0x41300000    # 11.0f

    invoke-virtual {p1, p2, v0}, Lio/github/etaflat/purge/ColorOSStyle;->setTextSp(Landroid/widget/TextView;F)V

    const/4 p1, 0x6

    .line 1034
    invoke-virtual {p2, p1}, Landroid/widget/EditText;->setMinLines(I)V

    const/16 p1, 0xe

    .line 1035
    invoke-virtual {p2, p1}, Landroid/widget/EditText;->setMaxLines(I)V

    const v0, 0x20001

    .line 1036
    invoke-virtual {p2, v0}, Landroid/widget/EditText;->setInputType(I)V

    .line 1037
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView$32;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {v0}, Lio/github/etaflat/purge/PurgePanelView;->access$600(Lio/github/etaflat/purge/PurgePanelView;)Lio/github/etaflat/purge/ColorOSStyle;

    move-result-object v0

    invoke-virtual {v0, p1}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result p1

    .line 1038
    invoke-virtual {p2, p1, p1, p1, p1}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 1040
    new-instance p1, Landroid/app/AlertDialog$Builder;

    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView$32;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {v0}, Lio/github/etaflat/purge/PurgePanelView;->access$000(Lio/github/etaflat/purge/PurgePanelView;)Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u7f16\u8f91 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView$32;->val$title:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1041
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1042
    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lio/github/etaflat/purge/PurgePanelView$32$1;

    iget-boolean v1, p0, Lio/github/etaflat/purge/PurgePanelView$32;->val$backupFirst:Z

    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView$32;->val$fileName:Ljava/lang/String;

    invoke-direct {v0, p0, p2, v1, v2}, Lio/github/etaflat/purge/PurgePanelView$32$1;-><init>(Lio/github/etaflat/purge/PurgePanelView$32;Landroid/widget/EditText;ZLjava/lang/String;)V

    .line 1043
    const-string p2, "\u4fdd\u5b58"

    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string p2, "\u53d6\u6d88"

    const/4 v0, 0x0

    .line 1059
    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1060
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method
