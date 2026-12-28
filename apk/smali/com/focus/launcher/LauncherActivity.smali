.class public Lcom/focus/launcher/LauncherActivity;
.super Landroid/app/Activity;
.source "LauncherActivity.java"


# static fields
.field private static final DRAWER_ENTER_MS:J = 0x1aeL

.field private static final DRAWER_EXIT_MS:J = 0x154L

.field static final EXTRA_OPEN_TOOLS:Ljava/lang/String; = "open_tools"

.field private static final GRACE_MS:J = 0xea60L

.field private static final HEADER_INTRO_MS:J = 0x12cL

.field private static final HOME_PAGE:I = 0x0

.field private static final REFRESH_MIN_INTERVAL_MS:J = 0x5dcL

.field private static final TOOLS_PAGE:I = 0x1

.field private static final WEATHER_REFRESH_MS:J = 0xdbba0L

.field private static final WEATHER_RETRY_MS:J = 0x493e0L

.field private static final WELLBEING_REFRESH_MS:J = 0x493e0L


# instance fields
.field private adapter:Lcom/focus/launcher/AppListAdapter;

.field private clock:Landroid/widget/TextView;

.field private clockBar:Landroid/view/View;

.field private final clockHandler:Landroid/os/Handler;

.field private final clockRunnable:Ljava/lang/Runnable;

.field private createdLocale:Ljava/lang/String;

.field private date:Landroid/widget/TextView;

.field private dateDot:Landroid/view/View;

.field private dateRow:Landroid/view/View;

.field private dragHandled:Z

.field private dragStartX:F

.field private dragStartY:F

.field private drawerFrame:Ljava/lang/Runnable;

.field private drawerFrameEntering:Z

.field private drawerFrameStart:J

.field private emptyView:Landroid/widget/TextView;

.field private final executor:Ljava/util/concurrent/ExecutorService;

.field private header:Landroid/view/View;

.field private headerGestures:Landroid/view/GestureDetector;

.field private headerRule:Landroid/view/View;

.field private lastApps:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/focus/launcher/AppEntry;",
            ">;"
        }
    .end annotation
.end field

.field private lastRefresh:J

.field private list:Landroid/widget/ListView;

.field private final main:Landroid/os/Handler;

.field private packageReceiver:Landroid/content/BroadcastReceiver;

.field private pager:Lcom/focus/launcher/SnapPager;

.field private pinnedList:Landroid/widget/LinearLayout;

.field private pinnedScroll:Landroid/widget/ScrollView;

.field private screenLabel:Landroid/widget/TextView;

.field private screenRow:Landroid/widget/LinearLayout;

.field private screenTime:Landroid/widget/TextView;

.field private search:Landroid/widget/EditText;

.field private searchDivider:Landroid/view/View;

.field private searchMode:Z

.field private searchUnderline:Landroid/view/View;

.field private toolsController:Lcom/focus/launcher/ToolsController;

.field private touchGestures:Landroid/view/GestureDetector;

.field private weatherChip:Landroid/view/View;

.field private weatherDegree:Landroid/widget/TextView;

.field private weatherIcon:Lcom/focus/launcher/WeatherIconView;

.field private weatherRefreshing:Z

.field private weatherTemp:Landroid/widget/TextView;

.field private weatherTriedAt:J

.field private final wellbeingRunnable:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>()V
    .locals 4

    .line 57
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 102
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/focus/launcher/LauncherActivity;->weatherTriedAt:J

    .line 106
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/focus/launcher/LauncherActivity;->lastApps:Ljava/util/List;

    .line 108
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v2

    iput-object v2, p0, Lcom/focus/launcher/LauncherActivity;->executor:Ljava/util/concurrent/ExecutorService;

    .line 109
    new-instance v2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v2, p0, Lcom/focus/launcher/LauncherActivity;->main:Landroid/os/Handler;

    .line 110
    new-instance v2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v2, p0, Lcom/focus/launcher/LauncherActivity;->clockHandler:Landroid/os/Handler;

    .line 112
    iput-wide v0, p0, Lcom/focus/launcher/LauncherActivity;->lastRefresh:J

    .line 114
    new-instance v0, Lcom/focus/launcher/LauncherActivity$1;

    invoke-direct {v0, p0}, Lcom/focus/launcher/LauncherActivity$1;-><init>(Lcom/focus/launcher/LauncherActivity;)V

    iput-object v0, p0, Lcom/focus/launcher/LauncherActivity;->clockRunnable:Ljava/lang/Runnable;

    .line 124
    new-instance v0, Lcom/focus/launcher/LauncherActivity$2;

    invoke-direct {v0, p0}, Lcom/focus/launcher/LauncherActivity$2;-><init>(Lcom/focus/launcher/LauncherActivity;)V

    iput-object v0, p0, Lcom/focus/launcher/LauncherActivity;->wellbeingRunnable:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic access$000(Lcom/focus/launcher/LauncherActivity;)V
    .locals 0

    .line 57
    invoke-direct {p0}, Lcom/focus/launcher/LauncherActivity;->updateClock()V

    return-void
.end method

.method static synthetic access$100(Lcom/focus/launcher/LauncherActivity;Z)V
    .locals 0

    .line 57
    invoke-direct {p0, p1}, Lcom/focus/launcher/LauncherActivity;->refreshWeather(Z)V

    return-void
.end method

.method static synthetic access$1000(Lcom/focus/launcher/LauncherActivity;Lcom/focus/launcher/AppEntry;)V
    .locals 0

    .line 57
    invoke-direct {p0, p1}, Lcom/focus/launcher/LauncherActivity;->showAppOptions(Lcom/focus/launcher/AppEntry;)V

    return-void
.end method

.method static synthetic access$1100(Lcom/focus/launcher/LauncherActivity;Lcom/focus/launcher/Task;)V
    .locals 0

    .line 57
    invoke-direct {p0, p1}, Lcom/focus/launcher/LauncherActivity;->showTaskMenu(Lcom/focus/launcher/Task;)V

    return-void
.end method

.method static synthetic access$1200(Lcom/focus/launcher/LauncherActivity;)Landroid/widget/ListView;
    .locals 0

    .line 57
    iget-object p0, p0, Lcom/focus/launcher/LauncherActivity;->list:Landroid/widget/ListView;

    return-object p0
.end method

.method static synthetic access$1300(Lcom/focus/launcher/LauncherActivity;)V
    .locals 0

    .line 57
    invoke-direct {p0}, Lcom/focus/launcher/LauncherActivity;->updateTaskResults()V

    return-void
.end method

.method static synthetic access$1400(Lcom/focus/launcher/LauncherActivity;)V
    .locals 0

    .line 57
    invoke-direct {p0}, Lcom/focus/launcher/LauncherActivity;->updateEmptyText()V

    return-void
.end method

.method static synthetic access$1500(Lcom/focus/launcher/LauncherActivity;)Landroid/view/View;
    .locals 0

    .line 57
    iget-object p0, p0, Lcom/focus/launcher/LauncherActivity;->searchUnderline:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$1600(Lcom/focus/launcher/LauncherActivity;)V
    .locals 0

    .line 57
    invoke-direct {p0}, Lcom/focus/launcher/LauncherActivity;->openSettings()V

    return-void
.end method

.method static synthetic access$1700(Lcom/focus/launcher/LauncherActivity;)V
    .locals 0

    .line 57
    invoke-direct {p0}, Lcom/focus/launcher/LauncherActivity;->lockScreen()V

    return-void
.end method

.method static synthetic access$1800(Lcom/focus/launcher/LauncherActivity;)Landroid/view/GestureDetector;
    .locals 0

    .line 57
    iget-object p0, p0, Lcom/focus/launcher/LauncherActivity;->headerGestures:Landroid/view/GestureDetector;

    return-object p0
.end method

.method static synthetic access$1900(Lcom/focus/launcher/LauncherActivity;)Lcom/focus/launcher/SnapPager;
    .locals 0

    .line 57
    iget-object p0, p0, Lcom/focus/launcher/LauncherActivity;->pager:Lcom/focus/launcher/SnapPager;

    return-object p0
.end method

.method static synthetic access$200(Lcom/focus/launcher/LauncherActivity;)Landroid/os/Handler;
    .locals 0

    .line 57
    iget-object p0, p0, Lcom/focus/launcher/LauncherActivity;->clockHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$2000(Lcom/focus/launcher/LauncherActivity;)Z
    .locals 0

    .line 57
    iget-boolean p0, p0, Lcom/focus/launcher/LauncherActivity;->searchMode:Z

    return p0
.end method

.method static synthetic access$2100(Lcom/focus/launcher/LauncherActivity;)Landroid/widget/ScrollView;
    .locals 0

    .line 57
    iget-object p0, p0, Lcom/focus/launcher/LauncherActivity;->pinnedScroll:Landroid/widget/ScrollView;

    return-object p0
.end method

.method static synthetic access$2200(Lcom/focus/launcher/LauncherActivity;)V
    .locals 0

    .line 57
    invoke-direct {p0}, Lcom/focus/launcher/LauncherActivity;->enterSearch()V

    return-void
.end method

.method static synthetic access$2300(Lcom/focus/launcher/LauncherActivity;)Z
    .locals 0

    .line 57
    invoke-direct {p0}, Lcom/focus/launcher/LauncherActivity;->atSearchTop()Z

    move-result p0

    return p0
.end method

.method static synthetic access$2400(Lcom/focus/launcher/LauncherActivity;)V
    .locals 0

    .line 57
    invoke-direct {p0}, Lcom/focus/launcher/LauncherActivity;->exitSearch()V

    return-void
.end method

.method static synthetic access$2500(Lcom/focus/launcher/LauncherActivity;)V
    .locals 0

    .line 57
    invoke-direct {p0}, Lcom/focus/launcher/LauncherActivity;->goHome()V

    return-void
.end method

.method static synthetic access$2600(Lcom/focus/launcher/LauncherActivity;)J
    .locals 2

    .line 57
    iget-wide v0, p0, Lcom/focus/launcher/LauncherActivity;->drawerFrameStart:J

    return-wide v0
.end method

.method static synthetic access$2700(Lcom/focus/launcher/LauncherActivity;)Landroid/widget/EditText;
    .locals 0

    .line 57
    iget-object p0, p0, Lcom/focus/launcher/LauncherActivity;->search:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$2800(Lcom/focus/launcher/LauncherActivity;)Landroid/view/View;
    .locals 0

    .line 57
    iget-object p0, p0, Lcom/focus/launcher/LauncherActivity;->searchDivider:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$2900(Lcom/focus/launcher/LauncherActivity;)Landroid/os/Handler;
    .locals 0

    .line 57
    iget-object p0, p0, Lcom/focus/launcher/LauncherActivity;->main:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$300(Lcom/focus/launcher/LauncherActivity;)V
    .locals 0

    .line 57
    invoke-direct {p0}, Lcom/focus/launcher/LauncherActivity;->refreshWellbeing()V

    return-void
.end method

.method static synthetic access$3002(Lcom/focus/launcher/LauncherActivity;Ljava/lang/Runnable;)Ljava/lang/Runnable;
    .locals 0

    .line 57
    iput-object p1, p0, Lcom/focus/launcher/LauncherActivity;->drawerFrame:Ljava/lang/Runnable;

    return-object p1
.end method

.method static synthetic access$3100(Lcom/focus/launcher/LauncherActivity;)V
    .locals 0

    .line 57
    invoke-direct {p0}, Lcom/focus/launcher/LauncherActivity;->finishExitSearch()V

    return-void
.end method

.method static synthetic access$3200(Lcom/focus/launcher/LauncherActivity;)Landroid/view/View;
    .locals 0

    .line 57
    iget-object p0, p0, Lcom/focus/launcher/LauncherActivity;->header:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$3302(Lcom/focus/launcher/LauncherActivity;Z)Z
    .locals 0

    .line 57
    iput-boolean p1, p0, Lcom/focus/launcher/LauncherActivity;->weatherRefreshing:Z

    return p1
.end method

.method static synthetic access$3400(Lcom/focus/launcher/LauncherActivity;)V
    .locals 0

    .line 57
    invoke-direct {p0}, Lcom/focus/launcher/LauncherActivity;->updateWeatherUi()V

    return-void
.end method

.method static synthetic access$3500(Lcom/focus/launcher/LauncherActivity;)Z
    .locals 0

    .line 57
    invoke-direct {p0}, Lcom/focus/launcher/LauncherActivity;->screenTimeVisible()Z

    move-result p0

    return p0
.end method

