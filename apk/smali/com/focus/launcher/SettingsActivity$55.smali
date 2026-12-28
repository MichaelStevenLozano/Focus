.class Lcom/focus/launcher/SettingsActivity$55;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/focus/launcher/SettingsActivity;->showProtectionError(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/focus/launcher/SettingsActivity;

.field final synthetic val$output:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/focus/launcher/SettingsActivity;Ljava/lang/String;)V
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

    .line 923
    iput-object p1, p0, Lcom/focus/launcher/SettingsActivity$55;->this$0:Lcom/focus/launcher/SettingsActivity;

    iput-object p2, p0, Lcom/focus/launcher/SettingsActivity$55;->val$output:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 926
    iget-object p1, p0, Lcom/focus/launcher/SettingsActivity$55;->this$0:Lcom/focus/launcher/SettingsActivity;

    const-string p2, "clipboard"

    invoke-virtual {p1, p2}, Lcom/focus/launcher/SettingsActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/ClipboardManager;

    .line 927
    if-eqz p1, :cond_0

    .line 928
    iget-object p2, p0, Lcom/focus/launcher/SettingsActivity$55;->this$0:Lcom/focus/launcher/SettingsActivity;

    const/high16 v0, 0x7f090000

    invoke-virtual {p2, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    iget-object v0, p0, Lcom/focus/launcher/SettingsActivity$55;->val$output:Ljava/lang/String;

    invoke-static {p2, v0}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 929
    iget-object p1, p0, Lcom/focus/launcher/SettingsActivity$55;->this$0:Lcom/focus/launcher/SettingsActivity;

    iget-object p2, p0, Lcom/focus/launcher/SettingsActivity$55;->this$0:Lcom/focus/launcher/SettingsActivity;

    const v0, 0x7f0900e3

    invoke-virtual {p2, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/focus/launcher/SettingsActivity;->access$2400(Lcom/focus/launcher/SettingsActivity;Ljava/lang/String;)V

    .line 931
    :cond_0
    return-void
.end method
