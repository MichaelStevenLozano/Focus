.class Lcom/focus/launcher/PinDialog$2;
.super Ljava/lang/Object;
.source "PinDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/focus/launcher/PinDialog;->show(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$dialog:Landroid/app/Dialog;

.field final synthetic val$error:Landroid/widget/TextView;

.field final synthetic val$input:Landroid/widget/EditText;

.field final synthetic val$onSuccess:Ljava/lang/Runnable;

.field final synthetic val$unlockPackage:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/EditText;Ljava/lang/String;Landroid/app/Dialog;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 41
    iput-object p1, p0, Lcom/focus/launcher/PinDialog$2;->val$activity:Landroid/app/Activity;

    iput-object p2, p0, Lcom/focus/launcher/PinDialog$2;->val$error:Landroid/widget/TextView;

    iput-object p3, p0, Lcom/focus/launcher/PinDialog$2;->val$input:Landroid/widget/EditText;

    iput-object p4, p0, Lcom/focus/launcher/PinDialog$2;->val$unlockPackage:Ljava/lang/String;

    iput-object p5, p0, Lcom/focus/launcher/PinDialog$2;->val$dialog:Landroid/app/Dialog;

    iput-object p6, p0, Lcom/focus/launcher/PinDialog$2;->val$onSuccess:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 6

    .line 44
    iget-object p1, p0, Lcom/focus/launcher/PinDialog$2;->val$activity:Landroid/app/Activity;

    invoke-static {p1}, Lcom/focus/launcher/PinManager;->lockRemainingMs(Landroid/content/Context;)J

    move-result-wide v0

    .line 45
    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    const v2, 0x7f0900fe

    if-lez p1, :cond_0

    .line 46
    iget-object p1, p0, Lcom/focus/launcher/PinDialog$2;->val$error:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/focus/launcher/PinDialog$2;->val$activity:Landroid/app/Activity;

    const-wide/16 v4, 0x3e7

    add-long/2addr v0, v4

    const-wide/16 v4, 0x3e8

    div-long/2addr v0, v4

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v3, v2, v0}, Landroid/app/Activity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/focus/launcher/PinDialog;->access$000(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 47
    return-void

    .line 49
    :cond_0
    iget-object p1, p0, Lcom/focus/launcher/PinDialog$2;->val$activity:Landroid/app/Activity;

    iget-object v0, p0, Lcom/focus/launcher/PinDialog$2;->val$input:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/focus/launcher/PinManager;->verify(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    .line 50
    if-nez p1, :cond_2

    .line 51
    iget-object p1, p0, Lcom/focus/launcher/PinDialog$2;->val$unlockPackage:Ljava/lang/String;

    if-eqz p1, :cond_1

    .line 52
    iget-object p1, p0, Lcom/focus/launcher/PinDialog$2;->val$unlockPackage:Ljava/lang/String;

    invoke-static {p1}, Lcom/focus/launcher/LockSession;->unlock(Ljava/lang/String;)V

    .line 54
    :cond_1
    iget-object p1, p0, Lcom/focus/launcher/PinDialog$2;->val$dialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 55
    iget-object p1, p0, Lcom/focus/launcher/PinDialog$2;->val$onSuccess:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    .line 56
    :cond_2
    nop

    .line 59
    iget-object v0, p0, Lcom/focus/launcher/PinDialog$2;->val$error:Landroid/widget/TextView;

    .line 56
    const/4 v1, 0x2

    if-ne p1, v1, :cond_3

    .line 57
    iget-object p1, p0, Lcom/focus/launcher/PinDialog$2;->val$activity:Landroid/app/Activity;

    const/16 v1, 0x1e

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p1, v2, v1}, Landroid/app/Activity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/focus/launcher/PinDialog;->access$000(Landroid/widget/TextView;Ljava/lang/String;)V

    goto :goto_0

    .line 59
    :cond_3
    iget-object p1, p0, Lcom/focus/launcher/PinDialog$2;->val$activity:Landroid/app/Activity;

    const v1, 0x7f0900fb

    invoke-virtual {p1, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/focus/launcher/PinDialog;->access$000(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 60
    iget-object p1, p0, Lcom/focus/launcher/PinDialog$2;->val$input:Landroid/widget/EditText;

    const-string v0, ""

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 62
    :goto_0
    return-void
.end method
