.class public Lio/github/etaflat/purge/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 0

    .line 41
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    .line 42
    invoke-static {p1, p2, p3}, Lio/github/etaflat/purge/FilePicker;->handleResult(IILandroid/content/Intent;)Z

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5

    const/4 v0, 0x1

    .line 17
    invoke-virtual {p0, v0}, Lio/github/etaflat/purge/MainActivity;->requestWindowFeature(I)Z

    .line 18
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 20
    invoke-virtual {p0}, Lio/github/etaflat/purge/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const v0, 0x106000b

    .line 21
    invoke-virtual {p1, v0}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    const v0, -0xb0907

    .line 23
    :try_start_0
    invoke-virtual {p1, v0}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 25
    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    const/16 v0, 0x2000

    invoke-virtual {p1, v0}, Landroid/view/View;->setSystemUiVisibility(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 29
    :catchall_0
    new-instance p1, Lio/github/etaflat/purge/PurgePanelView;

    invoke-direct {p1, p0}, Lio/github/etaflat/purge/PurgePanelView;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 32
    :try_start_1
    invoke-virtual {p0}, Lio/github/etaflat/purge/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "status_bar_height"

    const-string v3, "dimen"

    const-string v4, "android"

    invoke-virtual {v1, v2, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    if-lez v1, :cond_0

    .line 33
    invoke-virtual {p0}, Lio/github/etaflat/purge/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    :cond_0
    move v1, v0

    .line 35
    :goto_0
    invoke-virtual {p1, v0, v1, v0, v0}, Lio/github/etaflat/purge/PurgePanelView;->setPadding(IIII)V

    .line 36
    invoke-virtual {p0, p1}, Lio/github/etaflat/purge/MainActivity;->setContentView(Landroid/view/View;)V

    return-void
.end method
