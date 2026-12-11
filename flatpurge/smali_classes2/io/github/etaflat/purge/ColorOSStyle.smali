.class public final Lio/github/etaflat/purge/ColorOSStyle;
.super Ljava/lang/Object;
.source "ColorOSStyle.java"


# static fields
.field public static final BG_CARD:I = -0x1

.field public static final BG_PRIMARY:I = -0xb0907

.field public static final DIVIDER_HEIGHT:F = 0.5f

.field public static final ERROR:I = -0xc4d0

.field public static final ERROR_BG:I = -0x72826

.field public static final MARGIN_CARD:I = 0xc

.field public static final NEUTRAL_100:I = -0x121211

.field public static final NEUTRAL_200:I = -0x2a2722

.field public static final NEUTRAL_50:I = -0x70606

.field public static final NEUTRAL_600:I = -0x938a80

.field public static final NEUTRAL_900:I = -0xe3e1df

.field public static final PADDING_CARD:I = 0x10

.field public static final PADDING_PAGE:I = 0x10

.field public static final PRIMARY:I = -0xdb9403

.field public static final PRIMARY_PRESSED:I = -0xe5b034

.field public static final RADIUS_CARD:I = 0x16

.field public static final RADIUS_ITEM:I = 0x12

.field public static final RADIUS_SWITCH:I = 0x10

.field public static final RADIUS_THUMB:I = 0xe

.field public static final SUCCESS:I = -0xcb38a7

.field public static final SUCCESS_BG:I = -0x2b1226

.field public static final SWITCH_HEIGHT:I = 0x20

.field public static final SWITCH_PADDING:I = 0x2

.field public static final SWITCH_WIDTH:I = 0x34

.field public static final TEXT_BODY:F = 15.0f

.field public static final TEXT_CAPTION:F = 11.0f

.field public static final TEXT_SECONDARY:F = 13.0f

.field public static final TEXT_SECTION:F = 16.0f

.field public static final TEXT_TITLE:F = 20.0f

.field public static final THUMB_SIZE:I = 0x1c

.field public static final WARNING:I = -0x3400

.field public static final WARNING_BG:I = -0xc33


# instance fields
.field private final density:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    .line 60
    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    iput p1, p0, Lio/github/etaflat/purge/ColorOSStyle;->density:F

    return-void
.end method


# virtual methods
.method public createBadge(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;
    .locals 1

    .line 94
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 95
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p1, 0x41300000    # 11.0f

    .line 96
    invoke-virtual {p0, v0, p1}, Lio/github/etaflat/purge/ColorOSStyle;->setTextSp(Landroid/widget/TextView;F)V

    .line 97
    invoke-virtual {v0, p4}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 p1, 0x8

    .line 98
    invoke-virtual {p0, p3, p1}, Lio/github/etaflat/purge/ColorOSStyle;->createRoundRect(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 99
    invoke-virtual {p0, p1}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result p1

    const/4 p2, 0x4

    .line 100
    invoke-virtual {p0, p2}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result p2

    .line 101
    invoke-virtual {v0, p1, p2, p1, p2}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object v0
.end method

.method public createCircle(I)Landroid/graphics/drawable/GradientDrawable;
    .locals 2

    .line 87
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v1, 0x1

    .line 88
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 89
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    return-object v0
.end method

.method public createDivider(Landroid/content/Context;)Landroid/view/View;
    .locals 3

    .line 106
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const p1, -0x121211

    .line 107
    invoke-virtual {v0, p1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 108
    new-instance p1, Landroid/view/ViewGroup$LayoutParams;

    const/high16 v1, 0x3f000000    # 0.5f

    iget v2, p0, Lio/github/etaflat/purge/ColorOSStyle;->density:F

    mul-float/2addr v2, v1

    float-to-int v1, v2

    const/4 v2, 0x1

    .line 110
    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    const/4 v2, -0x1

    invoke-direct {p1, v2, v1}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 108
    invoke-virtual {v0, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method public createRippleButton(III)Landroid/graphics/drawable/StateListDrawable;
    .locals 2

    .line 80
    new-instance v0, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    const v1, 0x10100a7

    .line 81
    filled-new-array {v1}, [I

    move-result-object v1

    invoke-virtual {p0, p2, p3}, Lio/github/etaflat/purge/ColorOSStyle;->createRoundRect(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    invoke-virtual {v0, v1, p2}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    const/4 p2, 0x0

    .line 82
    new-array p2, p2, [I

    invoke-virtual {p0, p1, p3}, Lio/github/etaflat/purge/ColorOSStyle;->createRoundRect(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, p2, p1}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    return-object v0
.end method

.method public createRoundRect(II)Landroid/graphics/drawable/GradientDrawable;
    .locals 2

    .line 72
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v1, 0x0

    .line 73
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 74
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 75
    invoke-virtual {p0, p2}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    return-object v0
.end method

.method public dp(I)I
    .locals 1

    int-to-float p1, p1

    .line 64
    iget v0, p0, Lio/github/etaflat/purge/ColorOSStyle;->density:F

    mul-float/2addr p1, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p1, v0

    float-to-int p1, p1

    return p1
.end method

.method public setTextSp(Landroid/widget/TextView;F)V
    .locals 1

    const/4 v0, 0x2

    .line 68
    invoke-virtual {p1, v0, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    return-void
.end method
