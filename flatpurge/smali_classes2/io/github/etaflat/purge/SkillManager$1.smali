.class Lio/github/etaflat/purge/SkillManager$1;
.super Ljava/lang/Object;
.source "SkillManager.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/etaflat/purge/SkillManager;->list(Landroid/content/Context;)Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lio/github/etaflat/purge/SkillManager$SkillEntry;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 116
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lio/github/etaflat/purge/SkillManager$SkillEntry;Lio/github/etaflat/purge/SkillManager$SkillEntry;)I
    .locals 2

    .line 118
    iget-boolean v0, p1, Lio/github/etaflat/purge/SkillManager$SkillEntry;->enabled:Z

    iget-boolean v1, p2, Lio/github/etaflat/purge/SkillManager$SkillEntry;->enabled:Z

    if-eq v0, v1, :cond_1

    iget-boolean p1, p1, Lio/github/etaflat/purge/SkillManager$SkillEntry;->enabled:Z

    if-eqz p1, :cond_0

    const/4 p1, -0x1

    return p1

    :cond_0
    const/4 p1, 0x1

    return p1

    .line 119
    :cond_1
    iget-object p1, p1, Lio/github/etaflat/purge/SkillManager$SkillEntry;->id:Ljava/lang/String;

    iget-object p2, p2, Lio/github/etaflat/purge/SkillManager$SkillEntry;->id:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 116
    check-cast p1, Lio/github/etaflat/purge/SkillManager$SkillEntry;

    check-cast p2, Lio/github/etaflat/purge/SkillManager$SkillEntry;

    invoke-virtual {p0, p1, p2}, Lio/github/etaflat/purge/SkillManager$1;->compare(Lio/github/etaflat/purge/SkillManager$SkillEntry;Lio/github/etaflat/purge/SkillManager$SkillEntry;)I

    move-result p1

    return p1
.end method
