.class public final Lio/github/etaflat/purge/HealthCheck;
.super Ljava/lang/Object;
.source "HealthCheck.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static hint(Ljava/lang/StringBuilder;Ljava/lang/String;)V
    .locals 1

    .line 13
    const-string v0, "\u3000\u3000\u2192 "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\n"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void
.end method

.method private static intOf(Ljava/lang/String;Ljava/lang/String;)I
    .locals 4

    const-string v0, "\""

    const/4 v1, -0x1

    .line 180
    :try_start_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\":"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-gez v0, :cond_0

    return v1

    .line 182
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    add-int/lit8 p1, p1, 0x3

    add-int/2addr v0, p1

    move p1, v0

    .line 184
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge p1, v2, :cond_2

    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->isDigit(C)Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x2d

    if-ne v2, v3, :cond_2

    :cond_1
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 185
    :cond_2
    invoke-virtual {p0, v0, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    return v1
.end method

.method private static lastLine(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 171
    invoke-virtual {p0, p1}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result p1

    if-gez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const/16 v0, 0xa

    .line 173
    invoke-virtual {p0, v0, p1}, Ljava/lang/String;->lastIndexOf(II)I

    move-result v1

    .line 174
    invoke-virtual {p0, v0, p1}, Ljava/lang/String;->indexOf(II)I

    move-result p1

    if-gez v1, :cond_1

    const/4 v0, 0x0

    goto :goto_0

    :cond_1
    add-int/lit8 v0, v1, 0x1

    :goto_0
    if-gez p1, :cond_2

    .line 175
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    :cond_2
    invoke-virtual {p0, v0, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static run(Landroid/content/Context;)Ljava/lang/String;
    .locals 22

    move-object/from16 v0, p0

    .line 17
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 20
    invoke-static {v0}, Lio/github/etaflat/purge/FileIO;->targetPkg(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    .line 21
    const-string v3, "Flat Purge \u4f53\u68c0\uff08by \u5f81\u5357\uff09\n\u76ee\u6807\u5bbf\u4e3b\uff1a"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 22
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\n\n\u3010\u6587\u4ef6\u3011\n"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 26
    const-string v3, "messages.txt"

    const-string v4, "disclaimer.txt"

    const-string v5, "config.json"

    const-string v6, "prompt-core.md"

    const-string v7, "append.md"

    filled-new-array {v5, v6, v7, v3, v4}, [Ljava/lang/String;

    move-result-object v3

    .line 27
    const-string v4, "\u793a\u8303\u5bf9\u8bdd"

    const-string v7, "\u514d\u8d23\u6587\u672c"

    const-string v8, "\u914d\u7f6e\u5f00\u5173"

    const-string v9, "\u63d0\u793a\u8bcd\u9aa8\u67b6"

    const-string v10, "\u8ffd\u52a0\u63d0\u793a\u8bcd"

    filled-new-array {v8, v9, v10, v4, v7}, [Ljava/lang/String;

    move-result-object v4

    const/4 v7, 0x0

    move v8, v7

    move v9, v8

    .line 28
    :goto_0
    const-string v10, "\u2713 "

    const-string v11, "\u2717 "

    const-string v12, "\uff08"

    const/4 v13, 0x5

    if-ge v8, v13, :cond_1

    .line 29
    aget-object v13, v3, v8

    invoke-static {v0, v13}, Lio/github/etaflat/purge/FileIO;->readFileSync(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    if-eqz v13, :cond_0

    .line 30
    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v14

    if-lez v14, :cond_0

    .line 31
    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v10, v3, v8

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v10, v4, v8

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, "\uff09"

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v10

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, " \u5b57\u7b26\n"

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 33
    :cond_0
    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v10, v3, v8

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v10, v4, v8

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, "\uff09\u7f3a\u5931\u6216\u8bfb\u4e0d\u5230\n"

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 34
    const-string v10, "\u70b9\u4e0b\u65b9\u300c\u8865\u9f50\u7f3a\u5931\u6587\u4ef6\u300d\u81ea\u52a8\u751f\u6210\uff1b\u82e5\u8865\u4e0d\u4e0a\uff0c\u89c1\u6587\u672b\u3010\u5e38\u89c1\u6392\u67e5\u3011\u7b2c 2 \u6b65"

    invoke-static {v1, v10}, Lio/github/etaflat/purge/HealthCheck;->hint(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    add-int/lit8 v9, v9, 0x1

    :goto_1
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 39
    :cond_1
    const-string v3, "scenes"

    invoke-static {v0, v3}, Lio/github/etaflat/purge/FileIO;->countFiles(Landroid/content/Context;Ljava/lang/String;)I

    move-result v3

    const/16 v4, 0x19

    if-lt v3, v4, :cond_2

    .line 41
    const-string v4, "\u2713 scenes/ "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " \u4e2a\u573a\u666f\n"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_3

    :cond_2
    if-lez v3, :cond_3

    .line 43
    const-string v4, "\u25b3 scenes/ \u4ec5 "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " \u4e2a\uff08\u5e94 25\uff09\n"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 44
    const-string v3, "\u70b9\u300c\u8865\u9f50\u7f3a\u5931\u6587\u4ef6\u300d\uff0c\u53ea\u8865\u7f3a\u7684\u90a3\u51e0\u4e2a\uff0c\u5df2\u6709\u6587\u4ef6\u4e0d\u8986\u76d6"

    invoke-static {v1, v3}, Lio/github/etaflat/purge/HealthCheck;->hint(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    goto :goto_2

    .line 47
    :cond_3
    const-string v3, "\u2717 scenes/ \u4e3a\u7a7a\n"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 48
    const-string v3, "\u70b9\u300c\u8865\u9f50\u7f3a\u5931\u6587\u4ef6\u300d\u751f\u6210 25 \u4e2a\u573a\u666f\u6587\u4ef6"

    invoke-static {v1, v3}, Lio/github/etaflat/purge/HealthCheck;->hint(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    :goto_2
    add-int/lit8 v9, v9, 0x1

    .line 53
    :goto_3
    const-string v3, "\n\u3010\u5185\u5bb9\u3011\n"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 54
    invoke-static {v0, v6}, Lio/github/etaflat/purge/FileIO;->readFileSync(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    if-nez v3, :cond_4

    .line 56
    const-string v3, "\u00b7 \u9aa8\u67b6\u8bfb\u4e0d\u5230\uff0c\u5185\u5bb9\u68c0\u67e5\u5df2\u8df3\u8fc7\n"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 57
    const-string v3, "\u5148\u89e3\u51b3\u4e0a\u9762\u7684\u6587\u4ef6\u7f3a\u5931\uff0c\u518d\u91cd\u65b0\u4f53\u68c0"

    invoke-static {v1, v3}, Lio/github/etaflat/purge/HealthCheck;->hint(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    :goto_4
    move v3, v7

    goto :goto_6

    .line 59
    :cond_4
    const-string v6, "{{SCENES}}"

    invoke-virtual {v3, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_5

    .line 60
    const-string v6, "\u2713 \u542b\u573a\u666f\u5360\u4f4d\u7b26 {{SCENES}}\n"

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_5

    .line 62
    :cond_5
    const-string v6, "\u2717 \u7f3a {{SCENES}} \u5360\u4f4d\u7b26\n"

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 63
    const-string v6, "\u9aa8\u67b6\u53ef\u80fd\u88ab\u6539\u574f\uff0c\u53ef\u7528\u300c\u5bfc\u5165\u9aa8\u67b6\u300d\u6062\u590d"

    invoke-static {v1, v6}, Lio/github/etaflat/purge/HealthCheck;->hint(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    add-int/lit8 v9, v9, 0x1

    .line 66
    :goto_5
    const-string v6, "\u515c\u5e95"

    invoke-virtual {v3, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_6

    .line 67
    const-string v3, "\u2713 \u542b\u515c\u5e95\u6761\u6b3e\n"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_4

    .line 69
    :cond_6
    const-string v3, "\u25b3 \u7f3a\u515c\u5e95\u6761\u6b3e\n"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move v3, v4

    .line 75
    :goto_6
    const-string v6, "\n\u3010\u914d\u7f6e\u3011\n"

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 76
    invoke-static {v0, v5}, Lio/github/etaflat/purge/FileIO;->readFileSync(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_7

    .line 78
    const-string v5, "\u2717 config.json \u8bfb\u4e0d\u5230\n"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 79
    const-string v5, "\u70b9\u300c\u8865\u9f50\u7f3a\u5931\u6587\u4ef6\u300d\u751f\u6210\u9ed8\u8ba4\u914d\u7f6e\uff0c\u6216\u5728\u300c\u8bbe\u7f6e\u300d\u9875\u4fdd\u5b58\u4e00\u6b21"

    invoke-static {v1, v5}, Lio/github/etaflat/purge/HealthCheck;->hint(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    add-int/2addr v9, v4

    goto :goto_8

    .line 82
    :cond_7
    const-string v6, "\"inject\":true"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_8

    .line 83
    const-string v6, "\u2713 \u63d0\u793a\u8bcd\u6ce8\u5165\u5df2\u5f00\u542f\n"

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_7

    .line 85
    :cond_8
    const-string v6, "\u2717 \u63d0\u793a\u8bcd\u6ce8\u5165\u88ab\u5173\u95ed\n"

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 86
    const-string v6, "\u5230\u8bbe\u7f6e\u9875\u6253\u5f00\u300c\u6ce8\u5165\u7cfb\u7edf\u63d0\u793a\u8bcd\u300d\u5e76\u4fdd\u5b58"

    invoke-static {v1, v6}, Lio/github/etaflat/purge/HealthCheck;->hint(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    add-int/lit8 v9, v9, 0x1

    .line 89
    :goto_7
    const-string v6, "\"safety\":true"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_9

    .line 90
    const-string v5, "\u25b3 \u5b89\u5168\u6a21\u5f0f\u5df2\u5f00\u542f\uff08\u589e\u5f3a\u70b9\u4f1a\u505c\u7528\uff09\n"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_8

    .line 93
    :cond_9
    const-string v5, "\u2713 \u5b8c\u6574\u589e\u5f3a\u6a21\u5f0f\u8fd0\u884c\u4e2d\n"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 98
    :goto_8
    const-string v5, "\n\u3010\u8fd0\u884c\u6001\u3011\n"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 99
    const-string v5, "events.jsonl"

    invoke-static {v0, v5}, Lio/github/etaflat/purge/FileIO;->readFileSync(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 100
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_a

    goto/16 :goto_f

    .line 105
    :cond_a
    const-string v4, "\"type\":\"inject\""

    invoke-static {v0, v4}, Lio/github/etaflat/purge/HealthCheck;->lastLine(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_b

    .line 107
    const-string v5, "bytes"

    invoke-static {v4, v5}, Lio/github/etaflat/purge/HealthCheck;->intOf(Ljava/lang/String;Ljava/lang/String;)I

    move-result v5

    .line 108
    const-string v6, "msgs"

    invoke-static {v4, v6}, Lio/github/etaflat/purge/HealthCheck;->intOf(Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    .line 109
    const-string v6, "\u00b7 \u6700\u8fd1\u6ce8\u5165 "

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " \u5b57\u7b26 / "

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " \u6761\u6d88\u606f\n"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-lez v5, :cond_c

    const/16 v4, 0x320

    if-ge v5, v4, :cond_c

    .line 111
    const-string v4, "\u25b3 \u8f7d\u8377\u504f\u77ed\n"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 112
    const-string v4, "\u9aa8\u67b6\u53ef\u80fd\u88ab\u5220\u6539\u8fc7\u77ed\uff0c\u5efa\u8bae\u68c0\u67e5 prompt-core.md"

    invoke-static {v1, v4}, Lio/github/etaflat/purge/HealthCheck;->hint(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    goto :goto_9

    .line 116
    :cond_b
    const-string v4, "\u00b7 \u5c1a\u65e0\u6ce8\u5165\u8bb0\u5f55\uff08\u5df2\u52a0\u8f7d\u4f46\u5c1a\u672a\u53d1\u8d77\u5bf9\u8bdd\uff09\n"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_9
    add-int/lit8 v3, v3, 0x1

    .line 120
    :cond_c
    const-string v4, "legacy-fallback"

    invoke-virtual {v0, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_d

    .line 121
    const-string v4, "\u2717 \u51fa\u73b0\u8fc7\u5185\u7f6e\u56de\u843d\n"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 122
    const-string v4, "\u68c0\u67e5 prompt-core.md \u662f\u5426\u5b58\u5728\u4e14\u5927\u4e8e 64 \u5b57\u7b26"

    invoke-static {v1, v4}, Lio/github/etaflat/purge/HealthCheck;->hint(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    add-int/lit8 v9, v9, 0x1

    goto :goto_a

    .line 125
    :cond_d
    const-string v4, "\u2713 \u65e0\u65e7\u6a21\u677f\u56de\u843d\n"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 128
    :goto_a
    const-string v20, "requestPatch"

    const-string v21, "refusalProbe"

    const-string v13, "unavailableCode"

    const-string v14, "isSensitive"

    const-string v15, "isEnabled"

    const-string v16, "buildSystemMessages"

    const-string v17, "contentFilter"

    const-string v18, "unredact"

    const-string v19, "killReasoning"

    filled-new-array/range {v13 .. v21}, [Ljava/lang/String;

    move-result-object v4

    .line 132
    const-string v20, "\u8bf7\u6c42\u4e2d\u548c/\u8865\u4e01"

    const-string v21, "\u54cd\u5e94\u91c7\u6837\u91cd\u8bd5"

    const-string v13, "\u5de5\u5177\u53ef\u7528\u7801"

    const-string v14, "\u654f\u611f\u5de5\u5177"

    const-string v15, "\u529f\u80fd\u5f00\u5173"

    const-string v16, "\u63d0\u793a\u8bcd\u88c5\u914d"

    const-string v17, "\u5185\u5bb9\u8fc7\u6ee4\u653e\u884c"

    const-string v18, "\u547d\u4ee4\u53bb\u8131\u654f"

    const-string v19, "\u601d\u8003\u63a7\u5236"

    filled-new-array/range {v13 .. v21}, [Ljava/lang/String;

    move-result-object v5

    move v6, v7

    :goto_b
    const/16 v8, 0x9

    if-ge v7, v8, :cond_12

    .line 138
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v13, "\"point\":\""

    invoke-direct {v8, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v13, v4, v7

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, "\""

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v0, v8}, Lio/github/etaflat/purge/HealthCheck;->lastLine(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-nez v8, :cond_e

    .line 139
    const-string v8, ""

    goto :goto_c

    :cond_e
    const-string v13, "state"

    invoke-static {v8, v13}, Lio/github/etaflat/purge/HealthCheck;->strOf(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 140
    :goto_c
    const-string v13, "hooked"

    invoke-virtual {v13, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    const-string v14, "\n"

    const-string v15, "\uff09\u2192 "

    if-nez v13, :cond_11

    const-string v13, "disabled"

    invoke-virtual {v13, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_f

    goto :goto_d

    .line 143
    :cond_f
    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v13, v4, v7

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v13, v5, v7

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 144
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-eqz v13, :cond_10

    const-string v8, "\u672a\u8bb0\u5f55"

    :cond_10
    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v6, v6, 0x1

    goto :goto_e

    .line 141
    :cond_11
    :goto_d
    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v13, v4, v7

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v13, v5, v7

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_e
    add-int/lit8 v7, v7, 0x1

    goto :goto_b

    :cond_12
    if-lez v6, :cond_14

    add-int/lit8 v9, v9, 0x1

    .line 150
    const-string v0, "\u82e5\u521a\u66f4\u65b0\u8fc7 Eta Flat \u4e14\u6709 Hook \u70b9\u6f02\u79fb/\u7f3a\u5931\uff0c\u8bf7\u66f4\u65b0\u672c\u6a21\u5757\u5230\u5bf9\u5e94\u9002\u914d\u7248"

    invoke-static {v1, v0}, Lio/github/etaflat/purge/HealthCheck;->hint(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    goto :goto_10

    .line 101
    :cond_13
    :goto_f
    const-string v0, "\u00b7 \u6682\u65e0\u4e8b\u4ef6\u8bb0\u5f55\n"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 102
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "\u8bf7\u786e\u8ba4 LSPosed \u5df2\u542f\u7528\u300cFlat Purge\u300d\u5e76\u52fe\u9009 "

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "\uff0c\u5f3a\u505c Eta Flat \u540e\u91cd\u5f00"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lio/github/etaflat/purge/HealthCheck;->hint(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    add-int/2addr v9, v4

    .line 155
    :cond_14
    :goto_10
    const-string v0, "\n\u3010\u7ed3\u8bba\u3011\n"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez v9, :cond_15

    if-nez v3, :cond_15

    .line 157
    const-string v0, "\u5168\u90e8\u6b63\u5e38\uff0c\u65e0\u9700\u5904\u7406\u3002\n"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_11

    .line 159
    :cond_15
    const-string v0, "\u53d1\u73b0 "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " \u4e2a\u95ee\u9898"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-lez v3, :cond_16

    .line 160
    const-string v0, "\u3001"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " \u9879\u63d0\u793a"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 161
    :cond_16
    const-string v0, "\u3002\n\n\u3010\u5e38\u89c1\u6392\u67e5\u3011\n"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 162
    const-string v0, "1. \u6587\u4ef6\u7f3a\u5931 \u2192 \u70b9\u4e0b\u65b9\u300c\u8865\u9f50\u7f3a\u5931\u6587\u4ef6\u300d\n"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 163
    const-string v0, "2. \u65e0\u4e8b\u4ef6\u8bb0\u5f55 \u2192 \u68c0\u67e5 LSPosed \u4f5c\u7528\u57df\u662f\u5426\u52fe\u4e86 "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u5e76\u5f3a\u505c\u91cd\u542f Eta Flat\n"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 164
    const-string v0, "3. Hook \u70b9\u6f02\u79fb \u2192 Eta Flat \u5347\u7ea7\u5bfc\u81f4\u6df7\u6dc6\u77ed\u540d\u53d8\u5316\uff0c\u70b9\u300c\u68c0\u67e5\u66f4\u65b0\u300d\u83b7\u53d6\u9002\u914d\u7248\n"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 166
    :goto_11
    const-string v0, "\n\u2014\u2014 Flat Purge \u00b7 \u5f81\u5357"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 167
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static strOf(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 193
    const-string v0, ""

    .line 0
    const-string v1, "\""

    .line 193
    :try_start_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\":\""

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-gez v1, :cond_0

    return-object v0

    .line 195
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    add-int/lit8 p1, p1, 0x4

    add-int/2addr v1, p1

    const/16 p1, 0x22

    .line 196
    invoke-virtual {p0, p1, v1}, Ljava/lang/String;->indexOf(II)I

    move-result p1

    if-le p1, v1, :cond_1

    .line 197
    invoke-virtual {p0, v1, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    :cond_1
    return-object v0
.end method
