.class Lcom/focus/launcher/ToolsController$4;
.super Ljava/lang/Object;
.source "ToolsController.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

.field final synthetic val$tool:Lcom/focus/launcher/Tool;


# direct methods
.method constructor <init>(Lcom/focus/launcher/ToolsController;Lcom/focus/launcher/Tool;)V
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

    .line 182
    iput-object p1, p0, Lcom/focus/launcher/ToolsController$4;->this$0:Lcom/focus/launcher/ToolsController;

    iput-object p2, p0, Lcom/focus/launcher/ToolsController$4;->val$tool:Lcom/focus/launcher/Tool;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 185
    iget-object p1, p0, Lcom/focus/launcher/ToolsController$4;->this$0:Lcom/focus/launcher/ToolsController;

    iget-object v0, p0, Lcom/focus/launcher/ToolsController$4;->val$tool:Lcom/focus/launcher/Tool;

    invoke-static {p1, v0}, Lcom/focus/launcher/ToolsController;->access$500(Lcom/focus/launcher/ToolsController;Lcom/focus/launcher/Tool;)V

    .line 186
    return-void
.end method
