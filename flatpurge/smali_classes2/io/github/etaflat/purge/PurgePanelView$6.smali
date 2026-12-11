.class Lio/github/etaflat/purge/PurgePanelView$6;
.super Ljava/lang/Object;
.source "PurgePanelView.java"

# interfaces
.implements Lio/github/etaflat/purge/FileIO$ReadCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/etaflat/purge/PurgePanelView;->loadStatusData()V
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

    .line 312
    iput-object p1, p0, Lio/github/etaflat/purge/PurgePanelView$6;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResult(Ljava/lang/String;Z)V
    .locals 10

    const-string v0, "\u26a0 \u5bbf\u4e3b\u7248\u672c "

    const-string v1, "\u2713 \u5bbf\u4e3b "

    const v2, -0x70606

    const/16 v3, 0x12

    if-eqz p2, :cond_6

    if-eqz p1, :cond_6

    .line 314
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_0

    goto/16 :goto_1

    .line 321
    :cond_0
    :try_start_0
    iget-object p2, p0, Lio/github/etaflat/purge/PurgePanelView$6;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    const/16 v4, 0x3e8

    invoke-virtual {p2, v4}, Lio/github/etaflat/purge/PurgePanelView;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    .line 322
    iget-object v4, p0, Lio/github/etaflat/purge/PurgePanelView$6;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    const/16 v5, 0x3e9

    invoke-virtual {v4, v5}, Lio/github/etaflat/purge/PurgePanelView;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    .line 323
    iget-object v5, p0, Lio/github/etaflat/purge/PurgePanelView$6;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    const/16 v6, 0x3ea

    invoke-virtual {v5, v6}, Lio/github/etaflat/purge/PurgePanelView;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    if-eqz p2, :cond_1

    .line 324
    iget-object v6, p0, Lio/github/etaflat/purge/PurgePanelView$6;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    const-string v7, "injectCount"

    invoke-static {v6, p1, v7}, Lio/github/etaflat/purge/PurgePanelView;->access$800(Lio/github/etaflat/purge/PurgePanelView;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p2, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    if-eqz v4, :cond_2

    .line 325
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, p0, Lio/github/etaflat/purge/PurgePanelView$6;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    const-string v7, "lastBytes"

    invoke-static {v6, p1, v7}, Lio/github/etaflat/purge/PurgePanelView;->access$800(Lio/github/etaflat/purge/PurgePanelView;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " B"

    invoke-virtual {p2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v4, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_2
    if-eqz v5, :cond_3

    .line 326
    iget-object p2, p0, Lio/github/etaflat/purge/PurgePanelView$6;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    const-string v4, "lastMsgs"

    invoke-static {p2, p1, v4}, Lio/github/etaflat/purge/PurgePanelView;->access$800(Lio/github/etaflat/purge/PurgePanelView;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v5, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 328
    :cond_3
    iget-object p2, p0, Lio/github/etaflat/purge/PurgePanelView$6;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    const-string v4, "baselineMatch"

    invoke-static {p2, p1, v4}, Lio/github/etaflat/purge/PurgePanelView;->access$800(Lio/github/etaflat/purge/PurgePanelView;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 329
    iget-object v4, p0, Lio/github/etaflat/purge/PurgePanelView$6;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    const-string v5, "clientVersionName"

    invoke-static {v4, p1, v5}, Lio/github/etaflat/purge/PurgePanelView;->access$900(Lio/github/etaflat/purge/PurgePanelView;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 330
    iget-object v5, p0, Lio/github/etaflat/purge/PurgePanelView$6;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    const-string v6, "clientVersionCode"

    invoke-static {v5, p1, v6}, Lio/github/etaflat/purge/PurgePanelView;->access$800(Lio/github/etaflat/purge/PurgePanelView;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 331
    iget-object v6, p0, Lio/github/etaflat/purge/PurgePanelView$6;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    const-string v7, "baselineName"

    invoke-static {v6, p1, v7}, Lio/github/etaflat/purge/PurgePanelView;->access$900(Lio/github/etaflat/purge/PurgePanelView;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 332
    iget-object v7, p0, Lio/github/etaflat/purge/PurgePanelView$6;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    const-string v8, "baselineCode"

    invoke-static {v7, p1, v8}, Lio/github/etaflat/purge/PurgePanelView;->access$800(Lio/github/etaflat/purge/PurgePanelView;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 334
    const-string v8, "true"

    invoke-virtual {v8, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v9, " ("

    if-eqz v8, :cond_4

    .line 335
    :try_start_1
    iget-object p2, p0, Lio/github/etaflat/purge/PurgePanelView$6;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {p2}, Lio/github/etaflat/purge/PurgePanelView;->access$500(Lio/github/etaflat/purge/PurgePanelView;)Landroid/widget/TextView;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ")\uff0c\u4e0e\u6a21\u5757\u57fa\u7ebf\u5339\u914d"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 336
    iget-object p2, p0, Lio/github/etaflat/purge/PurgePanelView$6;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {p2}, Lio/github/etaflat/purge/PurgePanelView;->access$500(Lio/github/etaflat/purge/PurgePanelView;)Landroid/widget/TextView;

    move-result-object p2

    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView$6;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {v0}, Lio/github/etaflat/purge/PurgePanelView;->access$600(Lio/github/etaflat/purge/PurgePanelView;)Lio/github/etaflat/purge/ColorOSStyle;

    move-result-object v0

    const v1, -0x2b1226

    invoke-virtual {v0, v1, v3}, Lio/github/etaflat/purge/ColorOSStyle;->createRoundRect(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    .line 337
    :cond_4
    const-string v1, "false"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_5

    .line 338
    iget-object p2, p0, Lio/github/etaflat/purge/PurgePanelView$6;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {p2}, Lio/github/etaflat/purge/PurgePanelView;->access$500(Lio/github/etaflat/purge/PurgePanelView;)Landroid/widget/TextView;

    move-result-object p2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ") \u4e0e\u6a21\u5757\u57fa\u7ebf "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ") \u4e0d\u4e00\u81f4\uff0c\u53ef\u80fd\u5df2\u6f02\u79fb"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 340
    iget-object p2, p0, Lio/github/etaflat/purge/PurgePanelView$6;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {p2}, Lio/github/etaflat/purge/PurgePanelView;->access$500(Lio/github/etaflat/purge/PurgePanelView;)Landroid/widget/TextView;

    move-result-object p2

    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView$6;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {v0}, Lio/github/etaflat/purge/PurgePanelView;->access$600(Lio/github/etaflat/purge/PurgePanelView;)Lio/github/etaflat/purge/ColorOSStyle;

    move-result-object v0

    const/16 v1, -0xc33

    invoke-virtual {v0, v1, v3}, Lio/github/etaflat/purge/ColorOSStyle;->createRoundRect(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    .line 342
    :cond_5
    iget-object p2, p0, Lio/github/etaflat/purge/PurgePanelView$6;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {p2}, Lio/github/etaflat/purge/PurgePanelView;->access$500(Lio/github/etaflat/purge/PurgePanelView;)Landroid/widget/TextView;

    move-result-object p2

    const-string v0, "\u5bbf\u4e3b\u7248\u672c\u672a\u77e5\uff08Eta Flat \u5c1a\u672a\u5b8c\u6210\u521d\u59cb\u5316\uff09"

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 343
    iget-object p2, p0, Lio/github/etaflat/purge/PurgePanelView$6;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {p2}, Lio/github/etaflat/purge/PurgePanelView;->access$500(Lio/github/etaflat/purge/PurgePanelView;)Landroid/widget/TextView;

    move-result-object p2

    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView$6;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {v0}, Lio/github/etaflat/purge/PurgePanelView;->access$600(Lio/github/etaflat/purge/PurgePanelView;)Lio/github/etaflat/purge/ColorOSStyle;

    move-result-object v0

    invoke-virtual {v0, v2, v3}, Lio/github/etaflat/purge/ColorOSStyle;->createRoundRect(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 345
    :goto_0
    iget-object p2, p0, Lio/github/etaflat/purge/PurgePanelView$6;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {p2}, Lio/github/etaflat/purge/PurgePanelView;->access$700(Lio/github/etaflat/purge/PurgePanelView;)Landroid/widget/TextView;

    move-result-object p2

    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView$6;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {v0, p1}, Lio/github/etaflat/purge/PurgePanelView;->access$1000(Lio/github/etaflat/purge/PurgePanelView;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 347
    iget-object p2, p0, Lio/github/etaflat/purge/PurgePanelView$6;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {p2}, Lio/github/etaflat/purge/PurgePanelView;->access$700(Lio/github/etaflat/purge/PurgePanelView;)Landroid/widget/TextView;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u89e3\u6790\u72b6\u6001\u5931\u8d25: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 315
    :cond_6
    :goto_1
    iget-object p1, p0, Lio/github/etaflat/purge/PurgePanelView$6;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {p1}, Lio/github/etaflat/purge/PurgePanelView;->access$500(Lio/github/etaflat/purge/PurgePanelView;)Landroid/widget/TextView;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "\u5c1a\u672a\u68c0\u6d4b\u5230\u8fd0\u884c\u8bb0\u5f55\uff08\u8bf7\u5148\u5728 LSPosed \u52fe\u9009 "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView$6;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {v0}, Lio/github/etaflat/purge/PurgePanelView;->access$000(Lio/github/etaflat/purge/PurgePanelView;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lio/github/etaflat/purge/FileIO;->targetPkg(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u5e76\u91cd\u542f\u5bbf\u4e3b\uff09"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 316
    iget-object p1, p0, Lio/github/etaflat/purge/PurgePanelView$6;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {p1}, Lio/github/etaflat/purge/PurgePanelView;->access$500(Lio/github/etaflat/purge/PurgePanelView;)Landroid/widget/TextView;

    move-result-object p1

    iget-object p2, p0, Lio/github/etaflat/purge/PurgePanelView$6;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {p2}, Lio/github/etaflat/purge/PurgePanelView;->access$600(Lio/github/etaflat/purge/PurgePanelView;)Lio/github/etaflat/purge/ColorOSStyle;

    move-result-object p2

    invoke-virtual {p2, v2, v3}, Lio/github/etaflat/purge/ColorOSStyle;->createRoundRect(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 317
    iget-object p1, p0, Lio/github/etaflat/purge/PurgePanelView$6;->this$0:Lio/github/etaflat/purge/PurgePanelView;

    invoke-static {p1}, Lio/github/etaflat/purge/PurgePanelView;->access$700(Lio/github/etaflat/purge/PurgePanelView;)Landroid/widget/TextView;

    move-result-object p1

    const-string p2, "\uff08\u6682\u65e0 status.json\uff09"

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
