.class Lcom/focus/launcher/WidgetsTool$1;
.super Landroid/view/ViewOutlineProvider;
.source "WidgetsTool.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/focus/launcher/WidgetsTool;->applyCornerRadius(Landroid/appwidget/AppWidgetHostView;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/focus/launcher/WidgetsTool;

.field final synthetic val$radiusPx:F


# direct methods
.method constructor <init>(Lcom/focus/launcher/WidgetsTool;F)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 596
    iput-object p1, p0, Lcom/focus/launcher/WidgetsTool$1;->this$0:Lcom/focus/launcher/WidgetsTool;

    iput p2, p0, Lcom/focus/launcher/WidgetsTool$1;->val$radiusPx:F

    invoke-direct {p0}, Landroid/view/ViewOutlineProvider;-><init>()V

    return-void
.end method


# virtual methods
.method public getOutline(Landroid/view/View;Landroid/graphics/Outline;)V
    .registers 9

    .line 599
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v3

    .line 600
    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v4

    .line 601
    if-lez v3, :cond_28

    if-gtz v4, :cond_d

    goto :goto_28

    .line 604
    :cond_d
    iget p1, p0, Lcom/focus/launcher/WidgetsTool$1;->val$radiusPx:F

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    invoke-static {p1, v0}, Ljava/lang/Math;->min(FF)F

    move-result p1

    .line 605
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result v5

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v0, p2

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Outline;->setRoundRect(IIIIF)V

    .line 606
    return-void

    .line 602
    :cond_28
    :goto_28
    return-void
.end method
