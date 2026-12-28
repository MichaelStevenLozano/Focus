.class Lcom/focus/launcher/LauncherActivity$23;
.super Ljava/lang/Object;
.source "LauncherActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/focus/launcher/LauncherActivity;->refresh()V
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

    .line 985
    iput-object p1, p0, Lcom/focus/launcher/LauncherActivity$23;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 988
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity$23;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-static {v0}, Lcom/focus/launcher/AppRepository;->load(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 989
    iget-object v1, p0, Lcom/focus/launcher/LauncherActivity$23;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-static {v1}, Lcom/focus/launcher/Prefs;->hidden(Landroid/content/Context;)Ljava/util/Set;

    move-result-object v1

    .line 990
    iget-object v2, p0, Lcom/focus/launcher/LauncherActivity$23;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-static {v2}, Lcom/focus/launcher/LauncherActivity;->access$2900(Lcom/focus/launcher/LauncherActivity;)Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lcom/focus/launcher/LauncherActivity$23$1;

    invoke-direct {v3, p0, v0, v1}, Lcom/focus/launcher/LauncherActivity$23$1;-><init>(Lcom/focus/launcher/LauncherActivity$23;Ljava/util/List;Ljava/util/Set;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1000
    return-void
.end method
