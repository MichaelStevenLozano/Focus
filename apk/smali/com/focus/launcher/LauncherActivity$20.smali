.class Lcom/focus/launcher/LauncherActivity$20;
.super Ljava/lang/Object;
.source "LauncherActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/focus/launcher/LauncherActivity;->animateHeaderIn()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/focus/launcher/LauncherActivity;

.field final synthetic val$dy:F

.field final synthetic val$interpolator:Landroid/view/animation/Interpolator;

.field final synthetic val$start:J


# direct methods
.method constructor <init>(Lcom/focus/launcher/LauncherActivity;JLandroid/view/animation/Interpolator;F)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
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

    .line 861
    iput-object p1, p0, Lcom/focus/launcher/LauncherActivity$20;->this$0:Lcom/focus/launcher/LauncherActivity;

    iput-wide p2, p0, Lcom/focus/launcher/LauncherActivity$20;->val$start:J

    iput-object p4, p0, Lcom/focus/launcher/LauncherActivity$20;->val$interpolator:Landroid/view/animation/Interpolator;

    iput p5, p0, Lcom/focus/launcher/LauncherActivity$20;->val$dy:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 864
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/focus/launcher/LauncherActivity$20;->val$start:J

    sub-long/2addr v0, v2

    long-to-float v0, v0

    const/high16 v1, 0x43960000    # 300.0f

    div-float/2addr v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 865
    iget-object v2, p0, Lcom/focus/launcher/LauncherActivity$20;->val$interpolator:Landroid/view/animation/Interpolator;

    invoke-interface {v2, v0}, Landroid/view/animation/Interpolator;->getInterpolation(F)F

    move-result v2

    .line 866
    iget-object v3, p0, Lcom/focus/launcher/LauncherActivity$20;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-static {v3}, Lcom/focus/launcher/LauncherActivity;->access$3200(Lcom/focus/launcher/LauncherActivity;)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/view/View;->setAlpha(F)V

    .line 867
    iget-object v3, p0, Lcom/focus/launcher/LauncherActivity$20;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-static {v3}, Lcom/focus/launcher/LauncherActivity;->access$3200(Lcom/focus/launcher/LauncherActivity;)Landroid/view/View;

    move-result-object v3

    iget v4, p0, Lcom/focus/launcher/LauncherActivity$20;->val$dy:F

    sub-float v2, v1, v2

    mul-float/2addr v4, v2

    invoke-virtual {v3, v4}, Landroid/view/View;->setTranslationY(F)V

    .line 868
    cmpg-float v0, v0, v1

    .line 871
    iget-object v2, p0, Lcom/focus/launcher/LauncherActivity$20;->this$0:Lcom/focus/launcher/LauncherActivity;

    .line 868
    if-gez v0, :cond_0

    .line 869
    invoke-static {v2}, Lcom/focus/launcher/LauncherActivity;->access$2900(Lcom/focus/launcher/LauncherActivity;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x10

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    .line 871
    :cond_0
    invoke-static {v2}, Lcom/focus/launcher/LauncherActivity;->access$3200(Lcom/focus/launcher/LauncherActivity;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 872
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity$20;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-static {v0}, Lcom/focus/launcher/LauncherActivity;->access$3200(Lcom/focus/launcher/LauncherActivity;)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationY(F)V

    .line 874
    :goto_0
    return-void
.end method
