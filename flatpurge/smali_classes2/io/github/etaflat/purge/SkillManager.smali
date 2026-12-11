.class public final Lio/github/etaflat/purge/SkillManager;
.super Ljava/lang/Object;
.source "SkillManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/etaflat/purge/SkillManager$SkillEntry;,
        Lio/github/etaflat/purge/SkillManager$ImportResult;
    }
.end annotation


# static fields
.field private static final DISABLED_PREFIX:Ljava/lang/String; = ".disabled-"

.field private static final MAX_ARCHIVE_BYTES:I = 0x1400000

.field private static final PROTECTED:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 27
    const-string v0, "skill-creator"

    const-string v1, "self-improving-agent"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lio/github/etaflat/purge/SkillManager;->PROTECTED:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static copyRec(Ljava/io/File;Ljava/io/File;)Z
    .locals 7

    const/4 v0, 0x0

    .line 492
    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_3

    .line 493
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p1}, Ljava/io/File;->mkdirs()Z

    move-result v1

    if-nez v1, :cond_0

    return v0

    .line 494
    :cond_0
    invoke-virtual {p1, v2, v0}, Ljava/io/File;->setReadable(ZZ)Z

    .line 495
    invoke-virtual {p1, v2, v0}, Ljava/io/File;->setExecutable(ZZ)Z

    .line 496
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 498
    array-length v1, p0

    move v3, v0

    :goto_0
    if-ge v3, v1, :cond_2

    aget-object v4, p0, v3

    .line 499
    new-instance v5, Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, p1, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v4, v5}, Lio/github/etaflat/purge/SkillManager;->copyRec(Ljava/io/File;Ljava/io/File;)Z

    move-result v4

    if-nez v4, :cond_1

    return v0

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return v2

    .line 504
    :cond_3
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 505
    new-instance p0, Ljava/io/FileOutputStream;

    invoke-direct {p0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/16 v3, 0x2000

    .line 507
    :try_start_1
    new-array v3, v3, [B

    .line 509
    :goto_1
    invoke-virtual {v1, v3}, Ljava/io/FileInputStream;->read([B)I

    move-result v4

    if-lez v4, :cond_4

    invoke-virtual {p0, v3, v0, v4}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    .line 511
    :cond_4
    :try_start_2
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    .line 512
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V

    .line 514
    invoke-virtual {p1, v2, v0}, Ljava/io/File;->setReadable(ZZ)Z

    return v2

    :catchall_0
    move-exception p1

    .line 511
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    .line 512
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V

    .line 513
    throw p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    return v0
.end method

.method private static deleteRec(Ljava/io/File;)Z
    .locals 4

    const/4 v0, 0x0

    if-eqz p0, :cond_2

    .line 522
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 523
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 524
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 526
    array-length v2, v1

    :goto_0
    if-ge v0, v2, :cond_1

    aget-object v3, v1, v0

    invoke-static {v3}, Lio/github/etaflat/purge/SkillManager;->deleteRec(Ljava/io/File;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 529
    :cond_1
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    move-result p0

    return p0

    :cond_2
    :goto_1
    return v0
.end method

.method public static deleteSkill(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 6

    .line 227
    invoke-static {p1}, Lio/github/etaflat/purge/SkillManager;->isSafeId(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    invoke-static {p1}, Lio/github/etaflat/purge/SkillManager;->isProtected(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_1

    .line 228
    :cond_0
    invoke-static {p0}, Lio/github/etaflat/purge/FileIO;->skillsDir(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 229
    invoke-static {p0}, Lio/github/etaflat/purge/FileIO;->isInEtaProcess(Landroid/content/Context;)Z

    move-result p0

    const/4 v2, 0x1

    if-eqz p0, :cond_3

    .line 230
    new-instance p0, Ljava/io/File;

    invoke-direct {p0, v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p0}, Lio/github/etaflat/purge/SkillManager;->deleteRec(Ljava/io/File;)Z

    move-result p0

    .line 231
    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, ".disabled-"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v3, v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v3}, Lio/github/etaflat/purge/SkillManager;->deleteRec(Ljava/io/File;)Z

    move-result p1

    if-nez p0, :cond_2

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    return v1

    :cond_2
    :goto_0
    return v2

    .line 234
    :cond_3
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v3, "rm -rf "

    invoke-direct {p0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 235
    invoke-static {v3}, Lio/github/etaflat/purge/FileIO;->shellQuote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " "

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/.disabled-"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 236
    invoke-static {p1}, Lio/github/etaflat/purge/FileIO;->shellQuote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 234
    invoke-static {p0}, Lio/github/etaflat/purge/FileIO;->suSync(Ljava/lang/String;)Lio/github/etaflat/purge/FileIO$SuResult;

    move-result-object p0

    if-eqz p0, :cond_4

    .line 237
    iget p0, p0, Lio/github/etaflat/purge/FileIO$SuResult;->code:I

    if-nez p0, :cond_4

    return v2

    :cond_4
    :goto_1
    return v1
.end method

.method private static findSkillDirs(Ljava/io/File;ILjava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "I",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x3

    if-gt p1, v0, :cond_4

    .line 322
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 323
    :cond_0
    new-instance v0, Ljava/io/File;

    const-string v1, "SKILL.md"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 324
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 325
    invoke-interface {p2, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void

    .line 328
    :cond_1
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    if-nez p0, :cond_2

    goto :goto_1

    .line 330
    :cond_2
    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_4

    aget-object v2, p0, v1

    .line 331
    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "."

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_3

    const-string v3, "__MACOSX"

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    add-int/lit8 v3, p1, 0x1

    .line 332
    invoke-static {v2, v3, p2}, Lio/github/etaflat/purge/SkillManager;->findSkillDirs(Ljava/io/File;ILjava/util/List;)V

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_4
    :goto_1
    return-void
.end method

.method public static importArchive(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;)Lio/github/etaflat/purge/SkillManager$ImportResult;
    .locals 9

    .line 241
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "skill_imp_"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, ".bin"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 242
    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "skill_stage_"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/high16 v2, 0x1400000

    const/4 v3, 0x0

    .line 244
    :try_start_0
    invoke-static {p0, p1, v0, v2}, Lio/github/etaflat/purge/FilePicker;->copyToFile(Landroid/content/Context;Landroid/net/Uri;Ljava/io/File;I)Z

    move-result p1

    if-nez p1, :cond_0

    .line 245
    new-instance p0, Lio/github/etaflat/purge/SkillManager$ImportResult;

    const-string p1, "\u8bfb\u53d6\u538b\u7f29\u5305\u5931\u8d25\u6216\u6587\u4ef6\u8d85\u8fc7 20 MB"

    invoke-direct {p0, v3, v3, p1}, Lio/github/etaflat/purge/SkillManager$ImportResult;-><init>(ZILjava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 289
    :goto_0
    invoke-static {v0}, Lio/github/etaflat/purge/SkillManager;->deleteRec(Ljava/io/File;)Z

    .line 290
    invoke-static {v1}, Lio/github/etaflat/purge/SkillManager;->deleteRec(Ljava/io/File;)Z

    return-object p0

    .line 247
    :cond_0
    :try_start_1
    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    move-result p1

    if-nez p1, :cond_1

    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result p1

    if-nez p1, :cond_1

    .line 248
    new-instance p0, Lio/github/etaflat/purge/SkillManager$ImportResult;

    const-string p1, "\u521b\u5efa\u4e34\u65f6\u89e3\u538b\u76ee\u5f55\u5931\u8d25"

    invoke-direct {p0, v3, v3, p1}, Lio/github/etaflat/purge/SkillManager$ImportResult;-><init>(ZILjava/lang/String;)V

    goto :goto_0

    :cond_1
    const/4 p1, 0x4

    .line 251
    new-array p1, p1, [B

    .line 252
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 253
    invoke-virtual {v2, p1}, Ljava/io/FileInputStream;->read([B)I

    move-result v4

    .line 254
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V

    const/4 v2, 0x2

    const/4 v5, 0x1

    if-lt v4, v2, :cond_2

    .line 256
    aget-byte v6, p1, v3

    const/16 v7, 0x50

    if-ne v6, v7, :cond_2

    aget-byte v6, p1, v5

    const/16 v7, 0x4b

    if-ne v6, v7, :cond_2

    .line 257
    invoke-static {v0, v1}, Lio/github/etaflat/purge/SkillManager;->unpackZip(Ljava/io/File;Ljava/io/File;)V

    goto :goto_1

    :cond_2
    if-lt v4, v2, :cond_3

    .line 258
    aget-byte v2, p1, v3

    and-int/lit16 v2, v2, 0xff

    const/16 v4, 0x1f

    if-ne v2, v4, :cond_3

    aget-byte p1, p1, v5

    and-int/lit16 p1, p1, 0xff

    const/16 v2, 0x8b

    if-ne p1, v2, :cond_3

    .line 259
    new-instance p1, Ljava/util/zip/GZIPInputStream;

    new-instance v2, Ljava/io/BufferedInputStream;

    new-instance v4, Ljava/io/FileInputStream;

    invoke-direct {v4, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v2, v4}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-direct {p1, v2}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 260
    :try_start_2
    invoke-static {p1, v1}, Lio/github/etaflat/purge/SkillManager;->unpackTar(Ljava/io/InputStream;Ljava/io/File;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    goto :goto_1

    :catchall_0
    move-exception p0

    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    throw p0

    .line 262
    :cond_3
    new-instance p1, Ljava/io/BufferedInputStream;

    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {p1, v2}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 263
    :try_start_4
    invoke-static {p1, v1}, Lio/github/etaflat/purge/SkillManager;->unpackTar(Ljava/io/InputStream;Ljava/io/File;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :try_start_5
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 266
    :goto_1
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 267
    invoke-static {v1, v3, p1}, Lio/github/etaflat/purge/SkillManager;->findSkillDirs(Ljava/io/File;ILjava/util/List;)V

    .line 268
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 269
    new-instance p0, Lio/github/etaflat/purge/SkillManager$ImportResult;

    const-string p1, "\u538b\u7f29\u5305\u5185\u672a\u627e\u5230 SKILL.md"

    invoke-direct {p0, v3, v3, p1}, Lio/github/etaflat/purge/SkillManager$ImportResult;-><init>(ZILjava/lang/String;)V

    goto/16 :goto_0

    .line 272
    :cond_4
    invoke-static {p0}, Lio/github/etaflat/purge/FileIO;->skillsDir(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    .line 273
    invoke-static {p2}, Lio/github/etaflat/purge/SkillManager;->sanitizeId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 275
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    move v4, v3

    :cond_5
    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_8

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/io/File;

    .line 276
    invoke-virtual {v6, v1}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_6

    move-object v7, p2

    goto :goto_3

    :cond_6
    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lio/github/etaflat/purge/SkillManager;->sanitizeId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 277
    :goto_3
    invoke-static {v7}, Lio/github/etaflat/purge/SkillManager;->isSafeId(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_7

    goto :goto_2

    .line 278
    :cond_7
    invoke-static {p0, v6, v2, v7}, Lio/github/etaflat/purge/SkillManager;->installOneDir(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_5

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_8
    if-nez v4, :cond_9

    .line 283
    new-instance p0, Lio/github/etaflat/purge/SkillManager$ImportResult;

    const-string p1, "\u6280\u80fd\u76ee\u5f55\u5b89\u88c5\u5931\u8d25\uff0c\u8bf7\u68c0\u67e5 Root \u6743\u9650"

    invoke-direct {p0, v3, v3, p1}, Lio/github/etaflat/purge/SkillManager$ImportResult;-><init>(ZILjava/lang/String;)V

    goto/16 :goto_0

    .line 285
    :cond_9
    new-instance p0, Lio/github/etaflat/purge/SkillManager$ImportResult;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "\u6210\u529f\u5bfc\u5165 "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " \u4e2a\u6280\u80fd\uff08\u91cd\u542f\u5bbf\u4e3b\u751f\u6548\uff09"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v5, v4, p1}, Lio/github/etaflat/purge/SkillManager$ImportResult;-><init>(ZILjava/lang/String;)V

    goto/16 :goto_0

    :catchall_1
    move-exception p0

    .line 263
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    throw p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :catchall_2
    move-exception p0

    .line 287
    :try_start_6
    new-instance p1, Lio/github/etaflat/purge/SkillManager$ImportResult;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5bfc\u5165\u5931\u8d25\uff1a"

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, v3, v3, p0}, Lio/github/etaflat/purge/SkillManager$ImportResult;-><init>(ZILjava/lang/String;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 289
    invoke-static {v0}, Lio/github/etaflat/purge/SkillManager;->deleteRec(Ljava/io/File;)Z

    .line 290
    invoke-static {v1}, Lio/github/etaflat/purge/SkillManager;->deleteRec(Ljava/io/File;)Z

    return-object p1

    :catchall_3
    move-exception p0

    .line 289
    invoke-static {v0}, Lio/github/etaflat/purge/SkillManager;->deleteRec(Ljava/io/File;)Z

    .line 290
    invoke-static {v1}, Lio/github/etaflat/purge/SkillManager;->deleteRec(Ljava/io/File;)Z

    .line 291
    throw p0
.end method

.method private static installOneDir(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 3

    .line 295
    invoke-static {p0}, Lio/github/etaflat/purge/FileIO;->isInEtaProcess(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 296
    new-instance p0, Ljava/io/File;

    invoke-direct {p0, p2, p3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 297
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, ".disabled-"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-direct {v0, p2, p3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 298
    invoke-static {p0}, Lio/github/etaflat/purge/SkillManager;->deleteRec(Ljava/io/File;)Z

    .line 299
    invoke-static {v0}, Lio/github/etaflat/purge/SkillManager;->deleteRec(Ljava/io/File;)Z

    .line 300
    invoke-static {p1, p0}, Lio/github/etaflat/purge/SkillManager;->copyRec(Ljava/io/File;Ljava/io/File;)Z

    move-result p0

    return p0

    .line 302
    :cond_0
    invoke-static {p0}, Lio/github/etaflat/purge/FileIO;->targetPkg(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 303
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lio/github/etaflat/purge/FileIO;->shellQuote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 304
    invoke-static {p2}, Lio/github/etaflat/purge/FileIO;->shellQuote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 305
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lio/github/etaflat/purge/FileIO;->shellQuote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 306
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "/.disabled-"

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lio/github/etaflat/purge/FileIO;->shellQuote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 307
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v2, "set -e; OWN=$(stat -c %u:%g /data/data/"

    invoke-direct {p3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ") || exit 10; mkdir -p "

    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "; chown \"$OWN\" "

    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "; chmod 0755 "

    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "; rm -rf "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "; cp -r "

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "; chown -R \"$OWN\" "

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "; find "

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " -type d -exec chmod 0755 {} +; find "

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " -type f -exec chmod 0644 {} +; CTX=$(stat -c %C /data/data/"

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "/files 2>/dev/null || true); [ -n \"$CTX\" ] && chcon -R \"$CTX\" "

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " 2>/dev/null || true"

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 317
    invoke-static {p0}, Lio/github/etaflat/purge/FileIO;->suSync(Ljava/lang/String;)Lio/github/etaflat/purge/FileIO$SuResult;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 318
    iget p0, p0, Lio/github/etaflat/purge/FileIO$SuResult;->code:I

    if-nez p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public static isProtected(Ljava/lang/String;)Z
    .locals 5

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 67
    :cond_0
    sget-object v1, Lio/github/etaflat/purge/SkillManager;->PROTECTED:[Ljava/lang/String;

    array-length v2, v1

    move v3, v0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v1, v3

    .line 68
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

.method public static isSafeId(Ljava/lang/String;)Z
    .locals 2

    if-eqz p0, :cond_0

    .line 61
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x50

    if-gt v0, v1, :cond_0

    const-string v0, "[A-Za-z0-9._-]+"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 62
    const-string v0, "."

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, ".."

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static list(Landroid/content/Context;)Ljava/util/List;
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lio/github/etaflat/purge/SkillManager$SkillEntry;",
            ">;"
        }
    .end annotation

    .line 74
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 75
    invoke-static {p0}, Lio/github/etaflat/purge/FileIO;->skillsDir(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 76
    invoke-static {p0}, Lio/github/etaflat/purge/FileIO;->isInEtaProcess(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_5

    .line 77
    new-instance p0, Ljava/io/File;

    invoke-direct {p0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 78
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_6

    .line 80
    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_6

    aget-object v4, p0, v3

    .line 81
    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-nez v5, :cond_0

    goto :goto_3

    .line 82
    :cond_0
    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    .line 85
    const-string v6, ".disabled-"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    const/4 v7, 0x1

    if-eqz v6, :cond_1

    const/16 v6, 0xa

    .line 87
    invoke-virtual {v5, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    move v12, v2

    :goto_1
    move-object v9, v5

    goto :goto_2

    .line 88
    :cond_1
    const-string v6, "."

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_2

    goto :goto_3

    :cond_2
    move v12, v7

    goto :goto_1

    .line 94
    :goto_2
    invoke-static {v9}, Lio/github/etaflat/purge/SkillManager;->isSafeId(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_3

    goto :goto_3

    .line 95
    :cond_3
    new-instance v5, Ljava/io/File;

    const-string v6, "SKILL.md"

    invoke-direct {v5, v4, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 96
    invoke-virtual {v5}, Ljava/io/File;->isFile()Z

    move-result v4

    if-nez v4, :cond_4

    goto :goto_3

    :cond_4
    const/16 v4, 0x800

    .line 97
    invoke-static {v5, v4}, Lio/github/etaflat/purge/SkillManager;->readHead(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v4

    .line 98
    invoke-static {v9, v4}, Lio/github/etaflat/purge/SkillManager;->parseSkillMeta(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 99
    new-instance v8, Lio/github/etaflat/purge/SkillManager$SkillEntry;

    aget-object v10, v4, v2

    aget-object v11, v4, v7

    invoke-static {v9}, Lio/github/etaflat/purge/SkillManager;->isProtected(Ljava/lang/String;)Z

    move-result v13

    invoke-direct/range {v8 .. v13}, Lio/github/etaflat/purge/SkillManager$SkillEntry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)V

    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 103
    :cond_5
    invoke-static {v1}, Lio/github/etaflat/purge/FileIO;->shellQuote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 104
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "S="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "; [ -d \"$S\" ] || exit 0; for d in \"$S\"/* \"$S\"/.disabled-*; do [ -d \"$d\" ] || continue; b=$(basename \"$d\"); [ -f \"$d/SKILL.md\" ] || continue; echo \"===ETA_SKILL:$b===\"; head -n 16 \"$d/SKILL.md\"; done"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 111
    invoke-static {p0}, Lio/github/etaflat/purge/FileIO;->suSync(Ljava/lang/String;)Lio/github/etaflat/purge/FileIO$SuResult;

    move-result-object p0

    if-eqz p0, :cond_6

    .line 112
    iget v1, p0, Lio/github/etaflat/purge/FileIO$SuResult;->code:I

    if-nez v1, :cond_6

    iget-object v1, p0, Lio/github/etaflat/purge/FileIO$SuResult;->out:Ljava/lang/String;

    if-eqz v1, :cond_6

    .line 113
    iget-object p0, p0, Lio/github/etaflat/purge/FileIO$SuResult;->out:Ljava/lang/String;

    invoke-static {p0, v0}, Lio/github/etaflat/purge/SkillManager;->parseSuList(Ljava/lang/String;Ljava/util/List;)V

    .line 116
    :cond_6
    new-instance p0, Lio/github/etaflat/purge/SkillManager$1;

    invoke-direct {p0}, Lio/github/etaflat/purge/SkillManager$1;-><init>()V

    invoke-static {v0, p0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-object v0
.end method

.method private static pad512(J)J
    .locals 6

    const-wide/16 v0, 0x200

    .line 446
    rem-long v2, p0, v0

    const-wide/16 v4, 0x0

    cmp-long v4, v2, v4

    if-nez v4, :cond_0

    return-wide p0

    :cond_0
    sub-long/2addr v0, v2

    add-long/2addr p0, v0

    return-wide p0
.end method

.method public static parseSkillMeta(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;
    .locals 8

    const/4 v0, 0x0

    .line 150
    const-string v1, ""

    if-eqz p1, :cond_4

    .line 151
    const-string v2, "\r\n"

    const-string v3, "\n"

    invoke-virtual {p1, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 152
    array-length v2, p1

    move-object v4, p0

    move v3, v0

    :goto_0
    if-ge v3, v2, :cond_5

    aget-object v5, p1, v3

    .line 153
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 154
    const-string v6, "name:"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    const/4 v7, 0x5

    if-le v6, v7, :cond_0

    .line 155
    invoke-virtual {v5, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lio/github/etaflat/purge/SkillManager;->stripQuotes(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_1

    .line 156
    :cond_0
    const-string v6, "description:"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    const/16 v7, 0xc

    if-le v6, v7, :cond_1

    .line 157
    invoke-virtual {v5, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lio/github/etaflat/purge/SkillManager;->stripQuotes(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    .line 158
    :cond_1
    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    const-string v6, "# "

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_2

    const/4 v4, 0x2

    .line 159
    invoke-virtual {v5, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    goto :goto_1

    .line 160
    :cond_2
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_3

    const-string v6, "---"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3

    const-string v6, "#"

    .line 161
    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_3

    const-string v6, ":"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_3

    move-object v1, v5

    :cond_3
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    :cond_4
    move-object v4, p0

    .line 166
    :cond_5
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result p1

    const/16 v2, 0x6e

    if-le p1, v2, :cond_6

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\u2026"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 167
    :cond_6
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_7

    goto :goto_2

    :cond_7
    move-object p0, v4

    :goto_2
    filled-new-array {p0, v1}, [Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static parseSuList(Ljava/lang/String;Ljava/util/List;)V
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lio/github/etaflat/purge/SkillManager$SkillEntry;",
            ">;)V"
        }
    .end annotation

    .line 126
    const-string v0, "===ETA_SKILL:"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 127
    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_3

    aget-object v3, p0, v2

    .line 128
    const-string v4, "==="

    invoke-virtual {v3, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    if-gtz v4, :cond_0

    goto :goto_2

    .line 130
    :cond_0
    invoke-virtual {v3, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    add-int/lit8 v4, v4, 0x3

    .line 131
    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    .line 134
    const-string v4, ".disabled-"

    invoke-virtual {v5, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    const/4 v6, 0x1

    if-eqz v4, :cond_1

    const/16 v4, 0xa

    .line 136
    invoke-virtual {v5, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    move v11, v1

    goto :goto_1

    :cond_1
    move v11, v6

    :goto_1
    move-object v8, v5

    .line 141
    invoke-static {v8}, Lio/github/etaflat/purge/SkillManager;->isSafeId(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_2

    goto :goto_2

    .line 142
    :cond_2
    invoke-static {v8, v3}, Lio/github/etaflat/purge/SkillManager;->parseSkillMeta(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 143
    new-instance v7, Lio/github/etaflat/purge/SkillManager$SkillEntry;

    aget-object v9, v3, v1

    aget-object v10, v3, v6

    invoke-static {v8}, Lio/github/etaflat/purge/SkillManager;->isProtected(Ljava/lang/String;)Z

    move-result v12

    invoke-direct/range {v7 .. v12}, Lio/github/etaflat/purge/SkillManager$SkillEntry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)V

    invoke-interface {p1, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method private static readExact(Ljava/io/InputStream;[BI)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p2, :cond_1

    sub-int v1, p2, v0

    .line 453
    invoke-virtual {p0, p1, v0, v1}, Ljava/io/InputStream;->read([BII)I

    move-result v1

    if-gez v1, :cond_0

    goto :goto_1

    :cond_0
    add-int/2addr v0, v1

    goto :goto_0

    :cond_1
    :goto_1
    return v0
.end method

.method private static readHead(Ljava/io/File;I)Ljava/lang/String;
    .locals 5

    .line 179
    const-string v0, ""

    const/4 v1, 0x0

    .line 181
    :try_start_0
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 182
    :try_start_1
    new-array p0, p1, [B

    .line 183
    invoke-virtual {v2, p0}, Ljava/io/FileInputStream;->read([B)I

    move-result p1

    if-gtz p1, :cond_0

    goto :goto_0

    .line 184
    :cond_0
    new-instance v1, Ljava/lang/String;

    const-string v3, "UTF-8"

    const/4 v4, 0x0

    invoke-direct {v1, p0, v4, p1, v3}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move-object v0, v1

    .line 188
    :goto_0
    :try_start_2
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    return-object v0

    :catchall_1
    move-object v1, v2

    :catchall_2
    if-eqz v1, :cond_1

    :try_start_3
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    :catchall_3
    :cond_1
    return-object v0
.end method

.method private static safeDest(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p1, :cond_4

    .line 346
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-gez v0, :cond_4

    const/16 v0, 0x5c

    const/16 v1, 0x2f

    .line 349
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    .line 350
    :goto_0
    const-string v1, "./"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 351
    :cond_0
    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "../"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, ".."

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 354
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p0, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 355
    invoke-virtual {p0}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object p0

    .line 356
    invoke-virtual {v1}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v0

    .line 357
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_1

    .line 358
    :cond_1
    new-instance p0, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "escaped root: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    :goto_1
    return-object v1

    .line 352
    :cond_3
    new-instance p0, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "path traversal rejected: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 347
    :cond_4
    new-instance p0, Ljava/io/IOException;

    const-string p1, "invalid entry name"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static sanitizeId(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 338
    const-string v0, "custom-skill"

    if-nez p0, :cond_0

    return-object v0

    .line 339
    :cond_0
    const-string v1, "\\.(tar\\.gz|tgz|tar|zip)$"

    const-string v2, ""

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 340
    const-string v1, "[^A-Za-z0-9._-]+"

    const-string v3, "-"

    invoke-virtual {p0, v1, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "^[-.]+|[-.]+$"

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 341
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "."

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, ".."

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    .line 342
    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x40

    if-le v0, v1, :cond_2

    const/4 v0, 0x0

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_2
    return-object p0

    :cond_3
    :goto_0
    return-object v0
.end method

.method public static setAllEnabled(Landroid/content/Context;Z)I
    .locals 4

    .line 216
    invoke-static {p0}, Lio/github/etaflat/purge/SkillManager;->list(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 218
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/github/etaflat/purge/SkillManager$SkillEntry;

    .line 219
    iget-boolean v3, v2, Lio/github/etaflat/purge/SkillManager$SkillEntry;->enabled:Z

    if-eq v3, p1, :cond_0

    iget-object v2, v2, Lio/github/etaflat/purge/SkillManager$SkillEntry;->id:Ljava/lang/String;

    invoke-static {p0, v2, p1}, Lio/github/etaflat/purge/SkillManager;->setEnabled(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method public static setEnabled(Landroid/content/Context;Ljava/lang/String;Z)Z
    .locals 6

    .line 193
    invoke-static {p1}, Lio/github/etaflat/purge/SkillManager;->isSafeId(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 194
    :cond_0
    invoke-static {p0}, Lio/github/etaflat/purge/FileIO;->skillsDir(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 196
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, ".disabled-"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 197
    invoke-static {p0}, Lio/github/etaflat/purge/FileIO;->isInEtaProcess(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 198
    new-instance p0, Ljava/io/File;

    if-eqz p2, :cond_1

    move-object v1, v2

    goto :goto_0

    :cond_1
    move-object v1, p1

    :goto_0
    invoke-direct {p0, v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 199
    new-instance v1, Ljava/io/File;

    if-eqz p2, :cond_2

    goto :goto_1

    :cond_2
    move-object p1, v2

    :goto_1
    invoke-direct {v1, v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 200
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result p1

    if-nez p1, :cond_3

    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result p0

    return p0

    .line 201
    :cond_3
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_4

    invoke-static {v1}, Lio/github/etaflat/purge/SkillManager;->deleteRec(Ljava/io/File;)Z

    .line 202
    :cond_4
    invoke-virtual {p0, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p0

    return p0

    .line 204
    :cond_5
    invoke-static {p0}, Lio/github/etaflat/purge/FileIO;->targetPkg(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 205
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p2, :cond_6

    move-object v5, v2

    goto :goto_2

    :cond_6
    move-object v5, p1

    :goto_2
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lio/github/etaflat/purge/FileIO;->shellQuote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 206
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p2, :cond_7

    goto :goto_3

    :cond_7
    move-object p1, v2

    :goto_3
    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lio/github/etaflat/purge/FileIO;->shellQuote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 207
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "set -e; [ -d "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " ] || { [ -d "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " ] && exit 0 || exit 1; }; rm -rf "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "; mv "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "; OWN=$(stat -c %u:%g /data/data/"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "); [ -n \"$OWN\" ] && chown -R \"$OWN\" "

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " || true"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 211
    invoke-static {p0}, Lio/github/etaflat/purge/FileIO;->suSync(Ljava/lang/String;)Lio/github/etaflat/purge/FileIO$SuResult;

    move-result-object p0

    if-eqz p0, :cond_8

    .line 212
    iget p0, p0, Lio/github/etaflat/purge/FileIO$SuResult;->code:I

    if-nez p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    return v1
.end method

.method private static skipFully(Ljava/io/InputStream;J)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x1000

    .line 461
    new-array v1, v0, [B

    :goto_0
    const-wide/16 v2, 0x0

    cmp-long v2, p1, v2

    if-lez v2, :cond_1

    int-to-long v2, v0

    .line 464
    invoke-static {v2, v3, p1, p2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    long-to-int v2, v2

    const/4 v3, 0x0

    invoke-virtual {p0, v1, v3, v2}, Ljava/io/InputStream;->read([BII)I

    move-result v2

    if-gez v2, :cond_0

    goto :goto_1

    :cond_0
    int-to-long v2, v2

    sub-long/2addr p1, v2

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method

.method private static stripQuotes(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 171
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x2

    if-lt v0, v1, :cond_2

    const-string v0, "\""

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 172
    :cond_0
    const-string v0, "\'"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 173
    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_2
    return-object p0
.end method

.method private static tarOctal([BII)J
    .locals 7

    const-wide/16 v0, 0x0

    move v2, p1

    move-wide v3, v0

    :goto_0
    add-int v5, p1, p2

    if-ge v2, v5, :cond_3

    .line 480
    aget-byte v5, p0, v2

    if-eqz v5, :cond_1

    const/16 v6, 0x20

    if-ne v5, v6, :cond_0

    goto :goto_1

    :cond_0
    const/16 v6, 0x30

    if-lt v5, v6, :cond_2

    const/16 v6, 0x37

    if-gt v5, v6, :cond_2

    const/4 v6, 0x3

    shl-long/2addr v3, v6

    add-int/lit8 v5, v5, -0x30

    int-to-long v5, v5

    add-long/2addr v3, v5

    goto :goto_2

    :cond_1
    :goto_1
    cmp-long v5, v3, v0

    if-eqz v5, :cond_2

    goto :goto_3

    :cond_2
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    :goto_3
    return-wide v3
.end method

.method private static tarStr([BII)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    add-int/2addr p2, p1

    move v0, p1

    :goto_0
    if-ge v0, p2, :cond_0

    .line 473
    aget-byte v1, p0, v0

    if-eqz v1, :cond_0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 474
    :cond_0
    new-instance p2, Ljava/lang/String;

    sub-int/2addr v0, p1

    const-string v1, "UTF-8"

    invoke-direct {p2, p0, p1, v0, v1}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static unpackTar(Ljava/io/InputStream;Ljava/io/File;)V
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x200

    .line 391
    new-array v1, v0, [B

    const/16 v2, 0x2000

    .line 392
    new-array v3, v2, [B

    .line 393
    :cond_0
    :goto_0
    invoke-static {p0, v1, v0}, Lio/github/etaflat/purge/SkillManager;->readExact(Ljava/io/InputStream;[BI)I

    move-result v4

    if-ne v4, v0, :cond_e

    const/4 v4, 0x0

    move v5, v4

    :goto_1
    if-ge v5, v0, :cond_e

    .line 396
    aget-byte v6, v1, v5

    if-eqz v6, :cond_d

    const/16 v5, 0x64

    .line 399
    invoke-static {v1, v4, v5}, Lio/github/etaflat/purge/SkillManager;->tarStr([BII)Ljava/lang/String;

    move-result-object v5

    const/16 v6, 0x159

    const/16 v7, 0x9b

    .line 400
    invoke-static {v1, v6, v7}, Lio/github/etaflat/purge/SkillManager;->tarStr([BII)Ljava/lang/String;

    move-result-object v6

    .line 401
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    const-string v8, "/"

    if-nez v7, :cond_1

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :cond_1
    const/16 v6, 0x7c

    const/16 v7, 0xc

    .line 402
    invoke-static {v1, v6, v7}, Lio/github/etaflat/purge/SkillManager;->tarOctal([BII)J

    move-result-wide v6

    const/16 v9, 0x9c

    .line 403
    aget-byte v9, v1, v9

    .line 404
    const-string v10, "./"

    invoke-virtual {v5, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_c

    const-string v10, "."

    invoke-virtual {v5, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_2

    goto/16 :goto_6

    :cond_2
    const/16 v10, 0x32

    if-eq v9, v10, :cond_b

    const/16 v10, 0x31

    if-ne v9, v10, :cond_3

    goto/16 :goto_5

    :cond_3
    const/16 v10, 0x35

    if-eq v9, v10, :cond_a

    .line 413
    invoke-virtual {v5, v8}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_4

    goto :goto_4

    :cond_4
    if-eqz v9, :cond_6

    const/16 v8, 0x30

    if-ne v9, v8, :cond_5

    goto :goto_2

    .line 440
    :cond_5
    invoke-static {v6, v7}, Lio/github/etaflat/purge/SkillManager;->pad512(J)J

    move-result-wide v4

    invoke-static {p0, v4, v5}, Lio/github/etaflat/purge/SkillManager;->skipFully(Ljava/io/InputStream;J)V

    goto :goto_0

    .line 420
    :cond_6
    :goto_2
    invoke-static {p1, v5}, Lio/github/etaflat/purge/SkillManager;->safeDest(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v5

    .line 421
    invoke-virtual {v5}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v8

    if-eqz v8, :cond_7

    .line 422
    invoke-virtual {v8}, Ljava/io/File;->isDirectory()Z

    move-result v9

    if-nez v9, :cond_7

    invoke-virtual {v8}, Ljava/io/File;->mkdirs()Z

    .line 423
    :cond_7
    new-instance v8, Ljava/io/FileOutputStream;

    invoke-direct {v8, v5}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    move-wide v9, v6

    :goto_3
    const-wide/16 v11, 0x0

    cmp-long v5, v9, v11

    if-lez v5, :cond_9

    int-to-long v11, v2

    .line 427
    :try_start_0
    invoke-static {v11, v12, v9, v10}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v11

    long-to-int v5, v11

    .line 428
    invoke-virtual {p0, v3, v4, v5}, Ljava/io/InputStream;->read([BII)I

    move-result v5

    if-lez v5, :cond_8

    .line 430
    invoke-virtual {v8, v3, v4, v5}, Ljava/io/FileOutputStream;->write([BII)V

    int-to-long v11, v5

    sub-long/2addr v9, v11

    goto :goto_3

    .line 429
    :cond_8
    new-instance p0, Ljava/io/IOException;

    const-string p1, "unexpected tar EOF"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    move-exception p0

    .line 434
    invoke-virtual {v8}, Ljava/io/FileOutputStream;->close()V

    .line 435
    throw p0

    .line 434
    :cond_9
    invoke-virtual {v8}, Ljava/io/FileOutputStream;->close()V

    const-wide/16 v4, 0x200

    .line 436
    rem-long/2addr v6, v4

    sub-long v6, v4, v6

    rem-long/2addr v6, v4

    cmp-long v4, v6, v11

    if-lez v4, :cond_0

    .line 437
    invoke-static {p0, v6, v7}, Lio/github/etaflat/purge/SkillManager;->skipFully(Ljava/io/InputStream;J)V

    goto/16 :goto_0

    .line 414
    :cond_a
    :goto_4
    invoke-static {p1, v5}, Lio/github/etaflat/purge/SkillManager;->safeDest(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v4

    .line 415
    invoke-virtual {v4}, Ljava/io/File;->mkdirs()Z

    .line 416
    invoke-static {v6, v7}, Lio/github/etaflat/purge/SkillManager;->pad512(J)J

    move-result-wide v4

    invoke-static {p0, v4, v5}, Lio/github/etaflat/purge/SkillManager;->skipFully(Ljava/io/InputStream;J)V

    goto/16 :goto_0

    .line 410
    :cond_b
    :goto_5
    invoke-static {v6, v7}, Lio/github/etaflat/purge/SkillManager;->pad512(J)J

    move-result-wide v4

    invoke-static {p0, v4, v5}, Lio/github/etaflat/purge/SkillManager;->skipFully(Ljava/io/InputStream;J)V

    goto/16 :goto_0

    .line 405
    :cond_c
    :goto_6
    invoke-static {v6, v7}, Lio/github/etaflat/purge/SkillManager;->pad512(J)J

    move-result-wide v4

    invoke-static {p0, v4, v5}, Lio/github/etaflat/purge/SkillManager;->skipFully(Ljava/io/InputStream;J)V

    goto/16 :goto_0

    :cond_d
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_1

    :cond_e
    return-void
.end method

.method private static unpackZip(Ljava/io/File;Ljava/io/File;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 364
    new-instance v0, Ljava/util/zip/ZipInputStream;

    new-instance v1, Ljava/io/BufferedInputStream;

    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v0, v1}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V

    const/16 p0, 0x2000

    .line 367
    :try_start_0
    new-array p0, p0, [B

    .line 368
    :goto_0
    invoke-virtual {v0}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 369
    invoke-virtual {v1}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v2}, Lio/github/etaflat/purge/SkillManager;->safeDest(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    .line 370
    invoke-virtual {v1}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 371
    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    goto :goto_2

    .line 373
    :cond_0
    invoke-virtual {v2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 374
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-nez v3, :cond_1

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 375
    :cond_1
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 378
    :goto_1
    :try_start_1
    invoke-virtual {v0, p0}, Ljava/util/zip/ZipInputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_2

    const/4 v3, 0x0

    invoke-virtual {v1, p0, v3, v2}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    .line 380
    :cond_2
    :try_start_2
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    .line 383
    :goto_2
    invoke-virtual {v0}, Ljava/util/zip/ZipInputStream;->closeEntry()V

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 380
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    .line 381
    throw p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 386
    :cond_3
    invoke-virtual {v0}, Ljava/util/zip/ZipInputStream;->close()V

    return-void

    :catchall_1
    move-exception p0

    invoke-virtual {v0}, Ljava/util/zip/ZipInputStream;->close()V

    .line 387
    throw p0
.end method
