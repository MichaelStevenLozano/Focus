.class public Lcom/focus/launcher/SnapPager;
.super Landroid/widget/HorizontalScrollView;
.source "SnapPager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/focus/launcher/SnapPager$OnPageChangedListener;
    }
.end annotation


# static fields
.field private static final FLING_VELOCITY:F = 90.0f

.field private static final HORIZONTAL_BIAS:F = 1.0f

.field private static final SETTLE_DELAY_MS:J = 0x8cL


# instance fields
.field private currentPage:I

.field private dragging:Z

.field private final horizontalSlop:F

.field private interceptDownX:F

.field private interceptDownY:F

.field private lastX:F

.field private listener:Lcom/focus/launcher/SnapPager$OnPageChangedListener;

.field private notifiedPage:I

.field private pageCount:I

.field private pageWidth:I

.field private pagingEnabled:Z

.field private final settleRunnable:Ljava/lang/Runnable;

.field private touchStartPage:I

.field private velocityTracker:Landroid/view/VelocityTracker;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 51
    invoke-direct {p0, p1}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 21
    const/4 p1, 0x1

    iput p1, p0, Lcom/focus/launcher/SnapPager;->pageWidth:I

    .line 22
    const/4 v0, 0x2

    iput v0, p0, Lcom/focus/launcher/SnapPager;->pageCount:I

    .line 23
    const/4 v0, 0x0

    iput v0, p0, Lcom/focus/launcher/SnapPager;->currentPage:I

    .line 24
    iput v0, p0, Lcom/focus/launcher/SnapPager;->notifiedPage:I

    .line 25
    iput-boolean p1, p0, Lcom/focus/launcher/SnapPager;->pagingEnabled:Z

    .line 36
    new-instance p1, Lcom/focus/launcher/SnapPager$1;

    invoke-direct {p1, p0}, Lcom/focus/launcher/SnapPager$1;-><init>(Lcom/focus/launcher/SnapPager;)V

    iput-object p1, p0, Lcom/focus/launcher/SnapPager;->settleRunnable:Ljava/lang/Runnable;

    .line 52
    invoke-virtual {p0}, Lcom/focus/launcher/SnapPager;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v0, 0x40a00000    # 5.0f

    mul-float/2addr p1, v0

    iput p1, p0, Lcom/focus/launcher/SnapPager;->horizontalSlop:F

    .line 53
    invoke-direct {p0}, Lcom/focus/launcher/SnapPager;->init()V

    .line 54
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 57
    invoke-direct {p0, p1, p2}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 21
    const/4 p1, 0x1

    iput p1, p0, Lcom/focus/launcher/SnapPager;->pageWidth:I

    .line 22
    const/4 p2, 0x2

    iput p2, p0, Lcom/focus/launcher/SnapPager;->pageCount:I

    .line 23
    const/4 p2, 0x0

    iput p2, p0, Lcom/focus/launcher/SnapPager;->currentPage:I

    .line 24
    iput p2, p0, Lcom/focus/launcher/SnapPager;->notifiedPage:I

    .line 25
    iput-boolean p1, p0, Lcom/focus/launcher/SnapPager;->pagingEnabled:Z

    .line 36
    new-instance p1, Lcom/focus/launcher/SnapPager$1;

    invoke-direct {p1, p0}, Lcom/focus/launcher/SnapPager$1;-><init>(Lcom/focus/launcher/SnapPager;)V

    iput-object p1, p0, Lcom/focus/launcher/SnapPager;->settleRunnable:Ljava/lang/Runnable;

    .line 58
    invoke-virtual {p0}, Lcom/focus/launcher/SnapPager;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    const/high16 p2, 0x40a00000    # 5.0f

    mul-float/2addr p1, p2

    iput p1, p0, Lcom/focus/launcher/SnapPager;->horizontalSlop:F

    .line 59
    invoke-direct {p0}, Lcom/focus/launcher/SnapPager;->init()V

    .line 60
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 63
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 21
    const/4 p1, 0x1

    iput p1, p0, Lcom/focus/launcher/SnapPager;->pageWidth:I

    .line 22
    const/4 p2, 0x2

    iput p2, p0, Lcom/focus/launcher/SnapPager;->pageCount:I

    .line 23
    const/4 p2, 0x0

    iput p2, p0, Lcom/focus/launcher/SnapPager;->currentPage:I

    .line 24
    iput p2, p0, Lcom/focus/launcher/SnapPager;->notifiedPage:I

    .line 25
    iput-boolean p1, p0, Lcom/focus/launcher/SnapPager;->pagingEnabled:Z

    .line 36
    new-instance p1, Lcom/focus/launcher/SnapPager$1;

    invoke-direct {p1, p0}, Lcom/focus/launcher/SnapPager$1;-><init>(Lcom/focus/launcher/SnapPager;)V

    iput-object p1, p0, Lcom/focus/launcher/SnapPager;->settleRunnable:Ljava/lang/Runnable;

    .line 64
    invoke-virtual {p0}, Lcom/focus/launcher/SnapPager;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    const/high16 p2, 0x40a00000    # 5.0f

    mul-float/2addr p1, p2

    iput p1, p0, Lcom/focus/launcher/SnapPager;->horizontalSlop:F

    .line 65
    invoke-direct {p0}, Lcom/focus/launcher/SnapPager;->init()V

    .line 66
    return-void
