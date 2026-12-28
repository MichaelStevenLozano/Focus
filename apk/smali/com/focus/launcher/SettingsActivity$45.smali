.class Lcom/focus/launcher/SettingsActivity$45;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/focus/launcher/SettingsActivity;->cityPicker()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/focus/launcher/SettingsActivity;

.field final synthetic val$dialog:Landroid/app/Dialog;


# direct methods
.method constructor <init>(Lcom/focus/launcher/SettingsActivity;Landroid/app/Dialog;)V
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

    .line 623
    iput-object p1, p0, Lcom/focus/launcher/SettingsActivity$45;->this$0:Lcom/focus/launcher/SettingsActivity;

    iput-object p2, p0, Lcom/focus/launcher/SettingsActivity$45;->val$dialog:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 626
    iget-object p1, p0, Lcom/focus/launcher/SettingsActivity$45;->this$0:Lcom/focus/launcher/SettingsActivity;

    invoke-static {p1}, Lcom/focus/launcher/Prefs;->clearWeather(Landroid/content/Context;)V

    .line 627
    iget-object p1, p0, Lcom/focus/launcher/SettingsActivity$45;->val$dialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 628
    iget-object p1, p0, Lcom/focus/launcher/SettingsActivity$45;->this$0:Lcom/focus/launcher/SettingsActivity;

    invoke-static {p1}, Lcom/focus/launcher/SettingsActivity;->access$000(Lcom/focus/launcher/SettingsActivity;)V

    .line 629
    iget-object p1, p0, Lcom/focus/launcher/SettingsActivity$45;->this$0:Lcom/focus/launcher/SettingsActivity;

    iget-object v0, p0, Lcom/focus/launcher/SettingsActivity$45;->this$0:Lcom/focus/launcher/SettingsActivity;

    const v1, 0x7f0900b5

    invoke-virtual {v0, v1}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/focus/launcher/SettingsActivity;->access$2400(Lcom/focus/launcher/SettingsActivity;Ljava/lang/String;)V

    .line 630
    return-void
.end method