.method static synthetic access$3600(Lcom/focus/launcher/LauncherActivity;)Landroid/widget/LinearLayout;
    .locals 0

    .line 57
    iget-object p0, p0, Lcom/focus/launcher/LauncherActivity;->screenRow:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$3700(Lcom/focus/launcher/LauncherActivity;)Landroid/widget/TextView;
    .locals 0

    .line 57
    iget-object p0, p0, Lcom/focus/launcher/LauncherActivity;->screenTime:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$3802(Lcom/focus/launcher/LauncherActivity;Ljava/util/List;)Ljava/util/List;
    .locals 0

    .line 57
    iput-object p1, p0, Lcom/focus/launcher/LauncherActivity;->lastApps:Ljava/util/List;

    return-object p1
.end method

.method static synthetic access$3900(Lcom/focus/launcher/LauncherActivity;)V
    .locals 0

    .line 57
    invoke-direct {p0}, Lcom/focus/launcher/LauncherActivity;->fillPinned()V

    return-void
.end method

.method static synthetic access$400(Lcom/focus/launcher/LauncherActivity;)V
    .locals 0

    .line 57
    invoke-direct {p0}, Lcom/focus/launcher/LauncherActivity;->hideKeyboard()V

    return-void
.end method

.method static synthetic access$4000(Lcom/focus/launcher/LauncherActivity;)V
    .locals 0

    .line 57
    invoke-direct {p0}, Lcom/focus/launcher/LauncherActivity;->refresh()V

    return-void
.end method

.method static synthetic access$4100(Lcom/focus/launcher/LauncherActivity;Lcom/focus/launcher/AppEntry;)V
    .locals 0

    .line 57
    invoke-direct {p0, p1}, Lcom/focus/launcher/LauncherActivity;->openApp(Lcom/focus/launcher/AppEntry;)V

    return-void
.end method

.method static synthetic access$4200(Lcom/focus/launcher/LauncherActivity;Ljava/lang/String;)V
    .locals 0

    .line 57
    invoke-direct {p0, p1}, Lcom/focus/launcher/LauncherActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$4300(Lcom/focus/launcher/LauncherActivity;)V
    .locals 0

    .line 57
    invoke-direct {p0}, Lcom/focus/launcher/LauncherActivity;->requestHomeRole()V

    return-void
.end method

.method static synthetic access$500(Lcom/focus/launcher/LauncherActivity;Z)V
    .locals 0

    .line 57
    invoke-direct {p0, p1}, Lcom/focus/launcher/LauncherActivity;->exitSearch(Z)V

    return-void
.end method

.method static synthetic access$600(Lcom/focus/launcher/LauncherActivity;)Lcom/focus/launcher/ToolsController;
    .locals 0

    .line 57
    iget-object p0, p0, Lcom/focus/launcher/LauncherActivity;->toolsController:Lcom/focus/launcher/ToolsController;

    return-object p0
.end method

.method static synthetic access$700(Lcom/focus/launcher/LauncherActivity;)Lcom/focus/launcher/AppListAdapter;
    .locals 0

    .line 57
    iget-object p0, p0, Lcom/focus/launcher/LauncherActivity;->adapter:Lcom/focus/launcher/AppListAdapter;

    return-object p0
.end method

.method static synthetic access$800(Lcom/focus/launcher/LauncherActivity;Lcom/focus/launcher/AppEntry;)V
    .locals 0

    .line 57
    invoke-direct {p0, p1}, Lcom/focus/launcher/LauncherActivity;->tryOpen(Lcom/focus/launcher/AppEntry;)V

    return-void
.end method

.method static synthetic access$900(Lcom/focus/launcher/LauncherActivity;Lcom/focus/launcher/Task;)V
    .locals 0

    .line 57
    invoke-direct {p0, p1}, Lcom/focus/launcher/LauncherActivity;->openTaskEditor(Lcom/focus/launcher/Task;)V

    return-void
.end method

