.class Lio/github/etaflat/purge/PurgePanelView$35;
.super Ljava/lang/Object;
.source "PurgePanelView.java"

# interfaces
.implements Lio/github/etaflat/purge/UpdateChecker$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/etaflat/purge/PurgePanelView;->triggerCheckUpdate()V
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

    .line 1121
    iput-object p1, p0, Lio/github/etaflat/purge/PurgePanelView$35;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResult(Lio/github/etaflat/purge/UpdateChecker$CheckResult;)V
    .locals 5

    .line 1123
    iget-boolean v0, p1, Lio/github/etaflat/purge/UpdateChecker$CheckResult;->ok:Z

    if-nez v0, :cond_0

    .line 1124
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView$35;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {v0}, Lio/github/etaflat/purge/PurgePanelView;->access$000(Lio/github/etaflat/purge/PurgePanelView;)Landroid/content/Context;

    move-result-object v0

    iget-object p1, p1, Lio/github/etaflat/purge/UpdateChecker$CheckResult;->error:Ljava/lang/String;

    const/4 v1, 0x1

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 1127
    :cond_0
    iget-object v0, p1, Lio/github/etaflat/purge/UpdateChecker$CheckResult;->latest:Lio/github/etaflat/purge/UpdateChecker$ReleaseInfo;

    .line 1128
    iget-boolean v1, p1, Lio/github/etaflat/purge/UpdateChecker$CheckResult;->hasUpdate:Z

    const/4 v2, 0x0

    if-nez v1, :cond_1

    .line 1129
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v3, p0, Lio/github/etaflat/purge/PurgePanelView$35;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {v3}, Lio/github/etaflat/purge/PurgePanelView;->access$000(Lio/github/etaflat/purge/PurgePanelView;)Landroid/content/Context;

    move-result-object v3

    invoke-direct {v1, v3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v3, "\u5df2\u662f\u6700\u65b0\u7248\u672c"

    .line 1130
    invoke-virtual {v1, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u5f53\u524d\u7248\u672c\uff1av"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p1, Lio/github/etaflat/purge/UpdateChecker$CheckResult;->currentName:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " ("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p1, Lio/github/etaflat/purge/UpdateChecker$CheckResult;->currentCode:I

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ")\n\u8fdc\u7aef\u6700\u65b0\uff1av"

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, v0, Lio/github/etaflat/purge/UpdateChecker$ReleaseInfo;->versionName:Ljava/lang/String;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, v0, Lio/github/etaflat/purge/UpdateChecker$ReleaseInfo;->versionCode:I

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1131
    invoke-virtual {v1, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "\u786e\u5b9a"

    .line 1133
    invoke-virtual {p1, v0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1134
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void

    .line 1137
    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "\u53d1\u73b0\u65b0\u7248\u672c\uff1av"

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1138
    iget-object v1, v0, Lio/github/etaflat/purge/UpdateChecker$ReleaseInfo;->versionName:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " (code "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, v0, Lio/github/etaflat/purge/UpdateChecker$ReleaseInfo;->versionCode:I

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")\n"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1139
    iget-object v1, v0, Lio/github/etaflat/purge/UpdateChecker$ReleaseInfo;->publishedAt:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const-string v3, "\n"

    if-nez v1, :cond_2

    const-string v1, "\u53d1\u5e03\u65e5\u671f\uff1a"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v0, Lio/github/etaflat/purge/UpdateChecker$ReleaseInfo;->publishedAt:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1140
    :cond_2
    iget-object v1, v0, Lio/github/etaflat/purge/UpdateChecker$ReleaseInfo;->passcode:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "\u63d0\u53d6\u7801\uff1a"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v0, Lio/github/etaflat/purge/UpdateChecker$ReleaseInfo;->passcode:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1141
    :cond_3
    iget-object v1, v0, Lio/github/etaflat/purge/UpdateChecker$ReleaseInfo;->changelog:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "\n\u66f4\u65b0\u5185\u5bb9\uff1a\n"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v0, Lio/github/etaflat/purge/UpdateChecker$ReleaseInfo;->changelog:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1143
    :cond_4
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v3, p0, Lio/github/etaflat/purge/PurgePanelView$35;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {v3}, Lio/github/etaflat/purge/PurgePanelView;->access$000(Lio/github/etaflat/purge/PurgePanelView;)Landroid/content/Context;

    move-result-object v3

    invoke-direct {v1, v3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v3, "\u53d1\u73b0\u65b0\u7248\u672c \u00b7 Flat Purge"

    .line 1144
    invoke-virtual {v1, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 1145
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v1, "\u7a0d\u540e"

    .line 1146
    invoke-virtual {p1, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1147
    iget-object v1, v0, Lio/github/etaflat/purge/UpdateChecker$ReleaseInfo;->downloadUrl:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_6

    .line 1148
    iget-object v1, v0, Lio/github/etaflat/purge/UpdateChecker$ReleaseInfo;->passcode:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_5

    const-string v1, "\u6253\u5f00\u7f51\u76d8"

    goto :goto_0

    :cond_5
    const-string v1, "\u590d\u5236\u63d0\u53d6\u7801\u5e76\u6253\u5f00\u7f51\u76d8"

    :goto_0
    new-instance v2, Lio/github/etaflat/purge/PurgePanelView$35$1;

    invoke-direct {v2, p0, v0}, Lio/github/etaflat/purge/PurgePanelView$35$1;-><init>(Lio/github/etaflat/purge/PurgePanelView$35;Lio/github/etaflat/purge/UpdateChecker$ReleaseInfo;)V

    invoke-virtual {p1, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 1161
    new-instance v1, Lio/github/etaflat/purge/PurgePanelView$35$2;

    invoke-direct {v1, p0, v0}, Lio/github/etaflat/purge/PurgePanelView$35$2;-><init>(Lio/github/etaflat/purge/PurgePanelView$35;Lio/github/etaflat/purge/UpdateChecker$ReleaseInfo;)V

    const-string v0, "\u590d\u5236\u94fe\u63a5"

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 1168
    :cond_6
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method
