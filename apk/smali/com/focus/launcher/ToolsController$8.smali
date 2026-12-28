.class Lcom/focus/launcher/ToolsController$8;
.super Ljava/lang/Object;
.source "ToolsController.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/focus/launcher/ToolsController;->showToolMenu(Lcom/focus/launcher/Tool;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/focus/launcher/ToolsController;

.field final synthetic val$dialog:Landroid/app/Dialog;

.field final synthetic val$tool:Lcom/focus/launcher/Tool;


# direct methods
.method constructor <init>(Lcom/focus/launcher/ToolsController;Landroid/app/Dialog;Lcom/focus/launcher/Tool;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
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

    .line 301
    iput-object p1, p0, Lcom/focus/launcher/ToolsController$8;->this$0:Lcom/focus/launcher/ToolsController;

    iput-object p2, p0, Lcom/focus/launcher/ToolsController$8;->val$dialog:Landroid/app/Dialog;

    iput-object p3, p0, Lcom/focus/launcher/ToolsController$8;->val$tool:Lcom/focus/launcher/Tool;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 304
    iget-object p1, p0, Lcom/focus/launcher/ToolsController$8;->val$dialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 305
    iget-object p1, p0, Lcom/focus/launcher/ToolsController$8;->this$0:Lcom/focus/launcher/ToolsController;

    invoke-static {p1}, Lcom/focus/launcher/ToolsController;->access$600(Lcom/focus/launcher/ToolsController;)Lcom/focus/launcher/LauncherActivity;

    move-result-object p1

    iget-object v0, p0, Lcom/focus/launcher/ToolsController$8;->val$tool:Lcom/focus/launcher/Tool;

    invoke-interface {v0}, Lcom/focus/launcher/Tool;->id()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Lcom/focus/launcher/ToolsStore;->setEnabled(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 306
    iget-object p1, p0, Lcom/focus/launcher/ToolsController$8;->this$0:Lcom/focus/launcher/ToolsController;

    invoke-virtual {p1}, Lcom/focus/launcher/ToolsController;->rebuild()V

    .line 307
    return-void
.end method
