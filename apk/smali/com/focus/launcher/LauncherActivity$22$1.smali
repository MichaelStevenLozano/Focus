.class Lcom/focus/launcher/LauncherActivity$22$1;
.super Ljava/lang/Object;
.source "LauncherActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/focus/launcher/LauncherActivity$22;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/focus/launcher/LauncherActivity$22;

.field final synthetic val$snapshot:Lcom/focus/launcher/Wellbeing$Snapshot;


# direct methods
.method constructor <init>(Lcom/focus/launcher/LauncherActivity$22;Lcom/focus/launcher/Wellbeing$Snapshot;)V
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

    .line 959
    iput-object p1, p0, Lcom/focus/launcher/LauncherActivity$22$1;->this$1:Lcom/focus/launcher/LauncherActivity$22;

    iput-object p2, p0, Lcom/focus/launcher/LauncherActivity$22$1;->val$snapshot:Lcom/focus/launcher/Wellbeing$Snapshot;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 962
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity$22$1;->this$1:Lcom/focus/launcher/LauncherActivity$22;

    iget-object v0, v0, Lcom/focus/launcher/LauncherActivity$22;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-virtual {v0}, Lcom/focus/launcher/LauncherActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity$22$1;->this$1:Lcom/focus/launcher/LauncherActivity$22;

    iget-object v0, v0, Lcom/focus/launcher/LauncherActivity$22;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-virtual {v0}, Lcom/focus/launcher/LauncherActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 965
    :cond_0
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity$22$1;->this$1:Lcom/focus/launcher/LauncherActivity$22;

    iget-object v0, v0, Lcom/focus/launcher/LauncherActivity$22;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-static {v0}, Lcom/focus/launcher/LauncherActivity;->access$3500(Lcom/focus/launcher/LauncherActivity;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity$22$1;->val$snapshot:Lcom/focus/launcher/Wellbeing$Snapshot;

    if-nez v0, :cond_1

    goto :goto_0

    .line 969
    :cond_1
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity$22$1;->this$1:Lcom/focus/launcher/LauncherActivity$22;

    iget-object v0, v0, Lcom/focus/launcher/LauncherActivity$22;->this$0:Lcom/focus/launcher/LauncherActivity;

    iget-object v1, p0, Lcom/focus/launcher/LauncherActivity$22$1;->this$1:Lcom/focus/launcher/LauncherActivity$22;

    iget-object v1, v1, Lcom/focus/launcher/LauncherActivity$22;->this$0:Lcom/focus/launcher/LauncherActivity;

    iget-object v2, p0, Lcom/focus/launcher/LauncherActivity$22$1;->val$snapshot:Lcom/focus/launcher/Wellbeing$Snapshot;

    iget-wide v2, v2, Lcom/focus/launcher/Wellbeing$Snapshot;->screenMs:J

    .line 970
    invoke-static {v1, v2, v3}, Lcom/focus/launcher/Wellbeing;->formatDuration(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/focus/launcher/LauncherActivity$22$1;->this$1:Lcom/focus/launcher/LauncherActivity$22;

    iget-object v2, v2, Lcom/focus/launcher/LauncherActivity$22;->this$0:Lcom/focus/launcher/LauncherActivity;

    iget-object v3, p0, Lcom/focus/launcher/LauncherActivity$22$1;->val$snapshot:Lcom/focus/launcher/Wellbeing$Snapshot;

    iget v3, v3, Lcom/focus/launcher/Wellbeing$Snapshot;->unlocks:I

    .line 971
    invoke-static {v2, v3}, Lcom/focus/launcher/Wellbeing;->formatUnlocks(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    .line 969
    const v2, 0x7f090006

    invoke-virtual {v0, v2, v1}, Lcom/focus/launcher/LauncherActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 972
    iget-object v1, p0, Lcom/focus/launcher/LauncherActivity$22$1;->this$1:Lcom/focus/launcher/LauncherActivity$22;

    iget-object v1, v1, Lcom/focus/launcher/LauncherActivity$22;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-static {v1}, Lcom/focus/launcher/LauncherActivity;->access$3700(Lcom/focus/launcher/LauncherActivity;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 973
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity$22$1;->this$1:Lcom/focus/launcher/LauncherActivity$22;

    iget-object v0, v0, Lcom/focus/launcher/LauncherActivity$22;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-static {v0}, Lcom/focus/launcher/LauncherActivity;->access$3600(Lcom/focus/launcher/LauncherActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 974
    return-void

    .line 966
    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity$22$1;->this$1:Lcom/focus/launcher/LauncherActivity$22;

    iget-object v0, v0, Lcom/focus/launcher/LauncherActivity$22;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-static {v0}, Lcom/focus/launcher/LauncherActivity;->access$3600(Lcom/focus/launcher/LauncherActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 967
    return-void

    .line 963
    :cond_3
    :goto_1
    return-void
.end method
