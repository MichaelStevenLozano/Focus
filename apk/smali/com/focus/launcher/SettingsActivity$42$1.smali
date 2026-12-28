.class Lcom/focus/launcher/SettingsActivity$42$1;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/focus/launcher/SettingsActivity$42;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/focus/launcher/SettingsActivity$42;

.field final synthetic val$query:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/focus/launcher/SettingsActivity$42;Ljava/lang/String;)V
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

    .line 538
    iput-object p1, p0, Lcom/focus/launcher/SettingsActivity$42$1;->this$1:Lcom/focus/launcher/SettingsActivity$42;

    iput-object p2, p0, Lcom/focus/launcher/SettingsActivity$42$1;->val$query:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 541
    nop

    .line 542
    nop

    .line 544
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/focus/launcher/SettingsActivity$42$1;->this$1:Lcom/focus/launcher/SettingsActivity$42;

    iget-object v1, v1, Lcom/focus/launcher/SettingsActivity$42;->this$0:Lcom/focus/launcher/SettingsActivity;

    iget-object v2, p0, Lcom/focus/launcher/SettingsActivity$42$1;->val$query:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/focus/launcher/WeatherClient;->search(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 550
    move-object v4, v1

    move-object v1, v0

    move-object v0, v4

    goto :goto_1

    .line 545
    :catch_0
    move-exception v1

    .line 546
    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    .line 547
    if-eqz v2, :cond_1

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_0

    :cond_0
    move-object v1, v2

    goto :goto_1

    .line 548
    :cond_1
    :goto_0
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    .line 551
    :goto_1
    nop

    .line 552
    nop

    .line 553
    iget-object v2, p0, Lcom/focus/launcher/SettingsActivity$42$1;->this$1:Lcom/focus/launcher/SettingsActivity$42;

    iget-object v2, v2, Lcom/focus/launcher/SettingsActivity$42;->this$0:Lcom/focus/launcher/SettingsActivity;

    new-instance v3, Lcom/focus/launcher/SettingsActivity$42$1$1;

    invoke-direct {v3, p0, v1, v0}, Lcom/focus/launcher/SettingsActivity$42$1$1;-><init>(Lcom/focus/launcher/SettingsActivity$42$1;Ljava/lang/String;Ljava/util/List;)V

    invoke-virtual {v2, v3}, Lcom/focus/launcher/SettingsActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 603
    return-void
.end method
