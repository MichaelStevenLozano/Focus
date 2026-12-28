.class Lcom/focus/launcher/ToolsController$3;
.super Ljava/lang/Object;
.source "ToolsController.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/focus/launcher/ToolsController;->addCard(Lcom/focus/launcher/Tool;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/focus/launcher/ToolsController;

.field final synthetic val$card:Landroid/view/View;


# direct methods
.method constructor <init>(Lcom/focus/launcher/ToolsController;Landroid/view/View;)V
    .locals 0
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

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 175
    iput-object p1, p0, Lcom/focus/launcher/ToolsController$3;->this$0:Lcom/focus/launcher/ToolsController;

    iput-object p2, p0, Lcom/focus/launcher/ToolsController$3;->val$card:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 1

    .line 178
    iget-object p1, p0, Lcom/focus/launcher/ToolsController$3;->this$0:Lcom/focus/launcher/ToolsController;

    iget-object v0, p0, Lcom/focus/launcher/ToolsController$3;->val$card:Landroid/view/View;

    invoke-static {p1, v0}, Lcom/focus/launcher/ToolsController;->access$400(Lcom/focus/launcher/ToolsController;Landroid/view/View;)V

    .line 179
    const/4 p1, 0x1

    return p1
.end method
