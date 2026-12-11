.class Lio/github/etaflat/purge/PlainHook$11;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "PlainHook.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/etaflat/purge/PlainHook;->installLongPressEntry(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$targetPkg:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 465
    iput-object p1, p0, Lio/github/etaflat/purge/PlainHook$11;->val$targetPkg:Ljava/lang/String;

    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected beforeHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 12

    .line 469
    :try_start_0
    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    check-cast v0, Landroid/app/Activity;

    if-eqz v0, :cond_7

    .line 470
    iget-object v1, p0, Lio/github/etaflat/purge/PlainHook$11;->val$targetPkg:Ljava/lang/String;

    invoke-virtual {v0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_1

    .line 471
    :cond_0
    const-string v1, "entryLongPress"

    invoke-static {v1}, Lio/github/etaflat/purge/Config;->get(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    goto/16 :goto_1

    .line 472
    :cond_1
    iget-object v1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    check-cast v1, Landroid/view/MotionEvent;

    if-nez v1, :cond_2

    goto/16 :goto_1

    .line 475
    :cond_2
    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    .line 476
    invoke-virtual {v1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v4

    const/4 v5, 0x1

    if-nez v4, :cond_3

    .line 478
    invoke-static {}, Lio/github/etaflat/purge/PlainHook;->access$300()[F

    move-result-object p1

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    aput v0, p1, v2

    .line 479
    invoke-static {}, Lio/github/etaflat/purge/PlainHook;->access$300()[F

    move-result-object p1

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    aput v0, p1, v5

    .line 480
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Lio/github/etaflat/purge/PlainHook;->access$402(J)J

    return-void

    :cond_3
    const/high16 v6, -0x40800000    # -1.0f

    if-ne v4, v5, :cond_6

    .line 482
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    invoke-static {}, Lio/github/etaflat/purge/PlainHook;->access$400()J

    move-result-wide v9

    sub-long/2addr v7, v9

    .line 483
    invoke-virtual {v1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v4

    invoke-static {}, Lio/github/etaflat/purge/PlainHook;->access$300()[F

    move-result-object v9

    aget v9, v9, v2

    sub-float/2addr v4, v9

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    .line 484
    invoke-virtual {v1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v1

    invoke-static {}, Lio/github/etaflat/purge/PlainHook;->access$300()[F

    move-result-object v9

    aget v9, v9, v5

    sub-float/2addr v1, v9

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    .line 485
    invoke-static {}, Lio/github/etaflat/purge/PlainHook;->access$300()[F

    move-result-object v9

    aget v9, v9, v2

    const/4 v10, 0x0

    cmpl-float v9, v9, v10

    if-lez v9, :cond_4

    invoke-static {}, Lio/github/etaflat/purge/PlainHook;->access$300()[F

    move-result-object v9

    aget v9, v9, v5

    cmpl-float v9, v9, v10

    if-lez v9, :cond_4

    .line 486
    invoke-static {}, Lio/github/etaflat/purge/PlainHook;->access$300()[F

    move-result-object v9

    aget v9, v9, v2

    const/high16 v10, 0x430c0000    # 140.0f

    mul-float/2addr v10, v3

    cmpg-float v9, v9, v10

    if-gez v9, :cond_4

    invoke-static {}, Lio/github/etaflat/purge/PlainHook;->access$300()[F

    move-result-object v9

    aget v9, v9, v5

    const/high16 v10, 0x41800000    # 16.0f

    mul-float/2addr v10, v3

    cmpl-float v9, v9, v10

    if-lez v9, :cond_4

    .line 487
    invoke-static {}, Lio/github/etaflat/purge/PlainHook;->access$300()[F

    move-result-object v9

    aget v9, v9, v5

    const/high16 v10, 0x432a0000    # 170.0f

    mul-float/2addr v10, v3

    cmpg-float v9, v9, v10

    if-gez v9, :cond_4

    move v9, v5

    goto :goto_0

    :cond_4
    move v9, v2

    :goto_0
    const-wide/16 v10, 0x28a

    cmp-long v7, v7, v10

    if-ltz v7, :cond_5

    if-eqz v9, :cond_5

    const/high16 v7, 0x42340000    # 45.0f

    mul-float/2addr v3, v7

    cmpg-float v4, v4, v3

    if-gez v4, :cond_5

    cmpg-float v1, v1, v3

    if-gez v1, :cond_5

    .line 489
    const-string v1, "entry"

    const-string v3, "\"state\":\"touch-hold\""

    invoke-static {v1, v3}, Lio/github/etaflat/purge/Diag;->event(Ljava/lang/String;Ljava/lang/String;)V

    .line 490
    invoke-static {v0}, Lio/github/etaflat/purge/PlainHook;->access$500(Landroid/app/Activity;)V

    .line 491
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p1, v0}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->setResult(Ljava/lang/Object;)V

    .line 493
    :cond_5
    invoke-static {}, Lio/github/etaflat/purge/PlainHook;->access$300()[F

    move-result-object p1

    aput v6, p1, v2

    .line 494
    invoke-static {}, Lio/github/etaflat/purge/PlainHook;->access$300()[F

    move-result-object p1

    aput v6, p1, v5

    return-void

    :cond_6
    const/4 p1, 0x3

    if-ne v4, p1, :cond_7

    .line 496
    invoke-static {}, Lio/github/etaflat/purge/PlainHook;->access$300()[F

    move-result-object p1

    aput v6, p1, v2

    .line 497
    invoke-static {}, Lio/github/etaflat/purge/PlainHook;->access$300()[F

    move-result-object p1

    aput v6, p1, v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_7
    :goto_1
    return-void
.end method
