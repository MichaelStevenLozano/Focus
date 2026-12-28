.class Lcom/focus/launcher/LauncherActivity$21$1;
.super Ljava/lang/Object;
.source "LauncherActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/focus/launcher/LauncherActivity$21;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/focus/launcher/LauncherActivity$21;

.field final synthetic val$message:Ljava/lang/String;

.field final synthetic val$weather:Lcom/focus/launcher/WeatherClient$Weather;


# direct methods
.method constructor <init>(Lcom/focus/launcher/LauncherActivity$21;Lcom/focus/launcher/WeatherClient$Weather;Ljava/lang/String;)V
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

    .line 923
    iput-object p1, p0, Lcom/focus/launcher/LauncherActivity$21$1;->this$1:Lcom/focus/launcher/LauncherActivity$21;

    iput-object p2, p0, Lcom/focus/launcher/LauncherActivity$21$1;->val$weather:Lcom/focus/launcher/WeatherClient$Weather;

    iput-object p3, p0, Lcom/focus/launcher/LauncherActivity$21$1;->val$message:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 11

    .line 926
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity$21$1;->this$1:Lcom/focus/launcher/LauncherActivity$21;

    iget-object v0, v0, Lcom/focus/launcher/LauncherActivity$21;->this$0:Lcom/focus/launcher/LauncherActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/focus/launcher/LauncherActivity;->access$3302(Lcom/focus/launcher/LauncherActivity;Z)Z

    .line 927
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity$21$1;->this$1:Lcom/focus/launcher/LauncherActivity$21;

    iget-object v0, v0, Lcom/focus/launcher/LauncherActivity$21;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-virtual {v0}, Lcom/focus/launcher/LauncherActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity$21$1;->this$1:Lcom/focus/launcher/LauncherActivity$21;

    iget-object v0, v0, Lcom/focus/launcher/LauncherActivity$21;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-virtual {v0}, Lcom/focus/launcher/LauncherActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 930
    :cond_0
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity$21$1;->val$weather:Lcom/focus/launcher/WeatherClient$Weather;

    .line 934
    iget-object v1, p0, Lcom/focus/launcher/LauncherActivity$21$1;->this$1:Lcom/focus/launcher/LauncherActivity$21;

    .line 930
    if-eqz v0, :cond_1

    .line 931
    iget-object v2, v1, Lcom/focus/launcher/LauncherActivity$21;->this$0:Lcom/focus/launcher/LauncherActivity;

    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity$21$1;->val$weather:Lcom/focus/launcher/WeatherClient$Weather;

    iget-wide v3, v0, Lcom/focus/launcher/WeatherClient$Weather;->temp:D

    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity$21$1;->val$weather:Lcom/focus/launcher/WeatherClient$Weather;

    iget-wide v5, v0, Lcom/focus/launcher/WeatherClient$Weather;->min:D

    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity$21$1;->val$weather:Lcom/focus/launcher/WeatherClient$Weather;

    iget-wide v7, v0, Lcom/focus/launcher/WeatherClient$Weather;->max:D

    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity$21$1;->val$weather:Lcom/focus/launcher/WeatherClient$Weather;

    iget v9, v0, Lcom/focus/launcher/WeatherClient$Weather;->code:I

    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity$21$1;->val$weather:Lcom/focus/launcher/WeatherClient$Weather;

    iget-boolean v10, v0, Lcom/focus/launcher/WeatherClient$Weather;->day:Z

    invoke-static/range {v2 .. v10}, Lcom/focus/launcher/Prefs;->setWeatherData(Landroid/content/Context;DDDIZ)V

    goto :goto_0

    .line 934
    :cond_1
    iget-object v0, v1, Lcom/focus/launcher/LauncherActivity$21;->this$0:Lcom/focus/launcher/LauncherActivity;

    iget-object v1, p0, Lcom/focus/launcher/LauncherActivity$21$1;->val$message:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/focus/launcher/Prefs;->setWeatherError(Landroid/content/Context;Ljava/lang/String;)V

    .line 936
    :goto_0
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity$21$1;->this$1:Lcom/focus/launcher/LauncherActivity$21;

    iget-object v0, v0, Lcom/focus/launcher/LauncherActivity$21;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-static {v0}, Lcom/focus/launcher/LauncherActivity;->access$3400(Lcom/focus/launcher/LauncherActivity;)V

    .line 937
    return-void

    .line 928
    :cond_2
    :goto_1
    return-void
.end method
