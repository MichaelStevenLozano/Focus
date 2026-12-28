.class Lcom/focus/launcher/SettingsActivity$56;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/focus/launcher/SettingsActivity;->pinOptions()V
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

    .line 953
    iput-object p1, p0, Lcom/focus/launcher/SettingsActivity$56;->this$0:Lcom/focus/launcher/SettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 956
    nop

    .line 959
    iget-object p1, p0, Lcom/focus/launcher/SettingsActivity$56;->this$0:Lcom/focus/launcher/SettingsActivity;

    .line 956
    const/4 v0, 0x0

    if-nez p2, :cond_0

    .line 957
    iget-object p2, p0, Lcom/focus/launcher/SettingsActivity$56;->this$0:Lcom/focus/launcher/SettingsActivity;

    const/4 v1, 0x2

    invoke-static {p2, v1, v0}, Lcom/focus/launcher/PinActivity;->createIntent(Landroid/content/Context;ILjava/lang/String;)Landroid/content/Intent;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/focus/launcher/SettingsActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 959
    :cond_0
    iget-object p2, p0, Lcom/focus/launcher/SettingsActivity$56;->this$0:Lcom/focus/launcher/SettingsActivity;

    const/4 v1, 0x3

    invoke-static {p2, v1, v0}, Lcom/focus/launcher/PinActivity;->createIntent(Landroid/content/Context;ILjava/lang/String;)Landroid/content/Intent;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/focus/launcher/SettingsActivity;->startActivity(Landroid/content/Intent;)V

    .line 961
    :goto_0
    return-void
.end method
