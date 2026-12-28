.class Lcom/focus/launcher/LauncherActivity$5;
.super Ljava/lang/Object;
.source "LauncherActivity.java"

# interfaces
.implements Lcom/focus/launcher/AppListAdapter$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/focus/launcher/LauncherActivity;->setupHome()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/focus/launcher/LauncherActivity;


# direct methods
.method constructor <init>(Lcom/focus/launcher/LauncherActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 226
    iput-object p1, p0, Lcom/focus/launcher/LauncherActivity$5;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTaskToggle(Lcom/focus/launcher/Task;)V
    .locals 3

    .line 229
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity$5;->this$0:Lcom/focus/launcher/LauncherActivity;

    iget-wide v1, p1, Lcom/focus/launcher/Task;->id:J

    invoke-static {v0, v1, v2}, Lcom/focus/launcher/TasksStore;->toggle(Landroid/content/Context;J)V

    .line 230
    iget-object p1, p0, Lcom/focus/launcher/LauncherActivity$5;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-virtual {p1}, Lcom/focus/launcher/LauncherActivity;->onToolsContentChanged()V

    .line 231
    iget-object p1, p0, Lcom/focus/launcher/LauncherActivity$5;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-static {p1}, Lcom/focus/launcher/LauncherActivity;->access$600(Lcom/focus/launcher/LauncherActivity;)Lcom/focus/launcher/ToolsController;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 232
    iget-object p1, p0, Lcom/focus/launcher/LauncherActivity$5;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-static {p1}, Lcom/focus/launcher/LauncherActivity;->access$600(Lcom/focus/launcher/LauncherActivity;)Lcom/focus/launcher/ToolsController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/focus/launcher/ToolsController;->refreshTools()V

    .line 234
    :cond_0
    return-void
.end method
