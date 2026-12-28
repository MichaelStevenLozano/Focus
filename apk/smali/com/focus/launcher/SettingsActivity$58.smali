.class Lcom/focus/launcher/SettingsActivity$58;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/focus/launcher/SettingsActivity;->showWellbeing()V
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

    .line 1031
    iput-object p1, p0, Lcom/focus/launcher/SettingsActivity$58;->this$0:Lcom/focus/launcher/SettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 1034
    iget-object p1, p0, Lcom/focus/launcher/SettingsActivity$58;->this$0:Lcom/focus/launcher/SettingsActivity;

    const-string v0, "clipboard"

    invoke-virtual {p1, v0}, Lcom/focus/launcher/SettingsActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/ClipboardManager;

    .line 1035
    nop

    .line 1039
    iget-object v0, p0, Lcom/focus/launcher/SettingsActivity$58;->this$0:Lcom/focus/launcher/SettingsActivity;

    .line 1035
    if-nez p1, :cond_0

    .line 1036
    iget-object p1, p0, Lcom/focus/launcher/SettingsActivity$58;->this$0:Lcom/focus/launcher/SettingsActivity;

    const v1, 0x7f090020

    invoke-virtual {p1, v1}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/focus/launcher/SettingsActivity;->access$2400(Lcom/focus/launcher/SettingsActivity;Ljava/lang/String;)V

    .line 1037
    return-void

    .line 1039
    :cond_0
    const/high16 v1, 0x7f090000

    invoke-virtual {v0, v1}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/focus/launcher/SettingsActivity$58;->this$0:Lcom/focus/launcher/SettingsActivity;

    const v2, 0x7f09009f

    invoke-virtual {v1, v2}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 1040
    iget-object p1, p0, Lcom/focus/launcher/SettingsActivity$58;->this$0:Lcom/focus/launcher/SettingsActivity;

    iget-object v0, p0, Lcom/focus/launcher/SettingsActivity$58;->this$0:Lcom/focus/launcher/SettingsActivity;

    const v1, 0x7f09009a

    invoke-virtual {v0, v1}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/focus/launcher/SettingsActivity;->access$2400(Lcom/focus/launcher/SettingsActivity;Ljava/lang/String;)V

    .line 1041
    return-void
.end method
