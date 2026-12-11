.class public final Lio/github/etaflat/purge/Config;
.super Ljava/lang/Object;
.source "Config.java"


# static fields
.field public static final KEY_AUTO_RETRY:Ljava/lang/String; = "autoRetry"

.field public static final KEY_CONTENT_FILTER:Ljava/lang/String; = "contentFilter"

.field public static final KEY_ENABLED:Ljava/lang/String; = "enabled"

.field public static final KEY_ENTRY_LONG_PRESS:Ljava/lang/String; = "entryLongPress"

.field public static final KEY_INJECT:Ljava/lang/String; = "inject"

.field public static final KEY_KILL_REASONING:Ljava/lang/String; = "killReasoning"

.field public static final KEY_MODEL_OVERRIDE:Ljava/lang/String; = "modelOverride"

.field public static final KEY_NEUTRALIZE_REFUSAL:Ljava/lang/String; = "neutralizeRefusal"

.field public static final KEY_PATCH_TOOLS:Ljava/lang/String; = "patchTools"

.field public static final KEY_REFUSAL_PROBE:Ljava/lang/String; = "refusalProbe"

.field public static final KEY_SAFETY:Ljava/lang/String; = "safety"

.field public static final KEY_SENSITIVE:Ljava/lang/String; = "sensitive"

.field public static final KEY_UNAVAILABLE:Ljava/lang/String; = "unavailable"

.field public static final KEY_UNREDACT:Ljava/lang/String; = "unredact"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static defaultFor(Ljava/lang/String;)Z
    .locals 1

    .line 34
    const-string v0, "safety"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "modelOverride"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "killReasoning"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x1

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method public static ensureDir()V
    .locals 3

    .line 53
    :try_start_0
    new-instance v0, Ljava/io/File;

    invoke-static {}, Lio/github/etaflat/purge/TargetPkg;->dataDir()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 54
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    :cond_0
    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 55
    invoke-virtual {v0, v2, v1}, Ljava/io/File;->setReadable(ZZ)Z

    .line 56
    invoke-virtual {v0, v2, v2}, Ljava/io/File;->setWritable(ZZ)Z

    .line 57
    invoke-virtual {v0, v2, v1}, Ljava/io/File;->setExecutable(ZZ)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public static extractBool(Ljava/lang/String;Ljava/lang/String;Z)Z
    .locals 2

    const-string v0, "\""

    if-eqz p0, :cond_5

    if-nez p1, :cond_0

    goto :goto_1

    .line 87
    :cond_0
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 88
    invoke-virtual {p0, p1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-gez v0, :cond_1

    goto :goto_1

    .line 90
    :cond_1
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    add-int/2addr v0, p1

    const/16 p1, 0x3a

    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->indexOf(II)I

    move-result p1

    if-gez p1, :cond_2

    goto :goto_1

    :cond_2
    const/4 v0, 0x1

    add-int/2addr p1, v0

    .line 93
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-ge p1, v1, :cond_3

    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-static {v1}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v1

    if-eqz v1, :cond_3

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 94
    :cond_3
    const-string v1, "true"

    invoke-virtual {p0, v1, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;I)Z

    move-result v1

    if-eqz v1, :cond_4

    return v0

    .line 95
    :cond_4
    const-string v0, "false"

    invoke-virtual {p0, v0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;I)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_5

    const/4 p0, 0x0

    return p0

    :catchall_0
    :cond_5
    :goto_1
    return p2
.end method

.method public static filePath()Ljava/lang/String;
    .locals 2

    .line 30
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lio/github/etaflat/purge/TargetPkg;->dataDir()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/config.json"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static get(Ljava/lang/String;)Z
    .locals 2

    .line 41
    invoke-static {p0}, Lio/github/etaflat/purge/Config;->defaultFor(Ljava/lang/String;)Z

    move-result v0

    .line 43
    :try_start_0
    invoke-static {}, Lio/github/etaflat/purge/Config;->filePath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lio/github/etaflat/purge/Config;->readFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 45
    :cond_0
    invoke-static {v1, p0, v0}, Lio/github/etaflat/purge/Config;->extractBool(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    :goto_0
    return v0
.end method

.method public static readFile(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    const/4 v0, 0x0

    .line 64
    :try_start_0
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 65
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result p0

    if-nez p0, :cond_0

    return-object v0

    .line 66
    :cond_0
    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long p0, v2, v4

    if-ltz p0, :cond_4

    const-wide/32 v4, 0x200000

    cmp-long p0, v2, v4

    if-lez p0, :cond_1

    goto :goto_2

    .line 68
    :cond_1
    new-instance p0, Ljava/io/FileInputStream;

    invoke-direct {p0, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    long-to-int v1, v2

    .line 69
    :try_start_1
    new-array v2, v1, [B

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v1, :cond_3

    sub-int v5, v1, v4

    .line 72
    invoke-virtual {p0, v2, v4, v5}, Ljava/io/FileInputStream;->read([BII)I

    move-result v5

    if-gez v5, :cond_2

    goto :goto_1

    :cond_2
    add-int/2addr v4, v5

    goto :goto_0

    .line 76
    :cond_3
    :goto_1
    new-instance v1, Ljava/lang/String;

    const-string v5, "UTF-8"

    invoke-direct {v1, v2, v3, v4, v5}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 80
    :try_start_2
    invoke-virtual {p0}, Ljava/io/FileInputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    return-object v1

    :cond_4
    :goto_2
    return-object v0

    :catchall_1
    move-object p0, v0

    :catchall_2
    if-eqz p0, :cond_5

    :try_start_3
    invoke-virtual {p0}, Ljava/io/FileInputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    :catchall_3
    :cond_5
    return-object v0
.end method
