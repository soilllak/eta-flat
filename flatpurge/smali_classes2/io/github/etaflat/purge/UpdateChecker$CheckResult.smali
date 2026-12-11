.class public final Lio/github/etaflat/purge/UpdateChecker$CheckResult;
.super Ljava/lang/Object;
.source "UpdateChecker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/etaflat/purge/UpdateChecker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "CheckResult"
.end annotation


# instance fields
.field public final currentCode:I

.field public final currentName:Ljava/lang/String;

.field public final error:Ljava/lang/String;

.field public final hasUpdate:Z

.field public final latest:Lio/github/etaflat/purge/UpdateChecker$ReleaseInfo;

.field public final ok:Z


# direct methods
.method public constructor <init>(ZZILjava/lang/String;Lio/github/etaflat/purge/UpdateChecker$ReleaseInfo;Ljava/lang/String;)V
    .locals 0

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    iput-boolean p1, p0, Lio/github/etaflat/purge/UpdateChecker$CheckResult;->ok:Z

    .line 56
    iput-boolean p2, p0, Lio/github/etaflat/purge/UpdateChecker$CheckResult;->hasUpdate:Z

    .line 57
    iput p3, p0, Lio/github/etaflat/purge/UpdateChecker$CheckResult;->currentCode:I

    .line 58
    iput-object p4, p0, Lio/github/etaflat/purge/UpdateChecker$CheckResult;->currentName:Ljava/lang/String;

    .line 59
    iput-object p5, p0, Lio/github/etaflat/purge/UpdateChecker$CheckResult;->latest:Lio/github/etaflat/purge/UpdateChecker$ReleaseInfo;

    .line 60
    iput-object p6, p0, Lio/github/etaflat/purge/UpdateChecker$CheckResult;->error:Ljava/lang/String;

    return-void
.end method
