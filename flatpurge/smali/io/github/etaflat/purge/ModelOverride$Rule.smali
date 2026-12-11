.class public final Lio/github/etaflat/purge/ModelOverride$Rule;
.super Ljava/lang/Object;
.source "ModelOverride.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/etaflat/purge/ModelOverride;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Rule"
.end annotation


# instance fields
.field public final from:Ljava/lang/String;

.field public final to:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    iput-object p1, p0, Lio/github/etaflat/purge/ModelOverride$Rule;->from:Ljava/lang/String;

    .line 21
    iput-object p2, p0, Lio/github/etaflat/purge/ModelOverride$Rule;->to:Ljava/lang/String;

    return-void
.end method
