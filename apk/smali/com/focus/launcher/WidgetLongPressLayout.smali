.class public final Lcom/focus/launcher/WidgetLongPressLayout;
.super Landroid/widget/FrameLayout;
.source "WidgetLongPressLayout.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/focus/launcher/WidgetLongPressLayout$Listener;
    }
.end annotation


# static fields
.field private static final LONG_PRESS_MS:J = 0x1e0L


# instance fields
.field private clipHeight:I

.field private final clipPath:Landroid/graphics/Path;

.field private clipRadius:F

.field private final clipRect:Landroid/graphics/RectF;

.field private clipWidth:I

.field private cornerRadiusPx:F

.field private downX:F

.field private downY:F

.field private final listener:Lcom/focus/launcher/WidgetLongPressLayout$Listener;

.field private final longPressRunnable:Ljava/lang/Runnable;

.field private longPressed:Z

.field private pressing:Z

.field private final touchSlop:I


# direct methods
.method public static synthetic $r8$lambda$3zz7nDbpoz_uRYlOARxj9LzrioE(Lcom/focus/launcher/WidgetLongPressLayout;)V
    .registers 1

    invoke-direct {p0}, Lcom/focus/launcher/WidgetLongPressLayout;->fireLongPress()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/focus/launcher/WidgetLongPressLayout$Listener;)V
    .registers 4

    .line 35
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 22
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/focus/launcher/WidgetLongPressLayout;->clipPath:Landroid/graphics/Path;

    .line 23
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/focus/launcher/WidgetLongPressLayout;->clipRect:Landroid/graphics/RectF;

    .line 24
    new-instance v0, Lcom/focus/launcher/WidgetLongPressLayout$0;

    invoke-direct {v0, p0}, Lcom/focus/launcher/WidgetLongPressLayout$0;-><init>(Lcom/focus/launcher/WidgetLongPressLayout;)V

    iput-object v0, p0, Lcom/focus/launcher/WidgetLongPressLayout;->longPressRunnable:Ljava/lang/Runnable;

    .line 30
    const/4 v0, -0x1

    iput v0, p0, Lcom/focus/launcher/WidgetLongPressLayout;->clipWidth:I

    .line 31
    iput v0, p0, Lcom/focus/launcher/WidgetLongPressLayout;->clipHeight:I

    .line 32
    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Lcom/focus/launcher/WidgetLongPressLayout;->clipRadius:F

    .line 36
    iput-object p2, p0, Lcom/focus/launcher/WidgetLongPressLayout;->listener:Lcom/focus/launcher/WidgetLongPressLayout$Listener;

    .line 37
    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p1

    iput p1, p0, Lcom/focus/launcher/WidgetLongPressLayout;->touchSlop:I

    .line 38
    return-void
.end method

.method private cancelTimer()V
    .registers 2

    .line 41
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/focus/launcher/WidgetLongPressLayout;->pressing:Z

    .line 42
    iget-object v0, p0, Lcom/focus/launcher/WidgetLongPressLayout;->longPressRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/focus/launcher/WidgetLongPressLayout;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 43
    return-void
.end method

.method private fireLongPress()V
    .registers 10

    .line 46
    iget-boolean v0, p0, Lcom/focus/launcher/WidgetLongPressLayout;->pressing:Z

    if-nez v0, :cond_5

    .line 47
    return-void

    .line 49
    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/focus/launcher/WidgetLongPressLayout;->longPressed:Z

    .line 50
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/focus/launcher/WidgetLongPressLayout;->performHapticFeedback(I)Z

    .line 51
    const/4 v7, 0x0

    const/4 v8, 0x0

    const-wide/16 v1, 0x0

    const-wide/16 v3, 0x0

    const/4 v5, 0x3

    const/4 v6, 0x0

    invoke-static/range {v1 .. v8}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    move-result-object v1

    .line 53
    :try_start_18
    invoke-super {p0, v1}, Landroid/widget/FrameLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    :try_end_1b
    .catchall {:try_start_18 .. :try_end_1b} :catchall_1f

    .line 56
    :goto_1b
    invoke-virtual {v1}, Landroid/view/MotionEvent;->recycle()V

    .line 57
    goto :goto_21

    .line 54
    :catchall_1f
    move-exception v0

    goto :goto_1b

    .line 58
    :goto_21
    iget-object v0, p0, Lcom/focus/launcher/WidgetLongPressLayout;->listener:Lcom/focus/launcher/WidgetLongPressLayout$Listener;

    if-eqz v0, :cond_2a

    .line 59
    iget-object v0, p0, Lcom/focus/launcher/WidgetLongPressLayout;->listener:Lcom/focus/launcher/WidgetLongPressLayout$Listener;

    invoke-interface {v0}, Lcom/focus/launcher/WidgetLongPressLayout$Listener;->onWidgetLongPress()V

    .line 61
    :cond_2a
    return-void
