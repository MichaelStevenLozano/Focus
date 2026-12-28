.class public final Lcom/focus/launcher/WidgetsTool;
.super Ljava/lang/Object;
.source "WidgetsTool.java"

# interfaces
.implements Lcom/focus/launcher/Tool;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/focus/launcher/WidgetsTool$WidgetEntry;,
        Lcom/focus/launcher/WidgetsTool$ProgressCallback;
    }
.end annotation


# static fields
.field private static final DEFAULT_CORNER_DP:I = 0x14

.field private static final FULL_WIDTH:I = 0x6

.field private static final HOST_ID:I = 0x466f6375

.field private static final MAX_CORNER_DP:I = 0x30

.field private static final MAX_HEIGHT_DP:I = 0x384

.field private static final MIN_HEIGHT_DP:I = 0x3c

.field private static final MIN_WIDTH_DP:I = 0x78

.field private static final ROW_HEIGHT_DP:I = 0x52

.field private static final WIDGET_GAP_DP:I = 0x8

.field private static final WIDTH_KEYS:[Ljava/lang/String;

.field private static final WIDTH_VALUES:[I

.field private static activeTool:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/focus/launcher/WidgetsTool;",
            ">;"
        }
    .end annotation
.end field

.field private static sharedHost:Lcom/focus/launcher/FocusWidgetHost;


# instance fields
.field private activity:Landroid/app/Activity;

.field private emptyView:Landroid/widget/TextView;

.field private final entries:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/Integer;",
            "Lcom/focus/launcher/WidgetsTool$WidgetEntry;",
            ">;"
        }
    .end annotation
.end field

.field private lastLayoutKey:Ljava/lang/String;

.field private lastRootWidthPx:I

.field private onChanged:Ljava/lang/Runnable;

.field private pageShown:Z

.field private refreshPending:Z

.field private refreshing:Z

.field private root:Landroid/widget/LinearLayout;

.field private widgetList:Landroid/widget/LinearLayout;

.field private widgetManager:Landroid/appwidget/AppWidgetManager;


