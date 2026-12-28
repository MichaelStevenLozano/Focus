.class Lcom/focus/launcher/SettingsActivity$13;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Lcom/focus/launcher/SettingsActivity$ValueSetter;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/focus/launcher/SettingsActivity;->build()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/focus/launcher/SettingsActivity;


# direct methods
.method constructor <init>(Lcom/focus/launcher/SettingsActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 164
    iput-object p1, p0, Lcom/focus/launcher/SettingsActivity$13;->this$0:Lcom/focus/launcher/SettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public set(Z)V
    .locals 1

    .line 167
    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/focus/launcher/SettingsActivity$13;->this$0:Lcom/focus/launcher/SettingsActivity;

    invoke-static {v0}, Lcom/focus/launcher/Prefs;->weatherPlace(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    .line 168
    iget-object p1, p0, Lcom/focus/launcher/SettingsActivity$13;->this$0:Lcom/focus/launcher/SettingsActivity;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/focus/launcher/Prefs;->setWeatherEnabled(Landroid/content/Context;Z)V

    .line 169
    iget-object p1, p0, Lcom/focus/launcher/SettingsActivity$13;->this$0:Lcom/focus/launcher/SettingsActivity;

    invoke-static {p1}, Lcom/focus/launcher/SettingsActivity;->access$000(Lcom/focus/launcher/SettingsActivity;)V

    .line 170
    iget-object p1, p0, Lcom/focus/launcher/SettingsActivity$13;->this$0:Lcom/focus/launcher/SettingsActivity;

    invoke-static {p1}, Lcom/focus/launcher/SettingsActivity;->access$700(Lcom/focus/launcher/SettingsActivity;)V

    .line 171
    return-void

    .line 173
    :cond_0
    iget-object v0, p0, Lcom/focus/launcher/SettingsActivity$13;->this$0:Lcom/focus/launcher/SettingsActivity;

    invoke-static {v0, p1}, Lcom/focus/launcher/Prefs;->setWeatherEnabled(Landroid/content/Context;Z)V

    .line 174
    return-void
.end method
