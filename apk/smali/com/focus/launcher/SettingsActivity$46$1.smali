.class Lcom/focus/launcher/SettingsActivity$46$1;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/focus/launcher/SettingsActivity$46;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/focus/launcher/SettingsActivity$46;

.field final synthetic val$message:Ljava/lang/String;

.field final synthetic val$weather:Lcom/focus/launcher/WeatherClient$Weather;


# direct methods
.method constructor <init>(Lcom/focus/launcher/SettingsActivity$46;Lcom/focus/launcher/WeatherClient$Weather;Ljava/lang/String;)V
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

    .line 669
    iput-object p1, p0, Lcom/focus/launcher/SettingsActivity$46$1;->this$1:Lcom/focus/launcher/SettingsActivity$46;

    iput-object p2, p0, Lcom/focus/launcher/SettingsActivity$46$1;->val$weather:Lcom/focus/launcher/WeatherClient$Weather;

    iput-object p3, p0, Lcom/focus/launcher/SettingsActivity$46$1;->val$message:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 11

    .line 672
    iget-object v0, p0, Lcom/focus/launcher/SettingsActivity$46$1;->val$weather:Lcom/focus/launcher/WeatherClient$Weather;

    .line 677
    iget-object v1, p0, Lcom/focus/launcher/SettingsActivity$46$1;->this$1:Lcom/focus/launcher/SettingsActivity$46;

    .line 672
    if-eqz v0, :cond_0

    .line 673
    iget-object v2, v1, Lcom/focus/launcher/SettingsActivity$46;->this$0:Lcom/focus/launcher/SettingsActivity;

    iget-object v0, p0, Lcom/focus/launcher/SettingsActivity$46$1;->val$weather:Lcom/focus/launcher/WeatherClient$Weather;

    iget-wide v3, v0, Lcom/focus/launcher/WeatherClient$Weather;->temp:D

    iget-object v0, p0, Lcom/focus/launcher/SettingsActivity$46$1;->val$weather:Lcom/focus/launcher/WeatherClient$Weather;

    iget-wide v5, v0, Lcom/focus/launcher/WeatherClient$Weather;->min:D

    iget-object v0, p0, Lcom/focus/launcher/SettingsActivity$46$1;->val$weather:Lcom/focus/launcher/WeatherClient$Weather;

    iget-wide v7, v0, Lcom/focus/launcher/WeatherClient$Weather;->max:D

    iget-object v0, p0, Lcom/focus/launcher/SettingsActivity$46$1;->val$weather:Lcom/focus/launcher/WeatherClient$Weather;

    iget v9, v0, Lcom/focus/launcher/WeatherClient$Weather;->code:I

    iget-object v0, p0, Lcom/focus/launcher/SettingsActivity$46$1;->val$weather:Lcom/focus/launcher/WeatherClient$Weather;

    iget-boolean v10, v0, Lcom/focus/launcher/WeatherClient$Weather;->day:Z

    invoke-static/range {v2 .. v10}, Lcom/focus/launcher/Prefs;->setWeatherData(Landroid/content/Context;DDDIZ)V

    .line 675
    iget-object v0, p0, Lcom/focus/launcher/SettingsActivity$46$1;->this$1:Lcom/focus/launcher/SettingsActivity$46;

    iget-object v0, v0, Lcom/focus/launcher/SettingsActivity$46;->this$0:Lcom/focus/launcher/SettingsActivity;

    iget-object v1, p0, Lcom/focus/launcher/SettingsActivity$46$1;->this$1:Lcom/focus/launcher/SettingsActivity$46;

    iget-object v1, v1, Lcom/focus/launcher/SettingsActivity$46;->this$0:Lcom/focus/launcher/SettingsActivity;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/focus/launcher/SettingsActivity$46$1;->val$weather:Lcom/focus/launcher/WeatherClient$Weather;

    iget-wide v3, v3, Lcom/focus/launcher/WeatherClient$Weather;->temp:D

    invoke-static {v3, v4}, Ljava/lang/Math;->round(D)J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\u00b0"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const v3, 0x7f0900b2

    invoke-virtual {v1, v3, v2}, Lcom/focus/launcher/SettingsActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/focus/launcher/SettingsActivity;->access$2400(Lcom/focus/launcher/SettingsActivity;Ljava/lang/String;)V

    goto :goto_0

    .line 677
    :cond_0
    iget-object v0, v1, Lcom/focus/launcher/SettingsActivity$46;->this$0:Lcom/focus/launcher/SettingsActivity;

    iget-object v1, p0, Lcom/focus/launcher/SettingsActivity$46$1;->val$message:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/focus/launcher/Prefs;->setWeatherError(Landroid/content/Context;Ljava/lang/String;)V

    .line 678
    iget-object v0, p0, Lcom/focus/launcher/SettingsActivity$46$1;->this$1:Lcom/focus/launcher/SettingsActivity$46;

    iget-object v0, v0, Lcom/focus/launcher/SettingsActivity$46;->this$0:Lcom/focus/launcher/SettingsActivity;

    iget-object v1, p0, Lcom/focus/launcher/SettingsActivity$46$1;->this$1:Lcom/focus/launcher/SettingsActivity$46;

    iget-object v1, v1, Lcom/focus/launcher/SettingsActivity$46;->this$0:Lcom/focus/launcher/SettingsActivity;

    iget-object v2, p0, Lcom/focus/launcher/SettingsActivity$46$1;->val$message:Ljava/lang/String;

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const v3, 0x7f0900b3

    invoke-virtual {v1, v3, v2}, Lcom/focus/launcher/SettingsActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/focus/launcher/SettingsActivity;->access$2400(Lcom/focus/launcher/SettingsActivity;Ljava/lang/String;)V

    .line 680
    :goto_0
    iget-object v0, p0, Lcom/focus/launcher/SettingsActivity$46$1;->this$1:Lcom/focus/launcher/SettingsActivity$46;

    iget-object v0, v0, Lcom/focus/launcher/SettingsActivity$46;->this$0:Lcom/focus/launcher/SettingsActivity;

    invoke-static {v0}, Lcom/focus/launcher/SettingsActivity;->access$000(Lcom/focus/launcher/SettingsActivity;)V

    .line 681
    return-void
.end method
