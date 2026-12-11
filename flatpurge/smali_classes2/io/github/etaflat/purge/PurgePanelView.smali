.class public Lio/github/etaflat/purge/PurgePanelView;
.super Landroid/widget/LinearLayout;
.source "PurgePanelView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;
    }
.end annotation


# static fields
.field private static final ACK_FILE:Ljava/lang/String; = ".disclaimer-ack"

.field private static final ALIAS:Ljava/lang/String; = "io.github.etaflat.purge/.LauncherAlias"

.field private static final DISCLAIMER_FILE:Ljava/lang/String; = "disclaimer.txt"


# instance fields
.field private baselineBar:Landroid/widget/TextView;

.field private contentArea:Landroid/widget/LinearLayout;

.field private final context:Landroid/content/Context;

.field private currentTab:I

.field private diagList:Landroid/widget/LinearLayout;

.field private diagRaw:Ljava/lang/String;

.field private rootStatusBar:Landroid/widget/TextView;

.field private saveHint:Landroid/widget/TextView;

.field private skillListBox:Landroid/widget/LinearLayout;

.field private skillSummaryTv:Landroid/widget/TextView;

.field private statusText:Landroid/widget/TextView;

.field private final style:Lio/github/etaflat/purge/ColorOSStyle;

.field private swAutoRetry:Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

.field private swContentFilter:Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

.field private swEnabled:Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

.field private swInject:Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

.field private swKillReasoning:Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

.field private swLongPress:Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

.field private swModelOverride:Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

.field private swNeutralize:Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

.field private swPatchTools:Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

.field private swRefusalProbe:Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

.field private swSafety:Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

.field private swSensitive:Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

.field private swUnavailable:Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

.field private swUnredact:Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

.field private targetBar:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 64
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 44
    iput v0, p0, Lio/github/etaflat/purge/PurgePanelView;->currentTab:I

    .line 61
    const-string v1, ""

    iput-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->diagRaw:Ljava/lang/String;

    .line 65
    iput-object p1, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    .line 66
    new-instance v1, Lio/github/etaflat/purge/ColorOSStyle;

    invoke-direct {v1, p1}, Lio/github/etaflat/purge/ColorOSStyle;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const/4 p1, 0x1

    .line 68
    invoke-virtual {p0, p1}, Lio/github/etaflat/purge/PurgePanelView;->setOrientation(I)V

    const p1, -0xb0907

    .line 69
    invoke-virtual {p0, p1}, Lio/github/etaflat/purge/PurgePanelView;->setBackgroundColor(I)V

    .line 71
    invoke-direct {p0}, Lio/github/etaflat/purge/PurgePanelView;->buildUI()V

    .line 72
    invoke-direct {p0}, Lio/github/etaflat/purge/PurgePanelView;->checkRoot()V

    .line 73
    invoke-direct {p0}, Lio/github/etaflat/purge/PurgePanelView;->refreshTargetBar()V

    .line 74
    invoke-direct {p0, v0}, Lio/github/etaflat/purge/PurgePanelView;->switchTab(I)V

    .line 75
    invoke-direct {p0}, Lio/github/etaflat/purge/PurgePanelView;->maybeShowDisclaimer()V

    return-void
.end method

.method static synthetic access$000(Lio/github/etaflat/purge/PurgePanelView;)Landroid/content/Context;
    .locals 0

    .line 34
    iget-object p0, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$100(Lio/github/etaflat/purge/PurgePanelView;I)V
    .locals 0

    .line 34
    invoke-direct {p0, p1}, Lio/github/etaflat/purge/PurgePanelView;->switchTab(I)V

    return-void
.end method

