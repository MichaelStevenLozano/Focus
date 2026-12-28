.class Lcom/focus/launcher/TaskEditorDialog$4;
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
.method constructor <init>(Landroid/content/Context;Lcom/focus/launcher/Task;Ljava/lang/Runnable;Landroid/app/Dialog;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 110
    iput-object p1, p0, Lcom/focus/launcher/TaskEditorDialog$4;->val$context:Landroid/content/Context;

    iput-object p2, p0, Lcom/focus/launcher/TaskEditorDialog$4;->val$task:Lcom/focus/launcher/Task;

    iput-object p3, p0, Lcom/focus/launcher/TaskEditorDialog$4;->val$onChanged:Ljava/lang/Runnable;

    iput-object p4, p0, Lcom/focus/launcher/TaskEditorDialog$4;->val$dialog:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 113
    iget-object p1, p0, Lcom/focus/launcher/TaskEditorDialog$4;->val$context:Landroid/content/Context;

    iget-object v0, p0, Lcom/focus/launcher/TaskEditorDialog$4;->val$task:Lcom/focus/launcher/Task;

    iget-wide v0, v0, Lcom/focus/launcher/Task;->id:J

    invoke-static {p1, v0, v1}, Lcom/focus/launcher/TasksStore;->toggle(Landroid/content/Context;J)V

    .line 114
    iget-object p1, p0, Lcom/focus/launcher/TaskEditorDialog$4;->val$onChanged:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    .line 115
    iget-object p1, p0, Lcom/focus/launcher/TaskEditorDialog$4;->val$onChanged:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 117
    :cond_0
    iget-object p1, p0, Lcom/focus/launcher/TaskEditorDialog$4;->val$dialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 118
    return-void
.end method
