.class Lcom/focus/launcher/TaskEditorDialog$5;
.super Ljava/lang/Object;
.source "TaskEditorDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/focus/launcher/TaskEditorDialog;->showMenu(Landroid/content/Context;Lcom/focus/launcher/Task;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$dialog:Landroid/app/Dialog;

.field final synthetic val$onChanged:Ljava/lang/Runnable;

.field final synthetic val$task:Lcom/focus/launcher/Task;


# direct methods
.method constructor <init>(Landroid/app/Dialog;Landroid/content/Context;Lcom/focus/launcher/Task;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 120
    iput-object p1, p0, Lcom/focus/launcher/TaskEditorDialog$5;->val$dialog:Landroid/app/Dialog;

    iput-object p2, p0, Lcom/focus/launcher/TaskEditorDialog$5;->val$context:Landroid/content/Context;

    iput-object p3, p0, Lcom/focus/launcher/TaskEditorDialog$5;->val$task:Lcom/focus/launcher/Task;

    iput-object p4, p0, Lcom/focus/launcher/TaskEditorDialog$5;->val$onChanged:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 123
    iget-object p1, p0, Lcom/focus/launcher/TaskEditorDialog$5;->val$dialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 124
    iget-object p1, p0, Lcom/focus/launcher/TaskEditorDialog$5;->val$context:Landroid/content/Context;

    iget-object v0, p0, Lcom/focus/launcher/TaskEditorDialog$5;->val$task:Lcom/focus/launcher/Task;

    iget-object v1, p0, Lcom/focus/launcher/TaskEditorDialog$5;->val$onChanged:Ljava/lang/Runnable;

    invoke-static {p1, v0, v1}, Lcom/focus/launcher/TaskEditorDialog;->showEdit(Landroid/content/Context;Lcom/focus/launcher/Task;Ljava/lang/Runnable;)V

    .line 125
    return-void
.end method