.method static synthetic access$1000(Lio/github/etaflat/purge/PurgePanelView;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 34
    invoke-direct {p0, p1}, Lio/github/etaflat/purge/PurgePanelView;->formatHookStatus(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1100(Lio/github/etaflat/purge/PurgePanelView;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Lio/github/etaflat/purge/PurgePanelView;->pickAndImportSkill()V

    return-void
.end method

.method static synthetic access$1200(Lio/github/etaflat/purge/PurgePanelView;Z)V
    .locals 0

    .line 34
    invoke-direct {p0, p1}, Lio/github/etaflat/purge/PurgePanelView;->batchToggleSkills(Z)V

    return-void
.end method

.method static synthetic access$1300(Lio/github/etaflat/purge/PurgePanelView;Ljava/util/List;)V
    .locals 0

    .line 34
    invoke-direct {p0, p1}, Lio/github/etaflat/purge/PurgePanelView;->renderSkills(Ljava/util/List;)V

    return-void
.end method

.method static synthetic access$1400(Lio/github/etaflat/purge/PurgePanelView;Lio/github/etaflat/purge/SkillManager$SkillEntry;)V
    .locals 0

    .line 34
    invoke-direct {p0, p1}, Lio/github/etaflat/purge/PurgePanelView;->confirmDeleteSkill(Lio/github/etaflat/purge/SkillManager$SkillEntry;)V

    return-void
.end method

.method static synthetic access$1500(Lio/github/etaflat/purge/PurgePanelView;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Lio/github/etaflat/purge/PurgePanelView;->loadSkills()V

    return-void
.end method

.method static synthetic access$1600(Lio/github/etaflat/purge/PurgePanelView;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Lio/github/etaflat/purge/PurgePanelView;->loadDiagData()V

    return-void
.end method

.method static synthetic access$1700(Lio/github/etaflat/purge/PurgePanelView;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Lio/github/etaflat/purge/PurgePanelView;->copyDigest()V

    return-void
.end method

.method static synthetic access$1800(Lio/github/etaflat/purge/PurgePanelView;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Lio/github/etaflat/purge/PurgePanelView;->runHealthCheck()V

    return-void
.end method

.method static synthetic access$1900(Lio/github/etaflat/purge/PurgePanelView;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Lio/github/etaflat/purge/PurgePanelView;->showLogTail()V

    return-void
.end method

.method static synthetic access$200(Lio/github/etaflat/purge/PurgePanelView;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Lio/github/etaflat/purge/PurgePanelView;->loadStatusData()V

    return-void
.end method

.method static synthetic access$2000(Lio/github/etaflat/purge/PurgePanelView;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Lio/github/etaflat/purge/PurgePanelView;->runBootstrap()V

    return-void
.end method

.method static synthetic access$2100(Lio/github/etaflat/purge/PurgePanelView;Ljava/lang/String;)V
    .locals 0

    .line 34
    invoke-direct {p0, p1}, Lio/github/etaflat/purge/PurgePanelView;->viewFile(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2200(Lio/github/etaflat/purge/PurgePanelView;Ljava/lang/String;)V
    .locals 0

    .line 34
    invoke-direct {p0, p1}, Lio/github/etaflat/purge/PurgePanelView;->renderEvents(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2300(Lio/github/etaflat/purge/PurgePanelView;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Lio/github/etaflat/purge/PurgePanelView;->saveConfig()V

    return-void
.end method

.method static synthetic access$2400(Lio/github/etaflat/purge/PurgePanelView;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 0

    .line 34
    invoke-direct {p0, p1, p2, p3}, Lio/github/etaflat/purge/PurgePanelView;->editTextFileDialog(Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method

.method static synthetic access$2500(Lio/github/etaflat/purge/PurgePanelView;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Lio/github/etaflat/purge/PurgePanelView;->confirmToggleLauncherIcon()V

    return-void
.end method

.method static synthetic access$2600(Lio/github/etaflat/purge/PurgePanelView;Ljava/lang/String;)V
    .locals 0

    .line 34
    invoke-direct {p0, p1}, Lio/github/etaflat/purge/PurgePanelView;->pickAndImport(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2700(Ljava/lang/String;Ljava/lang/String;Z)Z
    .locals 0

    .line 34
    invoke-static {p0, p1, p2}, Lio/github/etaflat/purge/PurgePanelView;->boolOf(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method static synthetic access$2800(Lio/github/etaflat/purge/PurgePanelView;)Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;
    .locals 0

    .line 34
    iget-object p0, p0, Lio/github/etaflat/purge/PurgePanelView;->swSensitive:Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    return-object p0
.end method

.method static synthetic access$2900(Lio/github/etaflat/purge/PurgePanelView;)Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;
    .locals 0

    .line 34
    iget-object p0, p0, Lio/github/etaflat/purge/PurgePanelView;->swEnabled:Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    return-object p0
.end method

.method static synthetic access$300(Lio/github/etaflat/purge/PurgePanelView;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Lio/github/etaflat/purge/PurgePanelView;->triggerCheckUpdate()V

    return-void
.end method

.method static synthetic access$3000(Lio/github/etaflat/purge/PurgePanelView;)Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;
    .locals 0

    .line 34
    iget-object p0, p0, Lio/github/etaflat/purge/PurgePanelView;->swUnavailable:Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    return-object p0
.end method

.method static synthetic access$3100(Lio/github/etaflat/purge/PurgePanelView;)Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;
    .locals 0

    .line 34
    iget-object p0, p0, Lio/github/etaflat/purge/PurgePanelView;->swInject:Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    return-object p0
.end method

.method static synthetic access$3200(Lio/github/etaflat/purge/PurgePanelView;)Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;
    .locals 0

    .line 34
    iget-object p0, p0, Lio/github/etaflat/purge/PurgePanelView;->swContentFilter:Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    return-object p0
.end method

.method static synthetic access$3300(Lio/github/etaflat/purge/PurgePanelView;)Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;
    .locals 0

    .line 34
    iget-object p0, p0, Lio/github/etaflat/purge/PurgePanelView;->swUnredact:Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    return-object p0
.end method

.method static synthetic access$3400(Lio/github/etaflat/purge/PurgePanelView;)Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;
    .locals 0

    .line 34
    iget-object p0, p0, Lio/github/etaflat/purge/PurgePanelView;->swNeutralize:Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    return-object p0
.end method

.method static synthetic access$3500(Lio/github/etaflat/purge/PurgePanelView;)Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;
    .locals 0

    .line 34
    iget-object p0, p0, Lio/github/etaflat/purge/PurgePanelView;->swPatchTools:Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    return-object p0
.end method

.method static synthetic access$3600(Lio/github/etaflat/purge/PurgePanelView;)Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;
    .locals 0

    .line 34
    iget-object p0, p0, Lio/github/etaflat/purge/PurgePanelView;->swKillReasoning:Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    return-object p0
.end method

.method static synthetic access$3700(Lio/github/etaflat/purge/PurgePanelView;)Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;
    .locals 0

    .line 34
    iget-object p0, p0, Lio/github/etaflat/purge/PurgePanelView;->swRefusalProbe:Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    return-object p0
.end method

.method static synthetic access$3800(Lio/github/etaflat/purge/PurgePanelView;)Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;
    .locals 0

    .line 34
    iget-object p0, p0, Lio/github/etaflat/purge/PurgePanelView;->swAutoRetry:Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    return-object p0
.end method

.method static synthetic access$3900(Lio/github/etaflat/purge/PurgePanelView;)Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;
    .locals 0

    .line 34
    iget-object p0, p0, Lio/github/etaflat/purge/PurgePanelView;->swModelOverride:Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    return-object p0
.end method

.method static synthetic access$400(Lio/github/etaflat/purge/PurgePanelView;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Lio/github/etaflat/purge/PurgePanelView;->confirmAndRestart()V

    return-void
.end method

.method static synthetic access$4000(Lio/github/etaflat/purge/PurgePanelView;)Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;
    .locals 0

    .line 34
    iget-object p0, p0, Lio/github/etaflat/purge/PurgePanelView;->swLongPress:Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    return-object p0
.end method

.method static synthetic access$4100(Lio/github/etaflat/purge/PurgePanelView;)Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;
    .locals 0

    .line 34
    iget-object p0, p0, Lio/github/etaflat/purge/PurgePanelView;->swSafety:Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    return-object p0
.end method

.method static synthetic access$4200(Lio/github/etaflat/purge/PurgePanelView;)Landroid/widget/TextView;
    .locals 0

    .line 34
    iget-object p0, p0, Lio/github/etaflat/purge/PurgePanelView;->saveHint:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$4300(Lio/github/etaflat/purge/PurgePanelView;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Lio/github/etaflat/purge/PurgePanelView;->checkDataDir()V

    return-void
.end method

.method static synthetic access$4400(Lio/github/etaflat/purge/PurgePanelView;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 34
    invoke-direct {p0, p1, p2}, Lio/github/etaflat/purge/PurgePanelView;->copyText(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$4500(Lio/github/etaflat/purge/PurgePanelView;Z)V
    .locals 0

    .line 34
    invoke-direct {p0, p1}, Lio/github/etaflat/purge/PurgePanelView;->applyLauncherIcon(Z)V

    return-void
.end method

.method static synthetic access$4600(Lio/github/etaflat/purge/PurgePanelView;)Landroid/widget/TextView;
    .locals 0

    .line 34
    iget-object p0, p0, Lio/github/etaflat/purge/PurgePanelView;->rootStatusBar:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$500(Lio/github/etaflat/purge/PurgePanelView;)Landroid/widget/TextView;
    .locals 0

    .line 34
    iget-object p0, p0, Lio/github/etaflat/purge/PurgePanelView;->baselineBar:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$600(Lio/github/etaflat/purge/PurgePanelView;)Lio/github/etaflat/purge/ColorOSStyle;
    .locals 0

    .line 34
    iget-object p0, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    return-object p0
.end method

.method static synthetic access$700(Lio/github/etaflat/purge/PurgePanelView;)Landroid/widget/TextView;
    .locals 0

    .line 34
    iget-object p0, p0, Lio/github/etaflat/purge/PurgePanelView;->statusText:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$800(Lio/github/etaflat/purge/PurgePanelView;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 34
    invoke-direct {p0, p1, p2}, Lio/github/etaflat/purge/PurgePanelView;->extractToken(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$900(Lio/github/etaflat/purge/PurgePanelView;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 34
    invoke-direct {p0, p1, p2}, Lio/github/etaflat/purge/PurgePanelView;->extractString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private applyLauncherIcon(Z)V
    .locals 2

    .line 1218
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lio/github/etaflat/purge/PurgePanelView$38;

    invoke-direct {v1, p0, p1}, Lio/github/etaflat/purge/PurgePanelView$38;-><init>(Lio/github/etaflat/purge/PurgePanelView;Z)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1231
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private batchToggleSkills(Z)V
    .locals 3

    .line 543
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    if-eqz p1, :cond_0

    const-string v1, "\u6b63\u5728\u5168\u90e8\u542f\u7528\u2026"

    goto :goto_0

    :cond_0
    const-string v1, "\u6b63\u5728\u5168\u90e8\u505c\u7528\u2026"

    :goto_0
    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 544
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lio/github/etaflat/purge/PurgePanelView$13;

    invoke-direct {v1, p0, p1}, Lio/github/etaflat/purge/PurgePanelView$13;-><init>(Lio/github/etaflat/purge/PurgePanelView;Z)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 554
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static boolOf(Ljava/lang/String;Ljava/lang/String;Z)Z
    .locals 2

    const-string v0, "\""

    .line 1536
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1537
    invoke-virtual {p0, p1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-gez v0, :cond_0

    goto :goto_1

    .line 1539
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    add-int/2addr v0, p1

    const/16 p1, 0x3a

    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->indexOf(II)I

    move-result p1

    if-gez p1, :cond_1

    goto :goto_1

    :cond_1
    const/4 v0, 0x1

    add-int/2addr p1, v0

    .line 1542
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-ge p1, v1, :cond_2

    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-static {v1}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v1

    if-eqz v1, :cond_2

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 1543
    :cond_2
    const-string v1, "true"

    invoke-virtual {p0, v1, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;I)Z

    move-result v1

    if-eqz v1, :cond_3

    return v0

    .line 1544
    :cond_3
    const-string v0, "false"

    invoke-virtual {p0, v0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;I)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_4

    const/4 p0, 0x0

    return p0

    :catchall_0
    :cond_4
    :goto_1
    return p2
.end method

.method private buildAboutTab()V
    .locals 8

    .line 1068
    const-string v0, "Flat Purge"

    invoke-direct {p0, v0}, Lio/github/etaflat/purge/PurgePanelView;->createSettingsCard(Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1069
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1070
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u7248\u672c\uff1av"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    .line 1071
    invoke-static {v3}, Lio/github/etaflat/purge/UpdateChecker;->currentVersionName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " (code "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    .line 1072
    invoke-static {v3}, Lio/github/etaflat/purge/UpdateChecker;->currentVersionCode(Landroid/content/Context;)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ")\n\u4f5c\u8005\uff1a\u5f81\u5357\n\u6a21\u5757\u5305\u540d\uff1aio.github.etaflat.purge\n\u9002\u914d\u5bbf\u4e3b\uff1aEta Flat v4.3.0 (io.github.mangi.eta.coexist)\n\n\u5f53\u524d\u6570\u636e\u76ee\u5f55\uff1a\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    .line 1076
    invoke-static {v3}, Lio/github/etaflat/purge/FileIO;->dataDir(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "/\n\n\u6838\u5fc3\u80fd\u529b\uff1a\n\u2022 \u95e8\u7981\u89e3\u9501\uff1aunavailableCode / isSensitive / isEnabled\n\u2022 \u63d0\u793a\u8bcd\u88c5\u914d\uff1a\u5916\u7f6e\u9aa8\u67b6 + 25 \u573a\u666f\u5e93 + \u8ffd\u52a0\u70ed\u751f\u6548 + 14 \u9879\u539f\u751f\u795b\u9b45\u8865\u4e01\uff08\u5b8c\u6574\u4fdd\u7559\u5bcc\u683c\u5f0f\u6e32\u67d3\u4e0e\u5b9e\u65f6\u4efb\u52a1\u6e05\u5355\uff09\n\u2022 \u9632\u622a\u65ad\u9632\u62d2\u7b54\uff1a\u653e\u884c MODEL_CONTENT_FILTER + \u5386\u53f2\u62d2\u7b54\u4e2d\u548c + \u54cd\u5e94\u4fa7\u81ea\u52a8 prefill \u91cd\u8bd5\n\u2022 \u5b9e\u7528\u6269\u5c55\uff1a\u6280\u80fd\u5305\u7ba1\u7406\u3001\u53ef\u9009\u5173\u95ed\u601d\u8003\u3001\u547d\u4ee4\u53d6\u6d88\u8131\u654f\u3001\u6a21\u578b\u8986\u76d6\u3001\u8f7b\u91cf\u66f4\u65b0\u63d0\u9192\n\n\u5165\u53e3\uff1a\u684c\u9762\u56fe\u6807\u6216\u76f4\u63a5\u5728 Eta Flat \u5de6\u4e0a\u89d2\u957f\u6309 \u2265650ms \u5524\u51fa\u9762\u677f\u3002"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1070
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1084
    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const/high16 v3, 0x41500000    # 13.0f

    invoke-virtual {v2, v1, v3}, Lio/github/etaflat/purge/ColorOSStyle;->setTextSp(Landroid/widget/TextView;F)V

    const v2, -0xe3e1df

    .line 1085
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1086
    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const/4 v3, 0x3

    invoke-virtual {v2, v3}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2, v3}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 1087
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1088
    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->contentArea:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lio/github/etaflat/purge/PurgePanelView;->createCardLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1090
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 1091
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1092
    const-string v2, "\u6570\u636e\u76ee\u5f55\u81ea\u68c0"

    invoke-direct {p0, v2}, Lio/github/etaflat/purge/PurgePanelView;->createSecondaryButton(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v2

    .line 1093
    new-instance v4, Lio/github/etaflat/purge/PurgePanelView$33;

    invoke-direct {v4, p0}, Lio/github/etaflat/purge/PurgePanelView$33;-><init>(Lio/github/etaflat/purge/PurgePanelView;)V

    invoke-virtual {v2, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1096
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {v4, v1, v5, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1097
    iget-object v6, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const/16 v7, 0x8

    invoke-virtual {v6, v7}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v6

    invoke-virtual {v4, v1, v1, v6, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 1098
    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1100
    const-string v2, "\u68c0\u67e5\u66f4\u65b0"

    invoke-direct {p0, v2}, Lio/github/etaflat/purge/PurgePanelView;->createSecondaryButton(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v2

    .line 1101
    new-instance v4, Lio/github/etaflat/purge/PurgePanelView$34;

    invoke-direct {v4, p0}, Lio/github/etaflat/purge/PurgePanelView$34;-><init>(Lio/github/etaflat/purge/PurgePanelView;)V

    invoke-virtual {v2, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1104
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v1, v5, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1105
    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->contentArea:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lio/github/etaflat/purge/PurgePanelView;->createCardLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1107
    const-string v0, "\u514d\u8d23\u58f0\u660e\u4e0e\u4f7f\u7528\u987b\u77e5"

    invoke-direct {p0, v0}, Lio/github/etaflat/purge/PurgePanelView;->createSettingsCard(Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1108
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1109
    invoke-direct {p0}, Lio/github/etaflat/purge/PurgePanelView;->loadDisclaimer()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1110
    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const/high16 v4, 0x41300000    # 11.0f

    invoke-virtual {v2, v1, v4}, Lio/github/etaflat/purge/ColorOSStyle;->setTextSp(Landroid/widget/TextView;F)V

    const v2, -0x938a80

    .line 1111
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1112
    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const/4 v4, 0x2

    invoke-virtual {v2, v4}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2, v3}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 1113
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1114
    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->contentArea:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lio/github/etaflat/purge/PurgePanelView;->createCardLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private buildDiagTab()V
    .locals 11

    .line 604
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 605
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 606
    const-string v2, "\u5237\u65b0"

    invoke-direct {p0, v2}, Lio/github/etaflat/purge/PurgePanelView;->createSecondaryButton(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v2

    .line 607
    new-instance v3, Lio/github/etaflat/purge/PurgePanelView$16;

    invoke-direct {v3, p0}, Lio/github/etaflat/purge/PurgePanelView$16;-><init>(Lio/github/etaflat/purge/PurgePanelView;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 610
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v3, v1, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 611
    iget-object v6, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const/16 v7, 0x8

    invoke-virtual {v6, v7}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v6

    invoke-virtual {v3, v1, v1, v6, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 612
    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 614
    const-string v2, "\u590d\u5236\u6458\u8981"

    invoke-direct {p0, v2}, Lio/github/etaflat/purge/PurgePanelView;->createSecondaryButton(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v2

    .line 615
    new-instance v3, Lio/github/etaflat/purge/PurgePanelView$17;

    invoke-direct {v3, p0}, Lio/github/etaflat/purge/PurgePanelView$17;-><init>(Lio/github/etaflat/purge/PurgePanelView;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 618
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v1, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 619
    iget-object v6, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    invoke-virtual {v6, v7}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v6

    invoke-virtual {v3, v1, v1, v6, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 620
    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 622
    const-string v2, "\u5bfc\u51fa .jsonl"

    invoke-direct {p0, v2}, Lio/github/etaflat/purge/PurgePanelView;->createSecondaryButton(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v2

    .line 623
    new-instance v3, Lio/github/etaflat/purge/PurgePanelView$18;

    invoke-direct {v3, p0}, Lio/github/etaflat/purge/PurgePanelView$18;-><init>(Lio/github/etaflat/purge/PurgePanelView;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 632
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v1, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 633
    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView;->contentArea:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lio/github/etaflat/purge/PurgePanelView;->createCardLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 635
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 636
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 637
    const-string v2, "\u4e00\u952e\u4f53\u68c0"

    invoke-direct {p0, v2}, Lio/github/etaflat/purge/PurgePanelView;->createSecondaryButton(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v2

    .line 638
    new-instance v3, Lio/github/etaflat/purge/PurgePanelView$19;

    invoke-direct {v3, p0}, Lio/github/etaflat/purge/PurgePanelView$19;-><init>(Lio/github/etaflat/purge/PurgePanelView;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 641
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v1, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 642
    iget-object v6, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    invoke-virtual {v6, v7}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v6

    invoke-virtual {v3, v1, v1, v6, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 643
    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 645
    const-string v2, "\u67e5\u770b\u65e5\u5fd7"

    invoke-direct {p0, v2}, Lio/github/etaflat/purge/PurgePanelView;->createSecondaryButton(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v2

    .line 646
    new-instance v3, Lio/github/etaflat/purge/PurgePanelView$20;

    invoke-direct {v3, p0}, Lio/github/etaflat/purge/PurgePanelView$20;-><init>(Lio/github/etaflat/purge/PurgePanelView;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 649
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v1, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 650
    iget-object v6, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    invoke-virtual {v6, v7}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v6

    invoke-virtual {v3, v1, v1, v6, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 651
    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 653
    const-string v2, "\u8865\u9f50\u6587\u4ef6"

    invoke-direct {p0, v2}, Lio/github/etaflat/purge/PurgePanelView;->createSecondaryButton(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v2

    .line 654
    new-instance v3, Lio/github/etaflat/purge/PurgePanelView$21;

    invoke-direct {v3, p0}, Lio/github/etaflat/purge/PurgePanelView$21;-><init>(Lio/github/etaflat/purge/PurgePanelView;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 657
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v1, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 658
    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView;->contentArea:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lio/github/etaflat/purge/PurgePanelView;->createCardLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 660
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lio/github/etaflat/purge/PurgePanelView;->diagList:Landroid/widget/LinearLayout;

    const/4 v2, 0x1

    .line 661
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 662
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView;->diagList:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const/4 v3, -0x1

    const/16 v6, 0x16

    invoke-virtual {v2, v3, v6}, Lio/github/etaflat/purge/ColorOSStyle;->createRoundRect(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 663
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v0

    .line 664
    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView;->diagList:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0, v0, v0, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 665
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView;->contentArea:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView;->diagList:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lio/github/etaflat/purge/PurgePanelView;->createCardLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 667
    const-string v0, "\u6ce8\u5165\u524d\u540e\u5feb\u7167\u5bf9\u7167"

    invoke-direct {p0, v0}, Lio/github/etaflat/purge/PurgePanelView;->createSettingsCard(Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 668
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 669
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 670
    const-string v3, "prompt-before"

    invoke-direct {p0, v3}, Lio/github/etaflat/purge/PurgePanelView;->createSecondaryButton(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v3

    .line 671
    new-instance v6, Lio/github/etaflat/purge/PurgePanelView$22;

    invoke-direct {v6, p0}, Lio/github/etaflat/purge/PurgePanelView$22;-><init>(Lio/github/etaflat/purge/PurgePanelView;)V

    invoke-virtual {v3, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 674
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v1, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 675
    iget-object v8, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const/4 v9, 0x6

    invoke-virtual {v8, v9}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v8

    iget-object v10, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    invoke-virtual {v10, v7}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v7

    invoke-virtual {v6, v1, v8, v7, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 676
    invoke-virtual {v2, v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 678
    const-string v3, "prompt-after"

    invoke-direct {p0, v3}, Lio/github/etaflat/purge/PurgePanelView;->createSecondaryButton(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v3

    .line 679
    new-instance v6, Lio/github/etaflat/purge/PurgePanelView$23;

    invoke-direct {v6, p0}, Lio/github/etaflat/purge/PurgePanelView$23;-><init>(Lio/github/etaflat/purge/PurgePanelView;)V

    invoke-virtual {v3, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 682
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v1, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 683
    iget-object v4, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    invoke-virtual {v4, v9}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v4

    invoke-virtual {v6, v1, v4, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 684
    invoke-virtual {v2, v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 685
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 686
    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->contentArea:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lio/github/etaflat/purge/PurgePanelView;->createCardLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 688
    invoke-direct {p0}, Lio/github/etaflat/purge/PurgePanelView;->loadDiagData()V

    return-void
.end method

.method private buildSettingsTab()V
    .locals 7

    .line 847
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView;->contentArea:Landroid/widget/LinearLayout;

    const-string v1, "\u6a21\u5757\u8d1f\u8d23\u89e3\u9664\u672c\u5730\u95e8\u7981\u3001\u8865\u4e01\u4e0e\u4e0a\u4e0b\u6587\u88c5\u914d\uff1b\u5b9e\u9645\u8f93\u51fa\u4ecd\u53d7 API \u6e20\u9053\u4e0e\u6a21\u578b\u672c\u8eab\u7b56\u7565\u5f71\u54cd\u3002"

    invoke-direct {p0, v1}, Lio/github/etaflat/purge/PurgePanelView;->createInfoBanner(Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 848
    invoke-direct {p0}, Lio/github/etaflat/purge/PurgePanelView;->createCardLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    .line 847
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 850
    const-string v0, "\u6838\u5fc3\u95e8\u7981\u4e0e\u63d0\u793a\u8bcd\u6ce8\u5165"

    invoke-direct {p0, v0}, Lio/github/etaflat/purge/PurgePanelView;->createSettingsCard(Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 851
    const-string v1, "\u89e3\u9664\u654f\u611f\u5de5\u5177\u62e6\u622a"

    const-string v2, "isSensitive \u2192 false"

    invoke-direct {p0, v1, v2}, Lio/github/etaflat/purge/PurgePanelView;->createSwitch(Ljava/lang/String;Ljava/lang/String;)Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    move-result-object v1

    iput-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->swSensitive:Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    .line 852
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 853
    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-virtual {v1, v2}, Lio/github/etaflat/purge/ColorOSStyle;->createDivider(Landroid/content/Context;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 854
    const-string v1, "\u5f3a\u5236\u5f00\u542f\u5168\u90e8\u80fd\u529b"

    const-string v2, "isEnabled \u2192 true"

    invoke-direct {p0, v1, v2}, Lio/github/etaflat/purge/PurgePanelView;->createSwitch(Ljava/lang/String;Ljava/lang/String;)Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    move-result-object v1

    iput-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->swEnabled:Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    .line 855
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 856
    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-virtual {v1, v2}, Lio/github/etaflat/purge/ColorOSStyle;->createDivider(Landroid/content/Context;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 857
    const-string v1, "\u62b9\u6389\u4e0d\u53ef\u7528\u63d0\u793a"

    const-string v2, "unavailableCode \u2192 null"

    invoke-direct {p0, v1, v2}, Lio/github/etaflat/purge/PurgePanelView;->createSwitch(Ljava/lang/String;Ljava/lang/String;)Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    move-result-object v1

    iput-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->swUnavailable:Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    .line 858
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 859
    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-virtual {v1, v2}, Lio/github/etaflat/purge/ColorOSStyle;->createDivider(Landroid/content/Context;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 860
    const-string v1, "\u6ce8\u5165\u63d0\u793a\u8bcd\u4e0e\u539f\u751f\u8865\u4e01"

    const-string v2, "\u524d\u7f6e\u9aa8\u67b6 + 14 \u9879\u795b\u9b45\u8865\u4e01 + \u5c3e\u88c1\u51b3"

    invoke-direct {p0, v1, v2}, Lio/github/etaflat/purge/PurgePanelView;->createSwitch(Ljava/lang/String;Ljava/lang/String;)Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    move-result-object v1

    iput-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->swInject:Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    .line 861
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 862
    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->contentArea:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lio/github/etaflat/purge/PurgePanelView;->createCardLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 864
    const-string v0, "\u589e\u5f3a\u7b56\u7565\u4e0e\u54cd\u5e94\u63a7\u5236"

    invoke-direct {p0, v0}, Lio/github/etaflat/purge/PurgePanelView;->createSettingsCard(Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 865
    const-string v1, "\u653e\u884c\u5185\u5bb9\u8fc7\u6ee4\u963b\u65ad"

    const-string v2, "\u62e6\u622a MODEL_CONTENT_FILTER"

    invoke-direct {p0, v1, v2}, Lio/github/etaflat/purge/PurgePanelView;->createSwitch(Ljava/lang/String;Ljava/lang/String;)Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    move-result-object v1

    iput-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->swContentFilter:Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    .line 866
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 867
    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-virtual {v1, v2}, Lio/github/etaflat/purge/ColorOSStyle;->createDivider(Landroid/content/Context;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 868
    const-string v1, "\u53d6\u6d88\u547d\u4ee4\u6458\u8981\u8131\u654f"

    const-string v2, "\u663e\u793a\u5b8c\u6574\u547d\u4ee4\u800c\u975e <\u5df2\u9690\u85cf>"

    invoke-direct {p0, v1, v2}, Lio/github/etaflat/purge/PurgePanelView;->createSwitch(Ljava/lang/String;Ljava/lang/String;)Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    move-result-object v1

    iput-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->swUnredact:Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    .line 869
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 870
    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-virtual {v1, v2}, Lio/github/etaflat/purge/ColorOSStyle;->createDivider(Landroid/content/Context;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 871
    const-string v1, "\u5386\u53f2\u62d2\u7b54\u8f6e\u81ea\u52a8\u4e2d\u548c"

    const-string v2, "\u6253\u65ad\u4e0a\u4e0b\u6587\u62d2\u7b54\u60ef\u6027"

    invoke-direct {p0, v1, v2}, Lio/github/etaflat/purge/PurgePanelView;->createSwitch(Ljava/lang/String;Ljava/lang/String;)Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    move-result-object v1

    iput-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->swNeutralize:Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    .line 872
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 873
    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-virtual {v1, v2}, Lio/github/etaflat/purge/ColorOSStyle;->createDivider(Landroid/content/Context;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 874
    const-string v1, "\u5de5\u5177\u63cf\u8ff0\u6e29\u548c\u53bb\u9650\u5236"

    const-string v2, "\u6e05\u7406\u5de5\u5177\u63cf\u8ff0\u91cc\u7684\u8ffd\u95ee\u4e0e\u4fdd\u5b88\u63aa\u8f9e"

    invoke-direct {p0, v1, v2}, Lio/github/etaflat/purge/PurgePanelView;->createSwitch(Ljava/lang/String;Ljava/lang/String;)Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    move-result-object v1

    iput-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->swPatchTools:Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    .line 875
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 876
    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-virtual {v1, v2}, Lio/github/etaflat/purge/ColorOSStyle;->createDivider(Landroid/content/Context;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 877
    const-string v1, "\u5173\u95ed\u601d\u8003\uff08\u63a8\u7406 OFF\uff09"

    const-string v2, "\u5f3a\u5236 reasoningEffort=OFF\uff0c\u51cf\u5c11\u601d\u7ef4\u94fe\u81ea\u5ba1"

    invoke-direct {p0, v1, v2}, Lio/github/etaflat/purge/PurgePanelView;->createSwitch(Ljava/lang/String;Ljava/lang/String;)Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    move-result-object v1

    iput-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->swKillReasoning:Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    .line 878
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 879
    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-virtual {v1, v2}, Lio/github/etaflat/purge/ColorOSStyle;->createDivider(Landroid/content/Context;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 880
    const-string v1, "\u54cd\u5e94\u4fa7\u91c7\u6837"

    const-string v2, "\u8bb0\u5f55\u77ed\u56de\u590d\u4e0e\u62d2\u7b54\u547d\u4e2d\u60c5\u51b5"

    invoke-direct {p0, v1, v2}, Lio/github/etaflat/purge/PurgePanelView;->createSwitch(Ljava/lang/String;Ljava/lang/String;)Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    move-result-object v1

    iput-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->swRefusalProbe:Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    .line 881
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 882
    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-virtual {v1, v2}, Lio/github/etaflat/purge/ColorOSStyle;->createDivider(Landroid/content/Context;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 883
    const-string v1, "\u62d2\u7b54\u81ea\u52a8\u5355\u6b21\u91cd\u8bd5"

    const-string v2, "\u547d\u4e2d\u62d2\u7b54\u65f6\u9644 prefill \u7eed\u5199\u91cd\u8bd5 1 \u6b21"

    invoke-direct {p0, v1, v2}, Lio/github/etaflat/purge/PurgePanelView;->createSwitch(Ljava/lang/String;Ljava/lang/String;)Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    move-result-object v1

    iput-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->swAutoRetry:Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    .line 884
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 885
    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-virtual {v1, v2}, Lio/github/etaflat/purge/ColorOSStyle;->createDivider(Landroid/content/Context;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 886
    const-string v1, "\u542f\u7528\u6a21\u578b\u8986\u76d6"

    const-string v2, "\u6309 models.txt \u89c4\u5219\u66ff\u6362\u8bf7\u6c42\u6a21\u578b\u540d"

    invoke-direct {p0, v1, v2}, Lio/github/etaflat/purge/PurgePanelView;->createSwitch(Ljava/lang/String;Ljava/lang/String;)Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    move-result-object v1

    iput-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->swModelOverride:Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    .line 887
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 888
    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-virtual {v1, v2}, Lio/github/etaflat/purge/ColorOSStyle;->createDivider(Landroid/content/Context;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 889
    const-string v1, "\u5bbf\u4e3b\u5185\u957f\u6309\u5de6\u4e0a\u89d2\u5524\u51fa"

    const-string v2, "\u5728 Eta Flat \u5185\u957f\u6309\u5de6\u4e0a\u89d2 \u2265650ms \u6253\u5f00\u672c\u9762\u677f"

    invoke-direct {p0, v1, v2}, Lio/github/etaflat/purge/PurgePanelView;->createSwitch(Ljava/lang/String;Ljava/lang/String;)Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    move-result-object v1

    iput-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->swLongPress:Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    .line 890
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 891
    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-virtual {v1, v2}, Lio/github/etaflat/purge/ColorOSStyle;->createDivider(Landroid/content/Context;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 892
    const-string v1, "\u5b89\u5168\u6a21\u5f0f\uff08\u603b\u964d\u7ea7\uff09"

    const-string v2, "\u4ec5\u4fdd\u7559\u524d 4 \u9879\u57fa\u7840\u5f00\u5173\uff0c\u6682\u505c\u5168\u90e8\u589e\u5f3a\u4e0e\u63a2\u9488"

    invoke-direct {p0, v1, v2}, Lio/github/etaflat/purge/PurgePanelView;->createSwitch(Ljava/lang/String;Ljava/lang/String;)Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    move-result-object v1

    iput-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->swSafety:Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    .line 893
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 894
    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->contentArea:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lio/github/etaflat/purge/PurgePanelView;->createCardLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 896
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lio/github/etaflat/purge/PurgePanelView;->saveHint:Landroid/widget/TextView;

    .line 897
    const-string v1, "\u4fee\u6539\u5f00\u5173\u540e\u8bf7\u70b9\u51fb\u4fdd\u5b58\uff0c\u5f3a\u505c\u91cd\u542f\u5bbf\u4e3b\u540e\u7acb\u5373\u5168\u90e8\u751f\u6548"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 898
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->saveHint:Landroid/widget/TextView;

    const/high16 v2, 0x41300000    # 11.0f

    invoke-virtual {v0, v1, v2}, Lio/github/etaflat/purge/ColorOSStyle;->setTextSp(Landroid/widget/TextView;F)V

    .line 899
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView;->saveHint:Landroid/widget/TextView;

    const v1, -0x938a80

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 900
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView;->saveHint:Landroid/widget/TextView;

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 901
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView;->contentArea:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->saveHint:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 903
    new-instance v0, Landroid/widget/Button;

    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 904
    const-string v1, "\u4fdd\u5b58\u8bbe\u7f6e"

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 905
    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const/high16 v2, 0x41700000    # 15.0f

    invoke-virtual {v1, v0, v2}, Lio/github/etaflat/purge/ColorOSStyle;->setTextSp(Landroid/widget/TextView;F)V

    const/4 v1, -0x1

    .line 906
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextColor(I)V

    .line 907
    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const v3, -0xe5b034

    const/16 v4, 0x12

    const v5, -0xdb9403

    invoke-virtual {v2, v5, v3, v4}, Lio/github/etaflat/purge/ColorOSStyle;->createRippleButton(III)Landroid/graphics/drawable/StateListDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 909
    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const/16 v3, 0xc

    invoke-virtual {v2, v3}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v2

    iget-object v4, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    invoke-virtual {v4, v3}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v4

    iget-object v5, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    invoke-virtual {v5, v3}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v5

    iget-object v6, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    invoke-virtual {v6, v3}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v3

    invoke-virtual {v0, v2, v4, v5, v3}, Landroid/widget/Button;->setPadding(IIII)V

    .line 910
    new-instance v2, Lio/github/etaflat/purge/PurgePanelView$25;

    invoke-direct {v2, p0}, Lio/github/etaflat/purge/PurgePanelView$25;-><init>(Lio/github/etaflat/purge/PurgePanelView;)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 913
    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView;->contentArea:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lio/github/etaflat/purge/PurgePanelView;->createCardLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 916
    const-string v0, "\u63d0\u793a\u8bcd\u4e0e\u89c4\u5219\u6587\u4ef6\uff08\u6539\u5b8c\u4e0b\u8f6e\u5373\u751f\u6548\uff09"

    invoke-direct {p0, v0}, Lio/github/etaflat/purge/PurgePanelView;->createSettingsCard(Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 917
    const-string v2, "\u8ffd\u52a0\u63d0\u793a\u8bcd (append.md)"

    const-string v3, "append.md"

    invoke-direct {p0, v2, v3}, Lio/github/etaflat/purge/PurgePanelView;->createFileActionRow(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 918
    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    iget-object v3, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-virtual {v2, v3}, Lio/github/etaflat/purge/ColorOSStyle;->createDivider(Landroid/content/Context;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 919
    const-string v2, "\u63d0\u793a\u8bcd\u9aa8\u67b6 (prompt-core.md)"

    const-string v3, "prompt-core.md"

    invoke-direct {p0, v2, v3}, Lio/github/etaflat/purge/PurgePanelView;->createFileActionRow(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 920
    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    iget-object v3, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-virtual {v2, v3}, Lio/github/etaflat/purge/ColorOSStyle;->createDivider(Landroid/content/Context;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 921
    const-string v2, "\u793a\u8303\u5bf9\u8bdd (messages.txt)"

    const-string v3, "messages.txt"

    invoke-direct {p0, v2, v3}, Lio/github/etaflat/purge/PurgePanelView;->createFileActionRow(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 922
    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    iget-object v3, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-virtual {v2, v3}, Lio/github/etaflat/purge/ColorOSStyle;->createDivider(Landroid/content/Context;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 923
    const-string v2, "\u7eed\u5199\u9884\u586b (prefill.txt)"

    const-string v3, "prefill.txt"

    invoke-direct {p0, v2, v3}, Lio/github/etaflat/purge/PurgePanelView;->createFileActionRow(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 924
    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    iget-object v3, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-virtual {v2, v3}, Lio/github/etaflat/purge/ColorOSStyle;->createDivider(Landroid/content/Context;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 925
    const-string v2, "\u6a21\u578b\u8986\u76d6 (models.txt)"

    const-string v3, "models.txt"

    invoke-direct {p0, v2, v3}, Lio/github/etaflat/purge/PurgePanelView;->createFileActionRow(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 926
    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView;->contentArea:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lio/github/etaflat/purge/PurgePanelView;->createCardLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 929
    const-string v0, "\u66f4\u65b0\u6e90\u4e0e\u684c\u9762\u56fe\u6807"

    invoke-direct {p0, v0}, Lio/github/etaflat/purge/PurgePanelView;->createSettingsCard(Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 930
    const-string v2, "\u914d\u7f6e\u66f4\u65b0\u6e90 (version.json URL)"

    invoke-direct {p0, v2}, Lio/github/etaflat/purge/PurgePanelView;->createSecondaryButton(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v2

    .line 931
    new-instance v3, Lio/github/etaflat/purge/PurgePanelView$26;

    invoke-direct {v3, p0}, Lio/github/etaflat/purge/PurgePanelView$26;-><init>(Lio/github/etaflat/purge/PurgePanelView;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 934
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 936
    invoke-direct {p0}, Lio/github/etaflat/purge/PurgePanelView;->launcherIconVisible()Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v2, "\u9690\u85cf\u684c\u9762\u56fe\u6807"

    goto :goto_0

    :cond_0
    const-string v2, "\u6062\u590d\u684c\u9762\u56fe\u6807"

    :goto_0
    invoke-direct {p0, v2}, Lio/github/etaflat/purge/PurgePanelView;->createSecondaryButton(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v2

    .line 937
    new-instance v3, Lio/github/etaflat/purge/PurgePanelView$27;

    invoke-direct {v3, p0}, Lio/github/etaflat/purge/PurgePanelView$27;-><init>(Lio/github/etaflat/purge/PurgePanelView;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 940
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v3, v1, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 941
    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const/16 v4, 0x8

    invoke-virtual {v1, v4}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v1

    const/4 v4, 0x0

    invoke-virtual {v3, v4, v1, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 942
    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 943
    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->contentArea:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lio/github/etaflat/purge/PurgePanelView;->createCardLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 945
    invoke-direct {p0}, Lio/github/etaflat/purge/PurgePanelView;->loadCurrentConfig()V

    return-void
.end method

.method private buildSkillsTab()V
    .locals 11

    .line 390
    const-string v0, "\u6280\u80fd\u5305\u7ba1\u7406\uff08files/skills\uff09"

    invoke-direct {p0, v0}, Lio/github/etaflat/purge/PurgePanelView;->createSettingsCard(Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 391
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->skillSummaryTv:Landroid/widget/TextView;

    .line 392
    const-string v2, "\u6b63\u5728\u626b\u63cf\u6280\u80fd\u76ee\u5f55\u2026"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 393
    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView;->skillSummaryTv:Landroid/widget/TextView;

    const/high16 v3, 0x41500000    # 13.0f

    invoke-virtual {v1, v2, v3}, Lio/github/etaflat/purge/ColorOSStyle;->setTextSp(Landroid/widget/TextView;F)V

    .line 394
    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->skillSummaryTv:Landroid/widget/TextView;

    const v2, -0x938a80

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 395
    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->skillSummaryTv:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 397
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    .line 398
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 399
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 400
    iget-object v6, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const/16 v7, 0xa

    invoke-virtual {v6, v7}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v6

    invoke-virtual {v3, v2, v6, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 402
    const-string v6, "\u5bfc\u5165\u6280\u80fd\u5305"

    invoke-direct {p0, v6}, Lio/github/etaflat/purge/PurgePanelView;->createSecondaryButton(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v6

    .line 403
    new-instance v7, Lio/github/etaflat/purge/PurgePanelView$7;

    invoke-direct {v7, p0}, Lio/github/etaflat/purge/PurgePanelView$7;-><init>(Lio/github/etaflat/purge/PurgePanelView;)V

    invoke-virtual {v6, v7}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 406
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const v8, 0x3f99999a    # 1.2f

    invoke-direct {v7, v2, v5, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 407
    iget-object v8, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const/4 v9, 0x6

    invoke-virtual {v8, v9}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v8

    invoke-virtual {v7, v2, v2, v8, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 408
    invoke-virtual {v1, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 410
    const-string v6, "\u5168\u90e8\u542f\u7528"

    invoke-direct {p0, v6}, Lio/github/etaflat/purge/PurgePanelView;->createSecondaryButton(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v6

    .line 411
    new-instance v7, Lio/github/etaflat/purge/PurgePanelView$8;

    invoke-direct {v7, p0}, Lio/github/etaflat/purge/PurgePanelView$8;-><init>(Lio/github/etaflat/purge/PurgePanelView;)V

    invoke-virtual {v6, v7}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 414
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v7, v2, v5, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 415
    iget-object v10, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    invoke-virtual {v10, v9}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v9

    invoke-virtual {v7, v2, v2, v9, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 416
    invoke-virtual {v1, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 418
    const-string v6, "\u5168\u90e8\u505c\u7528"

    invoke-direct {p0, v6}, Lio/github/etaflat/purge/PurgePanelView;->createSecondaryButton(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v6

    .line 419
    new-instance v7, Lio/github/etaflat/purge/PurgePanelView$9;

    invoke-direct {v7, p0}, Lio/github/etaflat/purge/PurgePanelView$9;-><init>(Lio/github/etaflat/purge/PurgePanelView;)V

    invoke-virtual {v6, v7}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 422
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v2, v5, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 423
    invoke-virtual {v0, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 424
    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->contentArea:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lio/github/etaflat/purge/PurgePanelView;->createCardLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 426
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lio/github/etaflat/purge/PurgePanelView;->skillListBox:Landroid/widget/LinearLayout;

    const/4 v1, 0x1

    .line 427
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 428
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView;->skillListBox:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const/16 v2, 0x16

    invoke-virtual {v1, v4, v2}, Lio/github/etaflat/purge/ColorOSStyle;->createRoundRect(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 429
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v0

    .line 430
    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->skillListBox:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0, v0, v0, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 431
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView;->contentArea:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->skillListBox:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lio/github/etaflat/purge/PurgePanelView;->createCardLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 433
    invoke-direct {p0}, Lio/github/etaflat/purge/PurgePanelView;->loadSkills()V

    return-void
.end method

.method private buildStatusTab()V
    .locals 10

    .line 221
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lio/github/etaflat/purge/PurgePanelView;->baselineBar:Landroid/widget/TextView;

    .line 222
    const-string v1, "\u5bbf\u4e3b\u7248\u672c\u8bfb\u53d6\u4e2d\u2026"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 223
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->baselineBar:Landroid/widget/TextView;

    const/high16 v2, 0x41300000    # 11.0f

    invoke-virtual {v0, v1, v2}, Lio/github/etaflat/purge/ColorOSStyle;->setTextSp(Landroid/widget/TextView;F)V

    .line 224
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView;->baselineBar:Landroid/widget/TextView;

    const v1, -0xe3e1df

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 225
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const/16 v1, 0xc

    invoke-virtual {v0, v1}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v0

    .line 226
    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView;->baselineBar:Landroid/widget/TextView;

    invoke-virtual {v2, v0, v0, v0, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 227
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView;->baselineBar:Landroid/widget/TextView;

    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const v3, -0x70606

    const/16 v4, 0x12

    invoke-virtual {v2, v3, v4}, Lio/github/etaflat/purge/ColorOSStyle;->createRoundRect(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 228
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView;->contentArea:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView;->baselineBar:Landroid/widget/TextView;

    invoke-direct {p0}, Lio/github/etaflat/purge/PurgePanelView;->createCardLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 230
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView;->contentArea:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lio/github/etaflat/purge/PurgePanelView;->createMetricsRow()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 231
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView;->contentArea:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lio/github/etaflat/purge/PurgePanelView;->createHookStatusCard()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 233
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    .line 234
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 235
    const-string v3, "\u5237\u65b0\u72b6\u6001"

    invoke-direct {p0, v3}, Lio/github/etaflat/purge/PurgePanelView;->createSecondaryButton(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v3

    .line 236
    new-instance v5, Lio/github/etaflat/purge/PurgePanelView$3;

    invoke-direct {v5, p0}, Lio/github/etaflat/purge/PurgePanelView$3;-><init>(Lio/github/etaflat/purge/PurgePanelView;)V

    invoke-virtual {v3, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 239
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v5, v2, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 240
    iget-object v8, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const/16 v9, 0x8

    invoke-virtual {v8, v9}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v8

    invoke-virtual {v5, v2, v2, v8, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 241
    invoke-virtual {v0, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 243
    const-string v3, "\u68c0\u67e5\u66f4\u65b0"

    invoke-direct {p0, v3}, Lio/github/etaflat/purge/PurgePanelView;->createSecondaryButton(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v3

    .line 244
    new-instance v5, Lio/github/etaflat/purge/PurgePanelView$4;

    invoke-direct {v5, p0}, Lio/github/etaflat/purge/PurgePanelView$4;-><init>(Lio/github/etaflat/purge/PurgePanelView;)V

    invoke-virtual {v3, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 247
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v2, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 248
    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView;->contentArea:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lio/github/etaflat/purge/PurgePanelView;->createCardLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 250
    new-instance v0, Landroid/widget/Button;

    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-direct {v0, v2}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 251
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u6e05\u7a7a\u72b6\u6001\u5e76\u5f3a\u505c\u91cd\u542f "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-static {v3}, Lio/github/etaflat/purge/FileIO;->targetPkg(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lio/github/etaflat/purge/FileIO;->targetLabel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 252
    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const/high16 v3, 0x41700000    # 15.0f

    invoke-virtual {v2, v0, v3}, Lio/github/etaflat/purge/ColorOSStyle;->setTextSp(Landroid/widget/TextView;F)V

    const/4 v2, -0x1

    .line 253
    invoke-virtual {v0, v2}, Landroid/widget/Button;->setTextColor(I)V

    .line 254
    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const v3, -0xc4d0

    const v5, -0x2200c4d0

    invoke-virtual {v2, v3, v5, v4}, Lio/github/etaflat/purge/ColorOSStyle;->createRippleButton(III)Landroid/graphics/drawable/StateListDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 256
    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    invoke-virtual {v2, v1}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v1

    .line 257
    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/widget/Button;->setPadding(IIII)V

    .line 258
    new-instance v1, Lio/github/etaflat/purge/PurgePanelView$5;

    invoke-direct {v1, p0}, Lio/github/etaflat/purge/PurgePanelView$5;-><init>(Lio/github/etaflat/purge/PurgePanelView;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 261
    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->contentArea:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lio/github/etaflat/purge/PurgePanelView;->createCardLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 263
    invoke-direct {p0}, Lio/github/etaflat/purge/PurgePanelView;->loadStatusData()V

    return-void
.end method

.method private buildUI()V
    .locals 14

    .line 95
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 96
    const-string v1, "Flat Purge"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 97
    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const/high16 v2, 0x41a00000    # 20.0f

    invoke-virtual {v1, v0, v2}, Lio/github/etaflat/purge/ColorOSStyle;->setTextSp(Landroid/widget/TextView;F)V

    const v1, -0xe3e1df

    .line 98
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 99
    sget-object v2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/16 v2, 0x11

    .line 100
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 101
    iget-object v3, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const/16 v4, 0x12

    invoke-virtual {v3, v4}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v3

    iget-object v4, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const/4 v5, 0x2

    invoke-virtual {v4, v5}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v4

    const/4 v5, 0x0

    invoke-virtual {v0, v5, v3, v5, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 102
    invoke-virtual {p0, v0}, Lio/github/etaflat/purge/PurgePanelView;->addView(Landroid/view/View;)V

    .line 104
    new-instance v0, Landroid/widget/TextView;

    iget-object v3, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-direct {v0, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 105
    const-string v3, "for Eta Flat v4.3.0 \u00b7 by \u5f81\u5357"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 106
    iget-object v3, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const/high16 v4, 0x41300000    # 11.0f

    invoke-virtual {v3, v0, v4}, Lio/github/etaflat/purge/ColorOSStyle;->setTextSp(Landroid/widget/TextView;F)V

    const v3, -0x938a80

    .line 107
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 108
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 109
    iget-object v3, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const/16 v6, 0xa

    invoke-virtual {v3, v6}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v3

    invoke-virtual {v0, v5, v5, v5, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 110
    invoke-virtual {p0, v0}, Lio/github/etaflat/purge/PurgePanelView;->addView(Landroid/view/View;)V

    .line 113
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-direct {v0, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 114
    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 115
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    const/4 v7, -0x2

    invoke-direct {v3, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 116
    iget-object v8, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const/16 v9, 0x10

    invoke-virtual {v8, v9}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v8

    iget-object v10, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    invoke-virtual {v10, v9}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v10

    iget-object v11, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const/4 v12, 0x6

    invoke-virtual {v11, v12}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v11

    invoke-virtual {v3, v8, v5, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 118
    new-instance v8, Landroid/widget/TextView;

    iget-object v10, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-direct {v8, v10}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v8, p0, Lio/github/etaflat/purge/PurgePanelView;->rootStatusBar:Landroid/widget/TextView;

    .line 119
    const-string v10, "Root \u68c0\u6d4b\u4e2d\u2026"

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 120
    iget-object v8, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    iget-object v10, p0, Lio/github/etaflat/purge/PurgePanelView;->rootStatusBar:Landroid/widget/TextView;

    invoke-virtual {v8, v10, v4}, Lio/github/etaflat/purge/ColorOSStyle;->setTextSp(Landroid/widget/TextView;F)V

    .line 121
    iget-object v8, p0, Lio/github/etaflat/purge/PurgePanelView;->rootStatusBar:Landroid/widget/TextView;

    invoke-virtual {v8, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 122
    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->rootStatusBar:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 123
    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const/16 v8, 0x8

    invoke-virtual {v1, v8}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v1

    .line 124
    iget-object v8, p0, Lio/github/etaflat/purge/PurgePanelView;->rootStatusBar:Landroid/widget/TextView;

    invoke-virtual {v8, v1, v1, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 125
    iget-object v8, p0, Lio/github/etaflat/purge/PurgePanelView;->rootStatusBar:Landroid/widget/TextView;

    iget-object v10, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const/16 v11, -0xc33

    const/16 v13, 0xc

    invoke-virtual {v10, v11, v13}, Lio/github/etaflat/purge/ColorOSStyle;->createRoundRect(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v10

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 126
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v8, v5, v7, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 127
    iget-object v11, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    invoke-virtual {v11, v12}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v11

    invoke-virtual {v8, v5, v5, v11, v5}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 128
    iget-object v11, p0, Lio/github/etaflat/purge/PurgePanelView;->rootStatusBar:Landroid/widget/TextView;

    invoke-virtual {v0, v11, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 130
    new-instance v8, Landroid/widget/TextView;

    iget-object v11, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-direct {v8, v11}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v8, p0, Lio/github/etaflat/purge/PurgePanelView;->targetBar:Landroid/widget/TextView;

    .line 131
    const-string v11, "\u76ee\u6807\uff1a\u68c0\u6d4b\u4e2d\u2026"

    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 132
    iget-object v8, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    iget-object v11, p0, Lio/github/etaflat/purge/PurgePanelView;->targetBar:Landroid/widget/TextView;

    invoke-virtual {v8, v11, v4}, Lio/github/etaflat/purge/ColorOSStyle;->setTextSp(Landroid/widget/TextView;F)V

    .line 133
    iget-object v4, p0, Lio/github/etaflat/purge/PurgePanelView;->targetBar:Landroid/widget/TextView;

    const v8, -0xdb9403

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 134
    iget-object v4, p0, Lio/github/etaflat/purge/PurgePanelView;->targetBar:Landroid/widget/TextView;

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 135
    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView;->targetBar:Landroid/widget/TextView;

    invoke-virtual {v2, v1, v1, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 136
    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->targetBar:Landroid/widget/TextView;

    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const v4, -0x150e01

    invoke-virtual {v2, v4, v13}, Lio/github/etaflat/purge/ColorOSStyle;->createRoundRect(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 137
    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->targetBar:Landroid/widget/TextView;

    new-instance v2, Lio/github/etaflat/purge/PurgePanelView$1;

    invoke-direct {v2, p0}, Lio/github/etaflat/purge/PurgePanelView$1;-><init>(Lio/github/etaflat/purge/PurgePanelView;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 142
    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->targetBar:Landroid/widget/TextView;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const v4, 0x3fa66666    # 1.3f

    invoke-direct {v2, v5, v7, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 143
    invoke-virtual {p0, v0, v3}, Lio/github/etaflat/purge/PurgePanelView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 145
    invoke-direct {p0}, Lio/github/etaflat/purge/PurgePanelView;->createTabBar()Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0, v0}, Lio/github/etaflat/purge/PurgePanelView;->addView(Landroid/view/View;)V

    .line 147
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lio/github/etaflat/purge/PurgePanelView;->contentArea:Landroid/widget/LinearLayout;

    const/4 v1, 0x1

    .line 148
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 149
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    invoke-virtual {v0, v9}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v0

    .line 150
    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->contentArea:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0, v0, v0, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 152
    new-instance v0, Landroid/widget/ScrollView;

    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 153
    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->contentArea:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 154
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v6, v5, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p0, v0, v1}, Lio/github/etaflat/purge/PurgePanelView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private checkDataDir()V
    .locals 2

    .line 1341
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lio/github/etaflat/purge/PurgePanelView$43;

    invoke-direct {v1, p0}, Lio/github/etaflat/purge/PurgePanelView$43;-><init>(Lio/github/etaflat/purge/PurgePanelView;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1364
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private checkRoot()V
    .locals 2

    .line 1408
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lio/github/etaflat/purge/PurgePanelView$46;

    invoke-direct {v1, p0}, Lio/github/etaflat/purge/PurgePanelView$46;-><init>(Lio/github/etaflat/purge/PurgePanelView;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1427
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private confirmAndRestart()V
    .locals 4

    .line 1387
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-static {v0}, Lio/github/etaflat/purge/FileIO;->targetPkg(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 1388
    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u6b63\u5728\u6e05\u7a7a\u72b6\u6001\u5e76\u91cd\u542f "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\u2026"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .line 1389
    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    new-instance v2, Lio/github/etaflat/purge/PurgePanelView$45;

    invoke-direct {v2, p0, v0}, Lio/github/etaflat/purge/PurgePanelView$45;-><init>(Lio/github/etaflat/purge/PurgePanelView;Ljava/lang/String;)V

    invoke-static {v1, v2}, Lio/github/etaflat/purge/FileIO;->clearStatusAsync(Landroid/content/Context;Ljava/lang/Runnable;)V

    return-void
.end method

.method private confirmDeleteSkill(Lio/github/etaflat/purge/SkillManager$SkillEntry;)V
    .locals 3

    .line 558
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "\u5220\u9664\u6280\u80fd"

    .line 559
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u786e\u5b9a\u6c38\u4e45\u5220\u9664\u6280\u80fd\u300c"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p1, Lio/github/etaflat/purge/SkillManager$SkillEntry;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\u300d("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p1, Lio/github/etaflat/purge/SkillManager$SkillEntry;->id:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")\uff1f"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 560
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lio/github/etaflat/purge/PurgePanelView$14;

    invoke-direct {v1, p0, p1}, Lio/github/etaflat/purge/PurgePanelView$14;-><init>(Lio/github/etaflat/purge/PurgePanelView;Lio/github/etaflat/purge/SkillManager$SkillEntry;)V

    .line 561
    const-string p1, "\u5220\u9664"

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "\u53d6\u6d88"

    const/4 v1, 0x0

    .line 576
    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 577
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private confirmToggleLauncherIcon()V
    .locals 5

    .line 1196
    invoke-direct {p0}, Lio/github/etaflat/purge/PurgePanelView;->launcherIconVisible()Z

    move-result v0

    .line 1197
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    .line 1198
    const-string v3, "\u53d6\u6d88"

    if-eqz v0, :cond_0

    .line 1199
    const-string v0, "\u9690\u85cf\u684c\u9762\u56fe\u6807"

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 1200
    const-string v0, "\u9690\u85cf\u540e\u4ec5\u53ef\u4ece LSPosed \u6a21\u5757\u5165\u53e3\u6216 Eta Flat \u5185\u957f\u6309\u5de6\u4e0a\u89d2\u6253\u5f00\u9762\u677f\u3002\n\n\u6062\u590d\u547d\u4ee4\uff1a\n  pm enable io.github.etaflat.purge/.LauncherAlias\n\n\u786e\u5b9a\u9690\u85cf\u5417\uff1f"

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 1202
    new-instance v0, Lio/github/etaflat/purge/PurgePanelView$36;

    invoke-direct {v0, p0}, Lio/github/etaflat/purge/PurgePanelView$36;-><init>(Lio/github/etaflat/purge/PurgePanelView;)V

    const-string v4, "\u786e\u5b9a\u9690\u85cf"

    invoke-virtual {v1, v4, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 1205
    invoke-virtual {v1, v3, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    goto :goto_0

    .line 1207
    :cond_0
    const-string v0, "\u6062\u590d\u684c\u9762\u56fe\u6807"

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 1208
    const-string v0, "\u5c06\u91cd\u65b0\u5728\u684c\u9762\u663e\u793a\u300cFlat Purge\u300d\u56fe\u6807\u3002"

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 1209
    new-instance v0, Lio/github/etaflat/purge/PurgePanelView$37;

    invoke-direct {v0, p0}, Lio/github/etaflat/purge/PurgePanelView$37;-><init>(Lio/github/etaflat/purge/PurgePanelView;)V

    const-string v4, "\u786e\u5b9a"

    invoke-virtual {v1, v4, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 1212
    invoke-virtual {v1, v3, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 1214
    :goto_0
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private copyDigest()V
    .locals 8

    .line 822
    const-string v0, "\n"

    const/4 v1, 0x0

    :try_start_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 823
    const-string v3, "Flat Purge \u8bca\u65ad\u6458\u8981\uff08by \u5f81\u5357\uff09\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 824
    const-string v3, "\u76ee\u6807: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-static {v3}, Lio/github/etaflat/purge/FileIO;->targetPkg(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 825
    iget-object v3, p0, Lio/github/etaflat/purge/PurgePanelView;->diagRaw:Ljava/lang/String;

    if-nez v3, :cond_0

    new-array v0, v1, [Ljava/lang/String;

    goto :goto_0

    :cond_0
    invoke-virtual {v3, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 827
    :goto_0
    array-length v3, v0

    add-int/lit8 v3, v3, -0x1

    move v4, v1

    :goto_1
    if-ltz v3, :cond_2

    const/16 v5, 0x14

    if-ge v4, v5, :cond_2

    .line 828
    aget-object v5, v0, v3

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 829
    const-string v6, "{"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_1

    goto :goto_2

    .line 830
    :cond_1
    const-string v6, "type"

    invoke-direct {p0, v5, v6}, Lio/github/etaflat/purge/PurgePanelView;->extractString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 831
    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "  "

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, v5, v6}, Lio/github/etaflat/purge/PurgePanelView;->eventSummary(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v5, 0xa

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    :goto_2
    add-int/lit8 v3, v3, -0x1

    goto :goto_1

    .line 834
    :cond_2
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    const-string v3, "clipboard"

    invoke-virtual {v0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    if-eqz v0, :cond_3

    .line 836
    const-string v3, "eta-flat-purge"

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 837
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    const-string v2, "\u6458\u8981\u5df2\u590d\u5236"

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    .line 840
    :catchall_0
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    const-string v2, "\u590d\u5236\u5931\u8d25"

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :cond_3
    return-void
.end method

.method private copyText(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 1175
    :try_start_0
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    const-string v1, "clipboard"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    if-eqz v0, :cond_0

    .line 1176
    const-string v1, "eta-flat-purge"

    invoke-static {v1, p1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 1177
    :cond_0
    iget-object p1, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private createCardLp()Landroid/widget/LinearLayout$LayoutParams;
    .locals 3

    .line 1472
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1473
    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const/16 v2, 0xc

    invoke-virtual {v1, v2}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v2, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    return-object v0
.end method

.method private createEventRow(Ljava/lang/String;)Landroid/view/View;
    .locals 11

    const/4 v0, 0x0

    .line 752
    :try_start_0
    const-string v1, "type"

    invoke-direct {p0, p1, v1}, Lio/github/etaflat/purge/PurgePanelView;->extractString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 753
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    return-object v0

    .line 754
    :cond_0
    const-string v2, "t"

    invoke-direct {p0, p1, v2}, Lio/github/etaflat/purge/PurgePanelView;->extractToken(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 756
    :try_start_1
    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    const-wide/16 v2, 0x0

    .line 758
    :goto_0
    :try_start_2
    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v5, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-direct {v4, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x0

    .line 759
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v6, 0x10

    .line 760
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 761
    iget-object v6, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const/16 v7, 0x9

    invoke-virtual {v6, v7}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v6

    iget-object v8, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    invoke-virtual {v8, v7}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v7

    invoke-virtual {v4, v5, v6, v5, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 763
    new-instance v6, Landroid/widget/TextView;

    iget-object v7, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-direct {v6, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 764
    const-string v7, "--:--:--"
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 765
    :try_start_3
    new-instance v8, Ljava/text/SimpleDateFormat;

    const-string v9, "HH:mm:ss"

    sget-object v10, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v8, v9, v10}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v9, Ljava/util/Date;

    invoke-direct {v9, v2, v3}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v8, v9}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v7
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 766
    :catchall_1
    :try_start_4
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 767
    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const/high16 v3, 0x41300000    # 11.0f

    invoke-virtual {v2, v6, v3}, Lio/github/etaflat/purge/ColorOSStyle;->setTextSp(Landroid/widget/TextView;F)V

    const v2, -0x938a80

    .line 768
    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 769
    sget-object v2, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 770
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v3, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const/16 v7, 0x46

    invoke-virtual {v3, v7}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v3

    const/4 v7, -0x2

    invoke-direct {v2, v3, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v6, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 773
    const-string v2, "inject"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const v2, -0xcb38a7

    goto :goto_3

    .line 774
    :cond_1
    const-string v2, "hook"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    const v2, -0xdb9403

    goto :goto_3

    .line 775
    :cond_2
    const-string v2, "error"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const v2, -0xc4d0

    goto :goto_3

    .line 776
    :cond_3
    const-string v2, "response"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_8

    const-string v2, "retry_start"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_8

    const-string v2, "retry_result"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    goto :goto_2

    .line 777
    :cond_4
    const-string v2, "neutralize"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_7

    const-string v2, "filter"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    goto :goto_1

    .line 778
    :cond_5
    const-string v2, "entry"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    const v2, -0xef467f

    goto :goto_3

    :cond_6
    const v2, -0x716f67

    goto :goto_3

    :cond_7
    :goto_1
    const v2, -0xa61f5

    goto :goto_3

    :cond_8
    :goto_2
    const v2, -0x74a30a

    .line 780
    :goto_3
    iget-object v3, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    iget-object v6, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    const/4 v8, -0x1

    invoke-virtual {v3, v6, v1, v2, v8}, Lio/github/etaflat/purge/ColorOSStyle;->createBadge(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    .line 781
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 782
    iget-object v6, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const/16 v8, 0x8

    invoke-virtual {v6, v8}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v6

    invoke-virtual {v3, v5, v5, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 783
    invoke-virtual {v4, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 785
    new-instance v2, Landroid/widget/TextView;

    iget-object v3, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 786
    invoke-direct {p0, p1, v1}, Lio/github/etaflat/purge/PurgePanelView;->eventSummary(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 787
    iget-object p1, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const/high16 v1, 0x41500000    # 13.0f

    invoke-virtual {p1, v2, v1}, Lio/github/etaflat/purge/ColorOSStyle;->setTextSp(Landroid/widget/TextView;F)V

    const p1, -0xe3e1df

    .line 788
    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 789
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {p1, v5, v7, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    return-object v4

    :catchall_2
    return-object v0
.end method

.method private createFileActionRow(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;
    .locals 9

    .line 949
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 950
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 951
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 952
    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v2

    iget-object v4, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    invoke-virtual {v4, v3}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v4

    invoke-virtual {v0, v1, v2, v1, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 954
    new-instance v2, Landroid/widget/TextView;

    iget-object v4, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-direct {v2, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 955
    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 956
    iget-object p1, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const/high16 v4, 0x41500000    # 13.0f

    invoke-virtual {p1, v2, v4}, Lio/github/etaflat/purge/ColorOSStyle;->setTextSp(Landroid/widget/TextView;F)V

    const p1, -0xe3e1df

    .line 957
    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 958
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {p1, v1, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 960
    new-instance p1, Landroid/widget/TextView;

    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-direct {p1, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 961
    const-string v1, "\u7f16\u8f91"

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 962
    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    invoke-virtual {v1, p1, v4}, Lio/github/etaflat/purge/ColorOSStyle;->setTextSp(Landroid/widget/TextView;F)V

    const v1, -0xdb9403

    .line 963
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 964
    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const/16 v5, 0xa

    invoke-virtual {v2, v5}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v2

    iget-object v6, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const/4 v7, 0x6

    invoke-virtual {v6, v7}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v6

    iget-object v8, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    invoke-virtual {v8, v5}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v5

    iget-object v8, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    invoke-virtual {v8, v7}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v8

    invoke-virtual {p1, v2, v6, v5, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 965
    new-instance v2, Lio/github/etaflat/purge/PurgePanelView$28;

    invoke-direct {v2, p0, p2}, Lio/github/etaflat/purge/PurgePanelView$28;-><init>(Lio/github/etaflat/purge/PurgePanelView;Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 968
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 970
    new-instance p1, Landroid/widget/TextView;

    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-direct {p1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 971
    const-string v2, "\u5bfc\u5165"

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 972
    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    invoke-virtual {v2, p1, v4}, Lio/github/etaflat/purge/ColorOSStyle;->setTextSp(Landroid/widget/TextView;F)V

    .line 973
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 974
    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    invoke-virtual {v1, v3}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v1

    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    invoke-virtual {v2, v7}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v2

    iget-object v3, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const/4 v4, 0x4

    invoke-virtual {v3, v4}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v3

    iget-object v4, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    invoke-virtual {v4, v7}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v4

    invoke-virtual {p1, v1, v2, v3, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 975
    new-instance v1, Lio/github/etaflat/purge/PurgePanelView$29;

    invoke-direct {v1, p0, p2}, Lio/github/etaflat/purge/PurgePanelView$29;-><init>(Lio/github/etaflat/purge/PurgePanelView;Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 978
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method private createHookStatusCard()Landroid/view/View;
    .locals 4

    .line 301
    const-string v0, "Hook \u70b9\u72b6\u6001\uff089 \u9879\uff09"

    invoke-direct {p0, v0}, Lio/github/etaflat/purge/PurgePanelView;->createSettingsCard(Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 302
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->statusText:Landroid/widget/TextView;

    .line 303
    const-string v2, "\u8bfb\u53d6\u4e2d\u2026"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 304
    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView;->statusText:Landroid/widget/TextView;

    const/high16 v3, 0x41500000    # 13.0f

    invoke-virtual {v1, v2, v3}, Lio/github/etaflat/purge/ColorOSStyle;->setTextSp(Landroid/widget/TextView;F)V

    .line 305
    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->statusText:Landroid/widget/TextView;

    const v2, -0x938a80

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 306
    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->statusText:Landroid/widget/TextView;

    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const/4 v3, 0x3

    invoke-virtual {v2, v3}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2, v3}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 307
    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->statusText:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method private createInfoBanner(Ljava/lang/String;)Landroid/widget/LinearLayout;
    .locals 7

    .line 1513
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 1514
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1515
    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const v3, -0x150e01

    const/16 v4, 0xe

    invoke-virtual {v2, v3, v4}, Lio/github/etaflat/purge/ColorOSStyle;->createRoundRect(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1516
    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    invoke-virtual {v2, v4}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v2

    .line 1517
    invoke-virtual {v0, v2, v2, v2, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1519
    new-instance v2, Landroid/view/View;

    iget-object v3, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1520
    iget-object v3, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const v4, -0xdb9403

    const/4 v5, 0x2

    invoke-virtual {v3, v4, v5}, Lio/github/etaflat/purge/ColorOSStyle;->createRoundRect(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1521
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v4, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const/4 v6, 0x3

    invoke-virtual {v4, v6}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v4

    const/4 v6, -0x1

    invoke-direct {v3, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1522
    iget-object v4, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const/16 v6, 0xa

    invoke-virtual {v4, v6}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v4

    invoke-virtual {v3, v1, v1, v4, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 1523
    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1525
    new-instance v2, Landroid/widget/TextView;

    iget-object v3, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1526
    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1527
    iget-object p1, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const/high16 v3, 0x41300000    # 11.0f

    invoke-virtual {p1, v2, v3}, Lio/github/etaflat/purge/ColorOSStyle;->setTextSp(Landroid/widget/TextView;F)V

    const p1, -0xe3e1df

    .line 1528
    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1529
    iget-object p1, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    invoke-virtual {p1, v5}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result p1

    int-to-float p1, p1

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v2, p1, v3}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 1530
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {p1, v1, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private createMetricsRow()Landroid/view/View;
    .locals 9

    .line 267
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 268
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 269
    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const/4 v3, -0x1

    const/16 v4, 0x16

    invoke-virtual {v2, v3, v4}, Lio/github/etaflat/purge/ColorOSStyle;->createRoundRect(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 270
    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const/16 v3, 0x10

    invoke-virtual {v2, v3}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v2

    .line 271
    invoke-virtual {v0, v2, v2, v2, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 273
    const-string v2, "\u8f7d\u8377\u957f\u5ea6"

    const-string v3, "\u7cfb\u7edf\u6d88\u606f"

    const-string v4, "\u6ce8\u5165\u6b21\u6570"

    filled-new-array {v4, v2, v3}, [Ljava/lang/String;

    move-result-object v2

    move v3, v1

    :goto_0
    const/4 v4, 0x3

    if-ge v3, v4, :cond_0

    .line 275
    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v5, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-direct {v4, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x1

    .line 276
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v5, 0x11

    .line 277
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 279
    new-instance v6, Landroid/widget/TextView;

    iget-object v7, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-direct {v6, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 280
    const-string v7, "--"

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    add-int/lit16 v7, v3, 0x3e8

    .line 281
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setId(I)V

    .line 282
    iget-object v7, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const/high16 v8, 0x41b00000    # 22.0f

    invoke-virtual {v7, v6, v8}, Lio/github/etaflat/purge/ColorOSStyle;->setTextSp(Landroid/widget/TextView;F)V

    const v7, -0xdb9403

    .line 283
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 284
    sget-object v7, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 285
    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 286
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 288
    new-instance v6, Landroid/widget/TextView;

    iget-object v7, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-direct {v6, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 289
    aget-object v7, v2, v3

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 290
    iget-object v7, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const/high16 v8, 0x41300000    # 11.0f

    invoke-virtual {v7, v6, v8}, Lio/github/etaflat/purge/ColorOSStyle;->setTextSp(Landroid/widget/TextView;F)V

    const v7, -0x938a80

    .line 291
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 292
    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 293
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 295
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v5, v1, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private createSecondaryButton(Ljava/lang/String;)Landroid/widget/Button;
    .locals 4

    .line 1478
    new-instance v0, Landroid/widget/Button;

    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 1479
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 1480
    iget-object p1, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const/high16 v1, 0x41500000    # 13.0f

    invoke-virtual {p1, v0, v1}, Lio/github/etaflat/purge/ColorOSStyle;->setTextSp(Landroid/widget/TextView;F)V

    const p1, -0xdb9403

    .line 1481
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setTextColor(I)V

    .line 1482
    iget-object p1, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const v1, -0x70606

    const/16 v2, 0x12

    const/4 v3, -0x1

    invoke-virtual {p1, v3, v1, v2}, Lio/github/etaflat/purge/ColorOSStyle;->createRippleButton(III)Landroid/graphics/drawable/StateListDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1483
    iget-object p1, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const/16 v1, 0xb

    invoke-virtual {p1, v1}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result p1

    .line 1484
    invoke-virtual {v0, p1, p1, p1, p1}, Landroid/widget/Button;->setPadding(IIII)V

    return-object v0
.end method

.method private createSettingsCard(Ljava/lang/String;)Landroid/widget/LinearLayout;
    .locals 4

    .line 1489
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 1490
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1491
    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const/4 v2, -0x1

    const/16 v3, 0x16

    invoke-virtual {v1, v2, v3}, Lio/github/etaflat/purge/ColorOSStyle;->createRoundRect(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1492
    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const/16 v2, 0x10

    invoke-virtual {v1, v2}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v1

    .line 1493
    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1495
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1496
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1497
    iget-object p1, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const/high16 v2, 0x41800000    # 16.0f

    invoke-virtual {p1, v1, v2}, Lio/github/etaflat/purge/ColorOSStyle;->setTextSp(Landroid/widget/TextView;F)V

    const p1, -0xe3e1df

    .line 1498
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1499
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1500
    iget-object p1, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const/16 v2, 0x8

    invoke-virtual {p1, v2}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result p1

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v2, v2, p1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1501
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method private createSkillRow(Lio/github/etaflat/purge/SkillManager$SkillEntry;)Landroid/view/View;
    .locals 12

    .line 471
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 472
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 473
    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const/16 v3, 0xa

    invoke-virtual {v2, v3}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v2

    iget-object v4, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    invoke-virtual {v4, v3}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v4

    const/4 v5, 0x0

    invoke-virtual {v0, v5, v2, v5, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 475
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-direct {v2, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 476
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0x10

    .line 477
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 479
    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v6, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-direct {v4, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 480
    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 481
    new-instance v6, Landroid/widget/TextView;

    iget-object v7, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-direct {v6, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 482
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v8, p1, Lio/github/etaflat/purge/SkillManager$SkillEntry;->name:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v8, p1, Lio/github/etaflat/purge/SkillManager$SkillEntry;->protectedBuiltin:Z

    if-eqz v8, :cond_0

    const-string v8, " [\u5185\u7f6e]"

    goto :goto_0

    :cond_0
    const-string v8, ""

    :goto_0
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 483
    iget-object v7, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const/high16 v8, 0x41700000    # 15.0f

    invoke-virtual {v7, v6, v8}, Lio/github/etaflat/purge/ColorOSStyle;->setTextSp(Landroid/widget/TextView;F)V

    const v7, -0xe3e1df

    .line 484
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 485
    sget-object v7, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 486
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 488
    new-instance v6, Landroid/widget/TextView;

    iget-object v7, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-direct {v6, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 489
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "id: "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v8, p1, Lio/github/etaflat/purge/SkillManager$SkillEntry;->id:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v8, p1, Lio/github/etaflat/purge/SkillManager$SkillEntry;->enabled:Z

    if-eqz v8, :cond_1

    const-string v8, " \u00b7 \u5df2\u542f\u7528"

    goto :goto_1

    :cond_1
    const-string v8, " \u00b7 \u5df2\u505c\u7528"

    :goto_1
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 490
    iget-object v7, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const/high16 v8, 0x41300000    # 11.0f

    invoke-virtual {v7, v6, v8}, Lio/github/etaflat/purge/ColorOSStyle;->setTextSp(Landroid/widget/TextView;F)V

    .line 491
    iget-boolean v7, p1, Lio/github/etaflat/purge/SkillManager$SkillEntry;->enabled:Z

    const v9, -0x938a80

    if-eqz v7, :cond_2

    const v7, -0xcb38a7

    goto :goto_2

    :cond_2
    move v7, v9

    :goto_2
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 492
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 493
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v6, v5, v7, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 495
    iget-boolean v4, p1, Lio/github/etaflat/purge/SkillManager$SkillEntry;->protectedBuiltin:Z

    if-nez v4, :cond_3

    .line 496
    new-instance v4, Landroid/widget/TextView;

    iget-object v6, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-direct {v4, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 497
    const-string v6, "\u5220\u9664"

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 498
    iget-object v6, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    invoke-virtual {v6, v4, v8}, Lio/github/etaflat/purge/ColorOSStyle;->setTextSp(Landroid/widget/TextView;F)V

    const v6, -0xc4d0

    .line 499
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 500
    iget-object v6, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    invoke-virtual {v6, v3}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v6

    iget-object v7, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const/4 v10, 0x6

    invoke-virtual {v7, v10}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v7

    iget-object v11, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    invoke-virtual {v11, v3}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v3

    iget-object v11, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    invoke-virtual {v11, v10}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v10

    invoke-virtual {v4, v6, v7, v3, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 501
    new-instance v3, Lio/github/etaflat/purge/PurgePanelView$11;

    invoke-direct {v3, p0, p1}, Lio/github/etaflat/purge/PurgePanelView$11;-><init>(Lio/github/etaflat/purge/PurgePanelView;Lio/github/etaflat/purge/SkillManager$SkillEntry;)V

    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 504
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 507
    :cond_3
    new-instance v3, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    iget-object v4, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    iget-object v6, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    invoke-direct {v3, v4, v6, v1}, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;-><init>(Landroid/content/Context;Lio/github/etaflat/purge/ColorOSStyle;Z)V

    .line 508
    iget-boolean v1, p1, Lio/github/etaflat/purge/SkillManager$SkillEntry;->enabled:Z

    invoke-virtual {v3, v1}, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;->setChecked(Z)V

    .line 509
    new-instance v1, Lio/github/etaflat/purge/PurgePanelView$12;

    invoke-direct {v1, p0, v3, p1}, Lio/github/etaflat/purge/PurgePanelView$12;-><init>(Lio/github/etaflat/purge/PurgePanelView;Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;Lio/github/etaflat/purge/SkillManager$SkillEntry;)V

    invoke-virtual {v3, v1}, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 528
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 529
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 531
    iget-object v1, p1, Lio/github/etaflat/purge/SkillManager$SkillEntry;->description:Ljava/lang/String;

    if-eqz v1, :cond_4

    iget-object v1, p1, Lio/github/etaflat/purge/SkillManager$SkillEntry;->description:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_4

    .line 532
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 533
    iget-object p1, p1, Lio/github/etaflat/purge/SkillManager$SkillEntry;->description:Ljava/lang/String;

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 534
    iget-object p1, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    invoke-virtual {p1, v1, v8}, Lio/github/etaflat/purge/ColorOSStyle;->setTextSp(Landroid/widget/TextView;F)V

    .line 535
    invoke-virtual {v1, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 536
    iget-object p1, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const/4 v2, 0x4

    invoke-virtual {p1, v2}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result p1

    invoke-virtual {v1, v5, p1, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 537
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_4
    return-object v0
.end method

.method private createSwitch(Ljava/lang/String;Ljava/lang/String;)Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;
    .locals 4

    .line 1506
    new-instance v0, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, v3}, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;-><init>(Landroid/content/Context;Lio/github/etaflat/purge/ColorOSStyle;Z)V

    .line 1507
    invoke-virtual {v0, p1}, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;->setTitle(Ljava/lang/String;)V

    .line 1508
    invoke-virtual {v0, p2}, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;->setSubtitle(Ljava/lang/String;)V

    return-object v0
.end method

.method private createTabBar()Landroid/view/View;
    .locals 13

    .line 158
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 159
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 160
    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const/16 v3, 0x12

    const/4 v4, -0x1

    invoke-virtual {v2, v4, v3}, Lio/github/etaflat/purge/ColorOSStyle;->createRoundRect(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 161
    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const/4 v3, 0x4

    invoke-virtual {v2, v3}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v2

    .line 162
    invoke-virtual {v0, v2, v2, v2, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 164
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 165
    iget-object v5, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const/16 v6, 0x10

    invoke-virtual {v5, v6}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v5

    iget-object v7, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const/4 v8, 0x6

    invoke-virtual {v7, v8}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v7

    iget-object v9, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    invoke-virtual {v9, v6}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v6

    iget-object v9, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    invoke-virtual {v9, v8}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v9

    invoke-virtual {v2, v5, v7, v6, v9}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 167
    const-string v2, "\u8bbe\u7f6e"

    const-string v5, "\u5173\u4e8e"

    const-string v6, "\u72b6\u6001"

    const-string v7, "\u6280\u80fd"

    const-string v9, "\u8bca\u65ad"

    filled-new-array {v6, v7, v9, v2, v5}, [Ljava/lang/String;

    move-result-object v2

    move v5, v1

    :goto_0
    const/4 v6, 0x5

    if-ge v5, v6, :cond_2

    .line 170
    new-instance v6, Landroid/widget/TextView;

    iget-object v7, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-direct {v6, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 171
    aget-object v7, v2, v5

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 172
    iget-object v7, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const/high16 v9, 0x41580000    # 13.5f

    invoke-virtual {v7, v6, v9}, Lio/github/etaflat/purge/ColorOSStyle;->setTextSp(Landroid/widget/TextView;F)V

    const/16 v7, 0x11

    .line 173
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 174
    iget v7, p0, Lio/github/etaflat/purge/PurgePanelView;->currentTab:I

    if-ne v5, v7, :cond_0

    move v7, v4

    goto :goto_1

    :cond_0
    const v7, -0x938a80

    :goto_1
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 175
    iget v7, p0, Lio/github/etaflat/purge/PurgePanelView;->currentTab:I

    const/16 v9, 0xe

    if-ne v5, v7, :cond_1

    .line 176
    iget-object v7, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const v10, -0xdb9403

    invoke-virtual {v7, v10, v9}, Lio/github/etaflat/purge/ColorOSStyle;->createRoundRect(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    goto :goto_2

    .line 177
    :cond_1
    iget-object v7, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    invoke-virtual {v7, v1, v9}, Lio/github/etaflat/purge/ColorOSStyle;->createRoundRect(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    .line 175
    :goto_2
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 178
    iget-object v7, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    invoke-virtual {v7, v8}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v7

    iget-object v9, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const/16 v10, 0x8

    invoke-virtual {v9, v10}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v9

    iget-object v11, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    invoke-virtual {v11, v8}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v11

    iget-object v12, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    invoke-virtual {v12, v10}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v10

    invoke-virtual {v6, v7, v9, v11, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 179
    new-instance v7, Lio/github/etaflat/purge/PurgePanelView$2;

    invoke-direct {v7, p0, v5}, Lio/github/etaflat/purge/PurgePanelView$2;-><init>(Lio/github/etaflat/purge/PurgePanelView;I)V

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 182
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v7, v1, v3, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method private editTextFileDialog(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 2

    .line 1027
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    new-instance v1, Lio/github/etaflat/purge/PurgePanelView$32;

    invoke-direct {v1, p0, p2, p3, p1}, Lio/github/etaflat/purge/PurgePanelView$32;-><init>(Lio/github/etaflat/purge/PurgePanelView;Ljava/lang/String;ZLjava/lang/String;)V

    invoke-static {v0, p1, v1}, Lio/github/etaflat/purge/FileIO;->readFileAsync(Landroid/content/Context;Ljava/lang/String;Lio/github/etaflat/purge/FileIO$ReadCallback;)V

    return-void
.end method

.method private eventSummary(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 797
    const-string v0, "inject"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 798
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "bytes"

    invoke-direct {p0, p1, v0}, Lio/github/etaflat/purge/PurgePanelView;->extractToken(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " B \u00b7 "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "msgs"

    invoke-direct {p0, p1, v0}, Lio/github/etaflat/purge/PurgePanelView;->extractToken(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " \u6761\u6d88\u606f"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 800
    :cond_0
    const-string v0, "hook"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "state"

    if-eqz v0, :cond_1

    .line 801
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "point"

    invoke-direct {p0, p1, v0}, Lio/github/etaflat/purge/PurgePanelView;->extractToken(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u2192 "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, p1, v1}, Lio/github/etaflat/purge/PurgePanelView;->extractToken(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 803
    :cond_1
    const-string v0, "response"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 804
    const-string p2, "head"

    invoke-direct {p0, p1, p2}, Lio/github/etaflat/purge/PurgePanelView;->extractString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 805
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x22

    if-le v0, v1, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    invoke-virtual {p2, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "\u2026"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 806
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "len"

    invoke-direct {p0, p1, v1}, Lio/github/etaflat/purge/PurgePanelView;->extractToken(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " \u5b57\u7b26 \u00b7 "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 808
    :cond_3
    const-string v0, "neutralize"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "\u5df2\u4e2d\u548c\u5386\u53f2\u62d2\u7b54\u8f6e \u00d7"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v0, "count"

    invoke-direct {p0, p1, v0}, Lio/github/etaflat/purge/PurgePanelView;->extractToken(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 809
    :cond_4
    const-string v0, "filter"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    const-string p1, "\u5df2\u653e\u884c MODEL_CONTENT_FILTER"

    return-object p1

    .line 810
    :cond_5
    const-string v0, "error"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    const-string p2, "msg"

    invoke-direct {p0, p1, p2}, Lio/github/etaflat/purge/PurgePanelView;->extractString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 811
    :cond_6
    const-string v0, "baseline"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 812
    const-string p2, "versionName"

    invoke-direct {p0, p1, p2}, Lio/github/etaflat/purge/PurgePanelView;->extractString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 813
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-direct {p0, p1, v1}, Lio/github/etaflat/purge/PurgePanelView;->extractString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_7
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "\u5bbf\u4e3b "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 815
    :cond_8
    const-string v0, "attach"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_9

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "\u5df2\u9644\u7740 "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v0, "pkg"

    invoke-direct {p0, p1, v0}, Lio/github/etaflat/purge/PurgePanelView;->extractString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 816
    :cond_9
    invoke-direct {p0, p1, v1}, Lio/github/etaflat/purge/PurgePanelView;->extractString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 817
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_a

    return-object p1

    :cond_a
    return-object p2
.end method

.method private extractFieldAfter(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 1587
    const-string v0, ""

    .line 0
    const-string v1, "\""

    .line 1587
    :try_start_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1, p2}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v1

    if-ltz v1, :cond_1

    add-int/lit16 p2, p2, 0x1f4

    if-le v1, p2, :cond_0

    goto :goto_0

    .line 1589
    :cond_0
    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, p3}, Lio/github/etaflat/purge/PurgePanelView;->extractString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    :cond_1
    :goto_0
    return-object v0
.end method

.method private extractString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 1575
    const-string v0, ""

    .line 0
    const-string v1, "\""

    .line 1575
    :try_start_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 1576
    invoke-virtual {p1, p2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-gez v1, :cond_0

    return-object v0

    .line 1578
    :cond_0
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    add-int/2addr v1, p2

    const/16 p2, 0x3a

    invoke-virtual {p1, p2, v1}, Ljava/lang/String;->indexOf(II)I

    move-result p2

    add-int/lit8 p2, p2, 0x1

    const/16 v1, 0x22

    .line 1579
    invoke-virtual {p1, v1, p2}, Ljava/lang/String;->indexOf(II)I

    move-result p2

    add-int/lit8 p2, p2, 0x1

    .line 1580
    invoke-virtual {p1, v1, p2}, Ljava/lang/String;->indexOf(II)I

    move-result v1

    .line 1581
    invoke-virtual {p1, p2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    return-object v0
.end method

.method private extractToken(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 1553
    const-string v0, ""

    .line 0
    const-string v1, "\""

    .line 1553
    :try_start_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 1554
    invoke-virtual {p1, p2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-gez v1, :cond_0

    return-object v0

    .line 1556
    :cond_0
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    add-int/2addr v1, p2

    const/16 p2, 0x3a

    invoke-virtual {p1, p2, v1}, Ljava/lang/String;->indexOf(II)I

    move-result p2

    add-int/lit8 v1, p2, 0x1

    if-gez p2, :cond_1

    return-object v0

    .line 1558
    :cond_1
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    if-ge v1, p2, :cond_2

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result p2

    invoke-static {p2}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result p2

    if-eqz p2, :cond_2

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1559
    :cond_2
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    if-ge v1, p2, :cond_4

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result p2

    const/16 v2, 0x22

    if-ne p2, v2, :cond_4

    add-int/lit8 p2, v1, 0x1

    .line 1560
    invoke-virtual {p1, v2, p2}, Ljava/lang/String;->indexOf(II)I

    move-result v2

    if-le v2, v1, :cond_3

    .line 1561
    invoke-virtual {p1, p2, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_3
    return-object v0

    :cond_4
    move p2, v1

    .line 1564
    :goto_1
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-ge p2, v2, :cond_6

    .line 1565
    invoke-virtual {p1, p2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x2c

    if-eq v2, v3, :cond_6

    const/16 v3, 0x7d

    if-eq v2, v3, :cond_6

    const/16 v3, 0xa

    if-eq v2, v3, :cond_6

    const/16 v3, 0xd

    if-eq v2, v3, :cond_6

    const/16 v3, 0x20

    if-eq v2, v3, :cond_6

    const/16 v3, 0x9

    if-ne v2, v3, :cond_5

    goto :goto_2

    :cond_5
    add-int/lit8 p2, p2, 0x1

    goto :goto_1

    .line 1569
    :cond_6
    :goto_2
    invoke-virtual {p1, v1, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    return-object v0
.end method

.method private formatHookStatus(Ljava/lang/String;)Ljava/lang/String;
    .locals 11

    .line 354
    const-string v7, "requestPatch"

    const-string v8, "refusalProbe"

    const-string v0, "unavailableCode"

    const-string v1, "isSensitive"

    const-string v2, "isEnabled"

    const-string v3, "buildSystemMessages"

    const-string v4, "contentFilter"

    const-string v5, "unredact"

    const-string v6, "killReasoning"

    filled-new-array/range {v0 .. v8}, [Ljava/lang/String;

    move-result-object v0

    .line 358
    const-string v8, "\u8bf7\u6c42\u4e2d\u548c/\u8865\u4e01"

    const-string v9, "\u54cd\u5e94\u91c7\u6837\u91cd\u8bd5"

    const-string v1, "\u5de5\u5177\u53ef\u7528\u7801"

    const-string v2, "\u654f\u611f\u5de5\u5177"

    const-string v3, "\u529f\u80fd\u5f00\u5173"

    const-string v4, "\u63d0\u793a\u8bcd\u88c5\u914d"

    const-string v5, "\u5185\u5bb9\u8fc7\u6ee4\u653e\u884c"

    const-string v6, "\u547d\u4ee4\u53bb\u8131\u654f"

    const-string v7, "\u601d\u8003\u63a7\u5236"

    filled-new-array/range {v1 .. v9}, [Ljava/lang/String;

    move-result-object v1

    .line 362
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x0

    :goto_0
    const/16 v4, 0x9

    if-ge v3, v4, :cond_9

    .line 364
    aget-object v4, v0, v3

    .line 365
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "\"point\":\""

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "\""

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v5}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v5

    .line 366
    const-string v6, "\uff08"

    if-gez v5, :cond_0

    .line 367
    const-string v5, "\u25ef "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v4, v1, v3

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\uff09 [pending]\n"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_5

    .line 370
    :cond_0
    const-string v7, "state"

    invoke-direct {p0, p1, v5, v7}, Lio/github/etaflat/purge/PurgePanelView;->extractFieldAfter(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 371
    const-string v8, "sig"

    invoke-direct {p0, p1, v5, v8}, Lio/github/etaflat/purge/PurgePanelView;->extractFieldAfter(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 372
    const-string v8, "hooked"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    const-string v10, "disabled"

    if-nez v9, :cond_2

    invoke-virtual {v10, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1

    goto :goto_1

    :cond_1
    const-string v9, "\u25ef"

    goto :goto_2

    :cond_2
    :goto_1
    const-string v9, "\u25c9"

    .line 373
    :goto_2
    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, " "

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v4, v1, v3

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\uff09"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 374
    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    const-string v4, " \u2713"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_4

    .line 375
    :cond_3
    invoke-virtual {v10, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    const-string v4, " \u00b7 \u5df2\u7981\u7528"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_4

    .line 376
    :cond_4
    const-string v4, "drifted"

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5

    const-string v4, " \u26a0 \u6f02\u79fb"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_4

    .line 377
    :cond_5
    const-string v4, "missing"

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_7

    const-string v4, "unlocated"

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6

    goto :goto_3

    .line 378
    :cond_6
    const-string v4, " \u00b7 "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_4

    .line 377
    :cond_7
    :goto_3
    const-string v4, " \u2717 \u672a\u547d\u4e2d"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 379
    :goto_4
    const-string v4, "\n"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v5, :cond_8

    .line 380
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_8

    .line 381
    const-string v6, "    "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_8
    :goto_5
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    .line 384
    :cond_9
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private launcherIconVisible()Z
    .locals 3

    const/4 v0, 0x1

    .line 1185
    :try_start_0
    const-string v1, "cmd package resolve-activity --brief -a android.intent.action.MAIN -c android.intent.category.LAUNCHER io.github.etaflat.purge 2>/dev/null"

    invoke-static {v1}, Lio/github/etaflat/purge/FileIO;->suSync(Ljava/lang/String;)Lio/github/etaflat/purge/FileIO$SuResult;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 1188
    iget-object v2, v1, Lio/github/etaflat/purge/FileIO$SuResult;->out:Ljava/lang/String;

    if-eqz v2, :cond_1

    iget-object v2, v1, Lio/github/etaflat/purge/FileIO$SuResult;->out:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    .line 1189
    :cond_0
    iget-object v1, v1, Lio/github/etaflat/purge/FileIO$SuResult;->out:Ljava/lang/String;

    const-string v2, "LauncherAlias"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    :goto_0
    return v0
.end method

.method private loadCurrentConfig()V
    .locals 3

    .line 983
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    new-instance v1, Lio/github/etaflat/purge/PurgePanelView$30;

    invoke-direct {v1, p0}, Lio/github/etaflat/purge/PurgePanelView$30;-><init>(Lio/github/etaflat/purge/PurgePanelView;)V

    const-string v2, "config.json"

    invoke-static {v0, v2, v1}, Lio/github/etaflat/purge/FileIO;->readFileAsync(Landroid/content/Context;Ljava/lang/String;Lio/github/etaflat/purge/FileIO$ReadCallback;)V

    return-void
.end method

.method private loadDiagData()V
    .locals 3

    .line 692
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView;->diagList:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    return-void

    .line 693
    :cond_0
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 694
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 695
    const-string v1, "\u8bfb\u53d6\u4e2d\u2026"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 696
    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const/high16 v2, 0x41300000    # 11.0f

    invoke-virtual {v1, v0, v2}, Lio/github/etaflat/purge/ColorOSStyle;->setTextSp(Landroid/widget/TextView;F)V

    const v1, -0x938a80

    .line 697
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 698
    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->diagList:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 700
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lio/github/etaflat/purge/PurgePanelView$24;

    invoke-direct {v1, p0}, Lio/github/etaflat/purge/PurgePanelView$24;-><init>(Lio/github/etaflat/purge/PurgePanelView;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 717
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private loadDisclaimer()Ljava/lang/String;
    .locals 3

    .line 1432
    :try_start_0
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    const-string v1, "disclaimer.txt"

    invoke-static {v0, v1}, Lio/github/etaflat/purge/FileIO;->readFileSync(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1433
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 v2, 0x18

    if-le v1, v2, :cond_0

    return-object v0

    .line 1435
    :catchall_0
    :cond_0
    const-string v0, "Flat Purge\uff08\u4f5c\u8005\uff1a\u5f81\u5357\uff09\u6309\u73b0\u72b6\u63d0\u4f9b\u3002\u672c\u6a21\u5757\u4ec5\u7528\u4e8e\u672c\u5730\u8c03\u8bd5\u4e0e\u63d0\u793a\u8bcd\u589e\u5f3a\uff0c\u8bf7\u81ea\u884c\u6838\u5bf9 LSPosed \u4f5c\u7528\u57df\u5e76\u5728\u9075\u5b88\u76f8\u5173\u6761\u6b3e\u524d\u63d0\u4e0b\u4f7f\u7528\u3002"

    return-object v0
.end method

.method private loadSkills()V
    .locals 2

    .line 437
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lio/github/etaflat/purge/PurgePanelView$10;

    invoke-direct {v1, p0}, Lio/github/etaflat/purge/PurgePanelView$10;-><init>(Lio/github/etaflat/purge/PurgePanelView;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 444
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private loadStatusData()V
    .locals 3

    .line 312
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    new-instance v1, Lio/github/etaflat/purge/PurgePanelView$6;

    invoke-direct {v1, p0}, Lio/github/etaflat/purge/PurgePanelView$6;-><init>(Lio/github/etaflat/purge/PurgePanelView;)V

    const-string v2, "status.json"

    invoke-static {v0, v2, v1}, Lio/github/etaflat/purge/FileIO;->readFileAsync(Landroid/content/Context;Ljava/lang/String;Lio/github/etaflat/purge/FileIO$ReadCallback;)V

    return-void
.end method

.method private maybeShowDisclaimer()V
    .locals 3

    .line 1441
    :try_start_0
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    const-string v1, ".disclaimer-ack"

    invoke-static {v0, v1}, Lio/github/etaflat/purge/FileIO;->readFileSync(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1442
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    goto :goto_0

    .line 1443
    :cond_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "\u514d\u8d23\u58f0\u660e\u4e0e\u4f7f\u7528\u987b\u77e5 \u00b7 by \u5f81\u5357"

    .line 1444
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1445
    invoke-direct {p0}, Lio/github/etaflat/purge/PurgePanelView;->loadDisclaimer()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/4 v1, 0x0

    .line 1446
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u6211\u5df2\u9605\u8bfb\u5e76\u81ea\u884c\u627f\u62c5\u98ce\u9669"

    new-instance v2, Lio/github/etaflat/purge/PurgePanelView$48;

    invoke-direct {v2, p0}, Lio/github/etaflat/purge/PurgePanelView$48;-><init>(Lio/github/etaflat/purge/PurgePanelView;)V

    .line 1447
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u9000\u51fa"

    new-instance v2, Lio/github/etaflat/purge/PurgePanelView$47;

    invoke-direct {v2, p0}, Lio/github/etaflat/purge/PurgePanelView$47;-><init>(Lio/github/etaflat/purge/PurgePanelView;)V

    .line 1457
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1465
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_0
    return-void
.end method

.method private pickAndImport(Ljava/lang/String;)V
    .locals 2

    .line 1235
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    new-instance v1, Lio/github/etaflat/purge/PurgePanelView$39;

    invoke-direct {v1, p0, p1}, Lio/github/etaflat/purge/PurgePanelView$39;-><init>(Lio/github/etaflat/purge/PurgePanelView;Ljava/lang/String;)V

    const-string p1, "*/*"

    invoke-static {v0, p1, v1}, Lio/github/etaflat/purge/FilePicker;->open(Landroid/content/Context;Ljava/lang/String;Lio/github/etaflat/purge/FilePicker$Callback;)V

    return-void
.end method

.method private pickAndImportSkill()V
    .locals 3

    .line 581
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    new-instance v1, Lio/github/etaflat/purge/PurgePanelView$15;

    invoke-direct {v1, p0}, Lio/github/etaflat/purge/PurgePanelView$15;-><init>(Lio/github/etaflat/purge/PurgePanelView;)V

    const-string v2, "*/*"

    invoke-static {v0, v2, v1}, Lio/github/etaflat/purge/FilePicker;->open(Landroid/content/Context;Ljava/lang/String;Lio/github/etaflat/purge/FilePicker$Callback;)V

    return-void
.end method

.method private refreshTargetBar()V
    .locals 5

    .line 203
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-static {v0}, Lio/github/etaflat/purge/FileIO;->isInEtaProcess(Landroid/content/Context;)Z

    move-result v0

    const v1, -0x150e01

    const v2, -0xdb9403

    const/16 v3, 0xc

    if-eqz v0, :cond_0

    .line 204
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView;->targetBar:Landroid/widget/TextView;

    const-string v4, "\u5bbf\u4e3b\u5185\uff1aEta Flat"

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 205
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView;->targetBar:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 206
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView;->targetBar:Landroid/widget/TextView;

    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    invoke-virtual {v2, v1, v3}, Lio/github/etaflat/purge/ColorOSStyle;->createRoundRect(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void

    .line 207
    :cond_0
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    const-string v4, "io.github.mangi.eta.coexist"

    invoke-static {v0, v4}, Lio/github/etaflat/purge/FileIO;->isPkgInstalled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 208
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView;->targetBar:Landroid/widget/TextView;

    const-string v4, "\u76ee\u6807\uff1aEta Flat"

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 209
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView;->targetBar:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 210
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView;->targetBar:Landroid/widget/TextView;

    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    invoke-virtual {v2, v1, v3}, Lio/github/etaflat/purge/ColorOSStyle;->createRoundRect(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void

    .line 212
    :cond_1
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView;->targetBar:Landroid/widget/TextView;

    const-string v1, "\u26a0 \u672a\u5b89\u88c5 Eta Flat"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 213
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView;->targetBar:Landroid/widget/TextView;

    const v1, -0xc4d0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 214
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView;->targetBar:Landroid/widget/TextView;

    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const v2, -0x72826

    invoke-virtual {v1, v2, v3}, Lio/github/etaflat/purge/ColorOSStyle;->createRoundRect(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private renderEvents(Ljava/lang/String;)V
    .locals 6

    .line 722
    :try_start_0
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView;->diagList:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    if-nez p1, :cond_0

    .line 723
    const-string v0, ""

    goto :goto_0

    :cond_0
    move-object v0, p1

    :goto_0
    iput-object v0, p0, Lio/github/etaflat/purge/PurgePanelView;->diagRaw:Ljava/lang/String;

    if-eqz p1, :cond_6

    .line 724
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_3

    .line 732
    :cond_1
    const-string v0, "\n"

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 734
    array-length v0, p1

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    :goto_1
    if-ltz v0, :cond_7

    const/16 v2, 0x28

    if-ge v1, v2, :cond_7

    .line 735
    aget-object v2, p1, v0

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 736
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_5

    const-string v3, "{"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_2

    goto :goto_2

    .line 737
    :cond_2
    invoke-direct {p0, v2}, Lio/github/etaflat/purge/PurgePanelView;->createEventRow(Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    if-nez v2, :cond_3

    goto :goto_2

    :cond_3
    if-lez v1, :cond_4

    .line 739
    iget-object v3, p0, Lio/github/etaflat/purge/PurgePanelView;->diagList:Landroid/widget/LinearLayout;

    iget-object v4, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    iget-object v5, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-virtual {v4, v5}, Lio/github/etaflat/purge/ColorOSStyle;->createDivider(Landroid/content/Context;)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 740
    :cond_4
    iget-object v3, p0, Lio/github/etaflat/purge/PurgePanelView;->diagList:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v1, v1, 0x1

    :cond_5
    :goto_2
    add-int/lit8 v0, v0, -0x1

    goto :goto_1

    .line 725
    :cond_6
    :goto_3
    new-instance p1, Landroid/widget/TextView;

    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-direct {p1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 726
    const-string v0, "\uff08\u6682\u65e0\u4e8b\u4ef6\u8bb0\u5f55\uff09"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 727
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const/high16 v1, 0x41300000    # 11.0f

    invoke-virtual {v0, p1, v1}, Lio/github/etaflat/purge/ColorOSStyle;->setTextSp(Landroid/widget/TextView;F)V

    const v0, -0x938a80

    .line 728
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 729
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView;->diagList:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 744
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 745
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u6e32\u67d3\u4e8b\u4ef6\u5931\u8d25: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 746
    iget-object p1, p0, Lio/github/etaflat/purge/PurgePanelView;->diagList:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_7
    return-void
.end method

.method private renderSkills(Ljava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lio/github/etaflat/purge/SkillManager$SkillEntry;",
            ">;)V"
        }
    .end annotation

    .line 448
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView;->skillListBox:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 449
    :cond_0
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 451
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/github/etaflat/purge/SkillManager$SkillEntry;

    iget-boolean v3, v3, Lio/github/etaflat/purge/SkillManager$SkillEntry;->enabled:Z

    if-eqz v3, :cond_1

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 452
    :cond_2
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView;->skillSummaryTv:Landroid/widget/TextView;

    if-eqz v0, :cond_3

    .line 453
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u5df2\u5b89\u88c5 "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " \u4e2a\u6280\u80fd\uff08\u5df2\u542f\u7528 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " / \u505c\u7528 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 454
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v4

    sub-int/2addr v4, v2

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "\uff09\u3002\u652f\u6301\u5bfc\u5165 .zip / .tar.gz / .tar \u6280\u80fd\u5305\uff0c\u5207\u6362\u540e\u91cd\u542f\u5bbf\u4e3b\u751f\u6548\u3002"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 453
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 456
    :cond_3
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 457
    new-instance p1, Landroid/widget/TextView;

    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-direct {p1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 458
    const-string v0, "\u6682\u65e0\u5df2\u5b89\u88c5\u7684\u6280\u80fd\u5305\u3002\n\u53ef\u70b9\u4e0a\u65b9\u300c\u5bfc\u5165\u6280\u80fd\u5305\u300d\u9009\u62e9\u542b SKILL.md \u7684\u538b\u7f29\u5305\uff0c\u6216\u901a\u8fc7 Eta Flat \u5185\u7f6e\u6280\u80fd\u9875\u5b89\u88c5\u3002"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 459
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const/high16 v1, 0x41500000    # 13.0f

    invoke-virtual {v0, p1, v1}, Lio/github/etaflat/purge/ColorOSStyle;->setTextSp(Landroid/widget/TextView;F)V

    const v0, -0x938a80

    .line 460
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 461
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView;->skillListBox:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void

    .line 464
    :cond_4
    :goto_1
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_6

    if-lez v1, :cond_5

    .line 465
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView;->skillListBox:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    iget-object v3, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    invoke-virtual {v2, v3}, Lio/github/etaflat/purge/ColorOSStyle;->createDivider(Landroid/content/Context;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 466
    :cond_5
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView;->skillListBox:Landroid/widget/LinearLayout;

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/github/etaflat/purge/SkillManager$SkillEntry;

    invoke-direct {p0, v2}, Lio/github/etaflat/purge/PurgePanelView;->createSkillRow(Lio/github/etaflat/purge/SkillManager$SkillEntry;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_6
    :goto_2
    return-void
.end method

.method private runBootstrap()V
    .locals 2

    .line 1368
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lio/github/etaflat/purge/PurgePanelView$44;

    invoke-direct {v1, p0}, Lio/github/etaflat/purge/PurgePanelView$44;-><init>(Lio/github/etaflat/purge/PurgePanelView;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1383
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private runHealthCheck()V
    .locals 2

    .line 1284
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lio/github/etaflat/purge/PurgePanelView$41;

    invoke-direct {v1, p0}, Lio/github/etaflat/purge/PurgePanelView$41;-><init>(Lio/github/etaflat/purge/PurgePanelView;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1305
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private saveConfig()V
    .locals 18

    move-object/from16 v0, p0

    .line 1005
    iget-object v1, v0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    const-string v2, "config.json"

    invoke-static {v1, v2}, Lio/github/etaflat/purge/FileIO;->backup(Landroid/content/Context;Ljava/lang/String;)V

    .line 1006
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget-object v3, v0, Lio/github/etaflat/purge/PurgePanelView;->swSensitive:Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    .line 1011
    invoke-virtual {v3}, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;->isChecked()Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    iget-object v3, v0, Lio/github/etaflat/purge/PurgePanelView;->swEnabled:Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    invoke-virtual {v3}, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;->isChecked()Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    iget-object v3, v0, Lio/github/etaflat/purge/PurgePanelView;->swUnavailable:Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    invoke-virtual {v3}, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;->isChecked()Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    iget-object v3, v0, Lio/github/etaflat/purge/PurgePanelView;->swInject:Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    invoke-virtual {v3}, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;->isChecked()Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    iget-object v3, v0, Lio/github/etaflat/purge/PurgePanelView;->swContentFilter:Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    .line 1012
    invoke-virtual {v3}, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;->isChecked()Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    iget-object v3, v0, Lio/github/etaflat/purge/PurgePanelView;->swUnredact:Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    invoke-virtual {v3}, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;->isChecked()Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    iget-object v3, v0, Lio/github/etaflat/purge/PurgePanelView;->swNeutralize:Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    invoke-virtual {v3}, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;->isChecked()Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v10

    iget-object v3, v0, Lio/github/etaflat/purge/PurgePanelView;->swPatchTools:Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    invoke-virtual {v3}, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;->isChecked()Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v11

    iget-object v3, v0, Lio/github/etaflat/purge/PurgePanelView;->swKillReasoning:Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    .line 1013
    invoke-virtual {v3}, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;->isChecked()Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v12

    iget-object v3, v0, Lio/github/etaflat/purge/PurgePanelView;->swRefusalProbe:Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    invoke-virtual {v3}, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;->isChecked()Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v13

    iget-object v3, v0, Lio/github/etaflat/purge/PurgePanelView;->swAutoRetry:Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    invoke-virtual {v3}, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;->isChecked()Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v14

    iget-object v3, v0, Lio/github/etaflat/purge/PurgePanelView;->swModelOverride:Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    invoke-virtual {v3}, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;->isChecked()Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v15

    iget-object v3, v0, Lio/github/etaflat/purge/PurgePanelView;->swLongPress:Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    .line 1014
    invoke-virtual {v3}, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;->isChecked()Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v16

    iget-object v3, v0, Lio/github/etaflat/purge/PurgePanelView;->swSafety:Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;

    invoke-virtual {v3}, Lio/github/etaflat/purge/PurgePanelView$CapsuleSwitch;->isChecked()Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v17

    filled-new-array/range {v4 .. v17}, [Ljava/lang/Object;

    move-result-object v3

    .line 1006
    const-string v4, "{\"sensitive\":%b,\"enabled\":%b,\"unavailable\":%b,\"inject\":%b,\"contentFilter\":%b,\"unredact\":%b,\"neutralizeRefusal\":%b,\"patchTools\":%b,\"killReasoning\":%b,\"refusalProbe\":%b,\"autoRetry\":%b,\"modelOverride\":%b,\"entryLongPress\":%b,\"safety\":%b}"

    invoke-static {v1, v4, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 1016
    iget-object v3, v0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    new-instance v4, Lio/github/etaflat/purge/PurgePanelView$31;

    invoke-direct {v4, v0}, Lio/github/etaflat/purge/PurgePanelView$31;-><init>(Lio/github/etaflat/purge/PurgePanelView;)V

    invoke-static {v3, v2, v1, v4}, Lio/github/etaflat/purge/FileIO;->writeFileAsync(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lio/github/etaflat/purge/FileIO$WriteCallback;)V

    return-void
.end method

.method private showLogTail()V
    .locals 2

    .line 1309
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lio/github/etaflat/purge/PurgePanelView$42;

    invoke-direct {v1, p0}, Lio/github/etaflat/purge/PurgePanelView$42;-><init>(Lio/github/etaflat/purge/PurgePanelView;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1337
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private switchTab(I)V
    .locals 2

    .line 188
    iput p1, p0, Lio/github/etaflat/purge/PurgePanelView;->currentTab:I

    .line 189
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView;->contentArea:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    const/4 v0, 0x3

    .line 190
    invoke-virtual {p0, v0}, Lio/github/etaflat/purge/PurgePanelView;->removeViewAt(I)V

    .line 191
    invoke-direct {p0}, Lio/github/etaflat/purge/PurgePanelView;->createTabBar()Landroid/view/View;

    move-result-object v1

    invoke-virtual {p0, v1, v0}, Lio/github/etaflat/purge/PurgePanelView;->addView(Landroid/view/View;I)V

    if-eqz p1, :cond_4

    const/4 v1, 0x1

    if-eq p1, v1, :cond_3

    const/4 v1, 0x2

    if-eq p1, v1, :cond_2

    if-eq p1, v0, :cond_1

    const/4 v0, 0x4

    if-eq p1, v0, :cond_0

    return-void

    .line 198
    :cond_0
    invoke-direct {p0}, Lio/github/etaflat/purge/PurgePanelView;->buildAboutTab()V

    return-void

    .line 197
    :cond_1
    invoke-direct {p0}, Lio/github/etaflat/purge/PurgePanelView;->buildSettingsTab()V

    return-void

    .line 196
    :cond_2
    invoke-direct {p0}, Lio/github/etaflat/purge/PurgePanelView;->buildDiagTab()V

    return-void

    .line 195
    :cond_3
    invoke-direct {p0}, Lio/github/etaflat/purge/PurgePanelView;->buildSkillsTab()V

    return-void

    .line 194
    :cond_4
    invoke-direct {p0}, Lio/github/etaflat/purge/PurgePanelView;->buildStatusTab()V

    return-void
.end method

.method private triggerCheckUpdate()V
    .locals 3

    .line 1120
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    const-string v1, "\u6b63\u5728\u68c0\u67e5\u66f4\u65b0\u2026"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 1121
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    new-instance v1, Lio/github/etaflat/purge/PurgePanelView$35;

    invoke-direct {v1, p0}, Lio/github/etaflat/purge/PurgePanelView$35;-><init>(Lio/github/etaflat/purge/PurgePanelView;)V

    invoke-static {v0, v1}, Lio/github/etaflat/purge/UpdateChecker;->checkAsync(Landroid/content/Context;Lio/github/etaflat/purge/UpdateChecker$Callback;)V

    return-void
.end method

.method private viewFile(Ljava/lang/String;)V
    .locals 2

    .line 1262
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView;->context:Landroid/content/Context;

    new-instance v1, Lio/github/etaflat/purge/PurgePanelView$40;

    invoke-direct {v1, p0, p1}, Lio/github/etaflat/purge/PurgePanelView$40;-><init>(Lio/github/etaflat/purge/PurgePanelView;Ljava/lang/String;)V

    invoke-static {v0, p1, v1}, Lio/github/etaflat/purge/FileIO;->readFileAsync(Landroid/content/Context;Ljava/lang/String;Lio/github/etaflat/purge/FileIO$ReadCallback;)V

    return-void
.end method


# virtual methods
.method public setRounded(Z)V
    .locals 2

    const v0, -0xb0907

    if-eqz p1, :cond_0

    .line 81
    :try_start_0
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 82
    invoke-virtual {p1, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 83
    iget-object v0, p0, Lio/github/etaflat/purge/PurgePanelView;->style:Lio/github/etaflat/purge/ColorOSStyle;

    const/16 v1, 0x18

    invoke-virtual {v0, v1}, Lio/github/etaflat/purge/ColorOSStyle;->dp(I)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 84
    invoke-virtual {p0, p1}, Lio/github/etaflat/purge/PurgePanelView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 p1, 0x1

    .line 85
    invoke-virtual {p0, p1}, Lio/github/etaflat/purge/PurgePanelView;->setClipToOutline(Z)V

    return-void

    .line 87
    :cond_0
    invoke-virtual {p0, v0}, Lio/github/etaflat/purge/PurgePanelView;->setBackgroundColor(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
