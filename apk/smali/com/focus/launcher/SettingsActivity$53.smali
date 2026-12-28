.class Lcom/focus/launcher/SettingsActivity$53;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Lcom/focus/launcher/ShizukuShell$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/focus/launcher/SettingsActivity;->setSettingsLock(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/focus/launcher/SettingsActivity;

.field final synthetic val$value:Z


# direct methods
.method constructor <init>(Lcom/focus/launcher/SettingsActivity;Z)V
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

    .line 883
    iput-object p1, p0, Lcom/focus/launcher/SettingsActivity$53;->this$0:Lcom/focus/launcher/SettingsActivity;

    iput-boolean p2, p0, Lcom/focus/launcher/SettingsActivity$53;->val$value:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResult(ZLjava/lang/String;)V
    .locals 1

    .line 886
    iget-object v0, p0, Lcom/focus/launcher/SettingsActivity$53;->this$0:Lcom/focus/launcher/SettingsActivity;

    invoke-virtual {v0}, Lcom/focus/launcher/SettingsActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/focus/launcher/SettingsActivity$53;->this$0:Lcom/focus/launcher/SettingsActivity;

    invoke-virtual {v0}, Lcom/focus/launcher/SettingsActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    .line 889
    :cond_0
    nop

    .line 892
    iget-object v0, p0, Lcom/focus/launcher/SettingsActivity$53;->this$0:Lcom/focus/launcher/SettingsActivity;

    .line 889
    if-eqz p1, :cond_2

    .line 890
    iget-object p1, p0, Lcom/focus/launcher/SettingsActivity$53;->this$0:Lcom/focus/launcher/SettingsActivity;

    iget-boolean p2, p0, Lcom/focus/launcher/SettingsActivity$53;->val$value:Z

    if-eqz p2, :cond_1

    const p2, 0x7f0900e5

    goto :goto_0

    :cond_1
    const p2, 0x7f0900e6

    :goto_0
    invoke-virtual {p1, p2}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/focus/launcher/SettingsActivity;->access$2400(Lcom/focus/launcher/SettingsActivity;Ljava/lang/String;)V

    goto :goto_1

    .line 892
    :cond_2
    invoke-static {v0, p2}, Lcom/focus/launcher/SettingsActivity;->access$2500(Lcom/focus/launcher/SettingsActivity;Ljava/lang/String;)V

    .line 894
    :goto_1
    iget-object p1, p0, Lcom/focus/launcher/SettingsActivity$53;->this$0:Lcom/focus/launcher/SettingsActivity;

    invoke-static {p1}, Lcom/focus/launcher/SettingsActivity;->access$000(Lcom/focus/launcher/SettingsActivity;)V

    .line 895
    return-void

    .line 887
    :cond_3
    :goto_2
    return-void
.end method
