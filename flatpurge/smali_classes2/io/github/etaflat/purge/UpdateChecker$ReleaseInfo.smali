.class public final Lio/github/etaflat/purge/UpdateChecker$ReleaseInfo;
.super Ljava/lang/Object;
.source "UpdateChecker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/etaflat/purge/UpdateChecker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ReleaseInfo"
.end annotation


# instance fields
.field public final changelog:Ljava/lang/String;

.field public final downloadUrl:Ljava/lang/String;

.field public final passcode:Ljava/lang/String;

.field public final publishedAt:Ljava/lang/String;

.field public final versionCode:I

.field public final versionName:Ljava/lang/String;


# direct methods
.method public constructor <init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    iput p1, p0, Lio/github/etaflat/purge/UpdateChecker$ReleaseInfo;->versionCode:I

    .line 37
    iput-object p2, p0, Lio/github/etaflat/purge/UpdateChecker$ReleaseInfo;->versionName:Ljava/lang/String;

    .line 38
    iput-object p3, p0, Lio/github/etaflat/purge/UpdateChecker$ReleaseInfo;->publishedAt:Ljava/lang/String;

    .line 39
    iput-object p4, p0, Lio/github/etaflat/purge/UpdateChecker$ReleaseInfo;->changelog:Ljava/lang/String;

    .line 40
    iput-object p5, p0, Lio/github/etaflat/purge/UpdateChecker$ReleaseInfo;->downloadUrl:Ljava/lang/String;

    .line 41
    iput-object p6, p0, Lio/github/etaflat/purge/UpdateChecker$ReleaseInfo;->passcode:Ljava/lang/String;

    return-void
.end method
