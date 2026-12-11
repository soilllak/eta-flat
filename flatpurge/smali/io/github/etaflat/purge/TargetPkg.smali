.class public final Lio/github/etaflat/purge/TargetPkg;
.super Ljava/lang/Object;
.source "TargetPkg.java"


# static fields
.field public static final MODULE_PKG:Ljava/lang/String; = "io.github.etaflat.purge"

.field public static final PKG_COEXIST:Ljava/lang/String; = "io.github.mangi.eta.coexist"

.field public static final SUBDIR:Ljava/lang/String; = "eta-flat-purge"

.field public static final SUPPORTED:[Ljava/lang/String;

.field private static volatile boundPkg:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 11
    const-string v0, "io.github.mangi.eta.coexist"

    const-string v1, "io.github.mangi.eta.x"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lio/github/etaflat/purge/TargetPkg;->SUPPORTED:[Ljava/lang/String;

    .line 15
    sput-object v0, Lio/github/etaflat/purge/TargetPkg;->boundPkg:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static bindHookPackage(Ljava/lang/String;)V
    .locals 1

    .line 28
    invoke-static {p0}, Lio/github/etaflat/purge/TargetPkg;->isSupported(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 29
    sput-object p0, Lio/github/etaflat/purge/TargetPkg;->boundPkg:Ljava/lang/String;

    :cond_0
    return-void
.end method

.method public static dataDir()Ljava/lang/String;
    .locals 2

    .line 42
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lio/github/etaflat/purge/TargetPkg;->filesDir()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/eta-flat-purge"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static filesDir()Ljava/lang/String;
    .locals 2

    .line 38
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "/data/data/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lio/github/etaflat/purge/TargetPkg;->boundPkg:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/files"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static isSupported(Ljava/lang/String;)Z
    .locals 5

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 21
    :cond_0
    sget-object v1, Lio/github/etaflat/purge/TargetPkg;->SUPPORTED:[Ljava/lang/String;

    array-length v2, v1

    move v3, v0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v1, v3

    .line 22
    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return v0
.end method

.method public static pkg()Ljava/lang/String;
    .locals 1

    .line 34
    sget-object v0, Lio/github/etaflat/purge/TargetPkg;->boundPkg:Ljava/lang/String;

    return-object v0
.end method

.method public static skillsDir()Ljava/lang/String;
    .locals 2

    .line 46
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lio/github/etaflat/purge/TargetPkg;->filesDir()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/skills"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
