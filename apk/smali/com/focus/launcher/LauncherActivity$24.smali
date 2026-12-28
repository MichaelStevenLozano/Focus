.class Lcom/focus/launcher/LauncherActivity$24;
.super Ljava/lang/Object;
.source "LauncherActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/focus/launcher/LauncherActivity;->openTaskEditor(Lcom/focus/launcher/Task;)V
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

    .line 1037
    iput-object p1, p0, Lcom/focus/launcher/LauncherActivity$24;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 1040
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity$24;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-virtual {v0}, Lcom/focus/launcher/LauncherActivity;->onToolsContentChanged()V

    .line 1041
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity$24;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-static {v0}, Lcom/focus/launcher/LauncherActivity;->access$600(Lcom/focus/launcher/LauncherActivity;)Lcom/focus/launcher/ToolsController;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1042
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity$24;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-static {v0}, Lcom/focus/launcher/LauncherActivity;->access$600(Lcom/focus/launcher/LauncherActivity;)Lcom/focus/launcher/ToolsController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/focus/launcher/ToolsController;->refreshTools()V

    .line 1044
    :cond_0
    return-void
.end method
