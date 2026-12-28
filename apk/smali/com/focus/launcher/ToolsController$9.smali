.class Lcom/focus/launcher/ToolsController$9;
.super Ljava/lang/Object;
.source "ToolsController.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/focus/launcher/ToolsController;->showManage()V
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

    .line 345
    iput-object p1, p0, Lcom/focus/launcher/ToolsController$9;->this$0:Lcom/focus/launcher/ToolsController;

    iput-object p2, p0, Lcom/focus/launcher/ToolsController$9;->val$tool:Lcom/focus/launcher/Tool;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 1

    .line 348
    iget-object p1, p0, Lcom/focus/launcher/ToolsController$9;->this$0:Lcom/focus/launcher/ToolsController;

    invoke-static {p1}, Lcom/focus/launcher/ToolsController;->access$600(Lcom/focus/launcher/ToolsController;)Lcom/focus/launcher/LauncherActivity;

    move-result-object p1

    iget-object v0, p0, Lcom/focus/launcher/ToolsController$9;->val$tool:Lcom/focus/launcher/Tool;

    invoke-interface {v0}, Lcom/focus/launcher/Tool;->id()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0, p2}, Lcom/focus/launcher/ToolsStore;->setEnabled(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 349
    iget-object p1, p0, Lcom/focus/launcher/ToolsController$9;->this$0:Lcom/focus/launcher/ToolsController;

    invoke-virtual {p1}, Lcom/focus/launcher/ToolsController;->rebuild()V

    .line 350
    return-void
.end method
