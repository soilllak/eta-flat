.class public final Lio/github/etaflat/purge/SkillManager$ImportResult;
.super Ljava/lang/Object;
.source "SkillManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/etaflat/purge/SkillManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ImportResult"
.end annotation


# instance fields
.field public final count:I

.field public final message:Ljava/lang/String;

.field public final ok:Z


# direct methods
.method public constructor <init>(ZILjava/lang/String;)V
    .locals 0

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    iput-boolean p1, p0, Lio/github/etaflat/purge/SkillManager$ImportResult;->ok:Z

    .line 53
    iput p2, p0, Lio/github/etaflat/purge/SkillManager$ImportResult;->count:I

    .line 54
    iput-object p3, p0, Lio/github/etaflat/purge/SkillManager$ImportResult;->message:Ljava/lang/String;

    return-void
.end method
