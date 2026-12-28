.class Lcom/focus/launcher/SettingsActivity$46;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/focus/launcher/SettingsActivity;->updateNow()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/focus/launcher/SettingsActivity;

.field final synthetic val$lat:F

.field final synthetic val$lon:F


# direct methods
.method constructor <init>(Lcom/focus/launcher/SettingsActivity;FF)V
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

    .line 654
    iput-object p1, p0, Lcom/focus/launcher/SettingsActivity$46;->this$0:Lcom/focus/launcher/SettingsActivity;

    iput p2, p0, Lcom/focus/launcher/SettingsActivity$46;->val$lat:F

    iput p3, p0, Lcom/focus/launcher/SettingsActivity$46;->val$lon:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 657
    nop

    .line 658
    nop

    .line 660
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/focus/launcher/SettingsActivity$46;->this$0:Lcom/focus/launcher/SettingsActivity;

    iget v2, p0, Lcom/focus/launcher/SettingsActivity$46;->val$lat:F

    float-to-double v2, v2

    iget v4, p0, Lcom/focus/launcher/SettingsActivity$46;->val$lon:F

    float-to-double v4, v4

    invoke-static {v1, v2, v3, v4, v5}, Lcom/focus/launcher/WeatherClient;->fetch(Landroid/content/Context;DD)Lcom/focus/launcher/WeatherClient$Weather;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 666
    move-object v6, v1

    move-object v1, v0

    move-object v0, v6

    goto :goto_1

    .line 661
    :catch_0
    move-exception v1

    .line 662
    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    .line 663
    if-eqz v2, :cond_1

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_0

    :cond_0
    move-object v1, v2

    goto :goto_1

    .line 664
    :cond_1
    :goto_0
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    .line 667
    :goto_1
    nop

    .line 668
    nop

    .line 669
    iget-object v2, p0, Lcom/focus/launcher/SettingsActivity$46;->this$0:Lcom/focus/launcher/SettingsActivity;

    new-instance v3, Lcom/focus/launcher/SettingsActivity$46$1;

    invoke-direct {v3, p0, v0, v1}, Lcom/focus/launcher/SettingsActivity$46$1;-><init>(Lcom/focus/launcher/SettingsActivity$46;Lcom/focus/launcher/WeatherClient$Weather;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Lcom/focus/launcher/SettingsActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 683
    return-void
.end method
