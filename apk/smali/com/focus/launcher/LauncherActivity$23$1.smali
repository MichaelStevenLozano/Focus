.class Lcom/focus/launcher/LauncherActivity$23$1;
.super Ljava/lang/Object;
.source "LauncherActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/focus/launcher/LauncherActivity$23;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/focus/launcher/LauncherActivity$23;

.field final synthetic val$apps:Ljava/util/List;

.field final synthetic val$hidden:Ljava/util/Set;


# direct methods
.method constructor <init>(Lcom/focus/launcher/LauncherActivity$23;Ljava/util/List;Ljava/util/Set;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 990
    iput-object p1, p0, Lcom/focus/launcher/LauncherActivity$23$1;->this$1:Lcom/focus/launcher/LauncherActivity$23;

    iput-object p2, p0, Lcom/focus/launcher/LauncherActivity$23$1;->val$apps:Ljava/util/List;

    iput-object p3, p0, Lcom/focus/launcher/LauncherActivity$23$1;->val$hidden:Ljava/util/Set;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 993
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity$23$1;->this$1:Lcom/focus/launcher/LauncherActivity$23;

    iget-object v0, v0, Lcom/focus/launcher/LauncherActivity$23;->this$0:Lcom/focus/launcher/LauncherActivity;

    iget-object v1, p0, Lcom/focus/launcher/LauncherActivity$23$1;->val$apps:Ljava/util/List;

    invoke-static {v0, v1}, Lcom/focus/launcher/LauncherActivity;->access$3802(Lcom/focus/launcher/LauncherActivity;Ljava/util/List;)Ljava/util/List;

    .line 994
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity$23$1;->this$1:Lcom/focus/launcher/LauncherActivity$23;

    iget-object v0, v0, Lcom/focus/launcher/LauncherActivity$23;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-static {v0}, Lcom/focus/launcher/LauncherActivity;->access$700(Lcom/focus/launcher/LauncherActivity;)Lcom/focus/launcher/AppListAdapter;

    move-result-object v0

    iget-object v1, p0, Lcom/focus/launcher/LauncherActivity$23$1;->val$apps:Ljava/util/List;

    iget-object v2, p0, Lcom/focus/launcher/LauncherActivity$23$1;->val$hidden:Ljava/util/Set;

    invoke-virtual {v0, v1, v2}, Lcom/focus/launcher/AppListAdapter;->setData(Ljava/util/List;Ljava/util/Set;)V

    .line 995
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity$23$1;->this$1:Lcom/focus/launcher/LauncherActivity$23;

    iget-object v0, v0, Lcom/focus/launcher/LauncherActivity$23;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-static {v0}, Lcom/focus/launcher/LauncherActivity;->access$3900(Lcom/focus/launcher/LauncherActivity;)V

    .line 996
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity$23$1;->this$1:Lcom/focus/launcher/LauncherActivity$23;

    iget-object v0, v0, Lcom/focus/launcher/LauncherActivity$23;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-static {v0}, Lcom/focus/launcher/LauncherActivity;->access$1300(Lcom/focus/launcher/LauncherActivity;)V

    .line 997
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity$23$1;->this$1:Lcom/focus/launcher/LauncherActivity$23;

    iget-object v0, v0, Lcom/focus/launcher/LauncherActivity$23;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-static {v0}, Lcom/focus/launcher/LauncherActivity;->access$1400(Lcom/focus/launcher/LauncherActivity;)V

    .line 998
    return-void
.end method
