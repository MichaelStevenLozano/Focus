.class Lcom/focus/launcher/LauncherActivity$17;
.super Ljava/lang/Object;
.source "LauncherActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/focus/launcher/LauncherActivity;->startDrawerAnimation(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/focus/launcher/LauncherActivity;

.field final synthetic val$duration:J

.field final synthetic val$entering:Z

.field final synthetic val$fadeTarget:Z

.field final synthetic val$interpolator:Landroid/view/animation/Interpolator;

.field final synthetic val$offset:F

.field final synthetic val$target:Landroid/view/View;


# direct methods
.method constructor <init>(Lcom/focus/launcher/LauncherActivity;JLandroid/view/animation/Interpolator;ZLandroid/view/View;FZ)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 658
    iput-object p1, p0, Lcom/focus/launcher/LauncherActivity$17;->this$0:Lcom/focus/launcher/LauncherActivity;

    iput-wide p2, p0, Lcom/focus/launcher/LauncherActivity$17;->val$duration:J

    iput-object p4, p0, Lcom/focus/launcher/LauncherActivity$17;->val$interpolator:Landroid/view/animation/Interpolator;

    iput-boolean p5, p0, Lcom/focus/launcher/LauncherActivity$17;->val$entering:Z

    iput-object p6, p0, Lcom/focus/launcher/LauncherActivity$17;->val$target:Landroid/view/View;

    iput p7, p0, Lcom/focus/launcher/LauncherActivity$17;->val$offset:F

    iput-boolean p8, p0, Lcom/focus/launcher/LauncherActivity$17;->val$fadeTarget:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 10

    .line 661
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/focus/launcher/LauncherActivity$17;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-static {v2}, Lcom/focus/launcher/LauncherActivity;->access$2600(Lcom/focus/launcher/LauncherActivity;)J

    move-result-wide v2

    sub-long/2addr v0, v2

    long-to-float v0, v0

    iget-wide v1, p0, Lcom/focus/launcher/LauncherActivity$17;->val$duration:J

    long-to-float v1, v1

    div-float/2addr v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 662
    iget-object v2, p0, Lcom/focus/launcher/LauncherActivity$17;->val$interpolator:Landroid/view/animation/Interpolator;

    invoke-interface {v2, v0}, Landroid/view/animation/Interpolator;->getInterpolation(F)F

    move-result v2

    .line 663
    const v3, 0x3f59999a    # 0.85f

    div-float v4, v0, v3

    invoke-static {v1, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    .line 664
    iget-boolean v5, p0, Lcom/focus/launcher/LauncherActivity$17;->val$entering:Z

    .line 676
    iget-object v6, p0, Lcom/focus/launcher/LauncherActivity$17;->val$target:Landroid/view/View;

    .line 664
    const v7, 0x3d23d70a    # 0.04f

    const/4 v8, 0x0

    if-eqz v5, :cond_1

    .line 665
    iget v5, p0, Lcom/focus/launcher/LauncherActivity$17;->val$offset:F

    sub-float v9, v1, v2

    mul-float/2addr v5, v9

    invoke-virtual {v6, v5}, Landroid/view/View;->setTranslationY(F)V

    .line 666
    iget-boolean v5, p0, Lcom/focus/launcher/LauncherActivity$17;->val$fadeTarget:Z

    if-eqz v5, :cond_0

    .line 667
    iget-object v5, p0, Lcom/focus/launcher/LauncherActivity$17;->val$target:Landroid/view/View;

    invoke-virtual {v5, v2}, Landroid/view/View;->setAlpha(F)V

    .line 669
    :cond_0
    iget-object v2, p0, Lcom/focus/launcher/LauncherActivity$17;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-static {v2}, Lcom/focus/launcher/LauncherActivity;->access$2100(Lcom/focus/launcher/LauncherActivity;)Landroid/widget/ScrollView;

    move-result-object v2

    sub-float v5, v1, v4

    invoke-virtual {v2, v5}, Landroid/widget/ScrollView;->setAlpha(F)V

    .line 670
    iget-object v2, p0, Lcom/focus/launcher/LauncherActivity$17;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-static {v2}, Lcom/focus/launcher/LauncherActivity;->access$2100(Lcom/focus/launcher/LauncherActivity;)Landroid/widget/ScrollView;

    move-result-object v2

    mul-float/2addr v4, v7

    sub-float v4, v1, v4

    invoke-virtual {v2, v4}, Landroid/widget/ScrollView;->setScaleX(F)V

    .line 671
    iget-object v2, p0, Lcom/focus/launcher/LauncherActivity$17;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-static {v2}, Lcom/focus/launcher/LauncherActivity;->access$2100(Lcom/focus/launcher/LauncherActivity;)Landroid/widget/ScrollView;

    move-result-object v2

    invoke-virtual {v2, v4}, Landroid/widget/ScrollView;->setScaleY(F)V

    .line 672
    const v2, 0x3e19999a    # 0.15f

    sub-float v2, v0, v2

    div-float/2addr v2, v3

    invoke-static {v8, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 673
    iget-object v3, p0, Lcom/focus/launcher/LauncherActivity$17;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-static {v3}, Lcom/focus/launcher/LauncherActivity;->access$2700(Lcom/focus/launcher/LauncherActivity;)Landroid/widget/EditText;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/widget/EditText;->setAlpha(F)V

    .line 674
    iget-object v3, p0, Lcom/focus/launcher/LauncherActivity$17;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-static {v3}, Lcom/focus/launcher/LauncherActivity;->access$2800(Lcom/focus/launcher/LauncherActivity;)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/view/View;->setAlpha(F)V

    .line 675
    goto :goto_0

    .line 676
    :cond_1
    iget v3, p0, Lcom/focus/launcher/LauncherActivity$17;->val$offset:F

    mul-float/2addr v3, v2

    invoke-virtual {v6, v3}, Landroid/view/View;->setTranslationY(F)V

    .line 677
    iget-boolean v3, p0, Lcom/focus/launcher/LauncherActivity$17;->val$fadeTarget:Z

    if-eqz v3, :cond_2

    .line 678
    iget-object v3, p0, Lcom/focus/launcher/LauncherActivity$17;->val$target:Landroid/view/View;

    sub-float v2, v1, v2

    invoke-virtual {v3, v2}, Landroid/view/View;->setAlpha(F)V

    .line 680
    :cond_2
    iget-object v2, p0, Lcom/focus/launcher/LauncherActivity$17;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-static {v2}, Lcom/focus/launcher/LauncherActivity;->access$2100(Lcom/focus/launcher/LauncherActivity;)Landroid/widget/ScrollView;

    move-result-object v2

    invoke-virtual {v2, v4}, Landroid/widget/ScrollView;->setAlpha(F)V

    .line 681
    iget-object v2, p0, Lcom/focus/launcher/LauncherActivity$17;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-static {v2}, Lcom/focus/launcher/LauncherActivity;->access$2100(Lcom/focus/launcher/LauncherActivity;)Landroid/widget/ScrollView;

    move-result-object v2

    const v3, 0x3f75c28f    # 0.96f

    mul-float/2addr v4, v7

    add-float/2addr v4, v3

    invoke-virtual {v2, v4}, Landroid/widget/ScrollView;->setScaleX(F)V

    .line 682
    iget-object v2, p0, Lcom/focus/launcher/LauncherActivity$17;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-static {v2}, Lcom/focus/launcher/LauncherActivity;->access$2100(Lcom/focus/launcher/LauncherActivity;)Landroid/widget/ScrollView;

    move-result-object v2

    invoke-virtual {v2, v4}, Landroid/widget/ScrollView;->setScaleY(F)V

    .line 683
    const v2, 0x3f333333    # 0.7f

    div-float v2, v0, v2

    sub-float v2, v1, v2

    invoke-static {v8, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 684
    iget-object v3, p0, Lcom/focus/launcher/LauncherActivity$17;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-static {v3}, Lcom/focus/launcher/LauncherActivity;->access$2700(Lcom/focus/launcher/LauncherActivity;)Landroid/widget/EditText;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/widget/EditText;->setAlpha(F)V

    .line 685
    iget-object v3, p0, Lcom/focus/launcher/LauncherActivity$17;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-static {v3}, Lcom/focus/launcher/LauncherActivity;->access$2800(Lcom/focus/launcher/LauncherActivity;)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/view/View;->setAlpha(F)V

    .line 687
    :goto_0
    cmpg-float v0, v0, v1

    .line 690
    iget-object v2, p0, Lcom/focus/launcher/LauncherActivity$17;->this$0:Lcom/focus/launcher/LauncherActivity;

    .line 687
    if-gez v0, :cond_3

    .line 688
    invoke-static {v2}, Lcom/focus/launcher/LauncherActivity;->access$2900(Lcom/focus/launcher/LauncherActivity;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x10

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_1

    .line 690
    :cond_3
    const/4 v0, 0x0

    invoke-static {v2, v0}, Lcom/focus/launcher/LauncherActivity;->access$3002(Lcom/focus/launcher/LauncherActivity;Ljava/lang/Runnable;)Ljava/lang/Runnable;

    .line 691
    iget-boolean v0, p0, Lcom/focus/launcher/LauncherActivity$17;->val$entering:Z

    if-eqz v0, :cond_5

    .line 692
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity$17;->val$target:Landroid/view/View;

    invoke-virtual {v0, v8}, Landroid/view/View;->setTranslationY(F)V

    .line 693
    iget-boolean v0, p0, Lcom/focus/launcher/LauncherActivity$17;->val$fadeTarget:Z

    if-eqz v0, :cond_4

    .line 694
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity$17;->val$target:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 696
    :cond_4
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity$17;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-static {v0}, Lcom/focus/launcher/LauncherActivity;->access$2100(Lcom/focus/launcher/LauncherActivity;)Landroid/widget/ScrollView;

    move-result-object v0

    invoke-virtual {v0, v8}, Landroid/widget/ScrollView;->setAlpha(F)V

    .line 697
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity$17;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-static {v0}, Lcom/focus/launcher/LauncherActivity;->access$2700(Lcom/focus/launcher/LauncherActivity;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setAlpha(F)V

    .line 698
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity$17;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-static {v0}, Lcom/focus/launcher/LauncherActivity;->access$2800(Lcom/focus/launcher/LauncherActivity;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    goto :goto_1

    .line 700
    :cond_5
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity$17;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-static {v0}, Lcom/focus/launcher/LauncherActivity;->access$3100(Lcom/focus/launcher/LauncherActivity;)V

    .line 703
    :goto_1
    return-void
.end method
