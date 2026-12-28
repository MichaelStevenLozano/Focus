.class Lcom/focus/launcher/TasksCardView$5;
.super Ljava/lang/Object;
.source "TasksCardView.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/focus/launcher/TasksCardView;->refresh()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/focus/launcher/TasksCardView;

.field final synthetic val$task:Lcom/focus/launcher/Task;


# direct methods
.method constructor <init>(Lcom/focus/launcher/TasksCardView;Lcom/focus/launcher/Task;)V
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

    .line 74
    iput-object p1, p0, Lcom/focus/launcher/TasksCardView$5;->this$0:Lcom/focus/launcher/TasksCardView;

    iput-object p2, p0, Lcom/focus/launcher/TasksCardView$5;->val$task:Lcom/focus/launcher/Task;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 2

    .line 77
    iget-object p1, p0, Lcom/focus/launcher/TasksCardView$5;->this$0:Lcom/focus/launcher/TasksCardView;

    invoke-virtual {p1}, Lcom/focus/launcher/TasksCardView;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lcom/focus/launcher/TasksCardView$5;->val$task:Lcom/focus/launcher/Task;

    iget-object v1, p0, Lcom/focus/launcher/TasksCardView$5;->this$0:Lcom/focus/launcher/TasksCardView;

    invoke-static {v1}, Lcom/focus/launcher/TasksCardView;->access$200(Lcom/focus/launcher/TasksCardView;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-static {p1, v0, v1}, Lcom/focus/launcher/TaskEditorDialog;->showMenu(Landroid/content/Context;Lcom/focus/launcher/Task;Ljava/lang/Runnable;)V

    .line 78
    const/4 p1, 0x1

    return p1
.end method
