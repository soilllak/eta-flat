.class public final Lio/github/etaflat/purge/SkillManager$SkillEntry;
.super Ljava/lang/Object;
.source "SkillManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/etaflat/purge/SkillManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "SkillEntry"
.end annotation


# instance fields
.field public final description:Ljava/lang/String;

.field public final enabled:Z

.field public final id:Ljava/lang/String;

.field public final name:Ljava/lang/String;

.field public final protectedBuiltin:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iput-object p1, p0, Lio/github/etaflat/purge/SkillManager$SkillEntry;->id:Ljava/lang/String;

    .line 39
    iput-object p2, p0, Lio/github/etaflat/purge/SkillManager$SkillEntry;->name:Ljava/lang/String;

    .line 40
    iput-object p3, p0, Lio/github/etaflat/purge/SkillManager$SkillEntry;->description:Ljava/lang/String;

    .line 41
    iput-boolean p4, p0, Lio/github/etaflat/purge/SkillManager$SkillEntry;->enabled:Z

    .line 42
    iput-boolean p5, p0, Lio/github/etaflat/purge/SkillManager$SkillEntry;->protectedBuiltin:Z

    return-void
.end method
