.class Lcom/focus/launcher/SnapPager$1;
.super Ljava/lang/Object;
.source "SnapPager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/focus/launcher/SnapPager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/focus/launcher/SnapPager;


# direct methods
.method constructor <init>(Lcom/focus/launcher/SnapPager;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 36
    iput-object p1, p0, Lcom/focus/launcher/SnapPager$1;->this$0:Lcom/focus/launcher/SnapPager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 39
    iget-object v0, p0, Lcom/focus/launcher/SnapPager$1;->this$0:Lcom/focus/launcher/SnapPager;

    invoke-static {v0}, Lcom/focus/launcher/SnapPager;->access$000(Lcom/focus/launcher/SnapPager;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/focus/launcher/SnapPager$1;->this$0:Lcom/focus/launcher/SnapPager;

    invoke-static {v0}, Lcom/focus/launcher/SnapPager;->access$100(Lcom/focus/launcher/SnapPager;)I

    move-result v0

    if-gtz v0, :cond_0

    goto :goto_0

    .line 42
    :cond_0
    iget-object v0, p0, Lcom/focus/launcher/SnapPager$1;->this$0:Lcom/focus/launcher/SnapPager;

    invoke-virtual {v0}, Lcom/focus/launcher/SnapPager;->getScrollX()I

    move-result v0

    .line 43
    int-to-float v1, v0

    iget-object v2, p0, Lcom/focus/launcher/SnapPager$1;->this$0:Lcom/focus/launcher/SnapPager;

    invoke-static {v2}, Lcom/focus/launcher/SnapPager;->access$100(Lcom/focus/launcher/SnapPager;)I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    iget-object v2, p0, Lcom/focus/launcher/SnapPager$1;->this$0:Lcom/focus/launcher/SnapPager;

    invoke-static {v2}, Lcom/focus/launcher/SnapPager;->access$100(Lcom/focus/launcher/SnapPager;)I

    move-result v2

    mul-int/2addr v1, v2

    .line 44
    if-eq v0, v1, :cond_1

    .line 45
    iget-object v0, p0, Lcom/focus/launcher/SnapPager$1;->this$0:Lcom/focus/launcher/SnapPager;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/focus/launcher/SnapPager;->smoothScrollTo(II)V

    .line 47
    :cond_1
    return-void

    .line 40
    :cond_2
    :goto_0
    return-void
.end method