.method private animateHeaderIn()V
    .locals 9

    .line 847
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->header:Landroid/view/View;

    if-nez v0, :cond_0

    .line 848
    return-void

    .line 850
    :cond_0
    invoke-static {p0}, Lcom/focus/launcher/Prefs;->animations(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    if-nez v0, :cond_1

    .line 851
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->header:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setAlpha(F)V

    .line 852
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->header:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationY(F)V

    .line 853
    return-void

    .line 855
    :cond_1
    const/high16 v0, 0x41200000    # 10.0f

    invoke-static {p0, v0}, Lcom/focus/launcher/Ui;->dp(Landroid/content/Context;F)I

    move-result v0

    int-to-float v8, v0

    .line 856
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    .line 857
    new-instance v7, Landroid/view/animation/PathInterpolator;

    const v0, 0x3ea8f5c3    # 0.33f

    const v3, 0x3f2e147b    # 0.68f

    invoke-direct {v7, v0, v2, v3, v2}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    .line 859
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->header:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 860
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->header:Landroid/view/View;

    invoke-virtual {v0, v8}, Landroid/view/View;->setTranslationY(F)V

    .line 861
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->main:Landroid/os/Handler;

    new-instance v3, Lcom/focus/launcher/LauncherActivity$20;

    move-object v4, p0

    invoke-direct/range {v3 .. v8}, Lcom/focus/launcher/LauncherActivity$20;-><init>(Lcom/focus/launcher/LauncherActivity;JLandroid/view/animation/Interpolator;F)V

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 876
    return-void
.end method

.method private applyAppearance()V
    .locals 11

    .line 734
    invoke-static {p0}, Lcom/focus/launcher/Prefs;->showHeader(Landroid/content/Context;)Z

    move-result v0

    .line 735
    iget-object v1, p0, Lcom/focus/launcher/LauncherActivity;->clock:Landroid/widget/TextView;

    const/4 v2, 0x0

    const/16 v3, 0x8

    if-eqz v0, :cond_0

    move v4, v2

    goto :goto_0

    :cond_0
    move v4, v3

    :goto_0
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 736
    iget-object v1, p0, Lcom/focus/launcher/LauncherActivity;->date:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    move v4, v2

    goto :goto_1

    :cond_1
    move v4, v3

    :goto_1
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 737
    iget-object v1, p0, Lcom/focus/launcher/LauncherActivity;->screenRow:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_2

    invoke-direct {p0}, Lcom/focus/launcher/LauncherActivity;->screenTimeVisible()Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_2

    :cond_2
    move v2, v3

    :goto_2
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 738
    const/high16 v1, 0x41e00000    # 28.0f

    invoke-static {p0, v1}, Lcom/focus/launcher/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    .line 739
    iget-object v2, p0, Lcom/focus/launcher/LauncherActivity;->header:Landroid/view/View;

    const/high16 v4, 0x41400000    # 12.0f

    if-eqz v0, :cond_3

    const/high16 v5, 0x42300000    # 44.0f

    goto :goto_3

    :cond_3
    move v5, v4

    :goto_3
    invoke-static {p0, v5}, Lcom/focus/launcher/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    if-eqz v0, :cond_4

    const/high16 v4, 0x40c00000    # 6.0f

    :cond_4
    invoke-static {p0, v4}, Lcom/focus/launcher/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v2, v1, v5, v1, v4}, Landroid/view/View;->setPadding(IIII)V

    .line 740
    iget-object v1, p0, Lcom/focus/launcher/LauncherActivity;->clock:Landroid/widget/TextView;

    invoke-static {p0}, Lcom/focus/launcher/Ui;->clockSizeSp(Landroid/content/Context;)I

    move-result v2

    int-to-float v2, v2

    const/4 v4, 0x2

    invoke-virtual {v1, v4, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 741
    iget-object v1, p0, Lcom/focus/launcher/LauncherActivity;->clock:Landroid/widget/TextView;

    const/4 v2, 0x4

    invoke-static {p0, v2}, Lcom/focus/launcher/Ui;->typeface(Landroid/content/Context;I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 742
    iget-object v1, p0, Lcom/focus/launcher/LauncherActivity;->date:Landroid/widget/TextView;

    invoke-static {p0}, Lcom/focus/launcher/Ui;->regular(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 743
    iget-object v1, p0, Lcom/focus/launcher/LauncherActivity;->screenLabel:Landroid/widget/TextView;

    invoke-static {p0}, Lcom/focus/launcher/Ui;->medium(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 744
    iget-object v1, p0, Lcom/focus/launcher/LauncherActivity;->screenTime:Landroid/widget/TextView;

    invoke-static {p0}, Lcom/focus/launcher/Ui;->regular(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 745
    iget-object v1, p0, Lcom/focus/launcher/LauncherActivity;->weatherTemp:Landroid/widget/TextView;

    invoke-static {p0}, Lcom/focus/launcher/Ui;->medium(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 746
    iget-object v1, p0, Lcom/focus/launcher/LauncherActivity;->weatherDegree:Landroid/widget/TextView;

    invoke-static {p0}, Lcom/focus/launcher/Ui;->medium(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 747
    iget-object v1, p0, Lcom/focus/launcher/LauncherActivity;->weatherDegree:Landroid/widget/TextView;

    invoke-static {p0}, Lcom/focus/launcher/Ui;->accent(Landroid/content/Context;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 748
    invoke-static {p0}, Lcom/focus/launcher/Ui;->alignGravity(Landroid/content/Context;)I

    move-result v1

    .line 749
    iget-object v2, p0, Lcom/focus/launcher/LauncherActivity;->clock:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 750
    iget-object v2, p0, Lcom/focus/launcher/LauncherActivity;->date:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 751
    iget-object v2, p0, Lcom/focus/launcher/LauncherActivity;->screenRow:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 752
    iget-object v2, p0, Lcom/focus/launcher/LauncherActivity;->dateRow:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout$LayoutParams;

    .line 753
    iput v1, v2, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 754
    iget-object v4, p0, Lcom/focus/launcher/LauncherActivity;->dateRow:Landroid/view/View;

    invoke-virtual {v4, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 755
    iget-object v2, p0, Lcom/focus/launcher/LauncherActivity;->clockBar:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout$LayoutParams;

    .line 756
    iput v1, v2, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 757
    iget-object v4, p0, Lcom/focus/launcher/LauncherActivity;->clockBar:Landroid/view/View;

    invoke-virtual {v4, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 758
    iget-object v2, p0, Lcom/focus/launcher/LauncherActivity;->screenRow:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout$LayoutParams;

    .line 759
    iput v1, v2, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 760
    invoke-static {p0}, Lcom/focus/launcher/Prefs;->alignLevel(Landroid/content/Context;)I

    move-result v1

    if-nez v1, :cond_5

    const/high16 v1, 0x41500000    # 13.0f

    goto :goto_4

    :cond_5
    const/4 v1, 0x0

    :goto_4
    invoke-static {p0, v1}, Lcom/focus/launcher/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 761
    iget-object v1, p0, Lcom/focus/launcher/LauncherActivity;->screenRow:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 762
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 763
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 764
    invoke-static {p0}, Lcom/focus/launcher/Ui;->accent(Landroid/content/Context;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 765
    iget-object v2, p0, Lcom/focus/launcher/LauncherActivity;->dateDot:Landroid/view/View;

    invoke-virtual {v2, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 766
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 767
    invoke-static {p0}, Lcom/focus/launcher/Ui;->accent(Landroid/content/Context;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 768
    const/high16 v2, 0x40000000    # 2.0f

    invoke-static {p0, v2}, Lcom/focus/launcher/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 769
    iget-object v2, p0, Lcom/focus/launcher/LauncherActivity;->clockBar:Landroid/view/View;

    invoke-virtual {v2, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 770
    iget-object v1, p0, Lcom/focus/launcher/LauncherActivity;->headerRule:Landroid/view/View;

    const v2, -0xe9e9ea

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 771
    invoke-direct {p0}, Lcom/focus/launcher/LauncherActivity;->updateWeatherUi()V

    .line 772
    iget-object v1, p0, Lcom/focus/launcher/LauncherActivity;->search:Landroid/widget/EditText;

    invoke-static {p0}, Lcom/focus/launcher/Ui;->appTypeface(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;)V

    .line 773
    iget-object v1, p0, Lcom/focus/launcher/LauncherActivity;->searchUnderline:Landroid/view/View;

    invoke-static {p0}, Lcom/focus/launcher/Ui;->accent(Landroid/content/Context;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 774
    iget-object v4, p0, Lcom/focus/launcher/LauncherActivity;->adapter:Lcom/focus/launcher/AppListAdapter;

    invoke-static {p0}, Lcom/focus/launcher/Ui;->accent(Landroid/content/Context;)I

    move-result v5

    invoke-static {p0}, Lcom/focus/launcher/Ui;->textSizeSp(Landroid/content/Context;)I

    move-result v6

    invoke-static {p0}, Lcom/focus/launcher/Prefs;->sectionLetters(Landroid/content/Context;)Z

    move-result v7

    .line 775
    invoke-static {p0}, Lcom/focus/launcher/Ui;->appTypeface(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v8

    invoke-static {p0}, Lcom/focus/launcher/Ui;->medium(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v9

    invoke-static {p0}, Lcom/focus/launcher/Ui;->alignGravity(Landroid/content/Context;)I

    move-result v10

    .line 774
    invoke-virtual/range {v4 .. v10}, Lcom/focus/launcher/AppListAdapter;->setAppearance(IIZLandroid/graphics/Typeface;Landroid/graphics/Typeface;I)V

    .line 776
    iget-object v1, p0, Lcom/focus/launcher/LauncherActivity;->toolsController:Lcom/focus/launcher/ToolsController;

    if-eqz v1, :cond_6

    .line 777
    iget-object v1, p0, Lcom/focus/launcher/LauncherActivity;->toolsController:Lcom/focus/launcher/ToolsController;

    invoke-virtual {v1}, Lcom/focus/launcher/ToolsController;->refreshTools()V

    .line 779
    :cond_6
    invoke-direct {p0}, Lcom/focus/launcher/LauncherActivity;->fillPinned()V

    .line 780
    invoke-direct {p0}, Lcom/focus/launcher/LauncherActivity;->updateEmptyText()V

    .line 781
    iget-boolean v1, p0, Lcom/focus/launcher/LauncherActivity;->searchMode:Z

    if-nez v1, :cond_7

    .line 782
    iget-object v1, p0, Lcom/focus/launcher/LauncherActivity;->list:Landroid/widget/ListView;

    invoke-virtual {v1, v3}, Landroid/widget/ListView;->setVisibility(I)V

    .line 784
    :cond_7
    if-eqz v0, :cond_8

    .line 785
    invoke-direct {p0}, Lcom/focus/launcher/LauncherActivity;->updateClock()V

    .line 787
    :cond_8
    return-void
.end method

.method private applyFullscreen()V
    .locals 4

    .line 1278
    invoke-static {p0}, Lcom/focus/launcher/Prefs;->hideStatusBar(Landroid/content/Context;)Z

    move-result v0

    .line 1279
    invoke-static {p0}, Lcom/focus/launcher/Prefs;->hideNavBar(Landroid/content/Context;)Z

    move-result v1

    .line 1280
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1e

    if-lt v2, v3, :cond_3

    .line 1281
    invoke-virtual {p0}, Lcom/focus/launcher/LauncherActivity;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Window;->getInsetsController()Landroid/view/WindowInsetsController;

    move-result-object v2

    .line 1282
    if-nez v2, :cond_0

    .line 1283
    return-void

    .line 1285
    :cond_0
    const/4 v3, 0x2

    if-eqz v0, :cond_1

    .line 1286
    invoke-interface {v2, v3}, Landroid/view/WindowInsetsController;->setSystemBarsBehavior(I)V

    .line 1287
    invoke-static {}, Landroid/view/WindowInsets$Type;->statusBars()I

    move-result v0

    invoke-interface {v2, v0}, Landroid/view/WindowInsetsController;->hide(I)V

    goto :goto_0

    .line 1289
    :cond_1
    invoke-static {}, Landroid/view/WindowInsets$Type;->statusBars()I

    move-result v0

    invoke-interface {v2, v0}, Landroid/view/WindowInsetsController;->show(I)V

    .line 1291
    :goto_0
    if-eqz v1, :cond_2

    .line 1292
    invoke-interface {v2, v3}, Landroid/view/WindowInsetsController;->setSystemBarsBehavior(I)V

    .line 1293
    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result v0

    invoke-interface {v2, v0}, Landroid/view/WindowInsetsController;->hide(I)V

    goto :goto_1

    .line 1295
    :cond_2
    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result v0

    invoke-interface {v2, v0}, Landroid/view/WindowInsetsController;->show(I)V

    .line 1297
    :goto_1
    return-void

    .line 1299
    :cond_3
    nop

    .line 1300
    if-eqz v0, :cond_4

    .line 1301
    const/16 v2, 0x504

    goto :goto_2

    .line 1300
    :cond_4
    const/16 v2, 0x100

    .line 1303
    :goto_2
    if-eqz v1, :cond_5

    .line 1304
    or-int/lit16 v2, v2, 0x202

    .line 1306
    :cond_5
    if-nez v0, :cond_6

    if-eqz v1, :cond_7

    .line 1307
    :cond_6
    or-int/lit16 v2, v2, 0x1000

    .line 1309
    :cond_7
    invoke-virtual {p0}, Lcom/focus/launcher/LauncherActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 1310
    return-void
.end method

.method private atSearchTop()Z
    .locals 2

    .line 538
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->list:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->getFirstVisiblePosition()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 539
    return v1

    .line 541
    :cond_0
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->list:Landroid/widget/ListView;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 542
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v0

    if-ltz v0, :cond_2

    :cond_1
    const/4 v1, 0x1

    :cond_2
    return v1
.end method

.method private drawerOffset()F
    .locals 1

    .line 618
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->list:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 619
    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    .line 620
    :goto_0
    if-gtz v0, :cond_1

    .line 621
    invoke-virtual {p0}, Lcom/focus/launcher/LauncherActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 623
    :cond_1
    int-to-float v0, v0

    return v0
.end method

.method private enterSearch()V
    .locals 3

    .line 552
    iget-boolean v0, p0, Lcom/focus/launcher/LauncherActivity;->searchMode:Z

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->pager:Lcom/focus/launcher/SnapPager;

    invoke-virtual {v0}, Lcom/focus/launcher/SnapPager;->getCurrentPage()I

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    .line 555
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/focus/launcher/LauncherActivity;->searchMode:Z

    .line 556
    iget-object v1, p0, Lcom/focus/launcher/LauncherActivity;->pager:Lcom/focus/launcher/SnapPager;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/focus/launcher/SnapPager;->setPagingEnabled(Z)V

    .line 557
    iget-object v1, p0, Lcom/focus/launcher/LauncherActivity;->search:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->clearFocus()V

    .line 558
    iget-object v1, p0, Lcom/focus/launcher/LauncherActivity;->search:Landroid/widget/EditText;

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setVisibility(I)V

    .line 559
    iget-object v1, p0, Lcom/focus/launcher/LauncherActivity;->searchDivider:Landroid/view/View;

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 560
    iget-object v1, p0, Lcom/focus/launcher/LauncherActivity;->list:Landroid/widget/ListView;

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->setVisibility(I)V

    .line 561
    invoke-direct {p0}, Lcom/focus/launcher/LauncherActivity;->updateTaskResults()V

    .line 562
    invoke-direct {p0}, Lcom/focus/launcher/LauncherActivity;->updateEmptyText()V

    iget-object v1, p0, Lcom/focus/launcher/LauncherActivity;->list:Landroid/widget/ListView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->setSelection(I)V

    .line 563
    invoke-static {p0}, Lcom/focus/launcher/Prefs;->animations(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 564
    invoke-direct {p0, v0}, Lcom/focus/launcher/LauncherActivity;->startDrawerAnimation(Z)V

    goto :goto_1

    .line 566
    :cond_1
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->list:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->list:Landroid/widget/ListView;

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->emptyView:Landroid/widget/TextView;

    .line 567
    :goto_0
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 568
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/view/View;->setTranslationY(F)V

    .line 569
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->search:Landroid/widget/EditText;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setAlpha(F)V

    .line 570
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->searchDivider:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 571
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->pinnedScroll:Landroid/widget/ScrollView;

    invoke-virtual {v0, v2}, Landroid/widget/ScrollView;->setAlpha(F)V

    .line 573
    :goto_1
    return-void

    .line 553
    :cond_3
    :goto_2
    return-void
.end method

.method private exitSearch()V
    .locals 1

    .line 576
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/focus/launcher/LauncherActivity;->exitSearch(Z)V

    .line 577
    return-void
.end method

.method private exitSearch(Z)V
    .locals 3

    .line 580
    iget-boolean v0, p0, Lcom/focus/launcher/LauncherActivity;->searchMode:Z

    if-nez v0, :cond_0

    .line 581
    return-void

    .line 583
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/focus/launcher/LauncherActivity;->searchMode:Z

    .line 584
    iget-object v1, p0, Lcom/focus/launcher/LauncherActivity;->pager:Lcom/focus/launcher/SnapPager;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/focus/launcher/SnapPager;->setPagingEnabled(Z)V

    .line 585
    iget-object v1, p0, Lcom/focus/launcher/LauncherActivity;->search:Landroid/widget/EditText;

    const-string v2, ""

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 586
    iget-object v1, p0, Lcom/focus/launcher/LauncherActivity;->search:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->clearFocus()V

    .line 587
    invoke-direct {p0}, Lcom/focus/launcher/LauncherActivity;->hideKeyboard()V

    .line 588
    iget-object v1, p0, Lcom/focus/launcher/LauncherActivity;->adapter:Lcom/focus/launcher/AppListAdapter;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/focus/launcher/AppListAdapter;->setTasks(Ljava/util/List;)V

    .line 589
    invoke-direct {p0}, Lcom/focus/launcher/LauncherActivity;->updateEmptyText()V

    .line 590
    if-eqz p1, :cond_2

    invoke-static {p0}, Lcom/focus/launcher/Prefs;->animations(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    .line 594
    :cond_1
    invoke-direct {p0, v0}, Lcom/focus/launcher/LauncherActivity;->startDrawerAnimation(Z)V

    .line 595
    return-void

    .line 591
    :cond_2
    :goto_0
    invoke-direct {p0}, Lcom/focus/launcher/LauncherActivity;->finishExitSearch()V

    .line 592
    return-void
.end method

.method private fillPinned()V
    .locals 10

    .line 790
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->pinnedList:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    .line 791
    return-void

    .line 793
    :cond_0
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->pinnedList:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 794
    invoke-static {p0}, Lcom/focus/launcher/Prefs;->pinned(Landroid/content/Context;)Ljava/util/Set;

    move-result-object v0

    .line 795
    invoke-static {p0}, Lcom/focus/launcher/Prefs;->hidden(Landroid/content/Context;)Ljava/util/Set;

    move-result-object v1

    .line 796
    nop

    .line 797
    iget-object v2, p0, Lcom/focus/launcher/LauncherActivity;->lastApps:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    move v4, v3

    :cond_1
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v6, 0x2

    if-eqz v5, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/focus/launcher/AppEntry;

    .line 798
    iget-object v7, v5, Lcom/focus/launcher/AppEntry;->packageName:Ljava/lang/String;

    invoke-interface {v0, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    iget-object v7, v5, Lcom/focus/launcher/AppEntry;->packageName:Ljava/lang/String;

    invoke-interface {v1, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 799
    goto :goto_0

    .line 801
    :cond_2
    invoke-virtual {p0}, Lcom/focus/launcher/LauncherActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v7

    const v8, 0x7f050013

    iget-object v9, p0, Lcom/focus/launcher/LauncherActivity;->pinnedList:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v8, v9, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/TextView;

    .line 802
    invoke-static {p0}, Lcom/focus/launcher/Ui;->appTypeface(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 803
    invoke-static {p0}, Lcom/focus/launcher/Ui;->textSizeSp(Landroid/content/Context;)I

    move-result v8

    int-to-float v8, v8

    invoke-virtual {v7, v6, v8}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 804
    invoke-static {p0}, Lcom/focus/launcher/Ui;->alignGravity(Landroid/content/Context;)I

    move-result v6

    invoke-virtual {v7, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 805
    iget-object v6, v5, Lcom/focus/launcher/AppEntry;->label:Ljava/lang/String;

    invoke-virtual {v7, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 806
    new-instance v6, Lcom/focus/launcher/LauncherActivity$18;

    invoke-direct {v6, p0, v5}, Lcom/focus/launcher/LauncherActivity$18;-><init>(Lcom/focus/launcher/LauncherActivity;Lcom/focus/launcher/AppEntry;)V

    invoke-virtual {v7, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 813
    new-instance v6, Lcom/focus/launcher/LauncherActivity$19;

    invoke-direct {v6, p0, v5}, Lcom/focus/launcher/LauncherActivity$19;-><init>(Lcom/focus/launcher/LauncherActivity;Lcom/focus/launcher/AppEntry;)V

    invoke-virtual {v7, v6}, Landroid/widget/TextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 821
    iget-object v5, p0, Lcom/focus/launcher/LauncherActivity;->pinnedList:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 822
    add-int/lit8 v4, v4, 0x1

    .line 823
    goto :goto_0

    .line 824
    :cond_3
    if-nez v4, :cond_4

    .line 825
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 826
    const v1, 0x7f090004

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    .line 827
    const/high16 v1, 0x41700000    # 15.0f

    invoke-virtual {v0, v6, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 828
    invoke-static {p0}, Lcom/focus/launcher/Ui;->regular(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 829
    const v1, -0xa5a5a6

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 830
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 831
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 832
    iget-object v1, p0, Lcom/focus/launcher/LauncherActivity;->pinnedList:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 834
    :cond_4
    return-void
.end method

.method private finishExitSearch()V
    .locals 4

    .line 598
    invoke-direct {p0}, Lcom/focus/launcher/LauncherActivity;->stopDrawerAnimation()V

    .line 599
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->list:Landroid/widget/ListView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setVisibility(I)V

    .line 600
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->list:Landroid/widget/ListView;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setAlpha(F)V

    .line 601
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->list:Landroid/widget/ListView;

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Landroid/widget/ListView;->setTranslationY(F)V

    .line 602
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->emptyView:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 603
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->emptyView:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setAlpha(F)V

    .line 604
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->emptyView:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTranslationY(F)V

    .line 605
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->search:Landroid/widget/EditText;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setVisibility(I)V

    .line 606
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->searchDivider:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 607
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->search:Landroid/widget/EditText;

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setAlpha(F)V

    .line 608
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->search:Landroid/widget/EditText;

    invoke-virtual {v0, v3}, Landroid/widget/EditText;->setTranslationY(F)V

    .line 609
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->searchDivider:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setAlpha(F)V

    .line 610
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->pinnedScroll:Landroid/widget/ScrollView;

    invoke-virtual {v0}, Landroid/widget/ScrollView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 611
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->pinnedScroll:Landroid/widget/ScrollView;

    invoke-virtual {v0, v2}, Landroid/widget/ScrollView;->setAlpha(F)V

    .line 612
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->pinnedScroll:Landroid/widget/ScrollView;

    invoke-virtual {v0, v2}, Landroid/widget/ScrollView;->setScaleX(F)V

    .line 613
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->pinnedScroll:Landroid/widget/ScrollView;

    invoke-virtual {v0, v2}, Landroid/widget/ScrollView;->setScaleY(F)V

    .line 614
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->pinnedScroll:Landroid/widget/ScrollView;

    invoke-virtual {v0, v3}, Landroid/widget/ScrollView;->setTranslationY(F)V

    .line 615
    return-void
.end method

.method private goHome()V
    .locals 3

    .line 546
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->pager:Lcom/focus/launcher/SnapPager;

    invoke-virtual {v0}, Lcom/focus/launcher/SnapPager;->getCurrentPage()I

    move-result v0

    if-eqz v0, :cond_0

    .line 547
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->pager:Lcom/focus/launcher/SnapPager;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/focus/launcher/SnapPager;->goToPage(IZ)V

    .line 549
    :cond_0
    return-void
.end method

.method private hideKeyboard()V
    .locals 3

    .line 1313
    const-string v0, "input_method"

    invoke-virtual {p0, v0}, Lcom/focus/launcher/LauncherActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 1314
    if-eqz v0, :cond_0

    .line 1315
    invoke-virtual {p0}, Lcom/focus/launcher/LauncherActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 1317
    :cond_0
    return-void
.end method

.method private isLockedNow(Ljava/lang/String;)Z
    .locals 2

    .line 1076
    invoke-static {p0}, Lcom/focus/launcher/PinManager;->hasPin(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 1077
    return v1

    .line 1079
    :cond_0
    invoke-static {p0, p1}, Lcom/focus/launcher/Prefs;->isLocked(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1080
    return v1

    .line 1082
    :cond_1
    invoke-static {p1}, Lcom/focus/launcher/LockSession;->isUnlocked(Ljava/lang/String;)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    return p1
.end method

.method private lockScreen()V
    .locals 3

    .line 1246
    const-string v0, "device_policy"

    invoke-virtual {p0, v0}, Lcom/focus/launcher/LauncherActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/admin/DevicePolicyManager;

    .line 1247
    new-instance v1, Landroid/content/ComponentName;

    const-class v2, Lcom/focus/launcher/FocusDeviceAdminReceiver;

    invoke-direct {v1, p0, v2}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 1248
    if-eqz v0, :cond_0

    invoke-virtual {v0, v1}, Landroid/app/admin/DevicePolicyManager;->isAdminActive(Landroid/content/ComponentName;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1250
    :try_start_0
    invoke-virtual {v0}, Landroid/app/admin/DevicePolicyManager;->lockNow()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1253
    :goto_0
    goto :goto_1

    .line 1251
    :catch_0
    move-exception v0

    .line 1252
    const v0, 0x7f090017

    invoke-virtual {p0, v0}, Lcom/focus/launcher/LauncherActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/focus/launcher/LauncherActivity;->toast(Ljava/lang/String;)V

    goto :goto_0

    .line 1255
    :cond_0
    const v0, 0x7f090018

    invoke-virtual {p0, v0}, Lcom/focus/launcher/LauncherActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/focus/launcher/LauncherActivity;->toast(Ljava/lang/String;)V

    .line 1257
    :goto_1
    return-void
.end method

.method private maybeShowFirstRun()V
    .locals 3

    .line 1224
    invoke-static {p0}, Lcom/focus/launcher/Prefs;->isFirstRunDone(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1225
    return-void

    .line 1227
    :cond_0
    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/focus/launcher/Prefs;->setFirstRunDone(Landroid/content/Context;Z)V

    .line 1228
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1229
    const/high16 v1, 0x7f090000

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 1230
    const v1, 0x7f0900a7

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    .line 1231
    new-instance v1, Lcom/focus/launcher/LauncherActivity$33;

    invoke-direct {v1, p0}, Lcom/focus/launcher/LauncherActivity$33;-><init>(Lcom/focus/launcher/LauncherActivity;)V

    const v2, 0x7f09001a

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 1237
    const v1, 0x7f090019

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 1238
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 1239
    return-void
.end method

.method private openApp(Lcom/focus/launcher/AppEntry;)V
    .locals 5

    .line 1099
    invoke-direct {p0}, Lcom/focus/launcher/LauncherActivity;->hideKeyboard()V

    .line 1100
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/focus/launcher/LauncherActivity;->exitSearch(Z)V

    .line 1101
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.MAIN"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1102
    const-string v2, "android.intent.category.LAUNCHER"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 1103
    new-instance v2, Landroid/content/ComponentName;

    iget-object v3, p1, Lcom/focus/launcher/AppEntry;->packageName:Ljava/lang/String;

    iget-object v4, p1, Lcom/focus/launcher/AppEntry;->activityName:Ljava/lang/String;

    invoke-direct {v2, v3, v4}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 1104
    const/high16 v2, 0x10200000

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 1106
    :try_start_0
    invoke-static {p0}, Lcom/focus/launcher/Prefs;->animations(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1107
    const/high16 v0, 0x7f060000

    const v2, 0x7f060001

    invoke-static {p0, v0, v2}, Landroid/app/ActivityOptions;->makeCustomAnimation(Landroid/content/Context;II)Landroid/app/ActivityOptions;

    move-result-object v0

    .line 1108
    invoke-virtual {v0}, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v0

    invoke-virtual {p0, v1, v0}, Lcom/focus/launcher/LauncherActivity;->startActivity(Landroid/content/Intent;Landroid/os/Bundle;)V

    .line 1109
    goto :goto_0

    .line 1110
    :cond_0
    invoke-virtual {p0, v1}, Lcom/focus/launcher/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    .line 1111
    invoke-virtual {p0, v0, v0}, Lcom/focus/launcher/LauncherActivity;->overridePendingTransition(II)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1113
    :goto_0
    return-void

    .line 1114
    :catch_0
    move-exception v0

    .line 1116
    invoke-virtual {p0}, Lcom/focus/launcher/LauncherActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iget-object v1, p1, Lcom/focus/launcher/AppEntry;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 1117
    if-eqz v0, :cond_1

    .line 1118
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 1120
    :try_start_1
    invoke-virtual {p0, v0}, Lcom/focus/launcher/LauncherActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 1121
    return-void

    .line 1122
    :catch_1
    move-exception v0

    .line 1125
    :cond_1
    iget-object p1, p1, Lcom/focus/launcher/AppEntry;->label:Ljava/lang/String;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const v0, 0x7f090016

    invoke-virtual {p0, v0, p1}, Lcom/focus/launcher/LauncherActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/focus/launcher/LauncherActivity;->toast(Ljava/lang/String;)V

    .line 1126
    return-void
.end method

.method private openSettings()V
    .locals 2

    .line 1242
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/focus/launcher/SettingsActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/focus/launcher/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    .line 1243
    return-void
.end method

.method private openTaskEditor(Lcom/focus/launcher/Task;)V
    .locals 1

    .line 1037
    new-instance v0, Lcom/focus/launcher/LauncherActivity$24;

    invoke-direct {v0, p0}, Lcom/focus/launcher/LauncherActivity$24;-><init>(Lcom/focus/launcher/LauncherActivity;)V

    invoke-static {p0, p1, v0}, Lcom/focus/launcher/TaskEditorDialog;->showEdit(Landroid/content/Context;Lcom/focus/launcher/Task;Ljava/lang/Runnable;)V

    .line 1046
    return-void
.end method

.method private refresh()V
    .locals 2

    .line 981
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/focus/launcher/LauncherActivity;->lastRefresh:J

    .line 982
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->executor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->isShutdown()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 983
    return-void

    .line 985
    :cond_0
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->executor:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/focus/launcher/LauncherActivity$23;

    invoke-direct {v1, p0}, Lcom/focus/launcher/LauncherActivity$23;-><init>(Lcom/focus/launcher/LauncherActivity;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1002
    return-void
.end method

.method private refreshWeather(Z)V
    .locals 8

    .line 892
    invoke-static {p0}, Lcom/focus/launcher/Prefs;->weatherEnabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-static {p0}, Lcom/focus/launcher/Prefs;->weatherPlace(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_4

    iget-boolean v0, p0, Lcom/focus/launcher/LauncherActivity;->weatherRefreshing:Z

    if-eqz v0, :cond_0

    goto :goto_1

    .line 895
    :cond_0
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->executor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->isShutdown()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 896
    return-void

    .line 898
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 899
    invoke-static {p0}, Lcom/focus/launcher/Prefs;->weatherAt(Landroid/content/Context;)J

    move-result-wide v2

    iget-wide v4, p0, Lcom/focus/launcher/LauncherActivity;->weatherTriedAt:J

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    .line 900
    invoke-static {p0}, Lcom/focus/launcher/Prefs;->weatherOk(Landroid/content/Context;)Z

    move-result v4

    if-eqz v4, :cond_2

    const-wide/32 v4, 0xdbba0

    goto :goto_0

    :cond_2
    const-wide/32 v4, 0x493e0

    .line 901
    :goto_0
    if-nez p1, :cond_3

    const-wide/16 v6, 0x0

    cmp-long p1, v2, v6

    if-lez p1, :cond_3

    sub-long v2, v0, v2

    cmp-long p1, v2, v4

    if-gez p1, :cond_3

    .line 902
    return-void

    .line 904
    :cond_3
    iput-wide v0, p0, Lcom/focus/launcher/LauncherActivity;->weatherTriedAt:J

    .line 905
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/focus/launcher/LauncherActivity;->weatherRefreshing:Z

    .line 906
    invoke-static {p0}, Lcom/focus/launcher/Prefs;->weatherLat(Landroid/content/Context;)F

    move-result p1

    .line 907
    invoke-static {p0}, Lcom/focus/launcher/Prefs;->weatherLon(Landroid/content/Context;)F

    move-result v0

    .line 908
    iget-object v1, p0, Lcom/focus/launcher/LauncherActivity;->executor:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/focus/launcher/LauncherActivity$21;

    invoke-direct {v2, p0, p1, v0}, Lcom/focus/launcher/LauncherActivity$21;-><init>(Lcom/focus/launcher/LauncherActivity;FF)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 941
    return-void

    .line 893
    :cond_4
    :goto_1
    return-void
.end method

.method private refreshWellbeing()V
    .locals 2

    .line 948
    invoke-direct {p0}, Lcom/focus/launcher/LauncherActivity;->screenTimeVisible()Z

    move-result v0

    if-nez v0, :cond_0

    .line 949
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->screenRow:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 950
    return-void

    .line 952
    :cond_0
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->executor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->isShutdown()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 953
    return-void

    .line 955
    :cond_1
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->executor:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/focus/launcher/LauncherActivity$22;

    invoke-direct {v1, p0}, Lcom/focus/launcher/LauncherActivity$22;-><init>(Lcom/focus/launcher/LauncherActivity;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 978
    return-void
.end method

.method private registerPackageReceiver()V
    .locals 2

    .line 1061
    new-instance v0, Lcom/focus/launcher/LauncherActivity$26;

    invoke-direct {v0, p0}, Lcom/focus/launcher/LauncherActivity$26;-><init>(Lcom/focus/launcher/LauncherActivity;)V

    iput-object v0, p0, Lcom/focus/launcher/LauncherActivity;->packageReceiver:Landroid/content/BroadcastReceiver;

    .line 1067
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 1068
    const-string v1, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1069
    const-string v1, "android.intent.action.PACKAGE_REMOVED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1070
    const-string v1, "android.intent.action.PACKAGE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1071
    const-string v1, "package"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    .line 1072
    iget-object v1, p0, Lcom/focus/launcher/LauncherActivity;->packageReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Lcom/focus/launcher/LauncherActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 1073
    return-void
.end method

.method private requestHomeRole()V
    .locals 3

    .line 1260
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-lt v0, v1, :cond_1

    .line 1261
    const-class v0, Landroid/app/role/RoleManager;

    invoke-virtual {p0, v0}, Lcom/focus/launcher/LauncherActivity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/role/RoleManager;

    .line 1262
    const-string v1, "android.app.role.HOME"

    if-eqz v0, :cond_0

    invoke-virtual {v0, v1}, Landroid/app/role/RoleManager;->isRoleHeld(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1263
    const v0, 0x7f090085

    invoke-virtual {p0, v0}, Lcom/focus/launcher/LauncherActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/focus/launcher/LauncherActivity;->toast(Ljava/lang/String;)V

    .line 1264
    return-void

    .line 1266
    :cond_0
    if-eqz v0, :cond_1

    invoke-virtual {v0, v1}, Landroid/app/role/RoleManager;->isRoleAvailable(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 1268
    :try_start_0
    invoke-virtual {v0, v1}, Landroid/app/role/RoleManager;->createRequestRoleIntent(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/focus/launcher/LauncherActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1269
    return-void

    .line 1270
    :catch_0
    move-exception v0

    .line 1274
    :cond_1
    const v0, 0x7f090086

    invoke-virtual {p0, v0}, Lcom/focus/launcher/LauncherActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/focus/launcher/LauncherActivity;->toast(Ljava/lang/String;)V

    .line 1275
    return-void
.end method

.method private screenTimeVisible()Z
    .locals 1

    .line 944
    invoke-static {p0}, Lcom/focus/launcher/Prefs;->showScreenTime(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lcom/focus/launcher/Wellbeing;->hasPermission(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private settleDrawerAnimation()V
    .locals 3

    .line 716
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->drawerFrame:Ljava/lang/Runnable;

    if-nez v0, :cond_0

    .line 717
    return-void

    .line 719
    :cond_0
    iget-boolean v0, p0, Lcom/focus/launcher/LauncherActivity;->drawerFrameEntering:Z

    .line 720
    invoke-direct {p0}, Lcom/focus/launcher/LauncherActivity;->stopDrawerAnimation()V

    .line 721
    if-eqz v0, :cond_2

    .line 722
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->list:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->list:Landroid/widget/ListView;

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->emptyView:Landroid/widget/TextView;

    .line 723
    :goto_0
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationY(F)V

    .line 724
    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v2}, Landroid/view/View;->setAlpha(F)V

    .line 725
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->pinnedScroll:Landroid/widget/ScrollView;

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setAlpha(F)V

    .line 726
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->search:Landroid/widget/EditText;

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setAlpha(F)V

    .line 727
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->searchDivider:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setAlpha(F)V

    .line 728
    goto :goto_1

    .line 729
    :cond_2
    invoke-direct {p0}, Lcom/focus/launcher/LauncherActivity;->finishExitSearch()V

    .line 731
    :goto_1
    return-void
.end method

.method private setupHome()V
    .locals 2

    .line 225
    new-instance v0, Lcom/focus/launcher/AppListAdapter;

    invoke-direct {v0, p0}, Lcom/focus/launcher/AppListAdapter;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/focus/launcher/LauncherActivity;->adapter:Lcom/focus/launcher/AppListAdapter;

    .line 226
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->adapter:Lcom/focus/launcher/AppListAdapter;

    new-instance v1, Lcom/focus/launcher/LauncherActivity$5;

    invoke-direct {v1, p0}, Lcom/focus/launcher/LauncherActivity$5;-><init>(Lcom/focus/launcher/LauncherActivity;)V

    invoke-virtual {v0, v1}, Lcom/focus/launcher/AppListAdapter;->setListener(Lcom/focus/launcher/AppListAdapter$Listener;)V

    .line 236
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->list:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/focus/launcher/LauncherActivity;->adapter:Lcom/focus/launcher/AppListAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 238
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->list:Landroid/widget/ListView;

    new-instance v1, Lcom/focus/launcher/LauncherActivity$6;

    invoke-direct {v1, p0}, Lcom/focus/launcher/LauncherActivity$6;-><init>(Lcom/focus/launcher/LauncherActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 251
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->list:Landroid/widget/ListView;

    new-instance v1, Lcom/focus/launcher/LauncherActivity$7;

    invoke-direct {v1, p0}, Lcom/focus/launcher/LauncherActivity$7;-><init>(Lcom/focus/launcher/LauncherActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemLongClickListener(Landroid/widget/AdapterView$OnItemLongClickListener;)V

    .line 268
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->searchUnderline:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setPivotX(F)V

    .line 269
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->searchUnderline:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 270
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->searchUnderline:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setScaleX(F)V

    .line 271
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->search:Landroid/widget/EditText;

    new-instance v1, Lcom/focus/launcher/LauncherActivity$8;

    invoke-direct {v1, p0}, Lcom/focus/launcher/LauncherActivity$8;-><init>(Lcom/focus/launcher/LauncherActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 288
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->search:Landroid/widget/EditText;

    new-instance v1, Lcom/focus/launcher/LauncherActivity$9;

    invoke-direct {v1, p0}, Lcom/focus/launcher/LauncherActivity$9;-><init>(Lcom/focus/launcher/LauncherActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 304
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->search:Landroid/widget/EditText;

    new-instance v1, Lcom/focus/launcher/LauncherActivity$10;

    invoke-direct {v1, p0}, Lcom/focus/launcher/LauncherActivity$10;-><init>(Lcom/focus/launcher/LauncherActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 318
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->header:Landroid/view/View;

    new-instance v1, Lcom/focus/launcher/LauncherActivity$11;

    invoke-direct {v1, p0}, Lcom/focus/launcher/LauncherActivity$11;-><init>(Lcom/focus/launcher/LauncherActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 326
    new-instance v0, Landroid/view/GestureDetector;

    new-instance v1, Lcom/focus/launcher/LauncherActivity$12;

    invoke-direct {v1, p0}, Lcom/focus/launcher/LauncherActivity$12;-><init>(Lcom/focus/launcher/LauncherActivity;)V

    invoke-direct {v0, p0, v1}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, p0, Lcom/focus/launcher/LauncherActivity;->headerGestures:Landroid/view/GestureDetector;

    .line 336
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->header:Landroid/view/View;

    new-instance v1, Lcom/focus/launcher/LauncherActivity$13;

    invoke-direct {v1, p0}, Lcom/focus/launcher/LauncherActivity$13;-><init>(Lcom/focus/launcher/LauncherActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 344
    new-instance v0, Landroid/view/GestureDetector;

    new-instance v1, Lcom/focus/launcher/LauncherActivity$14;

    invoke-direct {v1, p0}, Lcom/focus/launcher/LauncherActivity$14;-><init>(Lcom/focus/launcher/LauncherActivity;)V

    invoke-direct {v0, p0, v1}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, p0, Lcom/focus/launcher/LauncherActivity;->touchGestures:Landroid/view/GestureDetector;

    .line 372
    return-void
.end method

.method private setupPager()V
    .locals 6

    .line 186
    invoke-virtual {p0}, Lcom/focus/launcher/LauncherActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 187
    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 188
    const v1, 0x7f0d0008

    invoke-virtual {p0, v1}, Lcom/focus/launcher/LauncherActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 189
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    .line 190
    mul-int/lit8 v3, v0, 0x2

    iput v3, v2, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 191
    invoke-virtual {v1, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 192
    const v1, 0x7f0d0009

    const v2, 0x7f0d000a

    filled-new-array {v1, v2}, [I

    move-result-object v1

    .line 193
    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x2

    if-ge v2, v3, :cond_0

    aget v3, v1, v2

    .line 194
    invoke-virtual {p0, v3}, Lcom/focus/launcher/LauncherActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    .line 195
    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    .line 196
    iput v0, v4, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 197
    const/4 v5, -0x1

    iput v5, v4, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 198
    invoke-virtual {v3, v4}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 193
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 200
    :cond_0
    iget-object v1, p0, Lcom/focus/launcher/LauncherActivity;->pager:Lcom/focus/launcher/SnapPager;

    invoke-virtual {v1, v0}, Lcom/focus/launcher/SnapPager;->setPageWidth(I)V

    .line 201
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->pager:Lcom/focus/launcher/SnapPager;

    invoke-virtual {v0, v3}, Lcom/focus/launcher/SnapPager;->setPageCount(I)V

    .line 202
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->pager:Lcom/focus/launcher/SnapPager;

    new-instance v1, Lcom/focus/launcher/LauncherActivity$4;

    invoke-direct {v1, p0}, Lcom/focus/launcher/LauncherActivity$4;-><init>(Lcom/focus/launcher/LauncherActivity;)V

    invoke-virtual {v0, v1}, Lcom/focus/launcher/SnapPager;->setOnPageChangedListener(Lcom/focus/launcher/SnapPager$OnPageChangedListener;)V

    .line 222
    return-void
.end method

.method private setupTools()V
    .locals 4

    .line 375
    const v0, 0x7f0d0066

    invoke-virtual {p0, v0}, Lcom/focus/launcher/LauncherActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/focus/launcher/LauncherActivity$15;

    invoke-direct {v1, p0}, Lcom/focus/launcher/LauncherActivity$15;-><init>(Lcom/focus/launcher/LauncherActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 381
    const v0, 0x7f0d0067

    invoke-virtual {p0, v0}, Lcom/focus/launcher/LauncherActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/focus/launcher/LauncherActivity$16;

    invoke-direct {v1, p0}, Lcom/focus/launcher/LauncherActivity$16;-><init>(Lcom/focus/launcher/LauncherActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 387
    new-instance v0, Lcom/focus/launcher/ToolsController;

    .line 388
    const v1, 0x7f0d0068

    invoke-virtual {p0, v1}, Lcom/focus/launcher/LauncherActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ScrollView;

    .line 389
    const v2, 0x7f0d0069

    invoke-virtual {p0, v2}, Lcom/focus/launcher/LauncherActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    .line 390
    const v3, 0x7f0d006a

    invoke-virtual {p0, v3}, Lcom/focus/launcher/LauncherActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    invoke-direct {v0, p0, v1, v2, v3}, Lcom/focus/launcher/ToolsController;-><init>(Lcom/focus/launcher/LauncherActivity;Landroid/widget/ScrollView;Landroid/widget/LinearLayout;Landroid/view/View;)V

    iput-object v0, p0, Lcom/focus/launcher/LauncherActivity;->toolsController:Lcom/focus/launcher/ToolsController;

    .line 391
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->toolsController:Lcom/focus/launcher/ToolsController;

    invoke-virtual {v0}, Lcom/focus/launcher/ToolsController;->rebuild()V

    .line 392
    return-void
.end method

.method private showAppOptions(Lcom/focus/launcher/AppEntry;)V
    .locals 10

    .line 1129
    new-instance v0, Landroid/app/Dialog;

    const v1, 0x7f0c0002

    invoke-direct {v0, p0, v1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 1130
    const v1, 0x7f050008

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setContentView(I)V

    .line 1131
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    .line 1132
    if-eqz v1, :cond_0

    .line 1133
    new-instance v2, Landroid/graphics/drawable/ColorDrawable;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v1, v2}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1135
    :cond_0
    const v1, 0x7f0d0027

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 1136
    iget-object v2, p1, Lcom/focus/launcher/AppEntry;->label:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1137
    invoke-static {p0}, Lcom/focus/launcher/Ui;->regular(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1138
    iget-object v1, p1, Lcom/focus/launcher/AppEntry;->packageName:Ljava/lang/String;

    invoke-static {p0, v1}, Lcom/focus/launcher/Prefs;->isHidden(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    .line 1139
    iget-object v2, p1, Lcom/focus/launcher/AppEntry;->packageName:Ljava/lang/String;

    invoke-static {p0, v2}, Lcom/focus/launcher/Prefs;->isLocked(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v2

    .line 1140
    iget-object v3, p1, Lcom/focus/launcher/AppEntry;->packageName:Ljava/lang/String;

    invoke-static {p0, v3}, Lcom/focus/launcher/Prefs;->isPinned(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v3

    .line 1141
    const v4, 0x7f0d0028

    invoke-virtual {v0, v4}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    .line 1142
    const v5, 0x7f0d0029

    invoke-virtual {v0, v5}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    .line 1143
    const v6, 0x7f0d002a

    invoke-virtual {v0, v6}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    .line 1144
    const v7, 0x7f0d002b

    invoke-virtual {v0, v7}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/TextView;

    .line 1145
    const v8, 0x7f0d002c

    invoke-virtual {v0, v8}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroid/widget/TextView;

    .line 1146
    invoke-static {p0}, Lcom/focus/launcher/Ui;->appTypeface(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v9

    invoke-virtual {v4, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1147
    invoke-static {p0}, Lcom/focus/launcher/Ui;->appTypeface(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v9

    invoke-virtual {v5, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1148
    invoke-static {p0}, Lcom/focus/launcher/Ui;->appTypeface(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v9

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1149
    invoke-static {p0}, Lcom/focus/launcher/Ui;->appTypeface(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v9

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1150
    invoke-static {p0}, Lcom/focus/launcher/Ui;->appTypeface(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1151
    if-eqz v3, :cond_1

    const v9, 0x7f090009

    goto :goto_0

    :cond_1
    const v9, 0x7f090008

    :goto_0
    invoke-virtual {v5, v9}, Landroid/widget/TextView;->setText(I)V

    .line 1152
    if-eqz v1, :cond_2

    const v9, 0x7f09000b

    goto :goto_1

    :cond_2
    const v9, 0x7f09000a

    :goto_1
    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setText(I)V

    .line 1153
    if-eqz v2, :cond_3

    const v9, 0x7f09000d

    goto :goto_2

    :cond_3
    const v9, 0x7f09000c

    :goto_2
    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setText(I)V

    .line 1154
    invoke-static {p0}, Lcom/focus/launcher/Ui;->accent(Landroid/content/Context;)I

    move-result v9

    invoke-virtual {v5, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1155
    invoke-static {p0}, Lcom/focus/launcher/Ui;->accent(Landroid/content/Context;)I

    move-result v9

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1156
    invoke-static {p0}, Lcom/focus/launcher/Ui;->accent(Landroid/content/Context;)I

    move-result v9

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1158
    new-instance v9, Lcom/focus/launcher/LauncherActivity$28;

    invoke-direct {v9, p0, v0, p1}, Lcom/focus/launcher/LauncherActivity$28;-><init>(Lcom/focus/launcher/LauncherActivity;Landroid/app/Dialog;Lcom/focus/launcher/AppEntry;)V

    invoke-virtual {v4, v9}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1165
    new-instance v4, Lcom/focus/launcher/LauncherActivity$29;

    invoke-direct {v4, p0, v0, p1, v3}, Lcom/focus/launcher/LauncherActivity$29;-><init>(Lcom/focus/launcher/LauncherActivity;Landroid/app/Dialog;Lcom/focus/launcher/AppEntry;Z)V

    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1174
    new-instance v3, Lcom/focus/launcher/LauncherActivity$30;

    invoke-direct {v3, p0, v0, p1, v1}, Lcom/focus/launcher/LauncherActivity$30;-><init>(Lcom/focus/launcher/LauncherActivity;Landroid/app/Dialog;Lcom/focus/launcher/AppEntry;Z)V

    invoke-virtual {v6, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1183
    new-instance v1, Lcom/focus/launcher/LauncherActivity$31;

    invoke-direct {v1, p0, v0, v2, p1}, Lcom/focus/launcher/LauncherActivity$31;-><init>(Lcom/focus/launcher/LauncherActivity;Landroid/app/Dialog;ZLcom/focus/launcher/AppEntry;)V

    invoke-virtual {v7, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1201
    new-instance v1, Lcom/focus/launcher/LauncherActivity$32;

    invoke-direct {v1, p0, v0, p1}, Lcom/focus/launcher/LauncherActivity$32;-><init>(Lcom/focus/launcher/LauncherActivity;Landroid/app/Dialog;Lcom/focus/launcher/AppEntry;)V

    invoke-virtual {v8, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1211
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    .line 1212
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    .line 1213
    if-eqz p1, :cond_4

    .line 1214
    const/4 v0, -0x1

    const/4 v1, -0x2

    invoke-virtual {p1, v0, v1}, Landroid/view/Window;->setLayout(II)V

    .line 1215
    const/16 v0, 0x50

    invoke-virtual {p1, v0}, Landroid/view/Window;->setGravity(I)V

    .line 1216
    invoke-virtual {p1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 1217
    const v1, 0x3f0ccccd    # 0.55f

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->dimAmount:F

    .line 1218
    invoke-virtual {p1, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 1219
    const/4 v0, 0x2

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    .line 1221
    :cond_4
    return-void
.end method

.method private showTaskMenu(Lcom/focus/launcher/Task;)V
    .locals 1

    .line 1049
    new-instance v0, Lcom/focus/launcher/LauncherActivity$25;

    invoke-direct {v0, p0}, Lcom/focus/launcher/LauncherActivity$25;-><init>(Lcom/focus/launcher/LauncherActivity;)V

    invoke-static {p0, p1, v0}, Lcom/focus/launcher/TaskEditorDialog;->showMenu(Landroid/content/Context;Lcom/focus/launcher/Task;Ljava/lang/Runnable;)V

    .line 1058
    return-void
.end method

.method private startDrawerAnimation(Z)V
    .locals 11

    .line 634
    invoke-direct {p0}, Lcom/focus/launcher/LauncherActivity;->stopDrawerAnimation()V

    .line 635
    invoke-direct {p0}, Lcom/focus/launcher/LauncherActivity;->drawerOffset()F

    move-result v7

    .line 636
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->list:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->list:Landroid/widget/ListView;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->emptyView:Landroid/widget/TextView;

    :goto_0
    move-object v6, v0

    .line 637
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->list:Landroid/widget/ListView;

    if-eq v6, v0, :cond_1

    const/4 v0, 0x1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    move v8, v0

    .line 638
    if-eqz p1, :cond_2

    const-wide/16 v0, 0x1ae

    goto :goto_2

    :cond_2
    const-wide/16 v0, 0x154

    :goto_2
    move-wide v2, v0

    .line 639
    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    if-eqz p1, :cond_3

    .line 640
    new-instance v4, Landroid/view/animation/PathInterpolator;

    const v5, 0x3ea8f5c3    # 0.33f

    const v9, 0x3f2e147b    # 0.68f

    invoke-direct {v4, v5, v0, v9, v0}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    goto :goto_3

    .line 641
    :cond_3
    new-instance v4, Landroid/view/animation/PathInterpolator;

    const v5, 0x3ea3d70a    # 0.32f

    const v9, 0x3f2b851f    # 0.67f

    invoke-direct {v4, v5, v1, v9, v1}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    .line 642
    :goto_3
    iput-boolean p1, p0, Lcom/focus/launcher/LauncherActivity;->drawerFrameEntering:Z

    .line 643
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v9

    iput-wide v9, p0, Lcom/focus/launcher/LauncherActivity;->drawerFrameStart:J

    .line 644
    if-eqz p1, :cond_6

    .line 645
    if-eqz v8, :cond_4

    move v5, v1

    goto :goto_4

    :cond_4
    move v5, v0

    :goto_4
    invoke-virtual {v6, v5}, Landroid/view/View;->setAlpha(F)V

    .line 646
    invoke-virtual {v6, v7}, Landroid/view/View;->setTranslationY(F)V

    .line 647
    iget-object v5, p0, Lcom/focus/launcher/LauncherActivity;->pinnedScroll:Landroid/widget/ScrollView;

    invoke-virtual {v5, v0}, Landroid/widget/ScrollView;->setAlpha(F)V

    .line 648
    iget-object v5, p0, Lcom/focus/launcher/LauncherActivity;->pinnedScroll:Landroid/widget/ScrollView;

    invoke-virtual {v5, v0}, Landroid/widget/ScrollView;->setScaleX(F)V

    .line 649
    iget-object v5, p0, Lcom/focus/launcher/LauncherActivity;->pinnedScroll:Landroid/widget/ScrollView;

    invoke-virtual {v5, v0}, Landroid/widget/ScrollView;->setScaleY(F)V

    .line 650
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->pinnedScroll:Landroid/widget/ScrollView;

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setTranslationY(F)V

    .line 651
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->pinnedScroll:Landroid/widget/ScrollView;

    invoke-virtual {v0}, Landroid/widget/ScrollView;->getWidth()I

    move-result v0

    if-lez v0, :cond_5

    .line 652
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->pinnedScroll:Landroid/widget/ScrollView;

    iget-object v5, p0, Lcom/focus/launcher/LauncherActivity;->pinnedScroll:Landroid/widget/ScrollView;

    invoke-virtual {v5}, Landroid/widget/ScrollView;->getWidth()I

    move-result v5

    int-to-float v5, v5

    const/high16 v9, 0x40000000    # 2.0f

    div-float/2addr v5, v9

    invoke-virtual {v0, v5}, Landroid/widget/ScrollView;->setPivotX(F)V

    .line 653
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->pinnedScroll:Landroid/widget/ScrollView;

    iget-object v5, p0, Lcom/focus/launcher/LauncherActivity;->pinnedScroll:Landroid/widget/ScrollView;

    invoke-virtual {v5}, Landroid/widget/ScrollView;->getHeight()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v5, v9

    invoke-virtual {v0, v5}, Landroid/widget/ScrollView;->setPivotY(F)V

    .line 655
    :cond_5
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->search:Landroid/widget/EditText;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setAlpha(F)V

    .line 656
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->searchDivider:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 658
    :cond_6
    new-instance v0, Lcom/focus/launcher/LauncherActivity$17;

    move-object v1, p0

    move v5, p1

    invoke-direct/range {v0 .. v8}, Lcom/focus/launcher/LauncherActivity$17;-><init>(Lcom/focus/launcher/LauncherActivity;JLandroid/view/animation/Interpolator;ZLandroid/view/View;FZ)V

    iput-object v0, p0, Lcom/focus/launcher/LauncherActivity;->drawerFrame:Ljava/lang/Runnable;

    .line 705
    iget-object p1, p0, Lcom/focus/launcher/LauncherActivity;->main:Landroid/os/Handler;

    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->drawerFrame:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 706
    return-void
.end method

.method private stopDrawerAnimation()V
    .locals 2

    .line 709
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->drawerFrame:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 710
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/focus/launcher/LauncherActivity;->drawerFrame:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 711
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/focus/launcher/LauncherActivity;->drawerFrame:Ljava/lang/Runnable;

    .line 713
    :cond_0
    return-void
.end method

.method private toast(Ljava/lang/String;)V
    .locals 1

    .line 1326
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1327
    return-void
.end method

.method private trackDrag(Landroid/view/MotionEvent;)V
    .locals 3

    .line 499
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->adapter:Lcom/focus/launcher/AppListAdapter;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->pager:Lcom/focus/launcher/SnapPager;

    invoke-virtual {v0}, Lcom/focus/launcher/SnapPager;->getCurrentPage()I

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_1

    .line 502
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 509
    :pswitch_0
    iget-boolean v0, p0, Lcom/focus/launcher/LauncherActivity;->dragHandled:Z

    if-eqz v0, :cond_1

    .line 510
    return-void

    .line 512
    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v1, p0, Lcom/focus/launcher/LauncherActivity;->dragStartX:F

    sub-float/2addr v0, v1

    .line 513
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget v1, p0, Lcom/focus/launcher/LauncherActivity;->dragStartY:F

    sub-float/2addr p1, v1

    .line 514
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpg-float v0, v1, v0

    if-gez v0, :cond_2

    .line 515
    return-void

    .line 517
    :cond_2
    const/high16 v0, 0x42800000    # 64.0f

    invoke-static {p0, v0}, Lcom/focus/launcher/Ui;->dp(Landroid/content/Context;F)I

    move-result v0

    int-to-float v0, v0

    .line 518
    neg-float v1, v0

    cmpg-float v1, p1, v1

    const/4 v2, 0x1

    if-gez v1, :cond_3

    iget-boolean v1, p0, Lcom/focus/launcher/LauncherActivity;->searchMode:Z

    if-nez v1, :cond_3

    iget-object v1, p0, Lcom/focus/launcher/LauncherActivity;->pinnedScroll:Landroid/widget/ScrollView;

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->canScrollVertically(I)Z

    move-result v1

    if-nez v1, :cond_3

    .line 519
    invoke-direct {p0}, Lcom/focus/launcher/LauncherActivity;->enterSearch()V

    .line 520
    iput-boolean v2, p0, Lcom/focus/launcher/LauncherActivity;->dragHandled:Z

    goto :goto_0

    .line 521
    :cond_3
    cmpl-float p1, p1, v0

    if-lez p1, :cond_4

    iget-boolean p1, p0, Lcom/focus/launcher/LauncherActivity;->searchMode:Z

    if-eqz p1, :cond_4

    invoke-direct {p0}, Lcom/focus/launcher/LauncherActivity;->atSearchTop()Z

    move-result p1

    if-eqz p1, :cond_4

    .line 522
    invoke-direct {p0}, Lcom/focus/launcher/LauncherActivity;->exitSearch()V

    .line 523
    iput-boolean v2, p0, Lcom/focus/launcher/LauncherActivity;->dragHandled:Z

    goto :goto_0

    .line 528
    :pswitch_1
    const/4 p1, 0x0

    iput p1, p0, Lcom/focus/launcher/LauncherActivity;->dragStartX:F

    .line 529
    iput p1, p0, Lcom/focus/launcher/LauncherActivity;->dragStartY:F

    .line 530
    iput-boolean v1, p0, Lcom/focus/launcher/LauncherActivity;->dragHandled:Z

    .line 531
    goto :goto_0

    .line 504
    :pswitch_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/focus/launcher/LauncherActivity;->dragStartX:F

    .line 505
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lcom/focus/launcher/LauncherActivity;->dragStartY:F

    .line 506
    iput-boolean v1, p0, Lcom/focus/launcher/LauncherActivity;->dragHandled:Z

    .line 507
    nop

    .line 535
    :cond_4
    :goto_0
    return-void

    .line 500
    :cond_5
    :goto_1
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method private tryOpen(Lcom/focus/launcher/AppEntry;)V
    .locals 1

    .line 1086
    iget-object v0, p1, Lcom/focus/launcher/AppEntry;->packageName:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/focus/launcher/LauncherActivity;->isLockedNow(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1087
    new-instance v0, Lcom/focus/launcher/LauncherActivity$27;

    invoke-direct {v0, p0, p1}, Lcom/focus/launcher/LauncherActivity$27;-><init>(Lcom/focus/launcher/LauncherActivity;Lcom/focus/launcher/AppEntry;)V

    invoke-static {p0, p1, v0}, Lcom/focus/launcher/PinDialog;->show(Landroid/app/Activity;Lcom/focus/launcher/AppEntry;Ljava/lang/Runnable;)V

    .line 1093
    return-void

    .line 1095
    :cond_0
    invoke-direct {p0, p1}, Lcom/focus/launcher/LauncherActivity;->openApp(Lcom/focus/launcher/AppEntry;)V

    .line 1096
    return-void
.end method

.method private updateClock()V
    .locals 5

    .line 837
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    .line 838
    invoke-static {p0}, Lcom/focus/launcher/LocaleHelper;->locale(Landroid/content/Context;)Ljava/util/Locale;

    move-result-object v1

    .line 839
    invoke-static {p0}, Landroid/text/format/DateFormat;->is24HourFormat(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v2, "HH:mm"

    goto :goto_0

    :cond_0
    const-string v2, "h:mm"

    .line 840
    :goto_0
    iget-object v3, p0, Lcom/focus/launcher/LauncherActivity;->clock:Landroid/widget/TextView;

    new-instance v4, Ljava/text/SimpleDateFormat;

    invoke-direct {v4, v2, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    invoke-virtual {v4, v0}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 841
    const-string v2, "EEEEdMMMM"

    invoke-static {v1, v2}, Landroid/text/format/DateFormat;->getBestDateTimePattern(Ljava/util/Locale;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 842
    new-instance v3, Ljava/text/SimpleDateFormat;

    invoke-direct {v3, v2, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    invoke-virtual {v3, v0}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    .line 843
    iget-object v1, p0, Lcom/focus/launcher/LauncherActivity;->date:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 844
    return-void
.end method

.method private updateEmptyText()V
    .locals 5

    .line 1017
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->emptyView:Landroid/widget/TextView;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->list:Landroid/widget/ListView;

    if-nez v0, :cond_0

    goto :goto_4

    .line 1020
    :cond_0
    iget-boolean v0, p0, Lcom/focus/launcher/LauncherActivity;->searchMode:Z

    const/16 v1, 0x8

    if-eqz v0, :cond_4

    .line 1021
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->adapter:Lcom/focus/launcher/AppListAdapter;

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->adapter:Lcom/focus/launcher/AppListAdapter;

    invoke-virtual {v0}, Lcom/focus/launcher/AppListAdapter;->getCount()I

    move-result v0

    if-lez v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    move v0, v2

    .line 1022
    :goto_0
    iget-object v3, p0, Lcom/focus/launcher/LauncherActivity;->list:Landroid/widget/ListView;

    if-eqz v0, :cond_2

    move v4, v2

    goto :goto_1

    :cond_2
    move v4, v1

    :goto_1
    invoke-virtual {v3, v4}, Landroid/widget/ListView;->setVisibility(I)V

    .line 1023
    iget-object v3, p0, Lcom/focus/launcher/LauncherActivity;->emptyView:Landroid/widget/TextView;

    const v4, 0x7f090002

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(I)V

    .line 1024
    iget-object v3, p0, Lcom/focus/launcher/LauncherActivity;->emptyView:Landroid/widget/TextView;

    if-eqz v0, :cond_3

    goto :goto_2

    :cond_3
    move v1, v2

    :goto_2
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1025
    goto :goto_3

    .line 1026
    :cond_4
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->emptyView:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1028
    :goto_3
    return-void

    .line 1018
    :cond_5
    :goto_4
    return-void
.end method

.method private updateTaskResults()V
    .locals 2

    .line 1005
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->adapter:Lcom/focus/launcher/AppListAdapter;

    if-nez v0, :cond_0

    .line 1006
    return-void

    .line 1008
    :cond_0
    iget-boolean v0, p0, Lcom/focus/launcher/LauncherActivity;->searchMode:Z

    if-eqz v0, :cond_1

    invoke-static {p0}, Lcom/focus/launcher/Prefs;->searchTasks(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->search:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->length()I

    move-result v0

    if-lez v0, :cond_1

    .line 1009
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->adapter:Lcom/focus/launcher/AppListAdapter;

    iget-object v1, p0, Lcom/focus/launcher/LauncherActivity;->search:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/focus/launcher/TasksStore;->search(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/focus/launcher/AppListAdapter;->setTasks(Ljava/util/List;)V

    goto :goto_0

    .line 1011
    :cond_1
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->adapter:Lcom/focus/launcher/AppListAdapter;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/focus/launcher/AppListAdapter;->setTasks(Ljava/util/List;)V

    .line 1013
    :goto_0
    invoke-direct {p0}, Lcom/focus/launcher/LauncherActivity;->updateEmptyText()V

    .line 1014
    return-void
.end method

.method private updateWeatherUi()V
    .locals 4

    .line 879
    invoke-static {p0}, Lcom/focus/launcher/Prefs;->weatherEnabled(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lcom/focus/launcher/Prefs;->weatherPlace(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v1

    .line 880
    :goto_0
    invoke-static {p0}, Lcom/focus/launcher/Prefs;->showHeader(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_4

    if-nez v0, :cond_1

    goto :goto_3

    .line 884
    :cond_1
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->weatherChip:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 885
    invoke-static {p0}, Lcom/focus/launcher/Prefs;->weatherTemp(Landroid/content/Context;)F

    move-result v0

    .line 886
    iget-object v1, p0, Lcom/focus/launcher/LauncherActivity;->weatherTemp:Landroid/widget/TextView;

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v2

    if-eqz v2, :cond_2

    const v0, 0x7f0900bd

    invoke-virtual {p0, v0}, Lcom/focus/launcher/LauncherActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_2
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    :goto_1
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 887
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->weatherIcon:Lcom/focus/launcher/WeatherIconView;

    invoke-static {p0}, Lcom/focus/launcher/Prefs;->weatherCode(Landroid/content/Context;)I

    move-result v1

    invoke-static {p0}, Lcom/focus/launcher/Prefs;->weatherIsDay(Landroid/content/Context;)Z

    move-result v2

    invoke-static {p0}, Lcom/focus/launcher/Ui;->accent(Landroid/content/Context;)I

    move-result v3

    invoke-virtual {v0, v1, v2, v3}, Lcom/focus/launcher/WeatherIconView;->setWeather(IZI)V

    .line 888
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->weatherChip:Landroid/view/View;

    invoke-static {p0}, Lcom/focus/launcher/Prefs;->weatherOk(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_3

    const/high16 v1, 0x3f800000    # 1.0f

    goto :goto_2

    :cond_3
    const v1, 0x3f0ccccd    # 0.55f

    :goto_2
    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 889
    return-void

    .line 881
    :cond_4
    :goto_3
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->weatherChip:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 882
    return-void
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 0

    .line 134
    invoke-static {p1}, Lcom/focus/launcher/LocaleHelper;->wrap(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/app/Activity;->attachBaseContext(Landroid/content/Context;)V

    .line 135
    return-void
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 491
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->touchGestures:Landroid/view/GestureDetector;

    if-eqz v0, :cond_0

    .line 492
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->touchGestures:Landroid/view/GestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 494
    :cond_0
    invoke-direct {p0, p1}, Lcom/focus/launcher/LauncherActivity;->trackDrag(Landroid/view/MotionEvent;)V

    .line 495
    invoke-super {p0, p1}, Landroid/app/Activity;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method haptic(Landroid/view/View;Z)V
    .locals 1

    .line 1320
    invoke-static {p0}, Lcom/focus/launcher/Prefs;->haptics(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1321
    if-eqz p2, :cond_0

    const/4 p2, 0x0

    goto :goto_0

    :cond_0
    const/4 p2, 0x3

    :goto_0
    invoke-virtual {p1, p2}, Landroid/view/View;->performHapticFeedback(I)Z

    .line 1323
    :cond_1
    return-void
.end method

.method public onBackPressed()V
    .locals 2

    .line 476
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->pager:Lcom/focus/launcher/SnapPager;

    invoke-virtual {v0}, Lcom/focus/launcher/SnapPager;->getCurrentPage()I

    move-result v0

    if-eqz v0, :cond_0

    .line 477
    invoke-direct {p0}, Lcom/focus/launcher/LauncherActivity;->goHome()V

    .line 478
    return-void

    .line 480
    :cond_0
    iget-boolean v0, p0, Lcom/focus/launcher/LauncherActivity;->searchMode:Z

    if-eqz v0, :cond_2

    .line 481
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->search:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->length()I

    move-result v0

    if-lez v0, :cond_1

    .line 482
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->search:Landroid/widget/EditText;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 483
    return-void

    .line 485
    :cond_1
    invoke-direct {p0}, Lcom/focus/launcher/LauncherActivity;->exitSearch()V

    .line 487
    :cond_2
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 139
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 140
    const p1, 0x7f050001

    invoke-virtual {p0, p1}, Lcom/focus/launcher/LauncherActivity;->setContentView(I)V

    .line 142
    const p1, 0x7f0d0007

    invoke-virtual {p0, p1}, Lcom/focus/launcher/LauncherActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/focus/launcher/SnapPager;

    iput-object p1, p0, Lcom/focus/launcher/LauncherActivity;->pager:Lcom/focus/launcher/SnapPager;

    .line 144
    invoke-static {p0}, Lcom/focus/launcher/LocaleHelper;->code(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/focus/launcher/LauncherActivity;->createdLocale:Ljava/lang/String;

    .line 146
    const p1, 0x7f0d0050

    invoke-virtual {p0, p1}, Lcom/focus/launcher/LauncherActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/focus/launcher/LauncherActivity;->header:Landroid/view/View;

    .line 147
    const p1, 0x7f0d0051

    invoke-virtual {p0, p1}, Lcom/focus/launcher/LauncherActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/focus/launcher/LauncherActivity;->clock:Landroid/widget/TextView;

    .line 148
    const p1, 0x7f0d0056

    invoke-virtual {p0, p1}, Lcom/focus/launcher/LauncherActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/focus/launcher/LauncherActivity;->clockBar:Landroid/view/View;

    .line 149
    const p1, 0x7f0d0059

    invoke-virtual {p0, p1}, Lcom/focus/launcher/LauncherActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/focus/launcher/LauncherActivity;->date:Landroid/widget/TextView;

    .line 150
    const p1, 0x7f0d005a

    invoke-virtual {p0, p1}, Lcom/focus/launcher/LauncherActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/focus/launcher/LauncherActivity;->screenRow:Landroid/widget/LinearLayout;

    .line 151
    const p1, 0x7f0d005b

    invoke-virtual {p0, p1}, Lcom/focus/launcher/LauncherActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/focus/launcher/LauncherActivity;->screenLabel:Landroid/widget/TextView;

    .line 152
    const p1, 0x7f0d005c

    invoke-virtual {p0, p1}, Lcom/focus/launcher/LauncherActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/focus/launcher/LauncherActivity;->screenTime:Landroid/widget/TextView;

    .line 153
    const p1, 0x7f0d005e

    invoke-virtual {p0, p1}, Lcom/focus/launcher/LauncherActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcom/focus/launcher/LauncherActivity;->search:Landroid/widget/EditText;

    .line 154
    iget-object p1, p0, Lcom/focus/launcher/LauncherActivity;->search:Landroid/widget/EditText;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setRevealOnFocusHint(Z)V

    .line 155
    const p1, 0x7f0d005f

    invoke-virtual {p0, p1}, Lcom/focus/launcher/LauncherActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/focus/launcher/LauncherActivity;->searchDivider:Landroid/view/View;

    .line 156
    const p1, 0x7f0d0061

    invoke-virtual {p0, p1}, Lcom/focus/launcher/LauncherActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/focus/launcher/LauncherActivity;->searchUnderline:Landroid/view/View;

    .line 157
    const p1, 0x7f0d0062

    invoke-virtual {p0, p1}, Lcom/focus/launcher/LauncherActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ScrollView;

    iput-object p1, p0, Lcom/focus/launcher/LauncherActivity;->pinnedScroll:Landroid/widget/ScrollView;

    .line 158
    const p1, 0x7f0d0063

    invoke-virtual {p0, p1}, Lcom/focus/launcher/LauncherActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/focus/launcher/LauncherActivity;->pinnedList:Landroid/widget/LinearLayout;

    .line 159
    const p1, 0x7f0d0064

    invoke-virtual {p0, p1}, Lcom/focus/launcher/LauncherActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ListView;

    iput-object p1, p0, Lcom/focus/launcher/LauncherActivity;->list:Landroid/widget/ListView;

    .line 160
    const p1, 0x7f0d0065

    invoke-virtual {p0, p1}, Lcom/focus/launcher/LauncherActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/focus/launcher/LauncherActivity;->emptyView:Landroid/widget/TextView;

    .line 161
    iget-object p1, p0, Lcom/focus/launcher/LauncherActivity;->emptyView:Landroid/widget/TextView;

    invoke-static {p0}, Lcom/focus/launcher/Ui;->regular(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 163
    const p1, 0x7f0d0057

    invoke-virtual {p0, p1}, Lcom/focus/launcher/LauncherActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/focus/launcher/LauncherActivity;->dateRow:Landroid/view/View;

    .line 164
    const p1, 0x7f0d0058

    invoke-virtual {p0, p1}, Lcom/focus/launcher/LauncherActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/focus/launcher/LauncherActivity;->dateDot:Landroid/view/View;

    .line 165
    const p1, 0x7f0d005d

    invoke-virtual {p0, p1}, Lcom/focus/launcher/LauncherActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/focus/launcher/LauncherActivity;->headerRule:Landroid/view/View;

    .line 166
    const p1, 0x7f0d0052

    invoke-virtual {p0, p1}, Lcom/focus/launcher/LauncherActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/focus/launcher/LauncherActivity;->weatherChip:Landroid/view/View;

    .line 167
    const p1, 0x7f0d0053

    invoke-virtual {p0, p1}, Lcom/focus/launcher/LauncherActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/focus/launcher/WeatherIconView;

    iput-object p1, p0, Lcom/focus/launcher/LauncherActivity;->weatherIcon:Lcom/focus/launcher/WeatherIconView;

    .line 168
    const p1, 0x7f0d0054

    invoke-virtual {p0, p1}, Lcom/focus/launcher/LauncherActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/focus/launcher/LauncherActivity;->weatherTemp:Landroid/widget/TextView;

    .line 169
    const p1, 0x7f0d0055

    invoke-virtual {p0, p1}, Lcom/focus/launcher/LauncherActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/focus/launcher/LauncherActivity;->weatherDegree:Landroid/widget/TextView;

    .line 170
    iget-object p1, p0, Lcom/focus/launcher/LauncherActivity;->weatherChip:Landroid/view/View;

    new-instance v0, Lcom/focus/launcher/LauncherActivity$3;

    invoke-direct {v0, p0}, Lcom/focus/launcher/LauncherActivity$3;-><init>(Lcom/focus/launcher/LauncherActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 178
    invoke-direct {p0}, Lcom/focus/launcher/LauncherActivity;->setupTools()V

    .line 179
    invoke-direct {p0}, Lcom/focus/launcher/LauncherActivity;->setupHome()V

    .line 180
    invoke-direct {p0}, Lcom/focus/launcher/LauncherActivity;->setupPager()V

    .line 181
    invoke-direct {p0}, Lcom/focus/launcher/LauncherActivity;->registerPackageReceiver()V

    .line 182
    invoke-direct {p0}, Lcom/focus/launcher/LauncherActivity;->maybeShowFirstRun()V

    invoke-direct {p0}, Lcom/focus/launcher/LauncherActivity;->maybeMigrateCredential()V

    .line 183
    return-void
.end method

.method private maybeMigrateCredential()V
    .locals 3

    invoke-static {p0}, Lcom/focus/launcher/PinManager;->hasPin(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_done

    invoke-static {p0}, Lcom/focus/launcher/Prefs;->passwordMigrated(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_done

    invoke-static {p0}, Lcom/focus/launcher/Prefs;->migrationPrompted(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_done

    :cond_prompt
    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/focus/launcher/Prefs;->setMigrationPrompted(Landroid/content/Context;Z)V

    const/4 v0, 0x2

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/focus/launcher/PinActivity;->createIntent(Landroid/content/Context;ILjava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/focus/launcher/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    :cond_done
    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 450
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 451
    invoke-direct {p0}, Lcom/focus/launcher/LauncherActivity;->stopDrawerAnimation()V

    .line 452
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->clockHandler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 453
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->packageReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_0

    .line 455
    :try_start_0
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->packageReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Lcom/focus/launcher/LauncherActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 457
    goto :goto_0

    .line 456
    :catch_0
    move-exception v0

    .line 458
    :goto_0
    iput-object v1, p0, Lcom/focus/launcher/LauncherActivity;->packageReceiver:Landroid/content/BroadcastReceiver;

    .line 460
    :cond_0
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->executor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 461
    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 2

    .line 465
    invoke-super {p0, p1}, Landroid/app/Activity;->onNewIntent(Landroid/content/Intent;)V

    .line 466
    if-eqz p1, :cond_0

    const-string v0, "open_tools"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 467
    iget-object p1, p0, Lcom/focus/launcher/LauncherActivity;->pager:Lcom/focus/launcher/SnapPager;

    const/4 v0, 0x1

    invoke-virtual {p1, v0, v0}, Lcom/focus/launcher/SnapPager;->goToPage(IZ)V

    goto :goto_0

    .line 469
    :cond_0
    invoke-direct {p0}, Lcom/focus/launcher/LauncherActivity;->goHome()V

    .line 471
    :goto_0
    invoke-direct {p0}, Lcom/focus/launcher/LauncherActivity;->refresh()V

    .line 472
    return-void
.end method

.method protected onResume()V
    .locals 4

    .line 396
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 397
    invoke-static {p0}, Lcom/focus/launcher/LocaleHelper;->code(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/focus/launcher/LauncherActivity;->createdLocale:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 398
    invoke-virtual {p0}, Lcom/focus/launcher/LauncherActivity;->recreate()V

    .line 399
    return-void

    .line 401
    :cond_0
    invoke-direct {p0}, Lcom/focus/launcher/LauncherActivity;->applyFullscreen()V

    .line 402
    invoke-direct {p0}, Lcom/focus/launcher/LauncherActivity;->applyAppearance()V

    .line 403
    invoke-static {}, Lcom/focus/launcher/LockSession;->lockAll()V

    .line 404
    invoke-static {p0}, Lcom/focus/launcher/SystemLock;->onLauncherResumed(Landroid/content/Context;)V

    .line 405
    invoke-static {p0}, Lcom/focus/launcher/Prefs;->appLockEnabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 406
    invoke-static {p0}, Lcom/focus/launcher/AppLockService;->start(Landroid/content/Context;)V

    .line 408
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/focus/launcher/LauncherActivity;->lastRefresh:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x5dc

    cmp-long v0, v0, v2

    if-lez v0, :cond_2

    .line 409
    invoke-direct {p0}, Lcom/focus/launcher/LauncherActivity;->refresh()V

    .line 411
    :cond_2
    invoke-direct {p0}, Lcom/focus/launcher/LauncherActivity;->refreshWellbeing()V

    .line 412
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/focus/launcher/LauncherActivity;->refreshWeather(Z)V

    .line 413
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->toolsController:Lcom/focus/launcher/ToolsController;

    if-eqz v0, :cond_3

    .line 414
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->toolsController:Lcom/focus/launcher/ToolsController;

    invoke-virtual {v0}, Lcom/focus/launcher/ToolsController;->refreshTools()V

    .line 416
    :cond_3
    iget-boolean v0, p0, Lcom/focus/launcher/LauncherActivity;->searchMode:Z

    if-nez v0, :cond_4

    .line 417
    invoke-direct {p0}, Lcom/focus/launcher/LauncherActivity;->animateHeaderIn()V

    .line 419
    :cond_4
    return-void
.end method

.method protected onStart()V
    .locals 2

    .line 423
    invoke-super {p0}, Landroid/app/Activity;->onStart()V

    .line 424
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->clockHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/focus/launcher/LauncherActivity;->clockRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 425
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->clockHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/focus/launcher/LauncherActivity;->wellbeingRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 426
    return-void
.end method

.method protected onStop()V
    .locals 2

    .line 430
    invoke-super {p0}, Landroid/app/Activity;->onStop()V

    .line 431
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->clockHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/focus/launcher/LauncherActivity;->clockRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 432
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->clockHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/focus/launcher/LauncherActivity;->wellbeingRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 433
    invoke-direct {p0}, Lcom/focus/launcher/LauncherActivity;->settleDrawerAnimation()V

    .line 434
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->header:Landroid/view/View;

    if-eqz v0, :cond_0

    .line 435
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->header:Landroid/view/View;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 436
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity;->header:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationY(F)V

    .line 438
    :cond_0
    return-void
.end method

.method onToolsContentChanged()V
    .locals 1

    .line 1031
    iget-boolean v0, p0, Lcom/focus/launcher/LauncherActivity;->searchMode:Z

    if-eqz v0, :cond_0

    .line 1032
    invoke-direct {p0}, Lcom/focus/launcher/LauncherActivity;->updateTaskResults()V

    .line 1034
    :cond_0
    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 0

    .line 442
    invoke-super {p0, p1}, Landroid/app/Activity;->onWindowFocusChanged(Z)V

    .line 443
    if-eqz p1, :cond_0

    .line 444
    invoke-direct {p0}, Lcom/focus/launcher/LauncherActivity;->applyFullscreen()V

    .line 446
    :cond_0
    return-void
.end method
