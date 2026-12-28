.class Lcom/focus/launcher/LauncherActivity$1;
.super Ljava/lang/Object;
.source "LauncherActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/focus/launcher/LauncherActivity;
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

    .line 114
    iput-object p1, p0, Lcom/focus/launcher/LauncherActivity$1;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 117
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity$1;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-static {v0}, Lcom/focus/launcher/LauncherActivity;->access$000(Lcom/focus/launcher/LauncherActivity;)V

    .line 118
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity$1;->this$0:Lcom/focus/launcher/LauncherActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/focus/launcher/LauncherActivity;->access$100(Lcom/focus/launcher/LauncherActivity;Z)V

    .line 119
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity$1;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-static {v0}, Lcom/focus/launcher/SystemLock;->reprotectIfNeeded(Landroid/content/Context;)V

    .line 120
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity$1;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-static {v0}, Lcom/focus/launcher/LauncherActivity;->access$200(Lcom/focus/launcher/LauncherActivity;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x2710

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 121
    return-void
.end method