.end method


# virtual methods
.method protected dispatchDraw(Landroid/graphics/Canvas;)V
    .registers 7

    .line 108
    invoke-virtual {p0}, Lcom/focus/launcher/WidgetLongPressLayout;->getWidth()I

    move-result v0

    .line 109
    invoke-virtual {p0}, Lcom/focus/launcher/WidgetLongPressLayout;->getHeight()I

    move-result v1

    .line 110
    iget v2, p0, Lcom/focus/launcher/WidgetLongPressLayout;->cornerRadiusPx:F

    const/high16 v3, 0x3f000000    # 0.5f

    cmpl-float v2, v2, v3

    if-lez v2, :cond_5c

    if-lez v0, :cond_5c

    if-lez v1, :cond_5c

    .line 111
    iget v2, p0, Lcom/focus/launcher/WidgetLongPressLayout;->cornerRadiusPx:F

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 112
    iget v3, p0, Lcom/focus/launcher/WidgetLongPressLayout;->clipWidth:I

    if-ne v0, v3, :cond_30

    iget v3, p0, Lcom/focus/launcher/WidgetLongPressLayout;->clipHeight:I

    if-ne v1, v3, :cond_30

    iget v3, p0, Lcom/focus/launcher/WidgetLongPressLayout;->clipRadius:F

    cmpl-float v3, v2, v3

    if-eqz v3, :cond_4c

    .line 113
    :cond_30
    iput v0, p0, Lcom/focus/launcher/WidgetLongPressLayout;->clipWidth:I

    .line 114
    iput v1, p0, Lcom/focus/launcher/WidgetLongPressLayout;->clipHeight:I

    .line 115
    iput v2, p0, Lcom/focus/launcher/WidgetLongPressLayout;->clipRadius:F

    .line 116
    iget-object v3, p0, Lcom/focus/launcher/WidgetLongPressLayout;->clipPath:Landroid/graphics/Path;

    invoke-virtual {v3}, Landroid/graphics/Path;->reset()V

    .line 117
    iget-object v3, p0, Lcom/focus/launcher/WidgetLongPressLayout;->clipRect:Landroid/graphics/RectF;

    int-to-float v0, v0

    int-to-float v1, v1

    const/4 v4, 0x0

    invoke-virtual {v3, v4, v4, v0, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 118
    iget-object v0, p0, Lcom/focus/launcher/WidgetLongPressLayout;->clipPath:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/focus/launcher/WidgetLongPressLayout;->clipRect:Landroid/graphics/RectF;

    sget-object v3, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v1, v2, v2, v3}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 120
    :cond_4c
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v0

    .line 121
    iget-object v1, p0, Lcom/focus/launcher/WidgetLongPressLayout;->clipPath:Landroid/graphics/Path;

    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 122
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchDraw(Landroid/graphics/Canvas;)V

    .line 123
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 124
    goto :goto_5f

    .line 125
    :cond_5c
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchDraw(Landroid/graphics/Canvas;)V

    .line 127
    :goto_5f
    return-void
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 9

    .line 65
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 66
    const/4 v1, 0x3

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v0, :cond_26

    .line 67
    iput-boolean v3, p0, Lcom/focus/launcher/WidgetLongPressLayout;->pressing:Z

    .line 68
    iput-boolean v2, p0, Lcom/focus/launcher/WidgetLongPressLayout;->longPressed:Z

    .line 69
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    iput v4, p0, Lcom/focus/launcher/WidgetLongPressLayout;->downX:F

    .line 70
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    iput v4, p0, Lcom/focus/launcher/WidgetLongPressLayout;->downY:F

    .line 71
    iget-object v4, p0, Lcom/focus/launcher/WidgetLongPressLayout;->longPressRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, v4}, Lcom/focus/launcher/WidgetLongPressLayout;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 72
    iget-object v4, p0, Lcom/focus/launcher/WidgetLongPressLayout;->longPressRunnable:Ljava/lang/Runnable;

    const-wide/16 v5, 0x1e0

    invoke-virtual {p0, v4, v5, v6}, Lcom/focus/launcher/WidgetLongPressLayout;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_5b

    .line 73
    :cond_26
    const/4 v4, 0x2

    if-ne v0, v4, :cond_50

    .line 74
    iget-boolean v4, p0, Lcom/focus/launcher/WidgetLongPressLayout;->pressing:Z

    if-eqz v4, :cond_5b

    iget-boolean v4, p0, Lcom/focus/launcher/WidgetLongPressLayout;->longPressed:Z

    if-nez v4, :cond_5b

    .line 75
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    iget v5, p0, Lcom/focus/launcher/WidgetLongPressLayout;->downX:F

    sub-float/2addr v4, v5

    .line 76
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v5

    iget v6, p0, Lcom/focus/launcher/WidgetLongPressLayout;->downY:F

    sub-float/2addr v5, v6

    .line 77
    mul-float/2addr v4, v4

    mul-float/2addr v5, v5

    add-float/2addr v4, v5

    iget v5, p0, Lcom/focus/launcher/WidgetLongPressLayout;->touchSlop:I

    iget v6, p0, Lcom/focus/launcher/WidgetLongPressLayout;->touchSlop:I

    mul-int/2addr v5, v6

    int-to-float v5, v5

    cmpl-float v4, v4, v5

    if-lez v4, :cond_4f

    .line 78
    invoke-direct {p0}, Lcom/focus/launcher/WidgetLongPressLayout;->cancelTimer()V

    .line 80
    :cond_4f
    goto :goto_5b

    .line 81
    :cond_50
    if-eq v0, v3, :cond_54

    if-ne v0, v1, :cond_5b

    .line 82
    :cond_54
    iget-boolean v4, p0, Lcom/focus/launcher/WidgetLongPressLayout;->longPressed:Z

    if-nez v4, :cond_5b

    .line 83
    invoke-direct {p0}, Lcom/focus/launcher/WidgetLongPressLayout;->cancelTimer()V

    .line 87
    :cond_5b
    :goto_5b
    iget-boolean v4, p0, Lcom/focus/launcher/WidgetLongPressLayout;->longPressed:Z

    if-eqz v4, :cond_6d

    .line 88
    if-eq v0, v3, :cond_63

    if-ne v0, v1, :cond_6c

    .line 89
    :cond_63
    iput-boolean v2, p0, Lcom/focus/launcher/WidgetLongPressLayout;->pressing:Z

    .line 90
    iput-boolean v2, p0, Lcom/focus/launcher/WidgetLongPressLayout;->longPressed:Z

    .line 91
    iget-object p1, p0, Lcom/focus/launcher/WidgetLongPressLayout;->longPressRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Lcom/focus/launcher/WidgetLongPressLayout;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 93
    :cond_6c
    return v3

    .line 95
    :cond_6d
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method protected onDetachedFromWindow()V
    .registers 2

    .line 131
    invoke-direct {p0}, Lcom/focus/launcher/WidgetLongPressLayout;->cancelTimer()V

    .line 132
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/focus/launcher/WidgetLongPressLayout;->longPressed:Z

    .line 133
    invoke-super {p0}, Landroid/widget/FrameLayout;->onDetachedFromWindow()V

    .line 134
    return-void
.end method

.method public setCornerRadius(F)V
    .registers 3

    .line 99
    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 100
    iget v0, p0, Lcom/focus/launcher/WidgetLongPressLayout;->cornerRadiusPx:F

    cmpl-float v0, v0, p1

    if-eqz v0, :cond_10

    .line 101
    iput p1, p0, Lcom/focus/launcher/WidgetLongPressLayout;->cornerRadiusPx:F

    .line 102
    invoke-virtual {p0}, Lcom/focus/launcher/WidgetLongPressLayout;->invalidate()V

    .line 104
    :cond_10
    return-void
.end method
