.class Lcom/focus/launcher/SettingsActivity$42;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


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

.field final synthetic val$input:Landroid/widget/EditText;

.field final synthetic val$results:Landroid/widget/LinearLayout;

.field final synthetic val$status:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/focus/launcher/SettingsActivity;Landroid/widget/EditText;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/app/Dialog;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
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

    .line 526
    iput-object p1, p0, Lcom/focus/launcher/SettingsActivity$42;->this$0:Lcom/focus/launcher/SettingsActivity;

    iput-object p2, p0, Lcom/focus/launcher/SettingsActivity$42;->val$input:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/focus/launcher/SettingsActivity$42;->val$status:Landroid/widget/TextView;

    iput-object p4, p0, Lcom/focus/launcher/SettingsActivity$42;->val$results:Landroid/widget/LinearLayout;

    iput-object p5, p0, Lcom/focus/launcher/SettingsActivity$42;->val$dialog:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 529
    iget-object v0, p0, Lcom/focus/launcher/SettingsActivity$42;->val$input:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 530
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    .line 535
    iget-object v2, p0, Lcom/focus/launcher/SettingsActivity$42;->val$status:Landroid/widget/TextView;

    .line 530
    const/4 v3, 0x0

    if-eqz v1, :cond_0

    .line 531
    const v0, 0x7f0900b7

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(I)V

    .line 532
    iget-object v0, p0, Lcom/focus/launcher/SettingsActivity$42;->val$status:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 533
    return-void

    .line 535
    :cond_0
    const v1, 0x7f0900b6

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(I)V

    .line 536
    iget-object v1, p0, Lcom/focus/launcher/SettingsActivity$42;->val$status:Landroid/widget/TextView;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 537
    iget-object v1, p0, Lcom/focus/launcher/SettingsActivity$42;->val$results:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 538
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/focus/launcher/SettingsActivity$42$1;

    invoke-direct {v2, p0, v0}, Lcom/focus/launcher/SettingsActivity$42$1;-><init>(Lcom/focus/launcher/SettingsActivity$42;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 604
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 605
    return-void
.end method
