.class public Lio/github/etaflat/purge/FileIO$SuResult;
.super Ljava/lang/Object;
.source "FileIO.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/etaflat/purge/FileIO;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SuResult"
.end annotation


# instance fields
.field public final code:I

.field public final out:Ljava/lang/String;


# direct methods
.method public constructor <init>(ILjava/lang/String;)V
    .locals 0

    .line 389
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lio/github/etaflat/purge/FileIO$SuResult;->code:I

    iput-object p2, p0, Lio/github/etaflat/purge/FileIO$SuResult;->out:Ljava/lang/String;

    return-void
.end method