.end method

.method static synthetic access$000(Lcom/focus/launcher/SnapPager;)Z
    .locals 0

    .line 11
    iget-boolean p0, p0, Lcom/focus/launcher/SnapPager;->dragging:Z

    return p0
.end method

.method static synthetic access$100(Lcom/focus/launcher/SnapPager;)I
    .locals 0

    .line 11
    iget p0, p0, Lcom/focus/launcher/SnapPager;->pageWidth:I

    return p0
.end method

.method private cancelDrag()V
    .locals 1

    .line 114
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/focus/launcher/SnapPager;->dragging:Z

    .line 115
    iget-object v0, p0, Lcom/focus/launcher/SnapPager;->velocityTracker:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_0

    .line 116
    iget-object v0, p0, Lcom/focus/launcher/SnapPager;->velocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->recycle()V

    .line 117
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/focus/launcher/SnapPager;->velocityTracker:Landroid/view/VelocityTracker;

    .line 119
    :cond_0
    return-void
.end method

.method private finishDrag()V
    .locals 6

    .line 205
    iget v0, p0, Lcom/focus/launcher/SnapPager;->pageWidth:I

    if-lez v0, :cond_0

    invoke-virtual {p0}, Lcom/focus/launcher/SnapPager;->getScrollX()I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, Lcom/focus/launcher/SnapPager;->pageWidth:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 206
    :goto_0
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 207
    nop

    .line 208
    iget-object v2, p0, Lcom/focus/launcher/SnapPager;->velocityTracker:Landroid/view/VelocityTracker;

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    .line 209
    iget-object v2, p0, Lcom/focus/launcher/SnapPager;->velocityTracker:Landroid/view/VelocityTracker;

    const/16 v4, 0x3e8

    invoke-virtual {v2, v4}, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V

    .line 210
    iget-object v2, p0, Lcom/focus/launcher/SnapPager;->velocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v2}, Landroid/view/VelocityTracker;->getXVelocity()F

    move-result v2

    .line 211
    iget-object v4, p0, Lcom/focus/launcher/SnapPager;->velocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v4}, Landroid/view/VelocityTracker;->recycle()V

    .line 212
    const/4 v4, 0x0

    iput-object v4, p0, Lcom/focus/launcher/SnapPager;->velocityTracker:Landroid/view/VelocityTracker;

    .line 213
    const/high16 v4, -0x3d4c0000    # -90.0f

    cmpg-float v4, v2, v4

    if-gez v4, :cond_1

    .line 214
    float-to-double v4, v0

    invoke-static {v4, v5}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v4

    double-to-int v0, v4

    .line 215
    iget v2, p0, Lcom/focus/launcher/SnapPager;->touchStartPage:I

    if-gt v0, v2, :cond_3

    .line 216
    iget v0, p0, Lcom/focus/launcher/SnapPager;->touchStartPage:I

    add-int/2addr v0, v3

    goto :goto_1

    .line 218
    :cond_1
    const/high16 v4, 0x42b40000    # 90.0f

    cmpl-float v2, v2, v4

    if-lez v2, :cond_2

    .line 219
    float-to-double v4, v0

    invoke-static {v4, v5}, Ljava/lang/Math;->floor(D)D

    move-result-wide v4

    double-to-int v0, v4

    .line 220
    iget v2, p0, Lcom/focus/launcher/SnapPager;->touchStartPage:I

    if-lt v0, v2, :cond_3

    .line 221
    iget v0, p0, Lcom/focus/launcher/SnapPager;->touchStartPage:I

    sub-int/2addr v0, v3

    goto :goto_1

    .line 225
    :cond_2
    move v0, v1

    :cond_3
    :goto_1
    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/focus/launcher/SnapPager;->dragging:Z

    .line 226
    iget-boolean v2, p0, Lcom/focus/launcher/SnapPager;->pagingEnabled:Z

    if-nez v2, :cond_4

    .line 227
    goto :goto_2

    .line 226
    :cond_4
    move v1, v0

    .line 229
    :goto_2
    invoke-virtual {p0, v1, v3}, Lcom/focus/launcher/SnapPager;->goToPage(IZ)V

    .line 230
    return-void
