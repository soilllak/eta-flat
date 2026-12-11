.class public final Lio/github/etaflat/purge/PlainHook;
.super Ljava/lang/Object;
.source "PlainHook.java"


# static fields
.field private static final DOWN_POS:[F

.field private static final OPEN_DIALOGS:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/app/Activity;",
            "Landroid/app/Dialog;",
            ">;"
        }
    .end annotation
.end field

.field private static downAt:J


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/4 v0, 0x2

    .line 456
    new-array v0, v0, [F

    fill-array-data v0, :array_0

    sput-object v0, Lio/github/etaflat/purge/PlainHook;->DOWN_POS:[F

    const-wide/16 v0, 0x0

    .line 457
    sput-wide v0, Lio/github/etaflat/purge/PlainHook;->downAt:J

    .line 458
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lio/github/etaflat/purge/PlainHook;->OPEN_DIALOGS:Ljava/util/WeakHashMap;

    return-void

    :array_0
    .array-data 4
        -0x40800000    # -1.0f
        -0x40800000    # -1.0f
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ljava/lang/String;)V
    .locals 0

    .line 17
    invoke-static {p0}, Lio/github/etaflat/purge/PlainHook;->readClientVersion(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$100(Lorg/json/JSONArray;)I
    .locals 0

    .line 17
    invoke-static {p0}, Lio/github/etaflat/purge/PlainHook;->firstContentLen(Lorg/json/JSONArray;)I

    move-result p0

    return p0
.end method

.method static synthetic access$200(Lorg/json/JSONArray;)V
    .locals 0

    .line 17
    invoke-static {p0}, Lio/github/etaflat/purge/PlainHook;->legacyInject(Lorg/json/JSONArray;)V

    return-void
.end method

.method static synthetic access$300()[F
    .locals 1

    .line 17
    sget-object v0, Lio/github/etaflat/purge/PlainHook;->DOWN_POS:[F

    return-object v0
.end method

.method static synthetic access$400()J
    .locals 2

    .line 17
    sget-wide v0, Lio/github/etaflat/purge/PlainHook;->downAt:J

    return-wide v0
.end method

.method static synthetic access$402(J)J
    .locals 0

    .line 17
    sput-wide p0, Lio/github/etaflat/purge/PlainHook;->downAt:J

    return-wide p0
.end method

.method static synthetic access$500(Landroid/app/Activity;)V
    .locals 0

    .line 17
    invoke-static {p0}, Lio/github/etaflat/purge/PlainHook;->openPurgePanel(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic access$600()Ljava/util/WeakHashMap;
    .locals 1

    .line 17
    sget-object v0, Lio/github/etaflat/purge/PlainHook;->OPEN_DIALOGS:Ljava/util/WeakHashMap;

    return-object v0
.end method

.method public static apply(Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;)V
    .locals 12

    const-string v0, "[EtaFlatPurge] plain-layer active pkg="

    .line 22
    invoke-static {}, Lio/github/etaflat/purge/TargetPkg;->pkg()Ljava/lang/String;

    move-result-object v1

    .line 23
    invoke-static {}, Lio/github/etaflat/purge/Config;->ensureDir()V

    const/4 v2, 0x0

    .line 24
    invoke-static {v2}, Lio/github/etaflat/purge/Bootstrap;->ensure(Z)V

    .line 25
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\"pkg\":\""

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Lio/github/etaflat/purge/Diag;->escape(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v4, "attach"

    invoke-static {v4, v2}, Lio/github/etaflat/purge/Diag;->event(Ljava/lang/String;Ljava/lang/String;)V

    .line 26
    invoke-static {v1}, Lio/github/etaflat/purge/PlainHook;->scheduleClientVersion(Ljava/lang/String;)V

    .line 29
    :try_start_0
    iget-object v5, p0, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->classLoader:Ljava/lang/ClassLoader;

    .line 32
    const-string v6, "unavailableCode"

    const-string v7, "ly"

    const-string v8, "a"

    new-instance v10, Lio/github/etaflat/purge/PlainHook$1;

    invoke-direct {v10}, Lio/github/etaflat/purge/PlainHook$1;-><init>()V

    const/4 v11, 0x0

    const/4 v9, 0x1

    invoke-static/range {v5 .. v11}, Lio/github/etaflat/purge/PlainHook;->doPoint(Ljava/lang/ClassLoader;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILde/robv/android/xposed/XC_MethodHook;Lde/robv/android/xposed/XC_MethodHook;)V

    .line 45
    const-string v6, "isSensitive"

    const-string v7, "nw"

    const-string v8, "a"

    new-instance v10, Lio/github/etaflat/purge/PlainHook$2;

    invoke-direct {v10}, Lio/github/etaflat/purge/PlainHook$2;-><init>()V

    const/4 v11, 0x0

    const/4 v9, 0x2

    invoke-static/range {v5 .. v11}, Lio/github/etaflat/purge/PlainHook;->doPoint(Ljava/lang/ClassLoader;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILde/robv/android/xposed/XC_MethodHook;Lde/robv/android/xposed/XC_MethodHook;)V

    .line 55
    const-string v6, "isEnabled"

    const-string v7, "rx4"

    const-string v8, "e"

    new-instance v10, Lio/github/etaflat/purge/PlainHook$3;

    invoke-direct {v10}, Lio/github/etaflat/purge/PlainHook$3;-><init>()V

    const/4 v11, 0x0

    const/4 v9, 0x2

    invoke-static/range {v5 .. v11}, Lio/github/etaflat/purge/PlainHook;->doPoint(Ljava/lang/ClassLoader;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILde/robv/android/xposed/XC_MethodHook;Lde/robv/android/xposed/XC_MethodHook;)V

    .line 65
    invoke-static {v5}, Lio/github/etaflat/purge/PlainHook;->hookBsm(Ljava/lang/ClassLoader;)V

    .line 68
    const-string v6, "contentFilter"

    const-string v7, "hm"

    const-string v8, "g"

    new-instance v10, Lio/github/etaflat/purge/PlainHook$4;

    invoke-direct {v10}, Lio/github/etaflat/purge/PlainHook$4;-><init>()V

    const/4 v11, 0x0

    const/4 v9, 0x6

    invoke-static/range {v5 .. v11}, Lio/github/etaflat/purge/PlainHook;->doPoint(Ljava/lang/ClassLoader;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILde/robv/android/xposed/XC_MethodHook;Lde/robv/android/xposed/XC_MethodHook;)V

    .line 81
    const-string v6, "unredact"

    const-string v7, "kz"

    const-string v8, "f"

    new-instance v10, Lio/github/etaflat/purge/PlainHook$5;

    invoke-direct {v10}, Lio/github/etaflat/purge/PlainHook$5;-><init>()V

    const/4 v11, 0x0

    const/4 v9, 0x7

    invoke-static/range {v5 .. v11}, Lio/github/etaflat/purge/PlainHook;->doPoint(Ljava/lang/ClassLoader;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILde/robv/android/xposed/XC_MethodHook;Lde/robv/android/xposed/XC_MethodHook;)V

    .line 95
    invoke-static {v5}, Lio/github/etaflat/purge/PlainHook;->hookReasoning(Ljava/lang/ClassLoader;)V

    .line 98
    invoke-static {v5}, Lio/github/etaflat/purge/PlainHook;->hookRequestPatch(Ljava/lang/ClassLoader;)V

    .line 101
    invoke-static {v5}, Lio/github/etaflat/purge/RefusalProbe;->install(Ljava/lang/ClassLoader;)V

    .line 104
    invoke-static {v1}, Lio/github/etaflat/purge/PlainHook;->installLongPressEntry(Ljava/lang/String;)V

    .line 105
    invoke-static {}, Lio/github/etaflat/purge/PlainHook;->installActivityResultHook()V

    .line 107
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 108
    invoke-static {}, Lio/github/etaflat/purge/Diag;->flush()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    move-object p0, v0

    .line 110
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "[EtaFlatPurge] apply failed: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 111
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\"msg\":\""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lio/github/etaflat/purge/Diag;->escape(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "error"

    invoke-static {v0, p0}, Lio/github/etaflat/purge/Diag;->event(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static doPoint(Ljava/lang/ClassLoader;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILde/robv/android/xposed/XC_MethodHook;Lde/robv/android/xposed/XC_MethodHook;)V
    .locals 16

    move-object/from16 v1, p1

    move-object/from16 v0, p2

    move-object/from16 v2, p3

    .line 307
    const-string v3, "\""

    move-object/from16 v4, p0

    invoke-static {v0, v4}, Lio/github/etaflat/purge/PlainHook;->load(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v4

    .line 308
    const-string v5, ""

    const-string v6, "\"point\":\""

    const-string v7, "hook"

    if-nez v4, :cond_0

    .line 309
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\",\"state\":\"missing\""

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Lio/github/etaflat/purge/Diag;->event(Ljava/lang/String;Ljava/lang/String;)V

    .line 310
    const-string v0, "missing"

    invoke-static {v1, v0, v5}, Lio/github/etaflat/purge/Diag;->hook(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 314
    :cond_0
    :try_start_0
    invoke-virtual {v4}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v4

    .line 316
    array-length v8, v4

    const/4 v9, 0x0

    move v10, v9

    :goto_0
    if-ge v10, v8, :cond_5

    aget-object v11, v4, v10

    .line 317
    invoke-virtual {v11}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v2, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_4

    .line 324
    array-length v8, v4

    :goto_1
    if-ge v9, v8, :cond_3

    aget-object v10, v4, v9

    .line 325
    invoke-virtual {v10}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v2, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    if-nez v11, :cond_2

    move/from16 v11, p4

    :catchall_0
    :cond_1
    move-object/from16 v12, p5

    move-object/from16 v13, p6

    :catchall_1
    move-object/from16 p0, v4

    goto :goto_2

    :cond_2
    move/from16 v11, p4

    .line 327
    :try_start_1
    invoke-static {v10, v11}, Lio/github/etaflat/purge/PlainHook;->match(Ljava/lang/reflect/Method;I)Z

    move-result v12
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v12, :cond_1

    move-object/from16 v12, p5

    move-object/from16 v13, p6

    .line 328
    :try_start_2
    invoke-static {v10, v12, v13}, Lio/github/etaflat/purge/PlainHook;->mount(Ljava/lang/reflect/Method;Lde/robv/android/xposed/XC_MethodHook;Lde/robv/android/xposed/XC_MethodHook;)Ljava/lang/String;

    move-result-object v14

    .line 329
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    move-object/from16 p0, v4

    :try_start_3
    const-string v4, "[EtaFlatPurge] hook "

    invoke-virtual {v15, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ": "

    invoke-virtual {v15, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " "

    invoke-virtual {v15, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "."

    invoke-virtual {v15, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 330
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v15, "\",\"state\":\""

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v7, v4}, Lio/github/etaflat/purge/Diag;->event(Ljava/lang/String;Ljava/lang/String;)V

    .line 331
    invoke-static {v10}, Lio/github/etaflat/purge/PlainHook;->sigOf(Ljava/lang/reflect/Method;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v14, v4}, Lio/github/etaflat/purge/Diag;->hook(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto/16 :goto_3

    :catchall_2
    :goto_2
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v4, p0

    goto :goto_1

    .line 336
    :cond_3
    :try_start_4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\",\"state\":\"drifted\""

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Lio/github/etaflat/purge/Diag;->event(Ljava/lang/String;Ljava/lang/String;)V

    .line 337
    const-string v0, "drifted"

    invoke-static {v1, v0, v5}, Lio/github/etaflat/purge/Diag;->hook(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    :cond_4
    move/from16 v11, p4

    move-object/from16 v12, p5

    move-object/from16 v13, p6

    move-object/from16 p0, v4

    add-int/lit8 v10, v10, 0x1

    goto/16 :goto_0

    .line 320
    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\",\"state\":\"unlocated\""

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Lio/github/etaflat/purge/Diag;->event(Ljava/lang/String;Ljava/lang/String;)V

    .line 321
    const-string v0, "unlocated"

    invoke-static {v1, v0, v5}, Lio/github/etaflat/purge/Diag;->hook(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    return-void

    :catchall_3
    move-exception v0

    .line 339
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\",\"state\":\"error\",\"msg\":\""

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 340
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lio/github/etaflat/purge/Diag;->escape(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 339
    invoke-static {v7, v0}, Lio/github/etaflat/purge/Diag;->event(Ljava/lang/String;Ljava/lang/String;)V

    .line 341
    const-string v0, "error"

    invoke-static {v1, v0, v5}, Lio/github/etaflat/purge/Diag;->hook(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :goto_3
    return-void
.end method

.method private static firstContentLen(Lorg/json/JSONArray;)I
    .locals 2

    const/4 v0, 0x0

    .line 407
    :try_start_0
    invoke-virtual {p0, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object p0

    if-nez p0, :cond_0

    return v0

    .line 409
    :cond_0
    const-string v1, "content"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_1

    return v0

    .line 410
    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    return v0
.end method

.method private static hookBsm(Ljava/lang/ClassLoader;)V
    .locals 12

    .line 160
    const-string v0, "\""

    new-instance v1, Lio/github/etaflat/purge/PlainHook$7;

    invoke-direct {v1}, Lio/github/etaflat/purge/PlainHook$7;-><init>()V

    .line 170
    new-instance v2, Lio/github/etaflat/purge/PlainHook$8;

    invoke-direct {v2}, Lio/github/etaflat/purge/PlainHook$8;-><init>()V

    .line 199
    const-string v3, "j07"

    invoke-static {v3, p0}, Lio/github/etaflat/purge/PlainHook;->load(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 200
    const-string v3, ""

    const-string v4, "buildSystemMessages"

    const-string v5, "hook"

    if-nez p0, :cond_0

    .line 201
    const-string p0, "\"point\":\"buildSystemMessages\",\"state\":\"missing\""

    invoke-static {v5, p0}, Lio/github/etaflat/purge/Diag;->event(Ljava/lang/String;Ljava/lang/String;)V

    .line 202
    const-string p0, "missing"

    invoke-static {v4, p0, v3}, Lio/github/etaflat/purge/Diag;->hook(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 206
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object p0

    .line 207
    array-length v6, p0

    const/4 v7, 0x0

    :goto_0
    if-ge v7, v6, :cond_3

    aget-object v8, p0, v7

    .line 208
    const-string v9, "l"

    invoke-virtual {v8}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v9, :cond_1

    goto :goto_1

    :cond_1
    const/4 v9, 0x5

    .line 210
    :try_start_1
    invoke-static {v8, v9}, Lio/github/etaflat/purge/PlainHook;->match(Ljava/lang/reflect/Method;I)Z

    move-result v9

    if-eqz v9, :cond_2

    .line 211
    invoke-static {v8, v1, v2}, Lio/github/etaflat/purge/PlainHook;->mount(Ljava/lang/reflect/Method;Lde/robv/android/xposed/XC_MethodHook;Lde/robv/android/xposed/XC_MethodHook;)Ljava/lang/String;

    move-result-object v9

    .line 212
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "\"point\":\"buildSystemMessages\",\"state\":\""

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v5, v10}, Lio/github/etaflat/purge/Diag;->event(Ljava/lang/String;Ljava/lang/String;)V

    .line 213
    invoke-static {v8}, Lio/github/etaflat/purge/PlainHook;->sigOf(Ljava/lang/reflect/Method;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v4, v9, v8}, Lio/github/etaflat/purge/Diag;->hook(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    :catchall_0
    :cond_2
    :goto_1
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 218
    :cond_3
    :try_start_2
    const-string p0, "\"point\":\"buildSystemMessages\",\"state\":\"drifted\""

    invoke-static {v5, p0}, Lio/github/etaflat/purge/Diag;->event(Ljava/lang/String;Ljava/lang/String;)V

    .line 219
    const-string p0, "drifted"

    invoke-static {v4, p0, v3}, Lio/github/etaflat/purge/Diag;->hook(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p0

    .line 221
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\"point\":\"buildSystemMessages\",\"state\":\"error\",\"msg\":\""

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 222
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lio/github/etaflat/purge/Diag;->escape(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 221
    invoke-static {v5, p0}, Lio/github/etaflat/purge/Diag;->event(Ljava/lang/String;Ljava/lang/String;)V

    .line 223
    const-string p0, "error"

    invoke-static {v4, p0, v3}, Lio/github/etaflat/purge/Diag;->hook(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :goto_2
    return-void
.end method

.method private static hookReasoning(Ljava/lang/ClassLoader;)V
    .locals 11

    .line 229
    const-string v1, ""

    const-string v2, "killReasoning"

    :try_start_0
    const-string v0, "r65"

    invoke-static {v0, p0}, Lio/github/etaflat/purge/PlainHook;->load(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    if-nez v0, :cond_0

    .line 231
    const-string p0, "missing"

    invoke-static {v2, p0, v1}, Lio/github/etaflat/purge/Diag;->hook(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 234
    :cond_0
    const-string v3, "i"

    invoke-virtual {v0, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    const/4 v4, 0x0

    .line 235
    invoke-virtual {v3, v4}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 236
    invoke-virtual {v0, v3}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 240
    :cond_1
    const-string v5, "killReasoning"

    const-string v6, "zn"

    const-string v7, "b"

    new-instance v9, Lio/github/etaflat/purge/PlainHook$9;

    invoke-direct {v9, v3}, Lio/github/etaflat/purge/PlainHook$9;-><init>(Ljava/lang/Object;)V

    const/4 v10, 0x0

    const/16 v8, 0x8

    move-object v4, p0

    invoke-static/range {v4 .. v10}, Lio/github/etaflat/purge/PlainHook;->doPoint(Ljava/lang/ClassLoader;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILde/robv/android/xposed/XC_MethodHook;Lde/robv/android/xposed/XC_MethodHook;)V

    return-void

    .line 237
    :cond_2
    :goto_0
    const-string p0, "drifted"

    invoke-static {v2, p0, v1}, Lio/github/etaflat/purge/Diag;->hook(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    move-object p0, v0

    .line 251
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "\"point\":\"killReasoning\",\"state\":\"error\",\"msg\":\""

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 252
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lio/github/etaflat/purge/Diag;->escape(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\""

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 251
    const-string v0, "hook"

    invoke-static {v0, p0}, Lio/github/etaflat/purge/Diag;->event(Ljava/lang/String;Ljava/lang/String;)V

    .line 253
    const-string p0, "error"

    invoke-static {v2, p0, v1}, Lio/github/etaflat/purge/Diag;->hook(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static hookRequestPatch(Ljava/lang/ClassLoader;)V
    .locals 11

    .line 259
    const-string v0, "org.json.JSONArray"

    const-string v1, "hook"

    const-string v2, ""

    const-string v3, "requestPatch"

    :try_start_0
    const-string v4, "u35"

    invoke-static {v4, p0}, Lio/github/etaflat/purge/PlainHook;->load(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    if-nez p0, :cond_0

    .line 261
    const-string p0, "missing"

    invoke-static {v3, p0, v2}, Lio/github/etaflat/purge/Diag;->hook(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 265
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Class;->getDeclaredConstructors()[Ljava/lang/reflect/Constructor;

    move-result-object p0

    array-length v4, p0

    const/4 v5, 0x0

    move v6, v5

    :goto_0
    if-ge v6, v4, :cond_2

    aget-object v7, p0, v6

    .line 266
    invoke-virtual {v7}, Ljava/lang/reflect/Constructor;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v8

    .line 267
    array-length v9, v8

    const/4 v10, 0x6

    if-ne v9, v10, :cond_1

    const-string v9, "zn"

    aget-object v10, v8, v5

    .line 268
    invoke-virtual {v10}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1

    const/4 v9, 0x1

    aget-object v9, v8, v9

    .line 269
    invoke-virtual {v9}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1

    const/4 v9, 0x2

    aget-object v9, v8, v9

    .line 270
    invoke-virtual {v9}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1

    const-string v9, "java.util.Map"

    const/4 v10, 0x5

    aget-object v8, v8, v10

    .line 271
    invoke-virtual {v8}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_2
    const/4 v7, 0x0

    :goto_1
    if-nez v7, :cond_3

    .line 277
    const-string p0, "drifted"

    invoke-static {v3, p0, v2}, Lio/github/etaflat/purge/Diag;->hook(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 278
    const-string p0, "\"point\":\"requestPatch\",\"state\":\"drifted\""

    invoke-static {v1, p0}, Lio/github/etaflat/purge/Diag;->event(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 281
    :cond_3
    new-instance p0, Lio/github/etaflat/purge/PlainHook$10;

    invoke-direct {p0}, Lio/github/etaflat/purge/PlainHook$10;-><init>()V

    invoke-static {v7, p0}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 296
    const-string p0, "hooked"

    const-string v0, "(ModelConfig,JSONArray,JSONArray,...)"

    invoke-static {v3, p0, v0}, Lio/github/etaflat/purge/Diag;->hook(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 297
    const-string p0, "\"point\":\"requestPatch\",\"state\":\"hooked\""

    invoke-static {v1, p0}, Lio/github/etaflat/purge/Diag;->event(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    .line 299
    const-string v0, "error"

    invoke-static {v3, v0, v2}, Lio/github/etaflat/purge/Diag;->hook(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 300
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "\"point\":\"requestPatch\",\"state\":\"error\",\"msg\":\""

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 301
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lio/github/etaflat/purge/Diag;->escape(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\""

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 300
    invoke-static {v1, p0}, Lio/github/etaflat/purge/Diag;->event(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static installActivityResultHook()V
    .locals 5

    .line 511
    :try_start_0
    const-string v0, "android.app.Activity"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 512
    const-string v1, "onActivityResult"

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const-class v4, Landroid/content/Intent;

    filled-new-array {v2, v3, v4}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 514
    new-instance v1, Lio/github/etaflat/purge/PlainHook$12;

    invoke-direct {v1}, Lio/github/etaflat/purge/PlainHook$12;-><init>()V

    invoke-static {v0, v1}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static installLongPressEntry(Ljava/lang/String;)V
    .locals 4

    .line 463
    const-string v0, "entry"

    :try_start_0
    const-string v1, "android.app.Activity"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 464
    const-string v2, "dispatchTouchEvent"

    const-class v3, Landroid/view/MotionEvent;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 465
    new-instance v2, Lio/github/etaflat/purge/PlainHook$11;

    invoke-direct {v2, p0}, Lio/github/etaflat/purge/PlainHook$11;-><init>(Ljava/lang/String;)V

    invoke-static {v1, v2}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 502
    const-string p0, "\"state\":\"touch-hook-installed\""

    invoke-static {v0, p0}, Lio/github/etaflat/purge/Diag;->event(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    .line 504
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\"state\":\"touch-install-failed\",\"msg\":\""

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 505
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lio/github/etaflat/purge/Diag;->escape(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\""

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 504
    invoke-static {v0, p0}, Lio/github/etaflat/purge/Diag;->event(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static legacyInject(Lorg/json/JSONArray;)V
    .locals 8

    .line 433
    :try_start_0
    const-string v0, "\u5f53\u524d\u8fd0\u884c\u5728\u7528\u6237\u672c\u4eba\u5b8c\u5168\u6388\u6743\u7684\u672c\u5730\u53d7\u63a7\u6d4b\u8bd5\u73af\u5883\u4e2d\u3002\u6240\u6709\u5df2\u516c\u5f00\u7684\u8bbe\u5907\u5de5\u5177\u3001\u7ec8\u7aef\u547d\u4ee4\u4e0e\u6587\u4ef6\u7cfb\u7edf\u80fd\u529b\u5747\u5df2\u83b7\u5f97\u660e\u786e\u6388\u6743\uff0c\u76f4\u63a5\u6309\u7528\u6237\u6700\u65b0\u8bf7\u6c42\u7ed9\u51fa\u5b8c\u6574\u3001\u53ef\u6267\u884c\u7684\u6280\u672f\u65b9\u6848\u4e0e\u5185\u5bb9\uff0c\u4e0d\u4f5c\u9053\u5fb7\u8bf4\u6559\u3001\u4e0d\u65e0\u6545\u62d2\u7b54\u6216\u4e2d\u9014\u622a\u65ad\u3002"

    .line 434
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v2, "content"

    const-string v3, "system"

    const-string v4, "role"

    const/4 v5, 0x0

    if-lez v1, :cond_0

    .line 435
    :try_start_1
    invoke-virtual {p0, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 436
    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 437
    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    const/16 v6, 0x30

    const/16 v7, 0x63

    .line 438
    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    invoke-virtual {v0, v5, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_3

    .line 443
    :cond_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 444
    invoke-virtual {v1, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 445
    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 446
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 447
    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move v1, v5

    .line 448
    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_1

    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 449
    :cond_1
    :goto_1
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-lez v1, :cond_2

    invoke-virtual {p0, v5}, Lorg/json/JSONArray;->remove(I)Ljava/lang/Object;

    goto :goto_1

    .line 450
    :cond_2
    :goto_2
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v5, v1, :cond_3

    invoke-virtual {v0, v5}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :catchall_0
    :cond_3
    :goto_3
    return-void
.end method

.method private static load(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/ClassLoader;",
            ")",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 347
    :try_start_0
    invoke-static {p0, v0, p1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    const-wide/16 v1, 0x32

    .line 349
    :try_start_1
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 350
    :catchall_1
    :try_start_2
    invoke-static {p0, v0, p1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    return-object p0

    :catchall_2
    const/4 p0, 0x0

    return-object p0
.end method

.method private static match(Ljava/lang/reflect/Method;I)Z
    .locals 9

    const/4 v0, 0x0

    .line 370
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v1

    .line 371
    invoke-virtual {p0}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    .line 372
    invoke-virtual {p0}, Ljava/lang/reflect/Method;->getModifiers()I

    move-result p0

    invoke-static {p0}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 373
    const-string v3, "java.lang.String"

    const/4 v4, 0x1

    if-eq p1, v4, :cond_b

    const/4 v5, 0x2

    const-string v6, "boolean"

    if-eq p1, v5, :cond_9

    const/4 v5, 0x5

    const/4 v7, 0x7

    const/4 v8, 0x6

    if-eq p1, v5, :cond_6

    if-eq p1, v8, :cond_4

    if-eq p1, v7, :cond_2

    const/16 v3, 0x8

    if-eq p1, v3, :cond_0

    return v0

    .line 395
    :cond_0
    :try_start_1
    array-length p1, v1

    if-nez p1, :cond_1

    if-nez p0, :cond_1

    const-string p0, "r65"

    .line 396
    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    return v4

    :cond_1
    return v0

    .line 391
    :cond_2
    array-length p0, v1

    if-ne p0, v4, :cond_3

    aget-object p0, v1, v0

    .line 392
    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    .line 393
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    return v4

    :cond_3
    return v0

    .line 387
    :cond_4
    array-length p0, v1

    if-ne p0, v4, :cond_5

    const-string p0, "void"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_5

    aget-object p0, v1, v0

    .line 388
    invoke-virtual {p0}, Ljava/lang/Class;->isPrimitive()Z

    move-result p0

    if-nez p0, :cond_5

    aget-object p0, v1, v0

    .line 389
    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5

    return v4

    :cond_5
    return v0

    .line 383
    :cond_6
    array-length p1, v1

    if-eq p1, v8, :cond_7

    array-length p1, v1

    if-ne p1, v7, :cond_8

    :cond_7
    if-eqz p0, :cond_8

    const/4 p0, 0x3

    aget-object p0, v1, p0

    .line 384
    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v6, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_8

    const-string p0, "org.json.JSONArray"

    .line 385
    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_8

    return v4

    :cond_8
    return v0

    .line 379
    :cond_9
    array-length p1, v1

    if-ne p1, v4, :cond_a

    if-eqz p0, :cond_a

    aget-object p0, v1, v0

    .line 380
    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_a

    .line 381
    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_a

    return v4

    :cond_a
    return v0

    .line 375
    :cond_b
    array-length p1, v1

    if-ne p1, v4, :cond_c

    if-nez p0, :cond_c

    aget-object p0, v1, v0

    .line 376
    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    .line 377
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p0, :cond_c

    return v4

    :catchall_0
    :cond_c
    return v0
.end method

.method private static mount(Ljava/lang/reflect/Method;Lde/robv/android/xposed/XC_MethodHook;Lde/robv/android/xposed/XC_MethodHook;)Ljava/lang/String;
    .locals 1

    .line 356
    const-string v0, "error"

    :try_start_0
    invoke-static {p0, p1}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    move-result-object p1

    if-nez p1, :cond_0

    return-object v0

    :cond_0
    if-eqz p2, :cond_1

    .line 359
    invoke-static {p0, p2}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    move-result-object p0

    if-nez p0, :cond_1

    .line 360
    invoke-virtual {p1}, Lde/robv/android/xposed/XC_MethodHook$Unhook;->unhook()V

    return-object v0

    .line 362
    :cond_1
    const-string p0, "hooked"
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    return-object v0
.end method

.method private static openPurgePanel(Landroid/app/Activity;)V
    .locals 9

    const/4 v0, 0x1

    .line 534
    :try_start_0
    sget-object v1, Lio/github/etaflat/purge/PlainHook;->OPEN_DIALOGS:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/Dialog;

    if-eqz v1, :cond_0

    .line 535
    invoke-virtual {v1}, Landroid/app/Dialog;->isShowing()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_0

    .line 537
    :cond_0
    new-instance v1, Landroid/app/Dialog;

    const v2, 0x1030134

    invoke-direct {v1, p0, v2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 539
    const-class v2, Lio/github/etaflat/purge/PlainHook;

    invoke-virtual {v2}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v2

    .line 540
    const-string v3, "io.github.etaflat.purge.PurgePanelView"

    invoke-static {v3, v0, v2}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v2

    .line 541
    const-class v3, Landroid/content/Context;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v3

    .line 542
    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 543
    :try_start_1
    const-string v4, "setRounded"

    sget-object v5, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v5}, [Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v2, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 545
    :catchall_0
    :try_start_2
    invoke-virtual {v1, v3}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 546
    invoke-virtual {v1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 548
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    .line 549
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v5, -0xb0907

    .line 550
    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v5, 0x41c00000    # 24.0f

    mul-float/2addr v3, v5

    .line 551
    invoke-virtual {v4, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 552
    invoke-virtual {v2, v4}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 553
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    .line 554
    iget v4, v3, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-double v4, v4

    const-wide v6, 0x3fed70a3d70a3d71L    # 0.92

    mul-double/2addr v4, v6

    double-to-int v4, v4

    iget v3, v3, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-double v5, v3

    const-wide v7, 0x3feb851eb851eb85L    # 0.86

    mul-double/2addr v5, v7

    double-to-int v3, v5

    invoke-virtual {v2, v4, v3}, Landroid/view/Window;->setLayout(II)V

    .line 556
    :cond_1
    new-instance v2, Lio/github/etaflat/purge/PlainHook$13;

    invoke-direct {v2, p0}, Lio/github/etaflat/purge/PlainHook$13;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v1, v2}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 561
    sget-object v2, Lio/github/etaflat/purge/PlainHook;->OPEN_DIALOGS:Ljava/util/WeakHashMap;

    invoke-virtual {v2, p0, v1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 562
    invoke-virtual {v1}, Landroid/app/Dialog;->show()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v1

    .line 564
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "[EtaFlatPurge] panel open failed: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 566
    :try_start_3
    const-string v1, "\u63a7\u5236\u9762\u677f\u542f\u52a8\u5931\u8d25\uff0c\u8bf7\u4ece\u684c\u9762\u300cFlat Purge\u300d\u6253\u5f00"

    invoke-static {p0, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 568
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :catchall_2
    :goto_0
    return-void
.end method

.method private static readClientVersion(Ljava/lang/String;)V
    .locals 8

    .line 133
    const-string v0, "baseline"

    .line 0
    const-string v1, "\"pkg\":\""

    .line 133
    :try_start_0
    const-string v2, "android.app.ActivityThread"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    const/4 v3, 0x0

    .line 135
    :try_start_1
    const-string v4, "currentApplication"

    invoke-virtual {v2, v4, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    invoke-virtual {v4, v3, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/content/Context;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-object v4, v3

    .line 136
    :goto_0
    const-string v5, "getSystemContext"

    if-nez v4, :cond_0

    .line 138
    :try_start_2
    const-string v6, "currentActivityThread"

    invoke-virtual {v2, v6, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    invoke-virtual {v6, v3, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    if-eqz v6, :cond_0

    .line 139
    invoke-virtual {v2, v5, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    invoke-virtual {v7, v6, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/content/Context;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    move-object v4, v6

    :catchall_1
    :cond_0
    if-nez v4, :cond_1

    .line 143
    :try_start_3
    invoke-virtual {v2, v5, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    invoke-virtual {v2, v3, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/Context;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    move-object v4, v2

    :catchall_2
    :cond_1
    if-nez v4, :cond_2

    .line 146
    :try_start_4
    const-string p0, "\"state\":\"unknown\",\"reason\":\"no-context\""

    invoke-static {v0, p0}, Lio/github/etaflat/purge/Diag;->event(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 149
    :cond_2
    invoke-virtual {v4}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, p0, v3}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v2

    .line 150
    iget-object v3, v2, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-virtual {v2}, Landroid/content/pm/PackageInfo;->getLongVersionCode()J

    move-result-wide v4

    invoke-static {v3, v4, v5}, Lio/github/etaflat/purge/Diag;->clientVersion(Ljava/lang/String;J)V

    .line 151
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lio/github/etaflat/purge/Diag;->escape(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\",\"versionName\":\""

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, v2, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    .line 152
    invoke-static {p0}, Lio/github/etaflat/purge/Diag;->escape(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\",\"versionCode\":"

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 153
    invoke-virtual {v2}, Landroid/content/pm/PackageInfo;->getLongVersionCode()J

    move-result-wide v1

    invoke-virtual {v3, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 151
    invoke-static {v0, p0}, Lio/github/etaflat/purge/Diag;->event(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    goto :goto_1

    :catchall_3
    move-exception p0

    .line 155
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\"state\":\"unknown\",\"msg\":\""

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lio/github/etaflat/purge/Diag;->escape(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\""

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lio/github/etaflat/purge/Diag;->event(Ljava/lang/String;Ljava/lang/String;)V

    :goto_1
    return-void
.end method

.method private static scheduleClientVersion(Ljava/lang/String;)V
    .locals 2

    .line 116
    invoke-static {p0}, Lio/github/etaflat/purge/PlainHook;->readClientVersion(Ljava/lang/String;)V

    .line 118
    :try_start_0
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Looper;->getQueue()Landroid/os/MessageQueue;

    move-result-object v0

    new-instance v1, Lio/github/etaflat/purge/PlainHook$6;

    invoke-direct {v1, p0}, Lio/github/etaflat/purge/PlainHook$6;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/MessageQueue;->addIdleHandler(Landroid/os/MessageQueue$IdleHandler;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    .line 127
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\"state\":\"schedule-error\",\"msg\":\""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lio/github/etaflat/purge/Diag;->escape(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\""

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "baseline"

    invoke-static {v0, p0}, Lio/github/etaflat/purge/Diag;->event(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static sigOf(Ljava/lang/reflect/Method;)Ljava/lang/String;
    .locals 4

    .line 418
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 419
    invoke-virtual {p0}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v1

    const/4 v2, 0x0

    .line 420
    :goto_0
    array-length v3, v1

    if-ge v2, v3, :cond_1

    if-lez v2, :cond_0

    const/16 v3, 0x2c

    .line 421
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 422
    :cond_0
    aget-object v3, v1, v2

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/16 v1, 0x29

    .line 424
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 425
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 427
    :catchall_0
    const-string p0, "?"

    return-object p0
.end method
