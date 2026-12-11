.class Lio/github/etaflat/purge/RefusalProbe$1;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "RefusalProbe.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/etaflat/purge/RefusalProbe;->install(Ljava/lang/ClassLoader;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 80
    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected beforeHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 1

    .line 83
    :try_start_0
    invoke-static {}, Lio/github/etaflat/purge/RefusalProbe;->access$000()Ljava/lang/ThreadLocal;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/github/etaflat/purge/RefusalProbe$State;

    if-nez p1, :cond_0

    .line 85
    new-instance p1, Lio/github/etaflat/purge/RefusalProbe$State;

    const/4 v0, 0x0

    invoke-direct {p1, v0}, Lio/github/etaflat/purge/RefusalProbe$State;-><init>(Lio/github/etaflat/purge/RefusalProbe$1;)V

    .line 86
    invoke-static {}, Lio/github/etaflat/purge/RefusalProbe;->access$000()Ljava/lang/ThreadLocal;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 88
    :cond_0
    iget v0, p1, Lio/github/etaflat/purge/RefusalProbe$State;->depth:I

    if-nez v0, :cond_1

    const/4 v0, 0x0

    iput-boolean v0, p1, Lio/github/etaflat/purge/RefusalProbe$State;->retried:Z

    .line 89
    :cond_1
    iget v0, p1, Lio/github/etaflat/purge/RefusalProbe$State;->depth:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p1, Lio/github/etaflat/purge/RefusalProbe$State;->depth:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
