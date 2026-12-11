.class public final Lio/github/etaflat/purge/FilePicker;
.super Ljava/lang/Object;
.source "FilePicker.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/etaflat/purge/FilePicker$Callback;
    }
.end annotation


# static fields
.field private static volatile PENDING:Lio/github/etaflat/purge/FilePicker$Callback; = null

.field public static final REQ_IMPORT:I = 0xe7b1


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static copyToFile(Landroid/content/Context;Landroid/net/Uri;Ljava/io/File;I)Z
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 112
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_7

    if-nez p0, :cond_1

    if-eqz p0, :cond_0

    .line 127
    :try_start_1
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    :cond_0
    return v0

    .line 114
    :cond_1
    :try_start_2
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_5

    const/16 p2, 0x4000

    .line 115
    :try_start_3
    new-array p2, p2, [B

    move v1, v0

    .line 117
    :goto_0
    invoke-virtual {p0, p2}, Ljava/io/InputStream;->read([B)I

    move-result v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_6

    if-lez v2, :cond_4

    add-int/2addr v1, v2

    if-le v1, p3, :cond_3

    if-eqz p0, :cond_2

    .line 127
    :try_start_4
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 128
    :catchall_1
    :cond_2
    :try_start_5
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :catchall_2
    return v0

    .line 120
    :cond_3
    :try_start_6
    invoke-virtual {p1, p2, v0, v2}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_0

    .line 122
    :cond_4
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->flush()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_6

    if-lez v1, :cond_5

    const/4 v0, 0x1

    :cond_5
    if-eqz p0, :cond_6

    .line 127
    :try_start_7
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    .line 128
    :catchall_3
    :cond_6
    :try_start_8
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    :catchall_4
    return v0

    :catchall_5
    move-object p1, v1

    :catchall_6
    move-object v1, p0

    goto :goto_1

    :catchall_7
    move-object p1, v1

    :goto_1
    if-eqz v1, :cond_7

    .line 127
    :try_start_9
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_8

    :catchall_8
    :cond_7
    if-eqz p1, :cond_8

    .line 128
    :try_start_a
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_9

    :catchall_9
    :cond_8
    return v0
.end method

.method private static displayName(Landroid/net/Uri;)Ljava/lang/String;
    .locals 2

    .line 134
    const-string v0, "selected_file"

    :try_start_0
    invoke-virtual {p0}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    const/16 v1, 0x2f

    .line 136
    invoke-virtual {p0, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    if-ltz v1, :cond_1

    add-int/lit8 v1, v1, 0x1

    .line 137
    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    return-object p0

    :catchall_0
    return-object v0
.end method

.method public static handleResult(IILandroid/content/Intent;)Z
    .locals 2

    const v0, 0xe7b1

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 53
    :cond_0
    sget-object p0, Lio/github/etaflat/purge/FilePicker;->PENDING:Lio/github/etaflat/purge/FilePicker$Callback;

    const/4 v0, 0x0

    .line 54
    sput-object v0, Lio/github/etaflat/purge/FilePicker;->PENDING:Lio/github/etaflat/purge/FilePicker$Callback;

    const/4 v0, 0x1

    if-nez p0, :cond_1

    return v0

    :cond_1
    const/4 v1, -0x1

    if-ne p1, v1, :cond_3

    if-eqz p2, :cond_3

    .line 57
    :try_start_0
    invoke-virtual {p2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-nez p1, :cond_2

    goto :goto_0

    .line 61
    :cond_2
    invoke-virtual {p2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    .line 62
    invoke-static {p1}, Lio/github/etaflat/purge/FilePicker;->displayName(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Lio/github/etaflat/purge/FilePicker$Callback;->onPicked(Landroid/net/Uri;Ljava/lang/String;)V

    goto :goto_1

    .line 58
    :cond_3
    :goto_0
    invoke-interface {p0}, Lio/github/etaflat/purge/FilePicker$Callback;->onCancel()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    .line 64
    :catchall_0
    invoke-interface {p0}, Lio/github/etaflat/purge/FilePicker$Callback;->onCancel()V

    :goto_1
    return v0
.end method

.method private static notifyCancel()V
    .locals 3

    .line 144
    sget-object v0, Lio/github/etaflat/purge/FilePicker;->PENDING:Lio/github/etaflat/purge/FilePicker$Callback;

    const/4 v1, 0x0

    .line 145
    sput-object v1, Lio/github/etaflat/purge/FilePicker;->PENDING:Lio/github/etaflat/purge/FilePicker$Callback;

    if-nez v0, :cond_0

    return-void

    .line 147
    :cond_0
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v2, Lio/github/etaflat/purge/FilePicker$1;

    invoke-direct {v2, v0}, Lio/github/etaflat/purge/FilePicker$1;-><init>(Lio/github/etaflat/purge/FilePicker$Callback;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public static open(Landroid/content/Context;Ljava/lang/String;Lio/github/etaflat/purge/FilePicker$Callback;)V
    .locals 1

    .line 34
    sput-object p2, Lio/github/etaflat/purge/FilePicker;->PENDING:Lio/github/etaflat/purge/FilePicker$Callback;

    .line 36
    :try_start_0
    new-instance p2, Landroid/content/Intent;

    const-string v0, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {p2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 37
    const-string v0, "android.intent.category.OPENABLE"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    if-eqz p1, :cond_0

    .line 38
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    const-string p1, "*/*"

    :cond_1
    invoke-virtual {p2, p1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const/4 p1, 0x1

    .line 39
    invoke-virtual {p2, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 41
    instance-of p1, p0, Landroid/app/Activity;

    if-eqz p1, :cond_2

    .line 42
    check-cast p0, Landroid/app/Activity;

    const p1, 0xe7b1

    invoke-virtual {p0, p2, p1}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void

    .line 44
    :cond_2
    invoke-static {}, Lio/github/etaflat/purge/FilePicker;->notifyCancel()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    .line 47
    :catchall_0
    invoke-static {}, Lio/github/etaflat/purge/FilePicker;->notifyCancel()V

    return-void
.end method

.method public static readText(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;
    .locals 6

    const/4 v0, 0x0

    .line 90
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    if-nez p0, :cond_1

    if-eqz p0, :cond_0

    .line 104
    :try_start_1
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    :cond_0
    return-object v0

    .line 92
    :cond_1
    :try_start_2
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x2000

    .line 93
    new-array v1, v1, [B

    const/4 v2, 0x0

    move v3, v2

    .line 95
    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    if-lez v4, :cond_4

    add-int/2addr v3, v4

    const/high16 v5, 0x200000

    if-le v3, v5, :cond_3

    if-eqz p0, :cond_2

    .line 104
    :try_start_3
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    :cond_2
    return-object v0

    .line 98
    :cond_3
    :try_start_4
    invoke-virtual {p1, v1, v2, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 100
    :cond_4
    new-instance v1, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    const-string v2, "UTF-8"

    invoke-direct {v1, p1, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    if-eqz p0, :cond_5

    .line 104
    :try_start_5
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :catchall_2
    :cond_5
    return-object v1

    :catchall_3
    move-object p0, v0

    :catchall_4
    if-eqz p0, :cond_6

    :try_start_6
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    :catchall_5
    :cond_6
    return-object v0
.end method

.method public static resolveDisplayName(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;
    .locals 8

    .line 70
    const-string v0, "_display_name"

    const/4 v1, 0x0

    .line 72
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v5, 0x0

    move-object v3, p1

    :try_start_1
    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 73
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p0

    if-eqz p0, :cond_1

    .line 74
    invoke-interface {v1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p0

    if-ltz p0, :cond_1

    .line 76
    invoke-interface {v1, p0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 77
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    if-eqz v1, :cond_0

    .line 82
    :try_start_2
    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    :cond_0
    return-object p0

    :cond_1
    if-eqz v1, :cond_2

    :goto_0
    :try_start_3
    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_1

    :catchall_1
    move-object v3, p1

    :catchall_2
    if-eqz v1, :cond_2

    goto :goto_0

    .line 84
    :catchall_3
    :cond_2
    :goto_1
    invoke-static {v3}, Lio/github/etaflat/purge/FilePicker;->displayName(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
