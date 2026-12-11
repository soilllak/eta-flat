.class public final Lio/github/etaflat/purge/HookTargets;
.super Ljava/lang/Object;
.source "HookTargets.java"


# static fields
.field public static final BASELINE_CODE:J = 0x78c42662L

.field public static final BASELINE_DISPLAY:Ljava/lang/String; = "4.3.0-coexist"

.field public static final BASELINE_NAMES:[Ljava/lang/String;

.field public static final BSM_CLS:Ljava/lang/String; = "j07"

.field public static final BSM_METHOD:Ljava/lang/String; = "l"

.field public static final CONTENT_FILTER_CLS:Ljava/lang/String; = "hm"

.field public static final CONTENT_FILTER_METHOD:Ljava/lang/String; = "g"

.field public static final ENABLED_CLS:Ljava/lang/String; = "rx4"

.field public static final ENABLED_METHOD:Ljava/lang/String; = "e"

.field public static final LOOP_CLS:Ljava/lang/String; = "hm"

.field public static final LOOP_MESSAGES_FIELD:Ljava/lang/String; = "b"

.field public static final LOOP_RESULT_CLS:Ljava/lang/String; = "bm"

.field public static final LOOP_RESULT_TEXT_FIELD:Ljava/lang/String; = "a"

.field public static final LOOP_RUN_METHOD:Ljava/lang/String; = "i"

.field public static final MODEL_CFG_CLS:Ljava/lang/String; = "zn"

.field public static final MODEL_FIELD:Ljava/lang/String; = "g"

.field public static final PROVIDER_RESPONSE_CLS:Ljava/lang/String; = "x35"

.field public static final REASONING_ENUM_CLS:Ljava/lang/String; = "r65"

.field public static final REASONING_METHOD:Ljava/lang/String; = "b"

.field public static final REASONING_OFF_FIELD:Ljava/lang/String; = "i"

.field public static final REQ_CLS:Ljava/lang/String; = "u35"

.field public static final SENSITIVE_CLS:Ljava/lang/String; = "nw"

.field public static final SENSITIVE_METHOD:Ljava/lang/String; = "a"

.field public static final UNAVAILABLE_CLS:Ljava/lang/String; = "ly"

.field public static final UNAVAILABLE_METHOD:Ljava/lang/String; = "a"

.field public static final UNREDACT_CLS:Ljava/lang/String; = "kz"

.field public static final UNREDACT_METHOD:Ljava/lang/String; = "f"


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 13
    const-string v0, "4.3.0-coexist"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lio/github/etaflat/purge/HookTargets;->BASELINE_NAMES:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static isBaselineMatch(Ljava/lang/String;J)Z
    .locals 3

    const-wide/32 v0, 0x78c42662

    cmp-long p1, p1, v0

    const/4 p2, 0x0

    if-nez p1, :cond_2

    if-nez p0, :cond_0

    goto :goto_1

    .line 59
    :cond_0
    sget-object p1, Lio/github/etaflat/purge/HookTargets;->BASELINE_NAMES:[Ljava/lang/String;

    array-length v0, p1

    move v1, p2

    :goto_0
    if-ge v1, v0, :cond_2

    aget-object v2, p1, v1

    .line 60
    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return p2
.end method
