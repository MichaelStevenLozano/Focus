.class Lcom/focus/launcher/ToolsController$2;
.super Ljava/lang/Object;
.source "ToolsController.java"

# interfaces
.implements Landroid/view/View$OnDragListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/focus/launcher/ToolsController;-><init>(Lcom/focus/launcher/LauncherActivity;Landroid/widget/ScrollView;Landroid/widget/LinearLayout;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/focus/launcher/ToolsController;


# direct methods
.method constructor <init>(Lcom/focus/launcher/ToolsController;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 60
    iput-object p1, p0, Lcom/focus/launcher/ToolsController$2;->this$0:Lcom/focus/launcher/ToolsController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDrag(Landroid/view/View;Landroid/view/DragEvent;)Z
    .locals 2

    .line 63
    invoke-virtual {p2}, Landroid/view/DragEvent;->getAction()I

    move-result p1

    const/4 v0, 0x1

    packed-switch p1, :pswitch_data_0

    .line 76
    :pswitch_0
    return v0

    .line 69
    :pswitch_1
    iget-object p1, p0, Lcom/focus/launcher/ToolsController$2;->this$0:Lcom/focus/launcher/ToolsController;

    invoke-static {p1}, Lcom/focus/launcher/ToolsController;->access$200(Lcom/focus/launcher/ToolsController;)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 70
    iget-object p1, p0, Lcom/focus/launcher/ToolsController$2;->this$0:Lcom/focus/launcher/ToolsController;

    invoke-static {p1}, Lcom/focus/launcher/ToolsController;->access$200(Lcom/focus/launcher/ToolsController;)Landroid/view/View;

    move-result-object p1

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-virtual {p1, p2}, Landroid/view/View;->setAlpha(F)V

    .line 71
    iget-object p1, p0, Lcom/focus/launcher/ToolsController$2;->this$0:Lcom/focus/launcher/ToolsController;

    invoke-static {p1}, Lcom/focus/launcher/ToolsController;->access$300(Lcom/focus/launcher/ToolsController;)V

    .line 72
    iget-object p1, p0, Lcom/focus/launcher/ToolsController$2;->this$0:Lcom/focus/launcher/ToolsController;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/focus/launcher/ToolsController;->access$202(Lcom/focus/launcher/ToolsController;Landroid/view/View;)Landroid/view/View;

    .line 74
    :cond_0
    return v0

    .line 65
    :pswitch_2
    iget-object p1, p0, Lcom/focus/launcher/ToolsController$2;->this$0:Lcom/focus/launcher/ToolsController;

    invoke-virtual {p2}, Landroid/view/DragEvent;->getY()F

    move-result v1

    invoke-static {p1, v1}, Lcom/focus/launcher/ToolsController;->access$000(Lcom/focus/launcher/ToolsController;F)V

    .line 66
    iget-object p1, p0, Lcom/focus/launcher/ToolsController$2;->this$0:Lcom/focus/launcher/ToolsController;

    invoke-virtual {p2}, Landroid/view/DragEvent;->getY()F

    move-result p2

    invoke-static {p1, p2}, Lcom/focus/launcher/ToolsController;->access$100(Lcom/focus/launcher/ToolsController;F)V

    .line 67
    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method
