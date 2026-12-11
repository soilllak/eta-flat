.class Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;
.super Landroid/widget/LinearLayout;
.source "PurgePanelView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/etaflat/purge/PurgePanelView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "CapsuleSwitch"
.end annotation


# instance fields
.field private checked:Z

.field private final style:Lio/github/etaflat/purge/ColorOSStyle;

.field private subtitleView:Landroid/widget/TextView;

.field private final thumb:Landroid/view/View;

.field private titleView:Landroid/widget/TextView;

.field private final track:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lio/github/etaflat/purge/ColorOSStyle;Z)V
    .locals 8

    .line 1602
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x1

    .line 1597
    iput-boolean v0, p0, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;->checked:Z

    .line 1603
    iput-object p2, p0, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const/4 v1, 0x0

    .line 1604
    invoke-virtual {p0, v1}, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;->setOrientation(I)V

    const/16 v2, 0x10

    .line 1605
    invoke-virtual {p0, v2}, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;->setGravity(I)V

    if-nez p3, :cond_0

    const/16 v3, 0xa

    .line 1607
    invoke-virtual {p2, v3}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v3

    .line 1608
    invoke-virtual {p0, v1, v3, v1, v3}, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;->setPadding(IIII)V

    .line 1610
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1611
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1612
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;->titleView:Landroid/widget/TextView;

    const/high16 v4, 0x41700000    # 15.0f

    .line 1613
    invoke-virtual {p2, v0, v4}, Lio/github/etaflat/purge/ColorOSStyle;->setTextSp(Landroid/widget/TextView;F)V

    .line 1614
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;->titleView:Landroid/widget/TextView;

    const v4, -0xe3e1df

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1615
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;->titleView:Landroid/widget/TextView;

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1617
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;->subtitleView:Landroid/widget/TextView;

    const/high16 v4, 0x41300000    # 11.0f

    .line 1618
    invoke-virtual {p2, v0, v4}, Lio/github/etaflat/purge/ColorOSStyle;->setTextSp(Landroid/widget/TextView;F)V

    .line 1619
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;->subtitleView:Landroid/widget/TextView;

    const v4, -0x938a80

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1620
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;->subtitleView:Landroid/widget/TextView;

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1621
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p0, v3, v0}, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1624
    :cond_0
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1625
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1626
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1628
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;->track:Landroid/view/View;

    const/16 v3, 0x34

    .line 1629
    invoke-virtual {p2, v3}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v3

    const/16 v4, 0x20

    .line 1630
    invoke-virtual {p2, v4}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v4

    .line 1631
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v5}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1633
    new-instance v5, Landroid/widget/FrameLayout;

    invoke-direct {v5, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1634
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v6}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1635
    new-instance v6, Landroid/view/View;

    invoke-direct {v6, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object v6, p0, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;->thumb:Landroid/view/View;

    const/16 p1, 0x1c

    .line 1636
    invoke-virtual {p2, p1}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result p1

    .line 1637
    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v7, p1, p1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const p1, 0x800013

    .line 1638
    iput p1, v7, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    const/4 p1, 0x2

    .line 1639
    invoke-virtual {p2, p1}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result p1

    invoke-virtual {v7, p1, v1, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 1640
    invoke-virtual {v6, v7}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 p1, -0x1

    .line 1641
    invoke-virtual {p2, p1}, Lio/github/etaflat/purge/ColorOSStyle;->createCircle(I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v6, p1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1642
    invoke-virtual {v5, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 1644
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1645
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    neg-int p2, v3

    .line 1646
    invoke-virtual {p1, p2, v1, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 1647
    invoke-virtual {v0, v5, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1648
    invoke-virtual {p0, v0}, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;->addView(Landroid/view/View;)V

    if-nez p3, :cond_1

    .line 1651
    new-instance p1, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch$1;

    invoke-direct {p1, p0}, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch$1;-><init>(Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;)V

    invoke-virtual {p0, p1}, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1658
    :cond_1
    invoke-direct {p0}, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;->updateUI()V

    return-void
.end method

.method static synthetic access$4700(Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;)Z
    .locals 0

    .line 1593
    iget-boolean p0, p0, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;->checked:Z

    return p0
.end method

.method static synthetic access$4702(Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;Z)Z
    .locals 0

    .line 1593
    iput-boolean p1, p0, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;->checked:Z

    return p1
.end method

.method static synthetic access$4800(Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;)V
    .locals 0

    .line 1593
    invoke-direct {p0}, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;->updateUI()V

    return-void
.end method

.method private updateUI()V
    .locals 7

    .line 1667
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;->thumb:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 1668
    iget-boolean v1, p0, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;->checked:Z

    const/4 v2, 0x2

    const/16 v3, 0x10

    const/4 v4, 0x0

    if-eqz v1, :cond_0

    .line 1669
    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;->track:Landroid/view/View;

    iget-object v5, p0, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const v6, -0xdb9403

    invoke-virtual {v5, v6, v3}, Lio/github/etaflat/purge/ColorOSStyle;->createRoundRect(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const v1, 0x800015

    .line 1670
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 1671
    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;->style:Lio/github/etaflat/purge/ColorOSStyle;

    invoke-virtual {v1, v2}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v1

    invoke-virtual {v0, v4, v4, v1, v4}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    goto :goto_0

    .line 1673
    :cond_0
    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;->track:Landroid/view/View;

    iget-object v5, p0, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const v6, -0x2a2722

    invoke-virtual {v5, v6, v3}, Lio/github/etaflat/purge/ColorOSStyle;->createRoundRect(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const v1, 0x800013

    .line 1674
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 1675
    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;->style:Lio/github/etaflat/purge/ColorOSStyle;

    invoke-virtual {v1, v2}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v1

    invoke-virtual {v0, v1, v4, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 1677
    :goto_0
    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;->thumb:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method


# virtual methods
.method public isChecked()Z
    .locals 1

    .line 1663
    iget-boolean v0, p0, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;->checked:Z

    return v0
.end method

.method public setChecked(Z)V
    .locals 0

    .line 1664
    iput-boolean p1, p0, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;->checked:Z

    invoke-direct {p0}, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;->updateUI()V

    return-void
.end method

.method public setSubtitle(Ljava/lang/String;)V
    .locals 1

    .line 1662
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;->subtitleView:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 1

    .line 1661
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;->titleView:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method