# direct methods
.method public static synthetic $r8$lambda$WiVwNRVjh1tUGaXPeOLog62j0Fg(Lcom/focus/launcher/WidgetsTool;)V
    .registers 1

    invoke-direct {p0}, Lcom/focus/launcher/WidgetsTool;->syncLayout()V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 4

    .line 49
    const/4 v0, 0x3

    const/4 v1, 0x2

    const/4 v2, 0x6

    const/4 v3, 0x4

    filled-new-array {v2, v3, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/focus/launcher/WidgetsTool;->WIDTH_VALUES:[I

    .line 50
    const-string v0, "widgets_width_half"

    const-string v1, "widgets_width_third"

    const-string v2, "widgets_width_full"

    const-string v3, "widgets_width_twothirds"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/focus/launcher/WidgetsTool;->WIDTH_KEYS:[Ljava/lang/String;

    .line 55
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/focus/launcher/WidgetsTool;->activeTool:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 67
    const-string v0, ""

    iput-object v0, p0, Lcom/focus/launcher/WidgetsTool;->lastLayoutKey:Ljava/lang/String;

    .line 68
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/focus/launcher/WidgetsTool;->entries:Ljava/util/LinkedHashMap;

    return-void
.end method

.method private addSheetOption(Landroid/widget/LinearLayout;Ljava/lang/String;IZLandroid/view/View$OnClickListener;)V
    .registers 6

    .line 716
    invoke-direct {p0, p2, p3, p4, p5}, Lcom/focus/launcher/WidgetsTool;->sheetOption(Ljava/lang/String;IZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object p2

    invoke-static {}, Lcom/focus/launcher/WidgetsTool;->fullWidth()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p3

    invoke-virtual {p1, p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 717
    return-void
.end method

.method static allocateId(Landroid/content/Context;)I
    .registers 1

    .line 95
    invoke-static {p0}, Lcom/focus/launcher/WidgetsTool;->host(Landroid/content/Context;)Lcom/focus/launcher/FocusWidgetHost;

    move-result-object p0

    invoke-virtual {p0}, Lcom/focus/launcher/FocusWidgetHost;->allocateAppWidgetId()I

    move-result p0

    return p0
.end method

.method private applyCornerRadius(Landroid/appwidget/AppWidgetHostView;I)V
    .registers 4

    .line 582
    if-eqz p1, :cond_30

    iget-object v0, p0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    if-nez v0, :cond_7

    goto :goto_30

    .line 585
    :cond_7
    if-gtz p2, :cond_18

    .line 587
    const/4 p2, 0x0

    :try_start_a
    invoke-virtual {p1, p2}, Landroid/appwidget/AppWidgetHostView;->setClipToOutline(Z)V

    .line 588
    sget-object p2, Landroid/view/ViewOutlineProvider;->BACKGROUND:Landroid/view/ViewOutlineProvider;

    invoke-virtual {p1, p2}, Landroid/appwidget/AppWidgetHostView;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    .line 589
    invoke-virtual {p1}, Landroid/appwidget/AppWidgetHostView;->invalidateOutline()V
    :try_end_15
    .catchall {:try_start_a .. :try_end_15} :catchall_16

    .line 591
    goto :goto_17

    .line 590
    :catchall_16
    move-exception p1

    .line 592
    :goto_17
    return-void

    .line 594
    :cond_18
    int-to-float p2, p2

    invoke-direct {p0, p2}, Lcom/focus/launcher/WidgetsTool;->dp(F)I

    move-result p2

    int-to-float p2, p2

    .line 596
    :try_start_1e
    new-instance v0, Lcom/focus/launcher/WidgetsTool$1;

    invoke-direct {v0, p0, p2}, Lcom/focus/launcher/WidgetsTool$1;-><init>(Lcom/focus/launcher/WidgetsTool;F)V

    invoke-virtual {p1, v0}, Landroid/appwidget/AppWidgetHostView;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    .line 608
    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/appwidget/AppWidgetHostView;->setClipToOutline(Z)V

    .line 609
    invoke-virtual {p1}, Landroid/appwidget/AppWidgetHostView;->invalidateOutline()V
    :try_end_2d
    .catchall {:try_start_1e .. :try_end_2d} :catchall_2e

    .line 611
    goto :goto_2f

    .line 610
    :catchall_2e
    move-exception p1

    .line 612
    :goto_2f
    return-void

    .line 583
    :cond_30
    :goto_30
    return-void
.end method

.method private applyEntrySize(Lcom/focus/launcher/WidgetsTool$WidgetEntry;ILandroid/appwidget/AppWidgetProviderInfo;)V
    .registers 9

    .line 529
    iget-object v0, p0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    if-eqz v0, :cond_f6

    if-eqz p1, :cond_f6

    iget-object v0, p1, Lcom/focus/launcher/WidgetsTool$WidgetEntry;->hostView:Landroid/appwidget/AppWidgetHostView;

    if-nez v0, :cond_c

    goto/16 :goto_f6

    .line 532
    :cond_c
    if-eqz p3, :cond_f

    goto :goto_11

    :cond_f
    iget-object p3, p1, Lcom/focus/launcher/WidgetsTool$WidgetEntry;->info:Landroid/appwidget/AppWidgetProviderInfo;

    :goto_11
    invoke-direct {p0, p3}, Lcom/focus/launcher/WidgetsTool;->autoHeightDp(Landroid/appwidget/AppWidgetProviderInfo;)I

    move-result p3

    .line 533
    iget-object v0, p0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    invoke-static {v0, p2}, Lcom/focus/launcher/WidgetsStore;->height(Landroid/content/Context;I)I

    move-result v0

    .line 534
    if-lez v0, :cond_1e

    move p3, v0

    :cond_1e
    const/16 v0, 0x384

    invoke-static {p3, v0}, Ljava/lang/Math;->min(II)I

    move-result p3

    const/16 v0, 0x3c

    invoke-static {v0, p3}, Ljava/lang/Math;->max(II)I

    move-result p3

    .line 535
    int-to-float p3, p3

    invoke-direct {p0, p3}, Lcom/focus/launcher/WidgetsTool;->dp(F)I

    move-result p3

    .line 537
    iget-object v0, p1, Lcom/focus/launcher/WidgetsTool$WidgetEntry;->hostView:Landroid/appwidget/AppWidgetHostView;

    invoke-virtual {v0}, Landroid/appwidget/AppWidgetHostView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 538
    instance-of v1, v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    if-nez v1, :cond_45

    .line 539
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, v2, p3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 540
    iget-object v1, p1, Lcom/focus/launcher/WidgetsTool$WidgetEntry;->hostView:Landroid/appwidget/AppWidgetHostView;

    invoke-virtual {v1, v0}, Landroid/appwidget/AppWidgetHostView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_56

    .line 541
    :cond_45
    iget v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-ne v1, v2, :cond_4d

    iget v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-eq v1, p3, :cond_56

    .line 542
    :cond_4d
    iput v2, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 543
    iput p3, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 544
    iget-object v1, p1, Lcom/focus/launcher/WidgetsTool$WidgetEntry;->hostView:Landroid/appwidget/AppWidgetHostView;

    invoke-virtual {v1, v0}, Landroid/appwidget/AppWidgetHostView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 547
    :cond_56
    :goto_56
    iget v0, p1, Lcom/focus/launcher/WidgetsTool$WidgetEntry;->widthPx:I

    .line 548
    const/4 v1, 0x1

    if-gtz v0, :cond_91

    .line 549
    invoke-direct {p0}, Lcom/focus/launcher/WidgetsTool;->getAvailableWidthPx()I

    move-result v0

    .line 550
    iget-object v2, p0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    invoke-static {v2, p2}, Lcom/focus/launcher/WidgetsStore;->customWidthDp(Landroid/content/Context;I)I

    move-result v2

    .line 551
    if-lez v2, :cond_7b

    .line 552
    const/high16 v3, 0x42f00000    # 120.0f

    invoke-direct {p0, v3}, Lcom/focus/launcher/WidgetsTool;->dp(F)I

    move-result v3

    int-to-float v2, v2

    invoke-direct {p0, v2}, Lcom/focus/launcher/WidgetsTool;->dp(F)I

    move-result v2

    invoke-static {v2, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    goto :goto_8b

    .line 554
    :cond_7b
    int-to-float v0, v0

    iget-object v2, p0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    invoke-static {v2, p2}, Lcom/focus/launcher/WidgetsStore;->widthNum(Landroid/content/Context;I)I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x40c00000    # 6.0f

    div-float/2addr v2, v3

    mul-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 556
    :goto_8b
    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 557
    iput v0, p1, Lcom/focus/launcher/WidgetsTool$WidgetEntry;->widthPx:I

    .line 560
    :cond_91
    iget-object v2, p0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    .line 561
    const/4 v3, 0x0

    cmpg-float v3, v2, v3

    if-gtz v3, :cond_a4

    .line 562
    const/high16 v2, 0x3f800000    # 1.0f

    .line 564
    :cond_a4
    int-to-float v3, v0

    div-float/2addr v3, v2

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 565
    int-to-float v4, p3

    div-float/2addr v4, v2

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 566
    iget v2, p1, Lcom/focus/launcher/WidgetsTool$WidgetEntry;->appliedWidthPx:I

    if-ne v2, v0, :cond_c0

    iget v2, p1, Lcom/focus/launcher/WidgetsTool$WidgetEntry;->appliedHeightPx:I

    if-eq v2, p3, :cond_ce

    .line 567
    :cond_c0
    iput v0, p1, Lcom/focus/launcher/WidgetsTool$WidgetEntry;->appliedWidthPx:I

    .line 568
    iput p3, p1, Lcom/focus/launcher/WidgetsTool$WidgetEntry;->appliedHeightPx:I

    .line 569
    iget-object p3, p1, Lcom/focus/launcher/WidgetsTool$WidgetEntry;->hostView:Landroid/appwidget/AppWidgetHostView;

    invoke-direct {p0, p3, p2, v3, v1}, Lcom/focus/launcher/WidgetsTool;->applyWidgetOptions(Landroid/appwidget/AppWidgetHostView;III)V

    .line 570
    iget-object p3, p1, Lcom/focus/launcher/WidgetsTool$WidgetEntry;->hostView:Landroid/appwidget/AppWidgetHostView;

    invoke-virtual {p3}, Landroid/appwidget/AppWidgetHostView;->requestLayout()V

    .line 573
    :cond_ce
    iget-object p3, p0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    invoke-static {p3, p2}, Lcom/focus/launcher/WidgetsStore;->cornerRadius(Landroid/content/Context;I)I

    move-result p2

    const/16 p3, 0x30

    invoke-static {p2, p3}, Ljava/lang/Math;->min(II)I

    move-result p2

    const/4 p3, 0x0

    invoke-static {p3, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 574
    iget p3, p1, Lcom/focus/launcher/WidgetsTool$WidgetEntry;->appliedRadiusDp:I

    if-eq p3, p2, :cond_f5

    .line 575
    iput p2, p1, Lcom/focus/launcher/WidgetsTool$WidgetEntry;->appliedRadiusDp:I

    .line 576
    iget-object p3, p1, Lcom/focus/launcher/WidgetsTool$WidgetEntry;->wrapper:Lcom/focus/launcher/WidgetLongPressLayout;

    int-to-float v0, p2

    invoke-direct {p0, v0}, Lcom/focus/launcher/WidgetsTool;->dp(F)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p3, v0}, Lcom/focus/launcher/WidgetLongPressLayout;->setCornerRadius(F)V

    .line 577
    iget-object p1, p1, Lcom/focus/launcher/WidgetsTool$WidgetEntry;->hostView:Landroid/appwidget/AppWidgetHostView;

    invoke-direct {p0, p1, p2}, Lcom/focus/launcher/WidgetsTool;->applyCornerRadius(Landroid/appwidget/AppWidgetHostView;I)V

    .line 579
    :cond_f5
    return-void

    .line 530
    :cond_f6
    :goto_f6
    return-void
.end method

.method private applyWidgetOptions(Landroid/appwidget/AppWidgetHostView;III)V
    .registers 12

    .line 615
    if-eqz p1, :cond_38

    iget-object v0, p0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    if-nez v0, :cond_7

    goto :goto_38

    .line 618
    :cond_7
    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    .line 619
    const-string v0, "appWidgetMinWidth"

    invoke-virtual {v2, v0, p3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 620
    const-string v0, "appWidgetMaxWidth"

    invoke-virtual {v2, v0, p3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 621
    const-string v0, "appWidgetMinHeight"

    invoke-virtual {v2, v0, p4}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 622
    const-string v0, "appWidgetMaxHeight"

    invoke-virtual {v2, v0, p4}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 623
    const-string v0, "appWidgetCategory"

    const/4 v1, 0x1

    invoke-virtual {v2, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 625
    move v5, p3

    move v6, p4

    move-object v1, p1

    move v3, p3

    move v4, p4

    :try_start_2b
    invoke-virtual/range {v1 .. v6}, Landroid/appwidget/AppWidgetHostView;->updateAppWidgetSize(Landroid/os/Bundle;IIII)V
    :try_end_2e
    .catchall {:try_start_2b .. :try_end_2e} :catchall_2f

    .line 631
    goto :goto_37

    .line 626
    :catchall_2f
    move-exception v0

    .line 628
    :try_start_30
    iget-object p1, p0, Lcom/focus/launcher/WidgetsTool;->widgetManager:Landroid/appwidget/AppWidgetManager;

    invoke-virtual {p1, p2, v2}, Landroid/appwidget/AppWidgetManager;->updateAppWidgetOptions(ILandroid/os/Bundle;)V
    :try_end_35
    .catchall {:try_start_30 .. :try_end_35} :catchall_36

    .line 630
    goto :goto_37

    .line 629
    :catchall_36
    move-exception v0

    .line 632
    :goto_37
    return-void

    .line 616
    :cond_38
    :goto_38
    return-void
.end method

.method private autoHeightDp(Landroid/appwidget/AppWidgetProviderInfo;)I
    .registers 5

    .line 496
    if-nez p1, :cond_5

    .line 497
    const/16 p1, 0xa4

    return p1

    .line 499
    :cond_5
    nop

    .line 500
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    const/16 v2, 0xa

    if-lt v0, v1, :cond_19

    iget v0, p1, Landroid/appwidget/AppWidgetProviderInfo;->targetCellHeight:I

    if-lez v0, :cond_19

    iget v0, p1, Landroid/appwidget/AppWidgetProviderInfo;->targetCellHeight:I

    if-gt v0, v2, :cond_19

    .line 501
    iget v0, p1, Landroid/appwidget/AppWidgetProviderInfo;->targetCellHeight:I

    goto :goto_1a

    .line 503
    :cond_19
    const/4 v0, 0x0

    :goto_1a
    if-gtz v0, :cond_28

    .line 504
    iget-object v0, p0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    iget v1, p1, Landroid/appwidget/AppWidgetProviderInfo;->minHeight:I

    invoke-static {v0, v1}, Lcom/focus/launcher/WidgetsTool;->rawToDp(Landroid/content/Context;I)I

    move-result v0

    invoke-static {v0}, Lcom/focus/launcher/WidgetsTool;->rowsFromHeightDp(I)I

    move-result v0

    .line 506
    :cond_28
    if-gtz v0, :cond_36

    .line 507
    iget-object v0, p0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    iget v1, p1, Landroid/appwidget/AppWidgetProviderInfo;->minResizeHeight:I

    invoke-static {v0, v1}, Lcom/focus/launcher/WidgetsTool;->rawToDp(Landroid/content/Context;I)I

    move-result v0

    invoke-static {v0}, Lcom/focus/launcher/WidgetsTool;->rowsFromHeightDp(I)I

    move-result v0

    .line 509
    :cond_36
    if-gtz v0, :cond_39

    .line 510
    const/4 v0, 0x2

    .line 512
    :cond_39
    const/4 v1, 0x1

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 513
    mul-int/lit8 v0, v0, 0x52

    .line 514
    iget-object v1, p0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    iget v2, p1, Landroid/appwidget/AppWidgetProviderInfo;->minHeight:I

    if-lez v2, :cond_4d

    iget p1, p1, Landroid/appwidget/AppWidgetProviderInfo;->minHeight:I

    goto :goto_4f

    :cond_4d
    iget p1, p1, Landroid/appwidget/AppWidgetProviderInfo;->minResizeHeight:I

    :goto_4f
    invoke-static {v1, p1}, Lcom/focus/launcher/WidgetsTool;->rawToDp(Landroid/content/Context;I)I

    move-result p1

    .line 515
    if-lez p1, :cond_5b

    .line 516
    add-int/lit8 p1, p1, 0x10

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 518
    :cond_5b
    const/16 p1, 0x384

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/16 v0, 0x3c

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    return p1
.end method

.method private buildLayoutKey(Ljava/util/List;I)Ljava/lang/String;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;I)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 351
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    .line 352
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_45

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 353
    const/16 v1, 0x7c

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 354
    const/16 v2, 0x3a

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    invoke-static {v3, v0}, Lcom/focus/launcher/WidgetsStore;->widthNum(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 355
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    invoke-static {v2, v0}, Lcom/focus/launcher/WidgetsStore;->customWidthDp(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 356
    goto :goto_d

    .line 357
    :cond_45
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private color(I)I
    .registers 3

    .line 1061
    iget-object v0, p0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    invoke-virtual {v0, p1}, Landroid/app/Activity;->getColor(I)I

    move-result p1

    return p1
.end method

.method private createEntry(ILandroid/appwidget/AppWidgetProviderInfo;)Lcom/focus/launcher/WidgetsTool$WidgetEntry;
    .registers 9

    .line 459
    new-instance v0, Lcom/focus/launcher/WidgetsTool$WidgetEntry;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/focus/launcher/WidgetsTool$WidgetEntry;-><init>(Lcom/focus/launcher/WidgetsTool$1;)V

    .line 460
    invoke-direct {p0, p2}, Lcom/focus/launcher/WidgetsTool;->labelFor(Landroid/appwidget/AppWidgetProviderInfo;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/focus/launcher/WidgetsTool$WidgetEntry;->label:Ljava/lang/String;

    .line 461
    iput-object p2, v0, Lcom/focus/launcher/WidgetsTool$WidgetEntry;->info:Landroid/appwidget/AppWidgetProviderInfo;

    .line 462
    new-instance v2, Lcom/focus/launcher/WidgetLongPressLayout;

    iget-object v3, p0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    new-instance v4, Lcom/focus/launcher/WidgetsTool$13;

    invoke-direct {v4, p0, p1}, Lcom/focus/launcher/WidgetsTool$13;-><init>(Lcom/focus/launcher/WidgetsTool;I)V

    invoke-direct {v2, v3, v4}, Lcom/focus/launcher/WidgetLongPressLayout;-><init>(Landroid/content/Context;Lcom/focus/launcher/WidgetLongPressLayout$Listener;)V

    iput-object v2, v0, Lcom/focus/launcher/WidgetsTool$WidgetEntry;->wrapper:Lcom/focus/launcher/WidgetLongPressLayout;

    .line 463
    iget-object v2, v0, Lcom/focus/launcher/WidgetsTool$WidgetEntry;->wrapper:Lcom/focus/launcher/WidgetLongPressLayout;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/focus/launcher/WidgetLongPressLayout;->setClipChildren(Z)V

    .line 465
    const/4 v2, -0x1

    if-eqz p2, :cond_51

    .line 466
    nop

    .line 468
    :try_start_26
    iget-object v4, p0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    invoke-static {v4}, Lcom/focus/launcher/WidgetsTool;->host(Landroid/content/Context;)Lcom/focus/launcher/FocusWidgetHost;

    move-result-object v4

    iget-object v5, p0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    invoke-virtual {v4, v5, p1, p2}, Lcom/focus/launcher/FocusWidgetHost;->createView(Landroid/content/Context;ILandroid/appwidget/AppWidgetProviderInfo;)Landroid/appwidget/AppWidgetHostView;

    move-result-object v1
    :try_end_32
    .catchall {:try_start_26 .. :try_end_32} :catchall_33

    .line 470
    goto :goto_34

    .line 469
    :catchall_33
    move-exception p1

    .line 471
    :goto_34
    if-eqz v1, :cond_51

    .line 472
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    .line 473
    invoke-direct {p0, p2}, Lcom/focus/launcher/WidgetsTool;->autoHeightDp(Landroid/appwidget/AppWidgetProviderInfo;)I

    move-result p2

    int-to-float p2, p2

    invoke-direct {p0, p2}, Lcom/focus/launcher/WidgetsTool;->dp(F)I

    move-result p2

    invoke-direct {p1, v2, p2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 474
    invoke-virtual {v1, p1}, Landroid/appwidget/AppWidgetHostView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 475
    iget-object p2, v0, Lcom/focus/launcher/WidgetsTool$WidgetEntry;->wrapper:Lcom/focus/launcher/WidgetLongPressLayout;

    invoke-virtual {p2, v1, p1}, Lcom/focus/launcher/WidgetLongPressLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 476
    iput-object v1, v0, Lcom/focus/launcher/WidgetsTool$WidgetEntry;->hostView:Landroid/appwidget/AppWidgetHostView;

    .line 477
    iput-boolean v3, v0, Lcom/focus/launcher/WidgetsTool$WidgetEntry;->unavailable:Z

    .line 478
    return-object v0

    .line 482
    :cond_51
    new-instance p1, Landroid/widget/TextView;

    iget-object p2, p0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    invoke-direct {p1, p2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 483
    iget-object p2, p0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    const-string v1, "widgets_unavailable"

    invoke-static {p2, v1}, Lcom/focus/launcher/WidgetsTool;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 484
    const/4 p2, 0x2

    const/high16 v1, 0x41500000    # 13.0f

    invoke-virtual {p1, p2, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 485
    const p2, 0x7f080003

    invoke-direct {p0, p2}, Lcom/focus/launcher/WidgetsTool;->color(I)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 486
    iget-object p2, p0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    invoke-static {p2}, Lcom/focus/launcher/Ui;->regular(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 487
    const/16 p2, 0x11

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setGravity(I)V

    .line 488
    const/high16 p2, 0x41000000    # 8.0f

    invoke-direct {p0, p2}, Lcom/focus/launcher/WidgetsTool;->dp(F)I

    move-result v1

    const/high16 v3, 0x41a00000    # 20.0f

    invoke-direct {p0, v3}, Lcom/focus/launcher/WidgetsTool;->dp(F)I

    move-result v4

    invoke-direct {p0, p2}, Lcom/focus/launcher/WidgetsTool;->dp(F)I

    move-result p2

    invoke-direct {p0, v3}, Lcom/focus/launcher/WidgetsTool;->dp(F)I

    move-result v3

    invoke-virtual {p1, v1, v4, p2, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 489
    iget-object p2, v0, Lcom/focus/launcher/WidgetsTool$WidgetEntry;->wrapper:Lcom/focus/launcher/WidgetLongPressLayout;

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p2, p1, v1}, Lcom/focus/launcher/WidgetLongPressLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 491
    const/4 p1, 0x1

    iput-boolean p1, v0, Lcom/focus/launcher/WidgetsTool$WidgetEntry;->unavailable:Z

    .line 492
    return-object v0
.end method

.method static deleteId(Landroid/content/Context;I)V
    .registers 2

    .line 99
    if-lez p1, :cond_b

    .line 101
    :try_start_2
    invoke-static {p0}, Lcom/focus/launcher/WidgetsTool;->host(Landroid/content/Context;)Lcom/focus/launcher/FocusWidgetHost;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/focus/launcher/FocusWidgetHost;->deleteAppWidgetId(I)V
    :try_end_9
    .catchall {:try_start_2 .. :try_end_9} :catchall_a

    .line 103
    goto :goto_b

    .line 102
    :catchall_a
    move-exception p0

    .line 105
    :cond_b
    :goto_b
    return-void
.end method

.method private dialogButton(Ljava/lang/String;I)Landroid/widget/TextView;
    .registers 6

    .line 774
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 775
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 776
    const/4 p1, 0x2

    const/high16 v1, 0x41600000    # 14.0f

    invoke-virtual {v0, p1, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 777
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 778
    iget-object p1, p0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    invoke-static {p1}, Lcom/focus/launcher/Ui;->regular(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 779
    const/high16 p1, 0x41200000    # 10.0f

    invoke-direct {p0, p1}, Lcom/focus/launcher/WidgetsTool;->dp(F)I

    move-result p2

    const/high16 v1, 0x41400000    # 12.0f

    invoke-direct {p0, v1}, Lcom/focus/launcher/WidgetsTool;->dp(F)I

    move-result v2

    invoke-direct {p0, p1}, Lcom/focus/launcher/WidgetsTool;->dp(F)I

    move-result p1

    invoke-direct {p0, v1}, Lcom/focus/launcher/WidgetsTool;->dp(F)I

    move-result v1

    invoke-virtual {v0, p2, v2, p1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 780
    const p1, 0x7f020009

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 781
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 782
    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 783
    return-object v0
.end method

.method private dialogText(Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;
    .registers 7

    .line 787
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 788
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 789
    const/4 p1, 0x2

    invoke-virtual {v0, p1, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 790
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 791
    invoke-virtual {v0, p4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 792
    return-object v0
.end method

.method private dp(F)I
    .registers 3

    .line 1057
    iget-object v0, p0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    invoke-static {v0, p1}, Lcom/focus/launcher/Ui;->dp(Landroid/content/Context;F)I

    move-result p1

    return p1
.end method

.method private fractionFor(I)I
    .registers 3

    .line 394
    iget-object v0, p0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    invoke-static {v0, p1}, Lcom/focus/launcher/WidgetsStore;->customWidthDp(Landroid/content/Context;I)I

    move-result v0

    if-lez v0, :cond_a

    const/4 p1, 0x6

    goto :goto_10

    :cond_a
    iget-object v0, p0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    invoke-static {v0, p1}, Lcom/focus/launcher/WidgetsStore;->widthNum(Landroid/content/Context;I)I

    move-result p1

    :goto_10
    return p1
.end method

.method private static fullWidth()Landroid/widget/LinearLayout$LayoutParams;
    .registers 3

    .line 1065
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    return-object v0
.end method

.method private getAvailableWidthPx()I
    .registers 3

    .line 328
    iget-object v0, p0, Lcom/focus/launcher/WidgetsTool;->root:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/focus/launcher/WidgetsTool;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getWidth()I

    move-result v0

    goto :goto_c

    :cond_b
    const/4 v0, 0x0

    .line 329
    :goto_c
    if-gtz v0, :cond_18

    iget-object v1, p0, Lcom/focus/launcher/WidgetsTool;->widgetList:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_18

    .line 330
    iget-object v0, p0, Lcom/focus/launcher/WidgetsTool;->widgetList:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getWidth()I

    move-result v0

    .line 332
    :cond_18
    if-gtz v0, :cond_2d

    .line 333
    iget-object v0, p0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    const/high16 v1, 0x42100000    # 36.0f

    invoke-direct {p0, v1}, Lcom/focus/launcher/WidgetsTool;->dp(F)I

    move-result v1

    sub-int/2addr v0, v1

    .line 335
    :cond_2d
    const/4 v1, 0x1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method static declared-synchronized host(Landroid/content/Context;)Lcom/focus/launcher/FocusWidgetHost;
    .registers 4

    const-class v0, Lcom/focus/launcher/WidgetsTool;

    monitor-enter v0

    .line 87
    :try_start_3
    sget-object v1, Lcom/focus/launcher/WidgetsTool;->sharedHost:Lcom/focus/launcher/FocusWidgetHost;

    if-nez v1, :cond_1a

    .line 88
    new-instance v1, Lcom/focus/launcher/FocusWidgetHost;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const v2, 0x466f6375

    invoke-direct {v1, p0, v2}, Lcom/focus/launcher/FocusWidgetHost;-><init>(Landroid/content/Context;I)V

    sput-object v1, Lcom/focus/launcher/WidgetsTool;->sharedHost:Lcom/focus/launcher/FocusWidgetHost;

    .line 89
    sget-object p0, Lcom/focus/launcher/WidgetsTool;->sharedHost:Lcom/focus/launcher/FocusWidgetHost;

    invoke-virtual {p0}, Lcom/focus/launcher/FocusWidgetHost;->startListening()V

    .line 91
    :cond_1a
    sget-object p0, Lcom/focus/launcher/WidgetsTool;->sharedHost:Lcom/focus/launcher/FocusWidgetHost;
    :try_end_1c
    .catchall {:try_start_3 .. :try_end_1c} :catchall_1e

    monitor-exit v0

    return-object p0

    .line 86
    :catchall_1e
    move-exception p0

    :try_start_1f
    monitor-exit v0
    :try_end_20
    .catchall {:try_start_1f .. :try_end_20} :catchall_1e

    throw p0
.end method

.method private isAttachedToWidgetList(Landroid/view/View;)Z
    .registers 4

    .line 339
    const/4 v0, 0x0

    if-nez p1, :cond_4

    .line 340
    return v0

    .line 342
    :cond_4
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    :goto_8
    if-eqz p1, :cond_15

    .line 343
    iget-object v1, p0, Lcom/focus/launcher/WidgetsTool;->widgetList:Landroid/widget/LinearLayout;

    if-ne p1, v1, :cond_10

    .line 344
    const/4 p1, 0x1

    return p1

    .line 342
    :cond_10
    invoke-interface {p1}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    goto :goto_8

    .line 347
    :cond_15
    return v0
.end method

.method private labelFor(Landroid/appwidget/AppWidgetProviderInfo;)Ljava/lang/String;
    .registers 4

    .line 313
    if-nez p1, :cond_b

    .line 314
    iget-object p1, p0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    const-string v0, "widgets_unavailable"

    invoke-static {p1, v0}, Lcom/focus/launcher/WidgetsTool;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 316
    :cond_b
    nop

    .line 318
    :try_start_c
    iget-object v0, p0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/appwidget/AppWidgetProviderInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/String;

    move-result-object v0
    :try_end_16
    .catchall {:try_start_c .. :try_end_16} :catchall_17

    .line 320
    goto :goto_19

    .line 319
    :catchall_17
    move-exception v0

    const/4 v0, 0x0

    .line 321
    :goto_19
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_33

    .line 322
    iget-object v0, p1, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    if-eqz v0, :cond_2a

    iget-object p1, p1, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {p1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object p1

    goto :goto_32

    :cond_2a
    iget-object p1, p0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    const-string v0, "widgets_title"

    invoke-static {p1, v0}, Lcom/focus/launcher/WidgetsTool;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :goto_32
    move-object v0, p1

    .line 324
    :cond_33
    return-object v0
.end method

.method static synthetic lambda$onHostChanged$0(Lcom/focus/launcher/WidgetsTool;)V
    .registers 2

    .line 113
    iget-object v0, p0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    if-eqz v0, :cond_7

    .line 114
    invoke-virtual {p0}, Lcom/focus/launcher/WidgetsTool;->refresh()V

    .line 116
    :cond_7
    return-void
.end method

.method static synthetic lambda$showSizeDialog$13(Landroid/widget/TextView;IZ)V
    .registers 3

    .line 936
    add-int/lit8 p1, p1, 0x3c

    const/16 p2, 0x384

    invoke-static {p2, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 937
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " dp"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 938
    return-void
.end method

.method static synthetic lambda$showSizeDialog$16(Landroid/app/Dialog;Landroid/view/View;)V
    .registers 2

    .line 971
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method

.method private layoutRows(Ljava/util/List;I)V
    .registers 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;I)V"
        }
    .end annotation

    .line 398
    move-object/from16 v0, p0

    move/from16 v1, p2

    iget-object v2, v0, Lcom/focus/launcher/WidgetsTool;->widgetList:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 399
    const/high16 v2, 0x41000000    # 8.0f

    invoke-direct {v0, v2}, Lcom/focus/launcher/WidgetsTool;->dp(F)I

    move-result v2

    .line 400
    const/4 v3, 0x0

    move v4, v3

    .line 401
    :goto_11
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_e4

    .line 402
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 403
    move v6, v3

    .line 404
    :goto_1d
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v7

    if-ge v4, v7, :cond_4a

    .line 405
    move-object/from16 v7, p1

    invoke-interface {v7, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    .line 406
    invoke-direct {v0, v8}, Lcom/focus/launcher/WidgetsTool;->fractionFor(I)I

    move-result v9

    .line 407
    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_3f

    add-int v10, v6, v9

    const/4 v11, 0x6

    if-le v10, v11, :cond_3f

    .line 408
    goto :goto_4c

    .line 410
    :cond_3f
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 411
    add-int/2addr v6, v9

    .line 412
    add-int/lit8 v4, v4, 0x1

    .line 413
    goto :goto_1d

    .line 404
    :cond_4a
    move-object/from16 v7, p1

    .line 415
    :goto_4c
    new-instance v6, Landroid/widget/LinearLayout;

    iget-object v8, v0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    invoke-direct {v6, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 416
    invoke-virtual {v6, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 417
    const/16 v8, 0x30

    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 418
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v8

    .line 419
    add-int/lit8 v9, v8, -0x1

    mul-int v10, v2, v9

    sub-int v10, v1, v10

    .line 420
    move v11, v3

    :goto_66
    if-ge v11, v8, :cond_d6

    .line 421
    invoke-virtual {v5, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Integer;

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    .line 422
    iget-object v13, v0, Lcom/focus/launcher/WidgetsTool;->entries:Ljava/util/LinkedHashMap;

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/focus/launcher/WidgetsTool$WidgetEntry;

    .line 423
    if-nez v13, :cond_81

    .line 424
    goto :goto_d2

    .line 426
    :cond_81
    iget-object v14, v0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    invoke-static {v14, v12}, Lcom/focus/launcher/WidgetsStore;->customWidthDp(Landroid/content/Context;I)I

    move-result v14

    .line 428
    const/4 v15, 0x1

    if-lez v14, :cond_9e

    .line 429
    const/high16 v12, 0x42f00000    # 120.0f

    invoke-direct {v0, v12}, Lcom/focus/launcher/WidgetsTool;->dp(F)I

    move-result v12

    int-to-float v14, v14

    invoke-direct {v0, v14}, Lcom/focus/launcher/WidgetsTool;->dp(F)I

    move-result v14

    invoke-static {v14, v1}, Ljava/lang/Math;->min(II)I

    move-result v14

    invoke-static {v12, v14}, Ljava/lang/Math;->max(II)I

    move-result v12

    goto :goto_b3

    .line 431
    :cond_9e
    if-ne v8, v15, :cond_a2

    move v14, v1

    goto :goto_a3

    :cond_a2
    move v14, v10

    .line 432
    :goto_a3
    int-to-float v14, v14

    iget-object v3, v0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    invoke-static {v3, v12}, Lcom/focus/launcher/WidgetsStore;->widthNum(Landroid/content/Context;I)I

    move-result v3

    int-to-float v3, v3

    const/high16 v12, 0x40c00000    # 6.0f

    div-float/2addr v3, v12

    mul-float/2addr v14, v3

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v12

    .line 434
    :goto_b3
    invoke-static {v15, v12}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 435
    iput v3, v13, Lcom/focus/launcher/WidgetsTool$WidgetEntry;->widthPx:I

    .line 436
    iget-object v12, v13, Lcom/focus/launcher/WidgetsTool$WidgetEntry;->wrapper:Lcom/focus/launcher/WidgetLongPressLayout;

    invoke-static {v12}, Lcom/focus/launcher/WidgetsTool;->removeFromParent(Landroid/view/View;)V

    .line 437
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, -0x2

    invoke-direct {v12, v3, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 439
    if-ge v11, v9, :cond_c8

    .line 440
    iput v2, v12, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 442
    :cond_c8
    iget-object v3, v13, Lcom/focus/launcher/WidgetsTool$WidgetEntry;->wrapper:Lcom/focus/launcher/WidgetLongPressLayout;

    invoke-virtual {v3, v12}, Lcom/focus/launcher/WidgetLongPressLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 443
    iget-object v3, v13, Lcom/focus/launcher/WidgetsTool$WidgetEntry;->wrapper:Lcom/focus/launcher/WidgetLongPressLayout;

    invoke-virtual {v6, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 420
    :goto_d2
    add-int/lit8 v11, v11, 0x1

    const/4 v3, 0x0

    goto :goto_66

    .line 445
    :cond_d6
    invoke-static {}, Lcom/focus/launcher/WidgetsTool;->fullWidth()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    .line 446
    iput v2, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 447
    iget-object v5, v0, Lcom/focus/launcher/WidgetsTool;->widgetList:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v6, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 448
    const/4 v3, 0x0

    goto/16 :goto_11

    .line 450
    :cond_e4
    move-object/from16 v7, p1

    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_ea
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_10e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 451
    iget-object v3, v0, Lcom/focus/launcher/WidgetsTool;->entries:Ljava/util/LinkedHashMap;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/focus/launcher/WidgetsTool$WidgetEntry;

    .line 452
    if-eqz v3, :cond_10d

    .line 453
    iget-object v4, v3, Lcom/focus/launcher/WidgetsTool$WidgetEntry;->info:Landroid/appwidget/AppWidgetProviderInfo;

    invoke-direct {v0, v3, v2, v4}, Lcom/focus/launcher/WidgetsTool;->applyEntrySize(Lcom/focus/launcher/WidgetsTool$WidgetEntry;ILandroid/appwidget/AppWidgetProviderInfo;)V

    .line 455
    :cond_10d
    goto :goto_ea

    .line 456
    :cond_10e
    return-void
.end method

.method static onHostChanged()V
    .registers 3

    .line 108
    sget-object v0, Lcom/focus/launcher/WidgetsTool;->activeTool:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/focus/launcher/WidgetsTool;

    .line 109
    if-eqz v0, :cond_1a

    iget-object v1, v0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    if-nez v1, :cond_f

    goto :goto_1a

    .line 112
    :cond_f
    iget-object v1, v0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    new-instance v2, Lcom/focus/launcher/WidgetsTool$0;

    invoke-direct {v2, v0}, Lcom/focus/launcher/WidgetsTool$0;-><init>(Lcom/focus/launcher/WidgetsTool;)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 117
    return-void

    .line 110
    :cond_1a
    :goto_1a
    return-void
.end method

.method private onSeek(Landroid/widget/SeekBar;Lcom/focus/launcher/WidgetsTool$ProgressCallback;)V
    .registers 4

    .line 1005
    new-instance v0, Lcom/focus/launcher/WidgetsTool$2;

    invoke-direct {v0, p0, p2}, Lcom/focus/launcher/WidgetsTool$2;-><init>(Lcom/focus/launcher/WidgetsTool;Lcom/focus/launcher/WidgetsTool$ProgressCallback;)V

    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 1019
    return-void
.end method

.method private openPicker()V
    .registers 5

    .line 235
    iget-object v0, p0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    if-nez v0, :cond_5

    .line 236
    return-void

    .line 239
    :cond_5
    :try_start_5
    iget-object v0, p0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    new-instance v1, Landroid/content/Intent;

    iget-object v2, p0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    const-class v3, Lcom/focus/launcher/WidgetPickerActivity;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_13
    .catchall {:try_start_5 .. :try_end_13} :catchall_14

    .line 242
    goto :goto_27

    .line 240
    :catchall_14
    move-exception v0

    .line 241
    iget-object v0, p0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    iget-object v1, p0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    const-string v2, "widgets_bind_denied"

    invoke-static {v1, v2}, Lcom/focus/launcher/WidgetsTool;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 243
    :goto_27
    return-void
.end method

.method private pairSideBySide(ILjava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 739
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v0

    .line 740
    if-ltz v0, :cond_47

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x2

    if-ge v1, v2, :cond_12

    goto :goto_47

    .line 743
    :cond_12
    add-int/lit8 v1, v0, 0x1

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1f

    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    goto :goto_25

    :cond_1f
    add-int/lit8 v0, v0, -0x1

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    :goto_25
    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    .line 744
    iget-object v0, p0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    const/4 v1, 0x3

    invoke-static {v0, p1, v1}, Lcom/focus/launcher/WidgetsStore;->setWidthNum(Landroid/content/Context;II)V

    .line 745
    iget-object p1, p0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    invoke-static {p1, p2}, Lcom/focus/launcher/WidgetsStore;->customWidthDp(Landroid/content/Context;I)I

    move-result p1

    if-gtz p1, :cond_41

    iget-object p1, p0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    invoke-static {p1, p2}, Lcom/focus/launcher/WidgetsStore;->widthNum(Landroid/content/Context;I)I

    move-result p1

    if-le p1, v1, :cond_46

    .line 746
    :cond_41
    iget-object p1, p0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    invoke-static {p1, p2, v1}, Lcom/focus/launcher/WidgetsStore;->setWidthNum(Landroid/content/Context;II)V

    .line 748
    :cond_46
    return-void

    .line 741
    :cond_47
    :goto_47
    return-void
.end method

.method private presetWidthDp(II)I
    .registers 4

    .line 807
    const/4 v0, 0x6

    if-lt p2, v0, :cond_4

    .line 808
    return p1

    .line 810
    :cond_4
    int-to-float p1, p1

    int-to-float p2, p2

    const/high16 v0, 0x40c00000    # 6.0f

    div-float/2addr p2, v0

    mul-float/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    const/4 p2, 0x1

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    return p1
.end method

.method static quantity(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;
    .registers 6

    .line 128
    if-nez p0, :cond_7

    .line 129
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 131
    :cond_7
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "plurals"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 132
    if-nez p1, :cond_1c

    .line 133
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 136
    :cond_1c
    :try_start_1c
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, p1, p2, v0}, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0
    :try_end_2c
    .catchall {:try_start_1c .. :try_end_2c} :catchall_2d

    return-object p0

    .line 137
    :catchall_2d
    move-exception p0

    .line 138
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static rawToDp(Landroid/content/Context;I)I
    .registers 4

    .line 143
    if-gtz p1, :cond_4

    .line 144
    const/4 p0, 0x0

    return p0

    .line 146
    :cond_4
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x25

    if-lt v0, v1, :cond_25

    .line 147
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    .line 148
    const/4 v0, 0x0

    cmpl-float v0, p0, v0

    if-lez v0, :cond_25

    .line 149
    int-to-float p1, p1

    div-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    const/4 p1, 0x1

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0

    .line 152
    :cond_25
    return p1
.end method

.method private static removeFromParent(Landroid/view/View;)V
    .registers 2

    .line 1051
    if-eqz p0, :cond_13

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_13

    .line 1052
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 1054
    :cond_13
    return-void
.end method

.method private removeWidget(I)V
    .registers 4

    .line 1039
    iget-object v0, p0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    invoke-static {v0, p1}, Lcom/focus/launcher/WidgetsStore;->remove(Landroid/content/Context;I)V

    .line 1040
    iget-object v0, p0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    invoke-static {v0, p1}, Lcom/focus/launcher/WidgetsTool;->deleteId(Landroid/content/Context;I)V

    .line 1041
    invoke-virtual {p0}, Lcom/focus/launcher/WidgetsTool;->refresh()V

    .line 1042
    iget-object p1, p0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    if-eqz p1, :cond_23

    .line 1043
    iget-object p1, p0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    iget-object v0, p0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    const-string v1, "widgets_removed"

    invoke-static {v0, v1}, Lcom/focus/launcher/WidgetsTool;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1045
    :cond_23
    iget-object p1, p0, Lcom/focus/launcher/WidgetsTool;->onChanged:Ljava/lang/Runnable;

    if-eqz p1, :cond_2c

    .line 1046
    iget-object p1, p0, Lcom/focus/launcher/WidgetsTool;->onChanged:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 1048
    :cond_2c
    return-void
.end method

.method private static rowsFromHeightDp(I)I
    .registers 2

    .line 522
    if-gtz p0, :cond_4

    .line 523
    const/4 p0, 0x0

    return p0

    .line 525
    :cond_4
    int-to-float p0, p0

    const/high16 v0, 0x41f00000    # 30.0f

    add-float/2addr p0, v0

    const/high16 v0, 0x428c0000    # 70.0f

    div-float/2addr p0, v0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    const/4 v0, 0x1

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method private sheetOption(Ljava/lang/String;IZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;
    .registers 9

    .line 720
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 721
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 722
    const/4 p1, 0x2

    const/high16 v1, 0x41880000    # 17.0f

    invoke-virtual {v0, p1, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 723
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 724
    iget-object p1, p0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    const/4 p2, 0x1

    invoke-static {p1, p2}, Lcom/focus/launcher/Ui;->typeface(Landroid/content/Context;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 725
    const p1, 0x7f020009

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 726
    const/high16 p1, 0x41e00000    # 28.0f

    invoke-direct {p0, p1}, Lcom/focus/launcher/WidgetsTool;->dp(F)I

    move-result v1

    const/high16 v2, 0x41700000    # 15.0f

    invoke-direct {p0, v2}, Lcom/focus/launcher/WidgetsTool;->dp(F)I

    move-result v3

    invoke-direct {p0, p1}, Lcom/focus/launcher/WidgetsTool;->dp(F)I

    move-result p1

    invoke-direct {p0, v2}, Lcom/focus/launcher/WidgetsTool;->dp(F)I

    move-result v2

    invoke-virtual {v0, v1, v3, p1, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 727
    const/4 p1, 0x0

    if-eqz p3, :cond_47

    .line 728
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setClickable(Z)V

    .line 729
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 730
    invoke-virtual {v0, p4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_50

    .line 732
    :cond_47
    const p2, 0x3eb33333    # 0.35f

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setAlpha(F)V

    .line 733
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 735
    :goto_50
    return-object v0
.end method

.method private showDialog(Landroid/app/Dialog;IIF)V
    .registers 7

    .line 1022
    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    .line 1023
    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    .line 1024
    if-nez p1, :cond_a

    .line 1025
    return-void

    .line 1027
    :cond_a
    new-instance v0, Landroid/graphics/drawable/ColorDrawable;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p1, v0}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1028
    const/4 v0, -0x2

    invoke-virtual {p1, p2, v0}, Landroid/view/Window;->setLayout(II)V

    .line 1029
    if-eqz p3, :cond_1c

    .line 1030
    invoke-virtual {p1, p3}, Landroid/view/Window;->setGravity(I)V

    .line 1032
    :cond_1c
    invoke-virtual {p1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p2

    .line 1033
    iput p4, p2, Landroid/view/WindowManager$LayoutParams;->dimAmount:F

    .line 1034
    invoke-virtual {p1, p2}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 1035
    const/4 p2, 0x2

    invoke-virtual {p1, p2}, Landroid/view/Window;->addFlags(I)V

    .line 1036
    return-void
.end method

.method private showSizeDialog(ILjava/lang/String;Landroid/appwidget/AppWidgetProviderInfo;)V
    .registers 33

    .line 814
    move-object/from16 v1, p0

    move/from16 v10, p1

    move-object/from16 v0, p3

    iget-object v2, v1, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    if-eqz v2, :cond_47b

    if-nez v0, :cond_e

    goto/16 :goto_47b

    .line 817
    :cond_e
    iget-object v2, v1, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    .line 818
    const/4 v3, 0x0

    cmpg-float v4, v2, v3

    if-gtz v4, :cond_21

    .line 819
    const/high16 v2, 0x3f800000    # 1.0f

    .line 821
    :cond_21
    invoke-direct {v1}, Lcom/focus/launcher/WidgetsTool;->getAvailableWidthPx()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v4, v2

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v2

    const/4 v12, 0x1

    invoke-static {v12, v2}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 822
    const/16 v2, 0x78

    invoke-static {v2, v5}, Ljava/lang/Math;->min(II)I

    move-result v8

    .line 823
    invoke-static {v8, v5}, Ljava/lang/Math;->max(II)I

    move-result v13

    .line 824
    invoke-direct {v1, v0}, Lcom/focus/launcher/WidgetsTool;->autoHeightDp(Landroid/appwidget/AppWidgetProviderInfo;)I

    move-result v14

    .line 827
    iget-object v0, v1, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    invoke-static {v0, v10}, Lcom/focus/launcher/WidgetsStore;->customWidthDp(Landroid/content/Context;I)I

    move-result v0

    .line 828
    const/4 v15, 0x0

    if-lt v0, v5, :cond_48

    .line 829
    move v0, v15

    .line 831
    :cond_48
    if-lez v0, :cond_4d

    if-ge v0, v8, :cond_4d

    .line 832
    move v0, v8

    .line 834
    :cond_4d
    iget-object v2, v1, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    invoke-static {v2, v10}, Lcom/focus/launcher/WidgetsStore;->widthNum(Landroid/content/Context;I)I

    move-result v2

    .line 835
    const/4 v4, 0x6

    if-eq v2, v4, :cond_60

    const/4 v6, 0x4

    if-eq v2, v6, :cond_60

    const/4 v6, 0x3

    if-eq v2, v6, :cond_60

    const/4 v6, 0x2

    if-eq v2, v6, :cond_60

    .line 836
    move v2, v4

    .line 838
    :cond_60
    if-gtz v0, :cond_64

    move v4, v12

    goto :goto_65

    :cond_64
    move v4, v15

    :goto_65
    move v6, v4

    new-array v4, v12, [Z

    aput-boolean v6, v4, v15

    .line 839
    filled-new-array {v2}, [I

    move-result-object v6

    .line 840
    if-lez v0, :cond_71

    goto :goto_75

    :cond_71
    invoke-direct {v1, v5, v2}, Lcom/focus/launcher/WidgetsTool;->presetWidthDp(II)I

    move-result v0

    .line 841
    :goto_75
    invoke-static {v0, v13}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v8, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 843
    iget-object v2, v1, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    invoke-static {v2, v10}, Lcom/focus/launcher/WidgetsStore;->height(Landroid/content/Context;I)I

    move-result v2

    .line 844
    if-gtz v2, :cond_86

    .line 845
    move v2, v14

    .line 847
    :cond_86
    const/16 v7, 0x384

    invoke-static {v2, v7}, Ljava/lang/Math;->min(II)I

    move-result v2

    const/16 v7, 0x3c

    invoke-static {v7, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 848
    iget-object v9, v1, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    invoke-static {v9, v10}, Lcom/focus/launcher/WidgetsStore;->cornerRadius(Landroid/content/Context;I)I

    move-result v9

    const/16 v11, 0x30

    invoke-static {v9, v11}, Ljava/lang/Math;->min(II)I

    move-result v9

    invoke-static {v15, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    .line 850
    new-instance v11, Landroid/app/Dialog;

    iget-object v7, v1, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    const v15, 0x7f0c0002

    invoke-direct {v11, v7, v15}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 851
    new-instance v15, Landroid/widget/LinearLayout;

    iget-object v7, v1, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    invoke-direct {v15, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 852
    invoke-virtual {v15, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 853
    const v7, 0x7f020002

    invoke-virtual {v15, v7}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    .line 854
    const/high16 v7, 0x41b00000    # 22.0f

    invoke-direct {v1, v7}, Lcom/focus/launcher/WidgetsTool;->dp(F)I

    move-result v3

    const/high16 v12, 0x41a00000    # 20.0f

    invoke-direct {v1, v12}, Lcom/focus/launcher/WidgetsTool;->dp(F)I

    move-result v12

    invoke-direct {v1, v7}, Lcom/focus/launcher/WidgetsTool;->dp(F)I

    move-result v7

    move/from16 v19, v2

    const/high16 v2, 0x41200000    # 10.0f

    move-object/from16 v20, v4

    invoke-direct {v1, v2}, Lcom/focus/launcher/WidgetsTool;->dp(F)I

    move-result v4

    invoke-virtual {v15, v3, v12, v7, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 856
    iget-object v3, v1, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    const-string v4, "widgets_size_title"

    invoke-static {v3, v4}, Lcom/focus/launcher/WidgetsTool;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 857
    const v4, 0x7f080001

    invoke-direct {v1, v4}, Lcom/focus/launcher/WidgetsTool;->color(I)I

    move-result v4

    iget-object v7, v1, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    invoke-static {v7}, Lcom/focus/launcher/Ui;->regular(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v7

    .line 856
    const/high16 v12, 0x41900000    # 18.0f

    invoke-direct {v1, v3, v12, v4, v7}, Lcom/focus/launcher/WidgetsTool;->dialogText(Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v3

    .line 857
    invoke-static {}, Lcom/focus/launcher/WidgetsTool;->fullWidth()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    .line 856
    invoke-virtual {v15, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 859
    iget-object v3, v1, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    invoke-static {v3}, Lcom/focus/launcher/LocaleHelper;->locale(Landroid/content/Context;)Ljava/util/Locale;

    move-result-object v3

    move-object/from16 v4, p2

    invoke-virtual {v4, v3}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    .line 860
    const v12, 0x7f080002

    invoke-direct {v1, v12}, Lcom/focus/launcher/WidgetsTool;->color(I)I

    move-result v4

    iget-object v7, v1, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    invoke-static {v7}, Lcom/focus/launcher/Ui;->medium(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v7

    .line 859
    const/high16 v12, 0x41300000    # 11.0f

    invoke-direct {v1, v3, v12, v4, v7}, Lcom/focus/launcher/WidgetsTool;->dialogText(Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v3

    .line 861
    const v4, 0x3da3d70a    # 0.08f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 862
    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 863
    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 864
    invoke-static {}, Lcom/focus/launcher/WidgetsTool;->fullWidth()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    .line 865
    const/high16 v12, 0x40800000    # 4.0f

    invoke-direct {v1, v12}, Lcom/focus/launcher/WidgetsTool;->dp(F)I

    move-result v7

    iput v7, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 866
    invoke-virtual {v15, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 868
    iget-object v3, v1, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    const-string v4, "widgets_size_hint"

    invoke-static {v3, v4}, Lcom/focus/launcher/WidgetsTool;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 869
    const v4, 0x7f080003

    invoke-direct {v1, v4}, Lcom/focus/launcher/WidgetsTool;->color(I)I

    move-result v4

    iget-object v7, v1, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    invoke-static {v7}, Lcom/focus/launcher/Ui;->regular(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v7

    .line 868
    const/high16 v12, 0x41400000    # 12.0f

    invoke-direct {v1, v3, v12, v4, v7}, Lcom/focus/launcher/WidgetsTool;->dialogText(Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v3

    .line 870
    const v4, 0x3f933333    # 1.15f

    const/4 v7, 0x0

    invoke-virtual {v3, v7, v4}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 871
    invoke-static {}, Lcom/focus/launcher/WidgetsTool;->fullWidth()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    .line 872
    const/high16 v7, 0x41000000    # 8.0f

    invoke-direct {v1, v7}, Lcom/focus/launcher/WidgetsTool;->dp(F)I

    move-result v12

    iput v12, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 873
    invoke-direct {v1, v2}, Lcom/focus/launcher/WidgetsTool;->dp(F)I

    move-result v2

    iput v2, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 874
    invoke-virtual {v15, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 876
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v12, " dp"

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 877
    const v3, 0x7f080002

    invoke-direct {v1, v3}, Lcom/focus/launcher/WidgetsTool;->color(I)I

    move-result v4

    iget-object v3, v1, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    invoke-static {v3}, Lcom/focus/launcher/Ui;->regular(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v3

    .line 876
    const/high16 v7, 0x41500000    # 13.0f

    invoke-direct {v1, v2, v7, v4, v3}, Lcom/focus/launcher/WidgetsTool;->dialogText(Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v4

    .line 878
    iget-object v2, v1, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    const-string v3, "widgets_size_width"

    invoke-static {v2, v3}, Lcom/focus/launcher/WidgetsTool;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v4}, Lcom/focus/launcher/WidgetsTool;->sliderHeader(Ljava/lang/String;Landroid/widget/TextView;)Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-static {}, Lcom/focus/launcher/WidgetsTool;->fullWidth()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v15, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 880
    move v2, v7

    new-instance v7, Landroid/widget/SeekBar;

    iget-object v3, v1, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    invoke-direct {v7, v3}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    .line 881
    sget-object v3, Lcom/focus/launcher/WidgetsTool;->WIDTH_KEYS:[Ljava/lang/String;

    array-length v3, v3

    new-array v3, v3, [Landroid/widget/TextView;

    .line 882
    move/from16 v22, v13

    new-instance v13, Landroid/widget/LinearLayout;

    iget-object v2, v1, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    invoke-direct {v13, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 883
    const/4 v2, 0x0

    invoke-virtual {v13, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 884
    const/4 v2, 0x0

    :goto_1c3
    move/from16 v24, v0

    sget-object v0, Lcom/focus/launcher/WidgetsTool;->WIDTH_KEYS:[Ljava/lang/String;

    array-length v0, v0

    move/from16 v25, v14

    if-ge v2, v0, :cond_277

    .line 885
    sget-object v0, Lcom/focus/launcher/WidgetsTool;->WIDTH_VALUES:[I

    aget v0, v0, v2

    .line 886
    iget-object v14, v1, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    sget-object v26, Lcom/focus/launcher/WidgetsTool;->WIDTH_KEYS:[Ljava/lang/String;

    move/from16 v27, v0

    aget-object v0, v26, v2

    invoke-static {v14, v0}, Lcom/focus/launcher/WidgetsTool;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 887
    move/from16 v26, v2

    const v14, 0x7f080002

    invoke-direct {v1, v14}, Lcom/focus/launcher/WidgetsTool;->color(I)I

    move-result v2

    iget-object v14, v1, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    invoke-static {v14}, Lcom/focus/launcher/Ui;->regular(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v14

    .line 886
    const/high16 v10, 0x41400000    # 12.0f

    invoke-direct {v1, v0, v10, v2, v14}, Lcom/focus/launcher/WidgetsTool;->dialogText(Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v14

    .line 888
    const/16 v0, 0x11

    invoke-virtual {v14, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 889
    const/high16 v0, 0x40800000    # 4.0f

    invoke-direct {v1, v0}, Lcom/focus/launcher/WidgetsTool;->dp(F)I

    move-result v2

    move-object/from16 v21, v3

    const/high16 v10, 0x41000000    # 8.0f

    invoke-direct {v1, v10}, Lcom/focus/launcher/WidgetsTool;->dp(F)I

    move-result v3

    move-object/from16 v28, v4

    invoke-direct {v1, v0}, Lcom/focus/launcher/WidgetsTool;->dp(F)I

    move-result v4

    invoke-direct {v1, v10}, Lcom/focus/launcher/WidgetsTool;->dp(F)I

    move-result v0

    invoke-virtual {v14, v2, v3, v4, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 890
    const/4 v0, 0x1

    invoke-virtual {v14, v0}, Landroid/widget/TextView;->setClickable(Z)V

    .line 891
    const/4 v2, 0x0

    invoke-virtual {v14, v2}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 892
    invoke-virtual {v14, v0}, Landroid/widget/TextView;->setClipToOutline(Z)V

    .line 893
    move/from16 v18, v0

    new-instance v0, Lcom/focus/launcher/WidgetsTool$3;

    move/from16 v3, v19

    move/from16 v19, v9

    move-object/from16 v9, v21

    move/from16 v21, v10

    move v10, v3

    move-object/from16 v16, v11

    move-object/from16 v23, v12

    move-object/from16 v4, v20

    move/from16 v11, v26

    move/from16 v3, v27

    const/16 v20, 0x3c

    move v12, v2

    move-object v2, v6

    move-object/from16 v6, v28

    invoke-direct/range {v0 .. v9}, Lcom/focus/launcher/WidgetsTool$3;-><init>(Lcom/focus/launcher/WidgetsTool;[II[ZILandroid/widget/TextView;Landroid/widget/SeekBar;I[Landroid/widget/TextView;)V

    move-object v6, v9

    move-object v9, v7

    move-object v7, v2

    invoke-virtual {v14, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 901
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, -0x2

    invoke-direct {v0, v12, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 902
    sget-object v2, Lcom/focus/launcher/WidgetsTool;->WIDTH_KEYS:[Ljava/lang/String;

    array-length v2, v2

    add-int/lit8 v2, v2, -0x1

    if-ge v11, v2, :cond_259

    .line 903
    const/high16 v2, 0x40c00000    # 6.0f

    invoke-direct {v1, v2}, Lcom/focus/launcher/WidgetsTool;->dp(F)I

    move-result v2

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 905
    :cond_259
    invoke-virtual {v13, v14, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 906
    aput-object v14, v6, v11

    .line 884
    add-int/lit8 v2, v11, 0x1

    move-object/from16 v20, v4

    move-object v3, v6

    move-object v6, v7

    move-object v7, v9

    move-object/from16 v11, v16

    move/from16 v9, v19

    move-object/from16 v12, v23

    move/from16 v0, v24

    move/from16 v14, v25

    move-object/from16 v4, v28

    move/from16 v19, v10

    move/from16 v10, p1

    goto/16 :goto_1c3

    .line 908
    :cond_277
    move-object/from16 v28, v4

    move-object/from16 v16, v11

    move-object/from16 v23, v12

    move/from16 v10, v19

    move-object/from16 v4, v20

    const/16 v20, 0x3c

    move/from16 v19, v9

    move-object v9, v7

    move-object v7, v6

    move-object v6, v3

    const/16 v17, 0x0

    aget-boolean v0, v4, v17

    if-eqz v0, :cond_291

    aget v0, v7, v17

    goto :goto_292

    :cond_291
    const/4 v0, -0x1

    :goto_292
    invoke-direct {v1, v6, v0}, Lcom/focus/launcher/WidgetsTool;->updateWidthChips([Landroid/widget/TextView;I)V

    .line 909
    invoke-static {}, Lcom/focus/launcher/WidgetsTool;->fullWidth()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    .line 910
    const/high16 v2, 0x40c00000    # 6.0f

    invoke-direct {v1, v2}, Lcom/focus/launcher/WidgetsTool;->dp(F)I

    move-result v2

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 911
    invoke-virtual {v15, v13, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 913
    sub-int v13, v22, v8

    const/4 v0, 0x1

    invoke-static {v0, v13}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-virtual {v9, v2}, Landroid/widget/SeekBar;->setMax(I)V

    .line 914
    invoke-virtual {v9}, Landroid/widget/SeekBar;->getMax()I

    move-result v0

    sub-int v2, v24, v8

    const/4 v12, 0x0

    invoke-static {v12, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-virtual {v9, v0}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 915
    invoke-direct {v1, v9}, Lcom/focus/launcher/WidgetsTool;->tintSeekBar(Landroid/widget/SeekBar;)V

    .line 916
    new-instance v0, Lcom/focus/launcher/WidgetsTool$4;

    move-object v5, v4

    move v3, v8

    move/from16 v2, v22

    move-object/from16 v4, v28

    invoke-direct/range {v0 .. v6}, Lcom/focus/launcher/WidgetsTool$4;-><init>(Lcom/focus/launcher/WidgetsTool;IILandroid/widget/TextView;[Z[Landroid/widget/TextView;)V

    move-object v4, v5

    invoke-direct {v1, v9, v0}, Lcom/focus/launcher/WidgetsTool;->onSeek(Landroid/widget/SeekBar;Lcom/focus/launcher/WidgetsTool$ProgressCallback;)V

    .line 924
    invoke-static {}, Lcom/focus/launcher/WidgetsTool;->fullWidth()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    .line 925
    const/high16 v3, 0x40000000    # 2.0f

    invoke-direct {v1, v3}, Lcom/focus/launcher/WidgetsTool;->dp(F)I

    move-result v5

    iput v5, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 926
    invoke-virtual {v15, v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 928
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v5, v23

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 929
    const v14, 0x7f080002

    invoke-direct {v1, v14}, Lcom/focus/launcher/WidgetsTool;->color(I)I

    move-result v6

    iget-object v11, v1, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    invoke-static {v11}, Lcom/focus/launcher/Ui;->regular(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v11

    .line 928
    const/high16 v12, 0x41500000    # 13.0f

    invoke-direct {v1, v0, v12, v6, v11}, Lcom/focus/launcher/WidgetsTool;->dialogText(Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v0

    .line 930
    iget-object v6, v1, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    const-string v11, "widgets_size_height"

    invoke-static {v6, v11}, Lcom/focus/launcher/WidgetsTool;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v1, v6, v0}, Lcom/focus/launcher/WidgetsTool;->sliderHeader(Ljava/lang/String;Landroid/widget/TextView;)Landroid/widget/LinearLayout;

    move-result-object v6

    invoke-static {}, Lcom/focus/launcher/WidgetsTool;->fullWidth()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v11

    invoke-virtual {v15, v6, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 931
    new-instance v2, Landroid/widget/SeekBar;

    iget-object v6, v1, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    invoke-direct {v2, v6}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    .line 932
    const/16 v6, 0x348

    const/4 v11, 0x1

    invoke-static {v11, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    invoke-virtual {v2, v6}, Landroid/widget/SeekBar;->setMax(I)V

    .line 933
    invoke-virtual {v2}, Landroid/widget/SeekBar;->getMax()I

    move-result v6

    add-int/lit8 v10, v10, -0x3c

    const/4 v11, 0x0

    invoke-static {v11, v10}, Ljava/lang/Math;->max(II)I

    move-result v10

    invoke-static {v6, v10}, Ljava/lang/Math;->min(II)I

    move-result v6

    invoke-virtual {v2, v6}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 934
    invoke-direct {v1, v2}, Lcom/focus/launcher/WidgetsTool;->tintSeekBar(Landroid/widget/SeekBar;)V

    .line 935
    new-instance v6, Lcom/focus/launcher/WidgetsTool$5;

    invoke-direct {v6, v0}, Lcom/focus/launcher/WidgetsTool$5;-><init>(Landroid/widget/TextView;)V

    invoke-direct {v1, v2, v6}, Lcom/focus/launcher/WidgetsTool;->onSeek(Landroid/widget/SeekBar;Lcom/focus/launcher/WidgetsTool$ProgressCallback;)V

    .line 939
    invoke-static {}, Lcom/focus/launcher/WidgetsTool;->fullWidth()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v15, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 941
    nop

    .line 942
    if-gtz v19, :cond_35d

    iget-object v0, v1, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    const-string v5, "widgets_corners_off"

    invoke-static {v0, v5}, Lcom/focus/launcher/WidgetsTool;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move/from16 v6, v19

    goto :goto_370

    :cond_35d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v6, v19

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 943
    :goto_370
    const v14, 0x7f080002

    invoke-direct {v1, v14}, Lcom/focus/launcher/WidgetsTool;->color(I)I

    move-result v5

    iget-object v10, v1, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    invoke-static {v10}, Lcom/focus/launcher/Ui;->regular(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v10

    .line 941
    invoke-direct {v1, v0, v12, v5, v10}, Lcom/focus/launcher/WidgetsTool;->dialogText(Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v0

    .line 944
    iget-object v5, v1, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    const-string v10, "widgets_corners_label"

    invoke-static {v5, v10}, Lcom/focus/launcher/WidgetsTool;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v1, v5, v0}, Lcom/focus/launcher/WidgetsTool;->sliderHeader(Ljava/lang/String;Landroid/widget/TextView;)Landroid/widget/LinearLayout;

    move-result-object v5

    invoke-static {}, Lcom/focus/launcher/WidgetsTool;->fullWidth()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v15, v5, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 945
    move-object v5, v4

    new-instance v4, Landroid/widget/SeekBar;

    iget-object v10, v1, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    invoke-direct {v4, v10}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    .line 946
    const/16 v10, 0x30

    invoke-virtual {v4, v10}, Landroid/widget/SeekBar;->setMax(I)V

    .line 947
    invoke-virtual {v4, v6}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 948
    invoke-direct {v1, v4}, Lcom/focus/launcher/WidgetsTool;->tintSeekBar(Landroid/widget/SeekBar;)V

    .line 949
    new-instance v6, Lcom/focus/launcher/WidgetsTool$6;

    invoke-direct {v6, v1, v0}, Lcom/focus/launcher/WidgetsTool$6;-><init>(Lcom/focus/launcher/WidgetsTool;Landroid/widget/TextView;)V

    invoke-direct {v1, v4, v6}, Lcom/focus/launcher/WidgetsTool;->onSeek(Landroid/widget/SeekBar;Lcom/focus/launcher/WidgetsTool$ProgressCallback;)V

    .line 951
    invoke-static {}, Lcom/focus/launcher/WidgetsTool;->fullWidth()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    .line 952
    const/high16 v6, 0x40800000    # 4.0f

    invoke-direct {v1, v6}, Lcom/focus/launcher/WidgetsTool;->dp(F)I

    move-result v6

    iput v6, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 953
    invoke-virtual {v15, v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 955
    new-instance v12, Landroid/widget/LinearLayout;

    iget-object v0, v1, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    invoke-direct {v12, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 956
    const/4 v11, 0x0

    invoke-virtual {v12, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 957
    const/16 v0, 0x10

    invoke-virtual {v12, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 958
    invoke-static {}, Lcom/focus/launcher/WidgetsTool;->fullWidth()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    .line 959
    invoke-direct {v1, v3}, Lcom/focus/launcher/WidgetsTool;->dp(F)I

    move-result v3

    iput v3, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 960
    invoke-virtual {v15, v12, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 962
    iget-object v0, v1, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    const-string v3, "widgets_size_reset"

    invoke-static {v0, v3}, Lcom/focus/launcher/WidgetsTool;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const v14, 0x7f080002

    invoke-direct {v1, v14}, Lcom/focus/launcher/WidgetsTool;->color(I)I

    move-result v3

    invoke-direct {v1, v0, v3}, Lcom/focus/launcher/WidgetsTool;->dialogButton(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 963
    new-instance v3, Lcom/focus/launcher/WidgetsTool$7;

    move/from16 v10, p1

    move-object/from16 v11, v16

    invoke-direct {v3, v1, v10, v11}, Lcom/focus/launcher/WidgetsTool$7;-><init>(Lcom/focus/launcher/WidgetsTool;ILandroid/app/Dialog;)V

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 968
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v13, -0x2

    const/4 v14, 0x0

    invoke-direct {v3, v14, v13, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v12, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 970
    iget-object v0, v1, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    const-string v3, "dialog_cancel"

    invoke-static {v0, v3}, Lcom/focus/launcher/WidgetsTool;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const v14, 0x7f080002

    invoke-direct {v1, v14}, Lcom/focus/launcher/WidgetsTool;->color(I)I

    move-result v3

    invoke-direct {v1, v0, v3}, Lcom/focus/launcher/WidgetsTool;->dialogButton(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 971
    new-instance v3, Lcom/focus/launcher/WidgetsTool$8;

    invoke-direct {v3, v11}, Lcom/focus/launcher/WidgetsTool$8;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 972
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x2

    invoke-direct {v3, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v12, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 975
    iget-object v0, v1, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    const-string v3, "widgets_size_apply"

    invoke-static {v0, v3}, Lcom/focus/launcher/WidgetsTool;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v3, v1, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    invoke-static {v3}, Lcom/focus/launcher/Ui;->accent(Landroid/content/Context;)I

    move-result v3

    invoke-direct {v1, v0, v3}, Lcom/focus/launcher/WidgetsTool;->dialogButton(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v13

    .line 976
    iget-object v0, v1, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/focus/launcher/Ui;->medium(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {v13, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 977
    new-instance v0, Lcom/focus/launcher/WidgetsTool$9;

    move-object v6, v7

    move/from16 v7, v22

    move/from16 v3, v25

    invoke-direct/range {v0 .. v11}, Lcom/focus/launcher/WidgetsTool$9;-><init>(Lcom/focus/launcher/WidgetsTool;Landroid/widget/SeekBar;ILandroid/widget/SeekBar;[Z[IIILandroid/widget/SeekBar;ILandroid/app/Dialog;)V

    invoke-virtual {v13, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 997
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v0, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v12, v13, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1000
    invoke-virtual {v11, v15}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 1001
    iget-object v0, v1, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v0, v0

    const v2, 0x3f666666    # 0.9f

    mul-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    const v2, 0x3f19999a    # 0.6f

    const/4 v12, 0x0

    invoke-direct {v1, v11, v0, v12, v2}, Lcom/focus/launcher/WidgetsTool;->showDialog(Landroid/app/Dialog;IIF)V

    .line 1002
    return-void

    .line 815
    :cond_47b
    :goto_47b
    return-void
.end method

.method private showWidgetMenu(I)V
    .registers 20

    .line 635
    move-object/from16 v0, p0

    move/from16 v3, p1

    iget-object v1, v0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    if-nez v1, :cond_9

    .line 636
    return-void

    .line 638
    :cond_9
    iget-object v1, v0, Lcom/focus/launcher/WidgetsTool;->entries:Ljava/util/LinkedHashMap;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Lcom/focus/launcher/WidgetsTool$WidgetEntry;

    .line 639
    if-nez v5, :cond_19

    .line 640
    return-void

    .line 642
    :cond_19
    iget-object v1, v5, Lcom/focus/launcher/WidgetsTool$WidgetEntry;->label:Ljava/lang/String;

    if-eqz v1, :cond_20

    iget-object v1, v5, Lcom/focus/launcher/WidgetsTool$WidgetEntry;->label:Ljava/lang/String;

    goto :goto_28

    :cond_20
    iget-object v1, v0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    const-string v2, "widgets_title"

    invoke-static {v1, v2}, Lcom/focus/launcher/WidgetsTool;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_28
    move-object v4, v1

    .line 643
    iget-object v1, v0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    invoke-static {v1}, Lcom/focus/launcher/WidgetsStore;->ids(Landroid/content/Context;)Ljava/util/List;

    move-result-object v6

    .line 644
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v6, v1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v1

    .line 645
    iget-object v2, v5, Lcom/focus/launcher/WidgetsTool$WidgetEntry;->info:Landroid/appwidget/AppWidgetProviderInfo;

    const/4 v8, 0x1

    if-eqz v2, :cond_42

    iget-object v2, v5, Lcom/focus/launcher/WidgetsTool$WidgetEntry;->hostView:Landroid/appwidget/AppWidgetHostView;

    if-eqz v2, :cond_42

    move v9, v8

    goto :goto_43

    :cond_42
    const/4 v9, 0x0

    .line 646
    :goto_43
    if-lez v1, :cond_47

    move v10, v8

    goto :goto_48

    :cond_47
    const/4 v10, 0x0

    .line 647
    :goto_48
    if-ltz v1, :cond_53

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v2

    sub-int/2addr v2, v8

    if-ge v1, v2, :cond_53

    move v11, v8

    goto :goto_54

    :cond_53
    const/4 v11, 0x0

    .line 648
    :goto_54
    iget-object v1, v0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    invoke-static {v1, v3}, Lcom/focus/launcher/WidgetsStore;->customWidthDp(Landroid/content/Context;I)I

    move-result v1

    if-gtz v1, :cond_68

    iget-object v1, v0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    .line 649
    invoke-static {v1, v3}, Lcom/focus/launcher/WidgetsStore;->widthNum(Landroid/content/Context;I)I

    move-result v1

    const/4 v2, 0x6

    if-ge v1, v2, :cond_66

    goto :goto_68

    :cond_66
    const/4 v12, 0x0

    goto :goto_69

    :cond_68
    :goto_68
    move v12, v8

    .line 650
    :goto_69
    if-nez v12, :cond_73

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v1

    if-le v1, v8, :cond_73

    move v13, v8

    goto :goto_74

    :cond_73
    const/4 v13, 0x0

    .line 651
    :goto_74
    iget-object v1, v0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    invoke-static {v1, v3}, Lcom/focus/launcher/WidgetsStore;->cornerRadius(Landroid/content/Context;I)I

    move-result v1

    if-lez v1, :cond_7e

    move v14, v8

    goto :goto_7f

    :cond_7e
    const/4 v14, 0x0

    .line 652
    :goto_7f
    const v1, 0x7f080001

    invoke-direct {v0, v1}, Lcom/focus/launcher/WidgetsTool;->color(I)I

    move-result v15

    .line 654
    new-instance v2, Landroid/app/Dialog;

    iget-object v1, v0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    const v7, 0x7f0c0002

    invoke-direct {v2, v1, v7}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 655
    new-instance v7, Landroid/widget/LinearLayout;

    iget-object v1, v0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    invoke-direct {v7, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 656
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 657
    const v1, 0x7f020004

    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    .line 658
    const/high16 v1, 0x41a00000    # 20.0f

    invoke-direct {v0, v1}, Lcom/focus/launcher/WidgetsTool;->dp(F)I

    move-result v1

    const/high16 v8, 0x41c00000    # 24.0f

    invoke-direct {v0, v8}, Lcom/focus/launcher/WidgetsTool;->dp(F)I

    move-result v8

    move-object/from16 v17, v2

    const/4 v2, 0x0

    invoke-virtual {v7, v2, v1, v2, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 660
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, v0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 661
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 662
    const/4 v2, 0x2

    const/high16 v8, 0x41500000    # 13.0f

    invoke-virtual {v1, v2, v8}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 663
    const v2, 0x7f080002

    invoke-direct {v0, v2}, Lcom/focus/launcher/WidgetsTool;->color(I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 664
    iget-object v2, v0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    invoke-static {v2}, Lcom/focus/launcher/Ui;->regular(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 665
    const v2, 0x3d23d70a    # 0.04f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 666
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 667
    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 668
    const/high16 v2, 0x41e00000    # 28.0f

    invoke-direct {v0, v2}, Lcom/focus/launcher/WidgetsTool;->dp(F)I

    move-result v8

    const/high16 v3, 0x40800000    # 4.0f

    invoke-direct {v0, v3}, Lcom/focus/launcher/WidgetsTool;->dp(F)I

    move-result v3

    invoke-direct {v0, v2}, Lcom/focus/launcher/WidgetsTool;->dp(F)I

    move-result v2

    move-object/from16 v16, v4

    const/high16 v4, 0x41600000    # 14.0f

    invoke-direct {v0, v4}, Lcom/focus/launcher/WidgetsTool;->dp(F)I

    move-result v4

    invoke-virtual {v1, v8, v3, v2, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 669
    invoke-static {}, Lcom/focus/launcher/WidgetsTool;->fullWidth()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v7, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 671
    if-eqz v9, :cond_12c

    .line 672
    iget-object v1, v0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    const-string v2, "widgets_menu_size"

    invoke-static {v1, v2}, Lcom/focus/launcher/WidgetsTool;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    new-instance v0, Lcom/focus/launcher/WidgetsTool$14;

    move-object/from16 v1, p0

    move/from16 v3, p1

    move-object/from16 v4, v16

    move-object/from16 v2, v17

    invoke-direct/range {v0 .. v5}, Lcom/focus/launcher/WidgetsTool$14;-><init>(Lcom/focus/launcher/WidgetsTool;Landroid/app/Dialog;ILjava/lang/String;Lcom/focus/launcher/WidgetsTool$WidgetEntry;)V

    const/4 v4, 0x1

    move-object v5, v0

    move-object v1, v7

    move-object v2, v8

    move v3, v15

    move-object/from16 v8, v17

    move-object/from16 v0, p0

    move/from16 v7, p1

    invoke-direct/range {v0 .. v5}, Lcom/focus/launcher/WidgetsTool;->addSheetOption(Landroid/widget/LinearLayout;Ljava/lang/String;IZLandroid/view/View$OnClickListener;)V

    goto :goto_132

    .line 671
    :cond_12c
    move-object v1, v7

    move v3, v15

    move-object/from16 v8, v17

    move/from16 v7, p1

    .line 677
    :goto_132
    iget-object v2, v0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    if-eqz v14, :cond_139

    const-string v4, "widgets_menu_unround"

    goto :goto_13b

    :cond_139
    const-string v4, "widgets_menu_round"

    :goto_13b
    invoke-static {v2, v4}, Lcom/focus/launcher/WidgetsTool;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v5, Lcom/focus/launcher/WidgetsTool$15;

    invoke-direct {v5, v0, v8, v7, v14}, Lcom/focus/launcher/WidgetsTool$15;-><init>(Lcom/focus/launcher/WidgetsTool;Landroid/app/Dialog;IZ)V

    move v4, v9

    invoke-direct/range {v0 .. v5}, Lcom/focus/launcher/WidgetsTool;->addSheetOption(Landroid/widget/LinearLayout;Ljava/lang/String;IZLandroid/view/View$OnClickListener;)V

    .line 683
    iget-object v2, v0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    const-string v4, "widgets_menu_up"

    invoke-static {v2, v4}, Lcom/focus/launcher/WidgetsTool;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v5, Lcom/focus/launcher/WidgetsTool$16;

    invoke-direct {v5, v0, v8, v7}, Lcom/focus/launcher/WidgetsTool$16;-><init>(Lcom/focus/launcher/WidgetsTool;Landroid/app/Dialog;I)V

    move v4, v10

    invoke-direct/range {v0 .. v5}, Lcom/focus/launcher/WidgetsTool;->addSheetOption(Landroid/widget/LinearLayout;Ljava/lang/String;IZLandroid/view/View$OnClickListener;)V

    .line 688
    iget-object v2, v0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    const-string v4, "widgets_menu_down"

    invoke-static {v2, v4}, Lcom/focus/launcher/WidgetsTool;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v5, Lcom/focus/launcher/WidgetsTool$17;

    invoke-direct {v5, v0, v8, v7}, Lcom/focus/launcher/WidgetsTool$17;-><init>(Lcom/focus/launcher/WidgetsTool;Landroid/app/Dialog;I)V

    move v4, v11

    invoke-direct/range {v0 .. v5}, Lcom/focus/launcher/WidgetsTool;->addSheetOption(Landroid/widget/LinearLayout;Ljava/lang/String;IZLandroid/view/View$OnClickListener;)V

    .line 693
    if-eqz v12, :cond_17e

    .line 694
    iget-object v2, v0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    const-string v4, "widgets_menu_full"

    invoke-static {v2, v4}, Lcom/focus/launcher/WidgetsTool;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v5, Lcom/focus/launcher/WidgetsTool$18;

    invoke-direct {v5, v0, v8, v7}, Lcom/focus/launcher/WidgetsTool$18;-><init>(Lcom/focus/launcher/WidgetsTool;Landroid/app/Dialog;I)V

    const/4 v4, 0x1

    invoke-direct/range {v0 .. v5}, Lcom/focus/launcher/WidgetsTool;->addSheetOption(Landroid/widget/LinearLayout;Ljava/lang/String;IZLandroid/view/View$OnClickListener;)V

    goto :goto_191

    .line 699
    :cond_17e
    if-eqz v13, :cond_191

    .line 700
    iget-object v2, v0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    const-string v4, "widgets_menu_side"

    invoke-static {v2, v4}, Lcom/focus/launcher/WidgetsTool;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v5, Lcom/focus/launcher/WidgetsTool$19;

    invoke-direct {v5, v0, v8, v7, v6}, Lcom/focus/launcher/WidgetsTool$19;-><init>(Lcom/focus/launcher/WidgetsTool;Landroid/app/Dialog;ILjava/util/List;)V

    const/4 v4, 0x1

    invoke-direct/range {v0 .. v5}, Lcom/focus/launcher/WidgetsTool;->addSheetOption(Landroid/widget/LinearLayout;Ljava/lang/String;IZLandroid/view/View$OnClickListener;)V

    .line 706
    :cond_191
    :goto_191
    iget-object v2, v0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    const-string v3, "widgets_menu_remove"

    invoke-static {v2, v3}, Lcom/focus/launcher/WidgetsTool;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v5, Lcom/focus/launcher/WidgetsTool$20;

    invoke-direct {v5, v0, v8, v7}, Lcom/focus/launcher/WidgetsTool$20;-><init>(Lcom/focus/launcher/WidgetsTool;Landroid/app/Dialog;I)V

    const v3, -0x1f7a7b

    const/4 v4, 0x1

    invoke-direct/range {v0 .. v5}, Lcom/focus/launcher/WidgetsTool;->addSheetOption(Landroid/widget/LinearLayout;Ljava/lang/String;IZLandroid/view/View$OnClickListener;)V

    .line 711
    invoke-virtual {v8, v1}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 712
    const/16 v1, 0x50

    const v2, 0x3f0ccccd    # 0.55f

    const/4 v3, -0x1

    invoke-direct {v0, v8, v3, v1, v2}, Lcom/focus/launcher/WidgetsTool;->showDialog(Landroid/app/Dialog;IIF)V

    .line 713
    return-void
.end method

.method private sliderHeader(Ljava/lang/String;Landroid/widget/TextView;)Landroid/widget/LinearLayout;
    .registers 8

    .line 796
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 797
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 798
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 799
    const v2, 0x7f080001

    invoke-direct {p0, v2}, Lcom/focus/launcher/WidgetsTool;->color(I)I

    move-result v2

    iget-object v3, p0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    invoke-static {v3}, Lcom/focus/launcher/Ui;->regular(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v3

    const/high16 v4, 0x41600000    # 14.0f

    invoke-direct {p0, p1, v4, v2, v3}, Lcom/focus/launcher/WidgetsTool;->dialogText(Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object p1

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, -0x2

    invoke-direct {v2, v1, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 801
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 803
    return-object v0
.end method

.method private syncLayout()V
    .registers 9

    .line 361
    iget-object v0, p0, Lcom/focus/launcher/WidgetsTool;->root:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_93

    iget-object v0, p0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    if-nez v0, :cond_a

    goto/16 :goto_93

    .line 364
    :cond_a
    invoke-direct {p0}, Lcom/focus/launcher/WidgetsTool;->getAvailableWidthPx()I

    move-result v0

    .line 365
    iget-object v1, p0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    invoke-static {v1}, Lcom/focus/launcher/WidgetsStore;->ids(Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    .line 366
    invoke-direct {p0, v1, v0}, Lcom/focus/launcher/WidgetsTool;->buildLayoutKey(Ljava/util/List;I)Ljava/lang/String;

    move-result-object v2

    .line 367
    iget-object v3, p0, Lcom/focus/launcher/WidgetsTool;->lastLayoutKey:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    .line 368
    xor-int/lit8 v4, v3, 0x1

    if-eqz v3, :cond_62

    .line 369
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_26
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v6, 0x1

    if-eqz v5, :cond_51

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    .line 370
    iget-object v7, p0, Lcom/focus/launcher/WidgetsTool;->entries:Ljava/util/LinkedHashMap;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v7, v5}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/focus/launcher/WidgetsTool$WidgetEntry;

    .line 371
    if-eqz v5, :cond_4f

    iget-object v5, v5, Lcom/focus/launcher/WidgetsTool$WidgetEntry;->wrapper:Lcom/focus/launcher/WidgetLongPressLayout;

    invoke-direct {p0, v5}, Lcom/focus/launcher/WidgetsTool;->isAttachedToWidgetList(Landroid/view/View;)Z

    move-result v5

    if-nez v5, :cond_4e

    goto :goto_4f

    .line 375
    :cond_4e
    goto :goto_26

    .line 372
    :cond_4f
    :goto_4f
    nop

    .line 373
    move v4, v6

    .line 376
    :cond_51
    if-nez v4, :cond_62

    iget-object v3, p0, Lcom/focus/launcher/WidgetsTool;->widgetList:Landroid/widget/LinearLayout;

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v3

    if-nez v3, :cond_62

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_62

    .line 377
    move v4, v6

    .line 380
    :cond_62
    if-eqz v4, :cond_6a

    .line 381
    invoke-direct {p0, v1, v0}, Lcom/focus/launcher/WidgetsTool;->layoutRows(Ljava/util/List;I)V

    .line 382
    iput-object v2, p0, Lcom/focus/launcher/WidgetsTool;->lastLayoutKey:Ljava/lang/String;

    goto :goto_92

    .line 384
    :cond_6a
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_92

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 385
    iget-object v2, p0, Lcom/focus/launcher/WidgetsTool;->entries:Ljava/util/LinkedHashMap;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/focus/launcher/WidgetsTool$WidgetEntry;

    .line 386
    if-eqz v2, :cond_91

    .line 387
    iget-object v3, v2, Lcom/focus/launcher/WidgetsTool$WidgetEntry;->info:Landroid/appwidget/AppWidgetProviderInfo;

    invoke-direct {p0, v2, v1, v3}, Lcom/focus/launcher/WidgetsTool;->applyEntrySize(Lcom/focus/launcher/WidgetsTool$WidgetEntry;ILandroid/appwidget/AppWidgetProviderInfo;)V

    .line 389
    :cond_91
    goto :goto_6e

    .line 391
    :cond_92
    :goto_92
    return-void

    .line 362
    :cond_93
    :goto_93
    return-void
.end method

.method static text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 120
    if-nez p0, :cond_3

    .line 121
    return-object p1

    .line 123
    :cond_3
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "string"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 124
    if-eqz v0, :cond_17

    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    :cond_17
    return-object p1
.end method

.method private tintSeekBar(Landroid/widget/SeekBar;)V
    .registers 3

    .line 764
    iget-object v0, p0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/focus/launcher/Ui;->accent(Landroid/content/Context;)I

    move-result v0

    invoke-static {v0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    .line 766
    :try_start_a
    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    .line 767
    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setThumbTintList(Landroid/content/res/ColorStateList;)V

    .line 768
    const v0, -0xd5d5d6

    invoke-static {v0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setProgressBackgroundTintList(Landroid/content/res/ColorStateList;)V
    :try_end_1a
    .catchall {:try_start_a .. :try_end_1a} :catchall_1b

    .line 770
    goto :goto_1c

    .line 769
    :catchall_1b
    move-exception p1

    .line 771
    :goto_1c
    return-void
.end method

.method private updateWidthChips([Landroid/widget/TextView;I)V
    .registers 8

    .line 751
    const/4 v0, 0x0

    move v1, v0

    :goto_2
    array-length v2, p1

    if-ge v1, v2, :cond_45

    .line 752
    aget-object v2, p1, v1

    .line 753
    if-nez v2, :cond_a

    .line 754
    goto :goto_42

    .line 756
    :cond_a
    sget-object v3, Lcom/focus/launcher/WidgetsTool;->WIDTH_VALUES:[I

    aget v3, v3, v1

    if-ne v3, p2, :cond_12

    const/4 v3, 0x1

    goto :goto_13

    :cond_12
    move v3, v0

    .line 757
    :goto_13
    if-eqz v3, :cond_19

    const v4, 0x7f020003

    goto :goto_1c

    :cond_19
    const v4, 0x7f020001

    :goto_1c
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 758
    if-eqz v3, :cond_28

    iget-object v4, p0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    invoke-static {v4}, Lcom/focus/launcher/Ui;->accent(Landroid/content/Context;)I

    move-result v4

    goto :goto_2f

    :cond_28
    const v4, 0x7f080002

    invoke-direct {p0, v4}, Lcom/focus/launcher/WidgetsTool;->color(I)I

    move-result v4

    :goto_2f
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 759
    iget-object v4, p0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    if-eqz v3, :cond_3b

    invoke-static {v4}, Lcom/focus/launcher/Ui;->medium(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v3

    goto :goto_3f

    :cond_3b
    invoke-static {v4}, Lcom/focus/launcher/Ui;->regular(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v3

    :goto_3f
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 751
    :goto_42
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 761
    :cond_45
    return-void
.end method


# virtual methods
.method public badge(Landroid/content/Context;)Ljava/lang/String;
    .registers 4

    .line 172
    invoke-static {p1}, Lcom/focus/launcher/WidgetsStore;->ids(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    .line 173
    if-gtz v0, :cond_c

    const/4 p1, 0x0

    goto :goto_12

    :cond_c
    const-string v1, "widgets_count"

    invoke-static {p1, v1, v0}, Lcom/focus/launcher/WidgetsTool;->quantity(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    :goto_12
    return-object p1
.end method

.method public createContent(Landroid/app/Activity;Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Ljava/lang/Runnable;)Landroid/view/View;
    .registers 10

    .line 183
    iput-object p1, p0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    .line 184
    iput-object p4, p0, Lcom/focus/launcher/WidgetsTool;->onChanged:Ljava/lang/Runnable;

    .line 185
    invoke-static {p1}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object p2

    iput-object p2, p0, Lcom/focus/launcher/WidgetsTool;->widgetManager:Landroid/appwidget/AppWidgetManager;

    .line 186
    new-instance p2, Ljava/lang/ref/WeakReference;

    invoke-direct {p2, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object p2, Lcom/focus/launcher/WidgetsTool;->activeTool:Ljava/lang/ref/WeakReference;

    .line 187
    invoke-static {p1}, Lcom/focus/launcher/WidgetsTool;->host(Landroid/content/Context;)Lcom/focus/launcher/FocusWidgetHost;

    .line 189
    new-instance p2, Landroid/widget/LinearLayout;

    invoke-direct {p2, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/focus/launcher/WidgetsTool;->root:Landroid/widget/LinearLayout;

    .line 190
    iget-object p2, p0, Lcom/focus/launcher/WidgetsTool;->root:Landroid/widget/LinearLayout;

    const/4 p3, 0x1

    invoke-virtual {p2, p3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 191
    iget-object p2, p0, Lcom/focus/launcher/WidgetsTool;->root:Landroid/widget/LinearLayout;

    new-instance p4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v0, -0x1

    const/4 v1, -0x2

    invoke-direct {p4, v0, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p2, p4}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 194
    new-instance p2, Landroid/widget/LinearLayout;

    invoke-direct {p2, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/focus/launcher/WidgetsTool;->widgetList:Landroid/widget/LinearLayout;

    .line 195
    iget-object p2, p0, Lcom/focus/launcher/WidgetsTool;->widgetList:Landroid/widget/LinearLayout;

    invoke-virtual {p2, p3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 196
    iget-object p2, p0, Lcom/focus/launcher/WidgetsTool;->root:Landroid/widget/LinearLayout;

    iget-object p4, p0, Lcom/focus/launcher/WidgetsTool;->widgetList:Landroid/widget/LinearLayout;

    invoke-static {}, Lcom/focus/launcher/WidgetsTool;->fullWidth()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {p2, p4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 198
    new-instance p2, Landroid/widget/TextView;

    invoke-direct {p2, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/focus/launcher/WidgetsTool;->emptyView:Landroid/widget/TextView;

    .line 199
    iget-object p2, p0, Lcom/focus/launcher/WidgetsTool;->emptyView:Landroid/widget/TextView;

    const-string p4, "widgets_empty"

    invoke-static {p1, p4}, Lcom/focus/launcher/WidgetsTool;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p2, p4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 200
    iget-object p2, p0, Lcom/focus/launcher/WidgetsTool;->emptyView:Landroid/widget/TextView;

    const/high16 p4, 0x41500000    # 13.0f

    const/4 v0, 0x2

    invoke-virtual {p2, v0, p4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 201
    iget-object p2, p0, Lcom/focus/launcher/WidgetsTool;->emptyView:Landroid/widget/TextView;

    const p4, 0x7f080003

    invoke-direct {p0, p4}, Lcom/focus/launcher/WidgetsTool;->color(I)I

    move-result p4

    invoke-virtual {p2, p4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 202
    iget-object p2, p0, Lcom/focus/launcher/WidgetsTool;->emptyView:Landroid/widget/TextView;

    invoke-static {p1}, Lcom/focus/launcher/Ui;->regular(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object p4

    invoke-virtual {p2, p4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 203
    iget-object p2, p0, Lcom/focus/launcher/WidgetsTool;->emptyView:Landroid/widget/TextView;

    const/16 p4, 0x11

    invoke-virtual {p2, p4}, Landroid/widget/TextView;->setGravity(I)V

    .line 204
    iget-object p2, p0, Lcom/focus/launcher/WidgetsTool;->emptyView:Landroid/widget/TextView;

    const/4 v1, 0x0

    const v2, 0x3f933333    # 1.15f

    invoke-virtual {p2, v1, v2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 205
    iget-object p2, p0, Lcom/focus/launcher/WidgetsTool;->emptyView:Landroid/widget/TextView;

    const/high16 v1, 0x41000000    # 8.0f

    invoke-direct {p0, v1}, Lcom/focus/launcher/WidgetsTool;->dp(F)I

    move-result v2

    const/high16 v3, 0x41800000    # 16.0f

    invoke-direct {p0, v3}, Lcom/focus/launcher/WidgetsTool;->dp(F)I

    move-result v3

    invoke-direct {p0, v1}, Lcom/focus/launcher/WidgetsTool;->dp(F)I

    move-result v1

    const/high16 v4, 0x40c00000    # 6.0f

    invoke-direct {p0, v4}, Lcom/focus/launcher/WidgetsTool;->dp(F)I

    move-result v4

    invoke-virtual {p2, v2, v3, v1, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 206
    iget-object p2, p0, Lcom/focus/launcher/WidgetsTool;->root:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/focus/launcher/WidgetsTool;->emptyView:Landroid/widget/TextView;

    invoke-static {}, Lcom/focus/launcher/WidgetsTool;->fullWidth()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {p2, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 208
    new-instance p2, Landroid/widget/TextView;

    invoke-direct {p2, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 209
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "+  "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "widgets_add"

    invoke-static {p1, v2}, Lcom/focus/launcher/WidgetsTool;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 210
    const/high16 v1, 0x41600000    # 14.0f

    invoke-virtual {p2, v0, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 211
    invoke-static {p1}, Lcom/focus/launcher/Ui;->accent(Landroid/content/Context;)I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 212
    invoke-static {p1}, Lcom/focus/launcher/Ui;->medium(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 213
    invoke-virtual {p2, p4}, Landroid/widget/TextView;->setGravity(I)V

    .line 214
    const/high16 p1, 0x41400000    # 12.0f

    invoke-direct {p0, p1}, Lcom/focus/launcher/WidgetsTool;->dp(F)I

    move-result p4

    invoke-direct {p0, p1}, Lcom/focus/launcher/WidgetsTool;->dp(F)I

    move-result v0

    invoke-direct {p0, p1}, Lcom/focus/launcher/WidgetsTool;->dp(F)I

    move-result p1

    invoke-direct {p0, v1}, Lcom/focus/launcher/WidgetsTool;->dp(F)I

    move-result v1

    invoke-virtual {p2, p4, v0, p1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 215
    const p1, 0x7f020009

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 216
    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setClickable(Z)V

    .line 217
    const/4 p1, 0x0

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 218
    new-instance p1, Lcom/focus/launcher/WidgetsTool$10;

    invoke-direct {p1, p0}, Lcom/focus/launcher/WidgetsTool$10;-><init>(Lcom/focus/launcher/WidgetsTool;)V

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 219
    iget-object p1, p0, Lcom/focus/launcher/WidgetsTool;->root:Landroid/widget/LinearLayout;

    invoke-static {}, Lcom/focus/launcher/WidgetsTool;->fullWidth()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p3

    invoke-virtual {p1, p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 221
    iget-object p1, p0, Lcom/focus/launcher/WidgetsTool;->root:Landroid/widget/LinearLayout;

    new-instance p2, Lcom/focus/launcher/WidgetsTool$11;

    invoke-direct {p2, p0}, Lcom/focus/launcher/WidgetsTool$11;-><init>(Lcom/focus/launcher/WidgetsTool;)V

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 229
    invoke-virtual {p0}, Lcom/focus/launcher/WidgetsTool;->refresh()V

    .line 230
    iget-object p1, p0, Lcom/focus/launcher/WidgetsTool;->root:Landroid/widget/LinearLayout;

    new-instance p2, Lcom/focus/launcher/WidgetsTool$12;

    invoke-direct {p2, p0}, Lcom/focus/launcher/WidgetsTool$12;-><init>(Lcom/focus/launcher/WidgetsTool;)V

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->post(Ljava/lang/Runnable;)Z

    .line 231
    iget-object p1, p0, Lcom/focus/launcher/WidgetsTool;->root:Landroid/widget/LinearLayout;

    return-object p1
.end method

.method public description(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    .line 167
    const-string v0, "widgets_description"

    invoke-static {p1, v0}, Lcom/focus/launcher/WidgetsTool;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public hasSettings()Z
    .registers 2

    .line 178
    const/4 v0, 0x0

    return v0
.end method

.method public id()Ljava/lang/String;
    .registers 2

    .line 157
    const-string v0, "widgets"

    return-object v0
.end method

.method synthetic lambda$createContent$1$com-focus-launcher-WidgetsTool(Landroid/view/View;)V
    .registers 2

    .line 218
    invoke-direct {p0}, Lcom/focus/launcher/WidgetsTool;->openPicker()V

    return-void
.end method

.method synthetic lambda$createContent$2$com-focus-launcher-WidgetsTool(Landroid/view/View;IIIIIIII)V
    .registers 10

    .line 222
    sub-int/2addr p4, p2

    .line 223
    if-lez p4, :cond_13

    iget p1, p0, Lcom/focus/launcher/WidgetsTool;->lastRootWidthPx:I

    if-eq p4, p1, :cond_13

    .line 224
    iput p4, p0, Lcom/focus/launcher/WidgetsTool;->lastRootWidthPx:I

    .line 225
    iget-object p1, p0, Lcom/focus/launcher/WidgetsTool;->root:Landroid/widget/LinearLayout;

    new-instance p2, Lcom/focus/launcher/WidgetsTool$12;

    invoke-direct {p2, p0}, Lcom/focus/launcher/WidgetsTool$12;-><init>(Lcom/focus/launcher/WidgetsTool;)V

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->post(Ljava/lang/Runnable;)Z

    .line 227
    :cond_13
    return-void
.end method

.method synthetic lambda$createEntry$3$com-focus-launcher-WidgetsTool(I)V
    .registers 2

    .line 462
    invoke-direct {p0, p1}, Lcom/focus/launcher/WidgetsTool;->showWidgetMenu(I)V

    return-void
.end method

.method synthetic lambda$showSizeDialog$11$com-focus-launcher-WidgetsTool([II[ZILandroid/widget/TextView;Landroid/widget/SeekBar;I[Landroid/widget/TextView;Landroid/view/View;)V
    .registers 11

    .line 894
    const/4 p9, 0x0

    aput p2, p1, p9

    .line 895
    const/4 v0, 0x1

    aput-boolean v0, p3, p9

    .line 896
    invoke-direct {p0, p4, p2}, Lcom/focus/launcher/WidgetsTool;->presetWidthDp(II)I

    move-result p2

    .line 897
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string p4, " dp"

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p5, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 898
    invoke-virtual {p6}, Landroid/widget/SeekBar;->getMax()I

    move-result p3

    sub-int/2addr p2, p7

    invoke-static {p9, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    invoke-static {p3, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    invoke-virtual {p6, p2}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 899
    aget p1, p1, p9

    invoke-direct {p0, p8, p1}, Lcom/focus/launcher/WidgetsTool;->updateWidthChips([Landroid/widget/TextView;I)V

    .line 900
    return-void
.end method

.method synthetic lambda$showSizeDialog$12$com-focus-launcher-WidgetsTool(IILandroid/widget/TextView;[Z[Landroid/widget/TextView;IZ)V
    .registers 8

    .line 917
    add-int/2addr p2, p6

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 918
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " dp"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 919
    if-eqz p7, :cond_24

    .line 920
    const/4 p1, 0x0

    aput-boolean p1, p4, p1

    .line 921
    const/4 p1, -0x1

    invoke-direct {p0, p5, p1}, Lcom/focus/launcher/WidgetsTool;->updateWidthChips([Landroid/widget/TextView;I)V

    .line 923
    :cond_24
    return-void
.end method

.method synthetic lambda$showSizeDialog$14$com-focus-launcher-WidgetsTool(Landroid/widget/TextView;IZ)V
    .registers 4

    .line 949
    nop

    .line 950
    if-gtz p2, :cond_c

    iget-object p2, p0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    const-string p3, "widgets_corners_off"

    invoke-static {p2, p3}, Lcom/focus/launcher/WidgetsTool;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    goto :goto_1f

    :cond_c
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " dp"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 949
    :goto_1f
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method synthetic lambda$showSizeDialog$15$com-focus-launcher-WidgetsTool(ILandroid/app/Dialog;Landroid/view/View;)V
    .registers 10

    .line 964
    iget-object v0, p0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v2, 0x6

    const/4 v3, 0x0

    move v1, p1

    invoke-static/range {v0 .. v5}, Lcom/focus/launcher/WidgetsStore;->setWidgetStyle(Landroid/content/Context;IIIII)V

    .line 965
    invoke-direct {p0}, Lcom/focus/launcher/WidgetsTool;->syncLayout()V

    .line 966
    invoke-virtual {p2}, Landroid/app/Dialog;->dismiss()V

    .line 967
    return-void
.end method

.method synthetic lambda$showSizeDialog$17$com-focus-launcher-WidgetsTool(Landroid/widget/SeekBar;ILandroid/widget/SeekBar;[Z[IIILandroid/widget/SeekBar;ILandroid/app/Dialog;Landroid/view/View;)V
    .registers 12

    .line 978
    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result p1

    add-int/lit8 p1, p1, 0x3c

    const/16 p11, 0x384

    invoke-static {p11, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 979
    const/4 p11, 0x0

    if-ne p1, p2, :cond_10

    .line 980
    move p1, p11

    .line 982
    :cond_10
    const/16 p2, 0x30

    invoke-virtual {p3}, Landroid/widget/SeekBar;->getProgress()I

    move-result p3

    invoke-static {p2, p3}, Ljava/lang/Math;->min(II)I

    move-result p2

    invoke-static {p11, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 983
    nop

    .line 984
    nop

    .line 985
    aget-boolean p3, p4, p11

    if-eqz p3, :cond_29

    .line 986
    aget p3, p5, p11

    move p4, p3

    move p5, p11

    goto :goto_38

    .line 988
    :cond_29
    invoke-virtual {p8}, Landroid/widget/SeekBar;->getProgress()I

    move-result p3

    add-int/2addr p7, p3

    invoke-static {p6, p7}, Ljava/lang/Math;->min(II)I

    move-result p3

    .line 989
    const/4 p4, 0x6

    if-ge p3, p6, :cond_37

    .line 990
    move p5, p3

    goto :goto_38

    .line 989
    :cond_37
    move p5, p11

    .line 993
    :goto_38
    move p7, p2

    iget-object p2, p0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    move p6, p1

    move p3, p9

    invoke-static/range {p2 .. p7}, Lcom/focus/launcher/WidgetsStore;->setWidgetStyle(Landroid/content/Context;IIIII)V

    .line 994
    invoke-direct {p0}, Lcom/focus/launcher/WidgetsTool;->syncLayout()V

    .line 995
    invoke-virtual {p10}, Landroid/app/Dialog;->dismiss()V

    .line 996
    return-void
.end method

.method synthetic lambda$showWidgetMenu$10$com-focus-launcher-WidgetsTool(Landroid/app/Dialog;ILandroid/view/View;)V
    .registers 4

    .line 707
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 708
    invoke-direct {p0, p2}, Lcom/focus/launcher/WidgetsTool;->removeWidget(I)V

    .line 709
    return-void
.end method

.method synthetic lambda$showWidgetMenu$4$com-focus-launcher-WidgetsTool(Landroid/app/Dialog;ILjava/lang/String;Lcom/focus/launcher/WidgetsTool$WidgetEntry;Landroid/view/View;)V
    .registers 6

    .line 673
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 674
    iget-object p1, p4, Lcom/focus/launcher/WidgetsTool$WidgetEntry;->info:Landroid/appwidget/AppWidgetProviderInfo;

    invoke-direct {p0, p2, p3, p1}, Lcom/focus/launcher/WidgetsTool;->showSizeDialog(ILjava/lang/String;Landroid/appwidget/AppWidgetProviderInfo;)V

    .line 675
    return-void
.end method

.method synthetic lambda$showWidgetMenu$5$com-focus-launcher-WidgetsTool(Landroid/app/Dialog;IZLandroid/view/View;)V
    .registers 5

    .line 679
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 680
    iget-object p1, p0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    if-eqz p3, :cond_9

    const/4 p3, 0x0

    goto :goto_b

    :cond_9
    const/16 p3, 0x14

    :goto_b
    invoke-static {p1, p2, p3}, Lcom/focus/launcher/WidgetsStore;->setCornerRadius(Landroid/content/Context;II)V

    .line 681
    invoke-direct {p0}, Lcom/focus/launcher/WidgetsTool;->syncLayout()V

    .line 682
    return-void
.end method

.method synthetic lambda$showWidgetMenu$6$com-focus-launcher-WidgetsTool(Landroid/app/Dialog;ILandroid/view/View;)V
    .registers 4

    .line 684
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 685
    iget-object p1, p0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    const/4 p3, -0x1

    invoke-static {p1, p2, p3}, Lcom/focus/launcher/WidgetsStore;->move(Landroid/content/Context;II)V

    .line 686
    invoke-virtual {p0}, Lcom/focus/launcher/WidgetsTool;->refresh()V

    .line 687
    return-void
.end method

.method synthetic lambda$showWidgetMenu$7$com-focus-launcher-WidgetsTool(Landroid/app/Dialog;ILandroid/view/View;)V
    .registers 4

    .line 689
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 690
    iget-object p1, p0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    const/4 p3, 0x1

    invoke-static {p1, p2, p3}, Lcom/focus/launcher/WidgetsStore;->move(Landroid/content/Context;II)V

    .line 691
    invoke-virtual {p0}, Lcom/focus/launcher/WidgetsTool;->refresh()V

    .line 692
    return-void
.end method

.method synthetic lambda$showWidgetMenu$8$com-focus-launcher-WidgetsTool(Landroid/app/Dialog;ILandroid/view/View;)V
    .registers 4

    .line 695
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 696
    iget-object p1, p0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    const/4 p3, 0x6

    invoke-static {p1, p2, p3}, Lcom/focus/launcher/WidgetsStore;->setWidthNum(Landroid/content/Context;II)V

    .line 697
    invoke-virtual {p0}, Lcom/focus/launcher/WidgetsTool;->refresh()V

    .line 698
    return-void
.end method

.method synthetic lambda$showWidgetMenu$9$com-focus-launcher-WidgetsTool(Landroid/app/Dialog;ILjava/util/List;Landroid/view/View;)V
    .registers 5

    .line 701
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 702
    invoke-direct {p0, p2, p3}, Lcom/focus/launcher/WidgetsTool;->pairSideBySide(ILjava/util/List;)V

    .line 703
    invoke-virtual {p0}, Lcom/focus/launcher/WidgetsTool;->refresh()V

    .line 704
    return-void
.end method

.method public onHidden()V
    .registers 2

    .line 1077
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/focus/launcher/WidgetsTool;->pageShown:Z

    .line 1078
    return-void
.end method

.method public onShown()V
    .registers 2

    .line 1071
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/focus/launcher/WidgetsTool;->pageShown:Z

    .line 1072
    invoke-virtual {p0}, Lcom/focus/launcher/WidgetsTool;->refresh()V

    .line 1073
    return-void
.end method

.method public openSettings(Landroid/app/Activity;Ljava/lang/Runnable;)V
    .registers 3

    .line 1082
    return-void
.end method

.method public refresh()V
    .registers 11

    .line 247
    iget-object v0, p0, Lcom/focus/launcher/WidgetsTool;->root:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_102

    iget-object v0, p0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    if-nez v0, :cond_a

    goto/16 :goto_102

    .line 250
    :cond_a
    iget-boolean v0, p0, Lcom/focus/launcher/WidgetsTool;->refreshing:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_12

    .line 251
    iput-boolean v1, p0, Lcom/focus/launcher/WidgetsTool;->refreshPending:Z

    .line 252
    return-void

    .line 254
    :cond_12
    iput-boolean v1, p0, Lcom/focus/launcher/WidgetsTool;->refreshing:Z

    .line 256
    const/4 v0, 0x0

    :try_start_15
    iget-object v2, p0, Lcom/focus/launcher/WidgetsTool;->widgetManager:Landroid/appwidget/AppWidgetManager;

    if-nez v2, :cond_21

    .line 257
    iget-object v2, p0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    invoke-static {v2}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v2

    iput-object v2, p0, Lcom/focus/launcher/WidgetsTool;->widgetManager:Landroid/appwidget/AppWidgetManager;

    .line 259
    :cond_21
    iget-object v2, p0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    invoke-static {v2}, Lcom/focus/launcher/WidgetsStore;->ids(Landroid/content/Context;)Ljava/util/List;

    move-result-object v2

    .line 261
    iget-object v3, p0, Lcom/focus/launcher/WidgetsTool;->entries:Ljava/util/LinkedHashMap;

    invoke-virtual {v3}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    .line 262
    :goto_31
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_56

    .line 263
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 264
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_55

    .line 265
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/focus/launcher/WidgetsTool$WidgetEntry;

    iget-object v4, v4, Lcom/focus/launcher/WidgetsTool$WidgetEntry;->wrapper:Lcom/focus/launcher/WidgetLongPressLayout;

    invoke-static {v4}, Lcom/focus/launcher/WidgetsTool;->removeFromParent(Landroid/view/View;)V

    .line 266
    invoke-interface {v3}, Ljava/util/Iterator;->remove()V

    .line 268
    :cond_55
    goto :goto_31

    .line 270
    :cond_56
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_5a
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_b9

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4
    :try_end_6a
    .catchall {:try_start_15 .. :try_end_6a} :catchall_f4

    .line 271
    nop

    .line 273
    const/4 v5, 0x0

    :try_start_6c
    iget-object v6, p0, Lcom/focus/launcher/WidgetsTool;->widgetManager:Landroid/appwidget/AppWidgetManager;

    invoke-virtual {v6, v4}, Landroid/appwidget/AppWidgetManager;->getAppWidgetInfo(I)Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v6
    :try_end_72
    .catchall {:try_start_6c .. :try_end_72} :catchall_73

    .line 275
    goto :goto_75

    .line 274
    :catchall_73
    move-exception v6

    move-object v6, v5

    .line 276
    :goto_75
    if-nez v6, :cond_79

    move v7, v1

    goto :goto_7a

    :cond_79
    move v7, v0

    .line 277
    :goto_7a
    :try_start_7a
    iget-object v8, p0, Lcom/focus/launcher/WidgetsTool;->entries:Ljava/util/LinkedHashMap;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/focus/launcher/WidgetsTool$WidgetEntry;

    .line 278
    if-eqz v8, :cond_9b

    iget-boolean v9, v8, Lcom/focus/launcher/WidgetsTool$WidgetEntry;->unavailable:Z

    if-eq v9, v7, :cond_9b

    .line 279
    iget-object v7, v8, Lcom/focus/launcher/WidgetsTool$WidgetEntry;->wrapper:Lcom/focus/launcher/WidgetLongPressLayout;

    invoke-static {v7}, Lcom/focus/launcher/WidgetsTool;->removeFromParent(Landroid/view/View;)V

    .line 280
    iget-object v7, p0, Lcom/focus/launcher/WidgetsTool;->entries:Ljava/util/LinkedHashMap;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 281
    goto :goto_9c

    .line 283
    :cond_9b
    move-object v5, v8

    :goto_9c
    if-nez v5, :cond_ac

    .line 284
    invoke-direct {p0, v4, v6}, Lcom/focus/launcher/WidgetsTool;->createEntry(ILandroid/appwidget/AppWidgetProviderInfo;)Lcom/focus/launcher/WidgetsTool$WidgetEntry;

    move-result-object v5

    .line 285
    iget-object v6, p0, Lcom/focus/launcher/WidgetsTool;->entries:Ljava/util/LinkedHashMap;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v6, v4, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_b8

    .line 286
    :cond_ac
    if-eqz v6, :cond_b8

    .line 287
    iput-object v6, v5, Lcom/focus/launcher/WidgetsTool$WidgetEntry;->info:Landroid/appwidget/AppWidgetProviderInfo;

    .line 288
    invoke-direct {p0, v6}, Lcom/focus/launcher/WidgetsTool;->labelFor(Landroid/appwidget/AppWidgetProviderInfo;)Ljava/lang/String;

    move-result-object v4

    .line 289
    if-eqz v4, :cond_b8

    .line 290
    iput-object v4, v5, Lcom/focus/launcher/WidgetsTool$WidgetEntry;->label:Ljava/lang/String;

    .line 293
    :cond_b8
    :goto_b8
    goto :goto_5a

    .line 295
    :cond_b9
    invoke-direct {p0}, Lcom/focus/launcher/WidgetsTool;->syncLayout()V

    .line 296
    iget-object v3, p0, Lcom/focus/launcher/WidgetsTool;->emptyView:Landroid/widget/TextView;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_c6

    move v4, v0

    goto :goto_c8

    :cond_c6
    const/16 v4, 0x8

    :goto_c8
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 298
    iget-boolean v3, p0, Lcom/focus/launcher/WidgetsTool;->pageShown:Z

    if-eqz v3, :cond_f5

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_f5

    iget-object v2, p0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    invoke-static {v2}, Lcom/focus/launcher/WidgetsStore;->hintShown(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_f5

    .line 299
    iget-object v2, p0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    iget-object v3, p0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    const-string v4, "widgets_longpress_hint"

    invoke-static {v3, v4}, Lcom/focus/launcher/WidgetsTool;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .line 300
    iget-object v1, p0, Lcom/focus/launcher/WidgetsTool;->activity:Landroid/app/Activity;

    invoke-static {v1}, Lcom/focus/launcher/WidgetsStore;->setHintShown(Landroid/content/Context;)V
    :try_end_f3
    .catchall {:try_start_7a .. :try_end_f3} :catchall_f4

    goto :goto_f5

    .line 302
    :catchall_f4
    move-exception v1

    .line 304
    :cond_f5
    :goto_f5
    iput-boolean v0, p0, Lcom/focus/launcher/WidgetsTool;->refreshing:Z

    .line 305
    nop

    .line 306
    iget-boolean v1, p0, Lcom/focus/launcher/WidgetsTool;->refreshPending:Z

    if-eqz v1, :cond_101

    .line 307
    iput-boolean v0, p0, Lcom/focus/launcher/WidgetsTool;->refreshPending:Z

    .line 308
    invoke-virtual {p0}, Lcom/focus/launcher/WidgetsTool;->refresh()V

    .line 310
    :cond_101
    return-void

    .line 248
    :cond_102
    :goto_102
    return-void
.end method

.method public title(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    .line 162
    const-string v0, "widgets_title"

    invoke-static {p1, v0}, Lcom/focus/launcher/WidgetsTool;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
