.class Lcom/focus/launcher/TaskEditorDialog$2;
.super Ljava/lang/Object;
.source "TaskEditorDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/focus/launcher/TaskEditorDialog;->showEdit(Landroid/content/Context;Lcom/focus/launcher/Task;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$dialog:Landroid/app/Dialog;

.field final synthetic val$input:Landroid/widget/EditText;

.field final synthetic val$onChanged:Ljava/lang/Runnable;

.field final synthetic val$task:Lcom/focus/launcher/Task;


# direct methods
.method constructor <init>(Landroid/widget/EditText;Lcom/focus/launcher/Task;Landroid/content/Context;Ljava/lang/Runnable;Landroid/app/Dialog;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 48
    iput-object p1, p0, Lcom/focus/launcher/TaskEditorDialog$2;->val$input:Landroid/widget/EditText;

    iput-object p2, p0, Lcom/focus/launcher/TaskEditorDialog$2;->val$task:Lcom/focus/launcher/Task;

    iput-object p3, p0, Lcom/focus/launcher/TaskEditorDialog$2;->val$context:Landroid/content/Context;

    iput-object p4, p0, Lcom/focus/launcher/TaskEditorDialog$2;->val$onChanged:Ljava/lang/Runnable;

    iput-object p5, p0, Lcom/focus/launcher/TaskEditorDialog$2;->val$dialog:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 51
    iget-object p1, p0, Lcom/focus/launcher/TaskEditorDialog$2;->val$input:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 52
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 53
    return-void

    .line 55
    :cond_0
    iget-object v0, p0, Lcom/focus/launcher/TaskEditorDialog$2;->val$task:Lcom/focus/launcher/Task;

    iput-object p1, v0, Lcom/focus/launcher/Task;->text:Ljava/lang/String;

    .line 56
    iget-object v0, p0, Lcom/focus/launcher/TaskEditorDialog$2;->val$dialog:Landroid/app/Dialog;

    const v1, 0x7f0d0075

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    if-eqz v1, :cond_desc_done

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    iget-object v0, p0, Lcom/focus/launcher/TaskEditorDialog$2;->val$task:Lcom/focus/launcher/Task;

    iput-object v1, v0, Lcom/focus/launcher/Task;->desc:Ljava/lang/String;

    :cond_desc_done
    iget-object p1, p0, Lcom/focus/launcher/TaskEditorDialog$2;->val$context:Landroid/content/Context;

    iget-object v0, p0, Lcom/focus/launcher/TaskEditorDialog$2;->val$task:Lcom/focus/launcher/Task;

    invoke-static {p1, v0}, Lcom/focus/launcher/TasksStore;->update(Landroid/content/Context;Lcom/focus/launcher/Task;)V

    .line 57
    iget-object p1, p0, Lcom/focus/launcher/TaskEditorDialog$2;->val$onChanged:Ljava/lang/Runnable;

    if-eqz p1, :cond_1

    .line 58
    iget-object p1, p0, Lcom/focus/launcher/TaskEditorDialog$2;->val$onChanged:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 60
    :cond_1
    iget-object p1, p0, Lcom/focus/launcher/TaskEditorDialog$2;->val$dialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 61
    return-void
.end method
