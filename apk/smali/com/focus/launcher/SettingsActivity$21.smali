.class Lcom/focus/launcher/SettingsActivity$21;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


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

    .line 228
    iput-object p1, p0, Lcom/focus/launcher/SettingsActivity$21;->this$0:Lcom/focus/launcher/SettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 231
    iget-object v0, p0, Lcom/focus/launcher/SettingsActivity$21;->this$0:Lcom/focus/launcher/SettingsActivity;

    iget-object v1, p0, Lcom/focus/launcher/SettingsActivity$21;->this$0:Lcom/focus/launcher/SettingsActivity;

    const/4 v2, 0x1

    invoke-static {v1, v2}, Lcom/focus/launcher/AppPickerActivity;->createIntent(Landroid/content/Context;I)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/focus/launcher/SettingsActivity;->startActivity(Landroid/content/Intent;)V

    .line 232
    return-void
.end method
