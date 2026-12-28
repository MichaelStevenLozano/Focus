.class Lcom/focus/launcher/AppListAdapter$1;
.super Ljava/lang/Object;
.source "AppListAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/focus/launcher/AppListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/focus/launcher/AppListAdapter;

.field final synthetic val$task:Lcom/focus/launcher/Task;


# direct methods
.method constructor <init>(Lcom/focus/launcher/AppListAdapter;Lcom/focus/launcher/Task;)V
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

    .line 186
    iput-object p1, p0, Lcom/focus/launcher/AppListAdapter$1;->this$0:Lcom/focus/launcher/AppListAdapter;

    iput-object p2, p0, Lcom/focus/launcher/AppListAdapter$1;->val$task:Lcom/focus/launcher/Task;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 189
    iget-object p1, p0, Lcom/focus/launcher/AppListAdapter$1;->this$0:Lcom/focus/launcher/AppListAdapter;

    invoke-static {p1}, Lcom/focus/launcher/AppListAdapter;->access$000(Lcom/focus/launcher/AppListAdapter;)Lcom/focus/launcher/AppListAdapter$Listener;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 190
    iget-object p1, p0, Lcom/focus/launcher/AppListAdapter$1;->this$0:Lcom/focus/launcher/AppListAdapter;

    invoke-static {p1}, Lcom/focus/launcher/AppListAdapter;->access$000(Lcom/focus/launcher/AppListAdapter;)Lcom/focus/launcher/AppListAdapter$Listener;

    move-result-object p1

    iget-object v0, p0, Lcom/focus/launcher/AppListAdapter$1;->val$task:Lcom/focus/launcher/Task;

    invoke-interface {p1, v0}, Lcom/focus/launcher/AppListAdapter$Listener;->onTaskToggle(Lcom/focus/launcher/Task;)V

    .line 192
    :cond_0
    return-void
.end method
