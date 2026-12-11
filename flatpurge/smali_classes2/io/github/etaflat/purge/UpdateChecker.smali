.class public final Lio/github/etaflat/purge/UpdateChecker;
.super Ljava/lang/Object;
.source "UpdateChecker.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/etaflat/purge/UpdateChecker$ReleaseInfo;,
        Lio/github/etaflat/purge/UpdateChecker$Callback;,
        Lio/github/etaflat/purge/UpdateChecker$CheckResult;
    }
.end annotation


# static fields
.field public static final DEFAULT_MANIFEST_URL:Ljava/lang/String; = ""

.field public static final URL_FILE:Ljava/lang/String; = "update_url.txt"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static checkAsync(Landroid/content/Context;Lio/github/etaflat/purge/UpdateChecker$Callback;)V
    .locals 2

    .line 115
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lio/github/etaflat/purge/UpdateChecker$1;

    invoke-direct {v1, p0, p1}, Lio/github/etaflat/purge/UpdateChecker$1;-><init>(Landroid/content/Context;Lio/github/etaflat/purge/UpdateChecker$Callback;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 124
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public static checkSync(Landroid/content/Context;)Lio/github/etaflat/purge/UpdateChecker$CheckResult;
    .locals 10

    .line 128
    const-string v0, "?"

    .line 0
    const-string v1, "\u670d\u52a1\u5668\u8fd4\u56de HTTP "

    .line 128
    invoke-static {p0}, Lio/github/etaflat/purge/UpdateChecker;->currentVersionCode(Landroid/content/Context;)I

    move-result v5

    .line 129
    invoke-static {p0}, Lio/github/etaflat/purge/UpdateChecker;->currentVersionName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v6

    .line 130
    invoke-static {p0}, Lio/github/etaflat/purge/UpdateChecker;->getManifestUrl(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_e

    .line 131
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto/16 :goto_3

    :cond_0
    const/4 v9, 0x0

    .line 138
    :try_start_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_1

    const-string v0, "&"

    :cond_1
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "t="

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 139
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    const/16 v0, 0x1f40

    .line 140
    :try_start_1
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v0, 0x2710

    .line 141
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 142
    const-string v0, "Cache-Control"

    const-string v2, "no-cache"

    invoke-virtual {p0, v0, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 143
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    const/16 v2, 0xc8

    if-lt v0, v2, :cond_8

    const/16 v2, 0x12c

    if-lt v0, v2, :cond_2

    goto :goto_1

    .line 147
    :cond_2
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v9

    .line 148
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x1000

    .line 149
    new-array v1, v1, [B

    const/4 v2, 0x0

    move v3, v2

    .line 151
    :goto_0
    invoke-virtual {v9, v1}, Ljava/io/InputStream;->read([B)I

    move-result v4

    if-lez v4, :cond_4

    add-int/2addr v3, v4

    const/high16 v7, 0x80000

    if-gt v3, v7, :cond_3

    .line 154
    invoke-virtual {v0, v1, v2, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 153
    :cond_3
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "\u6e05\u5355\u4f53\u79ef\u8fc7\u5927"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 156
    :cond_4
    new-instance v1, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    const-string v3, "UTF-8"

    invoke-direct {v1, v0, v3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-static {v1}, Lio/github/etaflat/purge/UpdateChecker;->parseRelease(Ljava/lang/String;)Lio/github/etaflat/purge/UpdateChecker$ReleaseInfo;

    move-result-object v7

    move v0, v2

    .line 157
    new-instance v2, Lio/github/etaflat/purge/UpdateChecker$CheckResult;

    iget v1, v7, Lio/github/etaflat/purge/UpdateChecker$ReleaseInfo;->versionCode:I

    if-le v1, v5, :cond_5

    const/4 v0, 0x1

    :cond_5
    move v4, v0

    const/4 v8, 0x0

    const/4 v3, 0x1

    invoke-direct/range {v2 .. v8}, Lio/github/etaflat/purge/UpdateChecker$CheckResult;-><init>(ZZILjava/lang/String;Lio/github/etaflat/purge/UpdateChecker$ReleaseInfo;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    if-eqz v9, :cond_6

    .line 161
    :try_start_2
    invoke-virtual {v9}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    :cond_6
    if-eqz p0, :cond_7

    .line 162
    :try_start_3
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    :cond_7
    return-object v2

    .line 145
    :cond_8
    :goto_1
    :try_start_4
    new-instance v2, Lio/github/etaflat/purge/UpdateChecker$CheckResult;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v7, 0x0

    invoke-direct/range {v2 .. v8}, Lio/github/etaflat/purge/UpdateChecker$CheckResult;-><init>(ZZILjava/lang/String;Lio/github/etaflat/purge/UpdateChecker$ReleaseInfo;Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    if-eqz p0, :cond_9

    .line 162
    :try_start_5
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :catchall_2
    :cond_9
    return-object v2

    :catchall_3
    move-exception v0

    move-object v1, v9

    move-object v9, p0

    move-object p0, v0

    goto :goto_2

    :catchall_4
    move-exception v0

    move-object p0, v0

    move-object v1, v9

    .line 159
    :goto_2
    :try_start_6
    new-instance v2, Lio/github/etaflat/purge/UpdateChecker$CheckResult;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u68c0\u67e5\u5931\u8d25\uff1a"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v7, 0x0

    invoke-direct/range {v2 .. v8}, Lio/github/etaflat/purge/UpdateChecker$CheckResult;-><init>(ZZILjava/lang/String;Lio/github/etaflat/purge/UpdateChecker$ReleaseInfo;Ljava/lang/String;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_7

    if-eqz v1, :cond_a

    .line 161
    :try_start_7
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    :catchall_5
    :cond_a
    if-eqz v9, :cond_b

    .line 162
    :try_start_8
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_6

    :catchall_6
    :cond_b
    return-object v2

    :catchall_7
    move-exception v0

    move-object p0, v0

    if-eqz v1, :cond_c

    .line 161
    :try_start_9
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_8

    :catchall_8
    :cond_c
    if-eqz v9, :cond_d

    .line 162
    :try_start_a
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_9

    .line 163
    :catchall_9
    :cond_d
    throw p0

    .line 132
    :cond_e
    :goto_3
    new-instance v2, Lio/github/etaflat/purge/UpdateChecker$CheckResult;

    const/4 v7, 0x0

    const-string v8, "\u5c1a\u672a\u914d\u7f6e\u66f4\u65b0\u6e90 URL\uff0c\u8bf7\u5148\u5728\u300c\u8bbe\u7f6e\u300d\u9875\u586b\u5165 version.json \u94fe\u63a5"

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-direct/range {v2 .. v8}, Lio/github/etaflat/purge/UpdateChecker$CheckResult;-><init>(ZZILjava/lang/String;Lio/github/etaflat/purge/UpdateChecker$ReleaseInfo;Ljava/lang/String;)V

    return-object v2
.end method

.method public static currentVersionCode(Landroid/content/Context;)I
    .locals 2

    .line 98
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const-string v0, "io.github.etaflat.purge"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    .line 99
    invoke-virtual {p0}, Landroid/content/pm/PackageInfo;->getLongVersionCode()J

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    long-to-int p0, v0

    return p0

    :catchall_0
    const/4 p0, 0x1

    return p0
.end method

.method public static currentVersionName(Landroid/content/Context;)Ljava/lang/String;
    .locals 3

    .line 107
    const-string v0, "1.0.0"

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const-string v1, "io.github.etaflat.purge"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    .line 108
    iget-object v1, p0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    if-eqz v1, :cond_0

    iget-object p0, p0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    :cond_0
    return-object v0
.end method

.method public static getManifestUrl(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 72
    :try_start_0
    const-string v0, "update_url.txt"

    invoke-static {p0, v0}, Lio/github/etaflat/purge/FileIO;->readFileSync(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 73
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, "http"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 74
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 77
    :catchall_0
    :cond_0
    const-string p0, ""

    return-object p0
.end method

.method public static parseRelease(Ljava/lang/String;)Lio/github/etaflat/purge/UpdateChecker$ReleaseInfo;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 81
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 82
    const-string p0, "latest"

    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 83
    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 84
    :cond_0
    const-string p0, "versionCode"

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    .line 85
    const-string p0, "versionName"

    const-string v1, ""

    invoke-virtual {v0, p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 86
    const-string p0, "publishedAt"

    invoke-virtual {v0, p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 87
    const-string p0, "changelog"

    invoke-virtual {v0, p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 88
    const-string p0, "url"

    invoke-virtual {v0, p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v2, "downloadUrl"

    invoke-virtual {v0, v2, p0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    .line 89
    const-string p0, "extractCode"

    invoke-virtual {v0, p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "passcode"

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    if-lez v3, :cond_1

    .line 90
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_1

    .line 93
    new-instance v2, Lio/github/etaflat/purge/UpdateChecker$ReleaseInfo;

    invoke-direct/range {v2 .. v8}, Lio/github/etaflat/purge/UpdateChecker$ReleaseInfo;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v2

    .line 91
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "\u6e05\u5355\u7f3a\u5c11 versionCode \u6216 versionName"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