.end method

.method private init()V
    .locals 1

    .line 69
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SnapPager;->setHorizontalScrollBarEnabled(Z)V

    .line 70
    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SnapPager;->setOverScrollMode(I)V

    .line 71
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SnapPager;->setFillViewport(Z)V

    .line 72
    return-void
.end method

.method private snapToNearest()V
    .locals 2

    .line 122
    iget v0, p0, Lcom/focus/launcher/SnapPager;->pageWidth:I

    if-lez v0, :cond_0

    invoke-virtual {p0}, Lcom/focus/launcher/SnapPager;->getScrollX()I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, Lcom/focus/launcher/SnapPager;->pageWidth:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 123
    :goto_0
    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/focus/launcher/SnapPager;->goToPage(IZ)V

    .line 124
    return-void
.end method

.method private startDrag(Landroid/view/MotionEvent;)V
    .locals 1

    .line 192
    iget-object v0, p0, Lcom/focus/launcher/SnapPager;->settleRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SnapPager;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 193
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/focus/launcher/SnapPager;->dragging:Z

    .line 194
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/focus/launcher/SnapPager;->lastX:F

    .line 195
    iget v0, p0, Lcom/focus/launcher/SnapPager;->currentPage:I

    iput v0, p0, Lcom/focus/launcher/SnapPager;->touchStartPage:I

    .line 196
    iget-object v0, p0, Lcom/focus/launcher/SnapPager;->velocityTracker:Landroid/view/VelocityTracker;

    if-nez v0, :cond_0

    .line 197
    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v0

    iput-object v0, p0, Lcom/focus/launcher/SnapPager;->velocityTracker:Landroid/view/VelocityTracker;

    goto :goto_0

    .line 199
    :cond_0
    iget-object v0, p0, Lcom/focus/launcher/SnapPager;->velocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->clear()V

    .line 201
    :goto_0
    iget-object v0, p0, Lcom/focus/launcher/SnapPager;->velocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 202
    return-void
.end method


# virtual methods
.method public getCurrentPage()I
    .locals 1

    .line 83
    iget v0, p0, Lcom/focus/launcher/SnapPager;->currentPage:I

    return v0
.end method

