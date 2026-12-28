.class Lcom/focus/launcher/LauncherActivity$14;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "LauncherActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/focus/launcher/LauncherActivity;->setupHome()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/focus/launcher/LauncherActivity;


# direct methods
.method constructor <init>(Lcom/focus/launcher/LauncherActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 344
    iput-object p1, p0, Lcom/focus/launcher/LauncherActivity$14;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onDown(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 347
    const/4 p1, 0x1

    return p1
.end method

.method public onFling(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 1

    .line 352
    const/4 p3, 0x0

    if-eqz p1, :cond_4

    if-eqz p2, :cond_4

    iget-object p4, p0, Lcom/focus/launcher/LauncherActivity$14;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-static {p4}, Lcom/focus/launcher/LauncherActivity;->access$1900(Lcom/focus/launcher/LauncherActivity;)Lcom/focus/launcher/SnapPager;

    move-result-object p4

    invoke-virtual {p4}, Lcom/focus/launcher/SnapPager;->getCurrentPage()I

    move-result p4

    if-eqz p4, :cond_0

    goto :goto_0

    .line 355
    :cond_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    sub-float/2addr p4, v0

    .line 356
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    sub-float/2addr p2, p1

    .line 357
    invoke-static {p4}, Ljava/lang/Math;->abs(F)F

    move-result p1

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    cmpg-float p1, p1, p2

    if-gez p1, :cond_1

    .line 358
    return p3

    .line 360
    :cond_1
    iget-object p1, p0, Lcom/focus/launcher/LauncherActivity$14;->this$0:Lcom/focus/launcher/LauncherActivity;

    const/high16 p2, 0x42200000    # 40.0f

    invoke-static {p1, p2}, Lcom/focus/launcher/Ui;->dp(Landroid/content/Context;F)I

    move-result p1

    int-to-float p1, p1

    .line 361
    neg-float p2, p1

    cmpg-float p2, p4, p2

    const/4 v0, 0x1

    if-gez p2, :cond_2

    iget-object p2, p0, Lcom/focus/launcher/LauncherActivity$14;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-static {p2}, Lcom/focus/launcher/LauncherActivity;->access$2000(Lcom/focus/launcher/LauncherActivity;)Z

    move-result p2

    if-nez p2, :cond_2

    iget-object p2, p0, Lcom/focus/launcher/LauncherActivity$14;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-static {p2}, Lcom/focus/launcher/LauncherActivity;->access$2100(Lcom/focus/launcher/LauncherActivity;)Landroid/widget/ScrollView;

    move-result-object p2

    invoke-virtual {p2, v0}, Landroid/widget/ScrollView;->canScrollVertically(I)Z

    move-result p2

    if-nez p2, :cond_2

    .line 362
    iget-object p1, p0, Lcom/focus/launcher/LauncherActivity$14;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-static {p1}, Lcom/focus/launcher/LauncherActivity;->access$2200(Lcom/focus/launcher/LauncherActivity;)V

    .line 363
    return v0

    .line 365
    :cond_2
    cmpl-float p1, p4, p1

    if-lez p1, :cond_3

    iget-object p1, p0, Lcom/focus/launcher/LauncherActivity$14;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-static {p1}, Lcom/focus/launcher/LauncherActivity;->access$2000(Lcom/focus/launcher/LauncherActivity;)Z

    move-result p1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/focus/launcher/LauncherActivity$14;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-static {p1}, Lcom/focus/launcher/LauncherActivity;->access$2300(Lcom/focus/launcher/LauncherActivity;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 366
    iget-object p1, p0, Lcom/focus/launcher/LauncherActivity$14;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-static {p1}, Lcom/focus/launcher/LauncherActivity;->access$2400(Lcom/focus/launcher/LauncherActivity;)V

    .line 367
    return v0

    .line 369
    :cond_3
    return p3

    .line 353
    :cond_4
    :goto_0
    return p3
.end method
