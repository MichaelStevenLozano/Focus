.class Lcom/focus/launcher/LauncherActivity$22;
.super Ljava/lang/Object;
.source "LauncherActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/focus/launcher/LauncherActivity;->refreshWellbeing()V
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

    .line 955
    iput-object p1, p0, Lcom/focus/launcher/LauncherActivity$22;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 958
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity$22;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-static {v0}, Lcom/focus/launcher/Wellbeing;->load(Landroid/content/Context;)Lcom/focus/launcher/Wellbeing$Snapshot;

    move-result-object v0

    .line 959
    iget-object v1, p0, Lcom/focus/launcher/LauncherActivity$22;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-static {v1}, Lcom/focus/launcher/LauncherActivity;->access$2900(Lcom/focus/launcher/LauncherActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/focus/launcher/LauncherActivity$22$1;

    invoke-direct {v2, p0, v0}, Lcom/focus/launcher/LauncherActivity$22$1;-><init>(Lcom/focus/launcher/LauncherActivity$22;Lcom/focus/launcher/Wellbeing$Snapshot;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 976
    return-void
.end method