.method public goToPage(IZ)V
    .locals 2

    .line 102
    iget v0, p0, Lcom/focus/launcher/SnapPager;->pageCount:I

    add-int/lit8 v0, v0, -0x1

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 103
    iget v1, p0, Lcom/focus/launcher/SnapPager;->pageWidth:I

    mul-int/2addr p1, v1

    .line 104
    invoke-direct {p0}, Lcom/focus/launcher/SnapPager;->cancelDrag()V

    .line 105
    iget-object v1, p0, Lcom/focus/launcher/SnapPager;->settleRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, v1}, Lcom/focus/launcher/SnapPager;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 106
    if-eqz p2, :cond_0

    .line 107
    invoke-virtual {p0, p1, v0}, Lcom/focus/launcher/SnapPager;->smoothScrollTo(II)V

    goto :goto_0

    .line 109
    :cond_0
    invoke-virtual {p0, p1, v0}, Lcom/focus/launcher/SnapPager;->scrollTo(II)V

    .line 111
    :goto_0
    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    .line 128
    iget-boolean v0, p0, Lcom/focus/launcher/SnapPager;->pagingEnabled:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 129
    return v1

    .line 131
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    .line 146
    :pswitch_0
    return v1

    .line 137
    :pswitch_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v2, p0, Lcom/focus/launcher/SnapPager;->interceptDownX:F

    sub-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    .line 138
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    iget v3, p0, Lcom/focus/launcher/SnapPager;->interceptDownY:F

    sub-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    .line 139
    iget v3, p0, Lcom/focus/launcher/SnapPager;->horizontalSlop:F

    cmpl-float v3, v0, v3

    if-lez v3, :cond_1

    const/high16 v3, 0x3f800000    # 1.0f

    mul-float/2addr v2, v3

    cmpl-float v0, v0, v2

    if-ltz v0, :cond_1

    .line 140
    invoke-direct {p0, p1}, Lcom/focus/launcher/SnapPager;->startDrag(Landroid/view/MotionEvent;)V

    .line 141
    const/4 p1, 0x1

    return p1

    .line 143
    :cond_1
    return v1

    .line 133
    :pswitch_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/focus/launcher/SnapPager;->interceptDownX:F

    .line 134
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lcom/focus/launcher/SnapPager;->interceptDownY:F

    .line 135
    return v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method protected onScrollChanged(IIII)V
    .locals 0

    .line 239
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/HorizontalScrollView;->onScrollChanged(IIII)V

    .line 240
    iget p2, p0, Lcom/focus/launcher/SnapPager;->pageCount:I

    add-int/lit8 p2, p2, -0x1

    int-to-float p1, p1

    iget p3, p0, Lcom/focus/launcher/SnapPager;->pageWidth:I

    int-to-float p3, p3

    div-float/2addr p1, p3

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-static {p2, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 p2, 0x0

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 241
    iput p1, p0, Lcom/focus/launcher/SnapPager;->currentPage:I

    .line 242
    iget-boolean p2, p0, Lcom/focus/launcher/SnapPager;->dragging:Z

    if-nez p2, :cond_1

    .line 243
    iget p2, p0, Lcom/focus/launcher/SnapPager;->notifiedPage:I

    if-eq p1, p2, :cond_0

    .line 244
    iput p1, p0, Lcom/focus/launcher/SnapPager;->notifiedPage:I

    .line 245
    iget-object p2, p0, Lcom/focus/launcher/SnapPager;->listener:Lcom/focus/launcher/SnapPager$OnPageChangedListener;

    if-eqz p2, :cond_0

    .line 246
    iget-object p2, p0, Lcom/focus/launcher/SnapPager;->listener:Lcom/focus/launcher/SnapPager$OnPageChangedListener;

    invoke-interface {p2, p1}, Lcom/focus/launcher/SnapPager$OnPageChangedListener;->onPageChanged(I)V

    .line 249
    :cond_0
    iget-object p1, p0, Lcom/focus/launcher/SnapPager;->settleRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Lcom/focus/launcher/SnapPager;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 250
    iget-object p1, p0, Lcom/focus/launcher/SnapPager;->settleRunnable:Ljava/lang/Runnable;

    const-wide/16 p2, 0x8c

    invoke-virtual {p0, p1, p2, p3}, Lcom/focus/launcher/SnapPager;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 252
    :cond_1
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    .line 152
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 153
    iget-boolean v1, p0, Lcom/focus/launcher/SnapPager;->dragging:Z

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v1, :cond_2

    .line 154
    if-eqz v0, :cond_0

    .line 155
    return v2

    .line 157
    :cond_0
    iget-boolean v0, p0, Lcom/focus/launcher/SnapPager;->pagingEnabled:Z

    if-nez v0, :cond_1

    .line 158
    return v2

    .line 160
    :cond_1
    invoke-direct {p0, p1}, Lcom/focus/launcher/SnapPager;->startDrag(Landroid/view/MotionEvent;)V

    .line 161
    return v3

    .line 163
    :cond_2
    packed-switch v0, :pswitch_data_0

    .line 187
    return v3

    .line 168
    :pswitch_0
    iget-object v0, p0, Lcom/focus/launcher/SnapPager;->velocityTracker:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_3

    .line 169
    iget-object v0, p0, Lcom/focus/launcher/SnapPager;->velocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 171
    :cond_3
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-int v0, v0

    .line 172
    iget v1, p0, Lcom/focus/launcher/SnapPager;->lastX:F

    int-to-float v0, v0

    sub-float/2addr v1, v0

    float-to-int v0, v1

    .line 173
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iput p1, p0, Lcom/focus/launcher/SnapPager;->lastX:F

    .line 174
    if-eqz v0, :cond_4

    .line 175
    invoke-virtual {p0, v0, v2}, Lcom/focus/launcher/SnapPager;->scrollBy(II)V

    .line 177
    :cond_4
    return v3

    .line 181
    :pswitch_1
    iget-object v0, p0, Lcom/focus/launcher/SnapPager;->velocityTracker:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_5

    .line 182
    iget-object v0, p0, Lcom/focus/launcher/SnapPager;->velocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 184
    :cond_5
    invoke-direct {p0}, Lcom/focus/launcher/SnapPager;->finishDrag()V

    .line 185
    return v3

    .line 165
    :pswitch_2
    invoke-direct {p0, p1}, Lcom/focus/launcher/SnapPager;->startDrag(Landroid/view/MotionEvent;)V

    .line 166
    return v3

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public requestChildRectangleOnScreen(Landroid/view/View;Landroid/graphics/Rect;Z)Z
    .locals 0

    .line 234
    const/4 p1, 0x0

    return p1
.end method

.method public setOnPageChangedListener(Lcom/focus/launcher/SnapPager$OnPageChangedListener;)V
    .locals 0

    .line 98
    iput-object p1, p0, Lcom/focus/launcher/SnapPager;->listener:Lcom/focus/launcher/SnapPager$OnPageChangedListener;

    .line 99
    return-void
.end method

.method public setPageCount(I)V
    .locals 1

    .line 79
    const/4 v0, 0x1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/focus/launcher/SnapPager;->pageCount:I

    .line 80
    return-void
.end method

.method public setPageWidth(I)V
    .locals 1

    .line 75
    const/4 v0, 0x1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/focus/launcher/SnapPager;->pageWidth:I

    .line 76
    return-void
.end method

.method public setPagingEnabled(Z)V
    .locals 1

    .line 87
    iget-boolean v0, p0, Lcom/focus/launcher/SnapPager;->pagingEnabled:Z

    if-ne v0, p1, :cond_0

    .line 88
    return-void

    .line 90
    :cond_0
    iput-boolean p1, p0, Lcom/focus/launcher/SnapPager;->pagingEnabled:Z

    .line 91
    if-nez p1, :cond_1

    iget-boolean p1, p0, Lcom/focus/launcher/SnapPager;->dragging:Z

    if-eqz p1, :cond_1

    .line 92
    invoke-direct {p0}, Lcom/focus/launcher/SnapPager;->cancelDrag()V

    .line 93
    invoke-direct {p0}, Lcom/focus/launcher/SnapPager;->snapToNearest()V

    .line 95
    :cond_1
    return-void
.end method
