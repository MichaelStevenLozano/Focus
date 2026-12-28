.class Lcom/focus/launcher/SettingsActivity$42$1$1$1;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/focus/launcher/SettingsActivity$42$1$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$3:Lcom/focus/launcher/SettingsActivity$42$1$1;

.field final synthetic val$place:Lcom/focus/launcher/WeatherClient$Place;


# direct methods
.method constructor <init>(Lcom/focus/launcher/SettingsActivity$42$1$1;Lcom/focus/launcher/WeatherClient$Place;)V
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

    .line 588
    iput-object p1, p0, Lcom/focus/launcher/SettingsActivity$42$1$1$1;->this$3:Lcom/focus/launcher/SettingsActivity$42$1$1;

    iput-object p2, p0, Lcom/focus/launcher/SettingsActivity$42$1$1$1;->val$place:Lcom/focus/launcher/WeatherClient$Place;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 7

    .line 591
    iget-object p1, p0, Lcom/focus/launcher/SettingsActivity$42$1$1$1;->this$3:Lcom/focus/launcher/SettingsActivity$42$1$1;

    iget-object p1, p1, Lcom/focus/launcher/SettingsActivity$42$1$1;->this$2:Lcom/focus/launcher/SettingsActivity$42$1;

    iget-object p1, p1, Lcom/focus/launcher/SettingsActivity$42$1;->this$1:Lcom/focus/launcher/SettingsActivity$42;

    iget-object v0, p1, Lcom/focus/launcher/SettingsActivity$42;->this$0:Lcom/focus/launcher/SettingsActivity;

    iget-object p1, p0, Lcom/focus/launcher/SettingsActivity$42$1$1$1;->val$place:Lcom/focus/launcher/WeatherClient$Place;

    iget-object v1, p1, Lcom/focus/launcher/WeatherClient$Place;->name:Ljava/lang/String;

    iget-object p1, p0, Lcom/focus/launcher/SettingsActivity$42$1$1$1;->val$place:Lcom/focus/launcher/WeatherClient$Place;

    iget-object v2, p1, Lcom/focus/launcher/WeatherClient$Place;->region:Ljava/lang/String;

    iget-object p1, p0, Lcom/focus/launcher/SettingsActivity$42$1$1$1;->val$place:Lcom/focus/launcher/WeatherClient$Place;

    iget-object v3, p1, Lcom/focus/launcher/WeatherClient$Place;->country:Ljava/lang/String;

    iget-object p1, p0, Lcom/focus/launcher/SettingsActivity$42$1$1$1;->val$place:Lcom/focus/launcher/WeatherClient$Place;

    iget-wide v4, p1, Lcom/focus/launcher/WeatherClient$Place;->lat:D

    double-to-float v4, v4

    iget-object p1, p0, Lcom/focus/launcher/SettingsActivity$42$1$1$1;->val$place:Lcom/focus/launcher/WeatherClient$Place;

    iget-wide v5, p1, Lcom/focus/launcher/WeatherClient$Place;->lon:D

    double-to-float v5, v5

    invoke-static/range {v0 .. v5}, Lcom/focus/launcher/Prefs;->setWeatherPlace(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;FF)V

    .line 593
    iget-object p1, p0, Lcom/focus/launcher/SettingsActivity$42$1$1$1;->this$3:Lcom/focus/launcher/SettingsActivity$42$1$1;

    iget-object p1, p1, Lcom/focus/launcher/SettingsActivity$42$1$1;->this$2:Lcom/focus/launcher/SettingsActivity$42$1;

    iget-object p1, p1, Lcom/focus/launcher/SettingsActivity$42$1;->this$1:Lcom/focus/launcher/SettingsActivity$42;

    iget-object p1, p1, Lcom/focus/launcher/SettingsActivity$42;->this$0:Lcom/focus/launcher/SettingsActivity;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/focus/launcher/Prefs;->setWeatherEnabled(Landroid/content/Context;Z)V

    .line 594
    iget-object p1, p0, Lcom/focus/launcher/SettingsActivity$42$1$1$1;->this$3:Lcom/focus/launcher/SettingsActivity$42$1$1;

    iget-object p1, p1, Lcom/focus/launcher/SettingsActivity$42$1$1;->this$2:Lcom/focus/launcher/SettingsActivity$42$1;

    iget-object p1, p1, Lcom/focus/launcher/SettingsActivity$42$1;->this$1:Lcom/focus/launcher/SettingsActivity$42;

    iget-object p1, p1, Lcom/focus/launcher/SettingsActivity$42;->val$dialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 595
    iget-object p1, p0, Lcom/focus/launcher/SettingsActivity$42$1$1$1;->this$3:Lcom/focus/launcher/SettingsActivity$42$1$1;

    iget-object p1, p1, Lcom/focus/launcher/SettingsActivity$42$1$1;->this$2:Lcom/focus/launcher/SettingsActivity$42$1;

    iget-object p1, p1, Lcom/focus/launcher/SettingsActivity$42$1;->this$1:Lcom/focus/launcher/SettingsActivity$42;

    iget-object p1, p1, Lcom/focus/launcher/SettingsActivity$42;->this$0:Lcom/focus/launcher/SettingsActivity;

    iget-object v0, p0, Lcom/focus/launcher/SettingsActivity$42$1$1$1;->this$3:Lcom/focus/launcher/SettingsActivity$42$1$1;

    iget-object v0, v0, Lcom/focus/launcher/SettingsActivity$42$1$1;->this$2:Lcom/focus/launcher/SettingsActivity$42$1;

    iget-object v0, v0, Lcom/focus/launcher/SettingsActivity$42$1;->this$1:Lcom/focus/launcher/SettingsActivity$42;

    iget-object v0, v0, Lcom/focus/launcher/SettingsActivity$42;->this$0:Lcom/focus/launcher/SettingsActivity;

    iget-object v1, p0, Lcom/focus/launcher/SettingsActivity$42$1$1$1;->val$place:Lcom/focus/launcher/WeatherClient$Place;

    iget-object v1, v1, Lcom/focus/launcher/WeatherClient$Place;->name:Ljava/lang/String;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const v2, 0x7f0900b4

    invoke-virtual {v0, v2, v1}, Lcom/focus/launcher/SettingsActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/focus/launcher/SettingsActivity;->access$2400(Lcom/focus/launcher/SettingsActivity;Ljava/lang/String;)V

    .line 596
    iget-object p1, p0, Lcom/focus/launcher/SettingsActivity$42$1$1$1;->this$3:Lcom/focus/launcher/SettingsActivity$42$1$1;

    iget-object p1, p1, Lcom/focus/launcher/SettingsActivity$42$1$1;->this$2:Lcom/focus/launcher/SettingsActivity$42$1;

    iget-object p1, p1, Lcom/focus/launcher/SettingsActivity$42$1;->this$1:Lcom/focus/launcher/SettingsActivity$42;

    iget-object p1, p1, Lcom/focus/launcher/SettingsActivity$42;->this$0:Lcom/focus/launcher/SettingsActivity;

    invoke-static {p1}, Lcom/focus/launcher/SettingsActivity;->access$800(Lcom/focus/launcher/SettingsActivity;)V

    .line 597
    return-void
.end method
