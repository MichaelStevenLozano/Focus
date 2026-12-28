.class Lcom/focus/launcher/LauncherActivity$31;
.super Ljava/lang/Object;
.source "LauncherActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/focus/launcher/LauncherActivity;->showAppOptions(Lcom/focus/launcher/AppEntry;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/focus/launcher/LauncherActivity;

.field final synthetic val$app:Lcom/focus/launcher/AppEntry;

.field final synthetic val$dialog:Landroid/app/Dialog;

.field final synthetic val$locked:Z


# direct methods
.method constructor <init>(Lcom/focus/launcher/LauncherActivity;Landroid/app/Dialog;ZLcom/focus/launcher/AppEntry;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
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

    .line 1183
    iput-object p1, p0, Lcom/focus/launcher/LauncherActivity$31;->this$0:Lcom/focus/launcher/LauncherActivity;

    iput-object p2, p0, Lcom/focus/launcher/LauncherActivity$31;->val$dialog:Landroid/app/Dialog;

    iput-boolean p3, p0, Lcom/focus/launcher/LauncherActivity$31;->val$locked:Z

    iput-object p4, p0, Lcom/focus/launcher/LauncherActivity$31;->val$app:Lcom/focus/launcher/AppEntry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 1186
    iget-object p1, p0, Lcom/focus/launcher/LauncherActivity$31;->val$dialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 1187
    iget-boolean p1, p0, Lcom/focus/launcher/LauncherActivity$31;->val$locked:Z

    .line 1192
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity$31;->this$0:Lcom/focus/launcher/LauncherActivity;

    .line 1187
    if-eqz p1, :cond_0

    .line 1188
    iget-object p1, p0, Lcom/focus/launcher/LauncherActivity$31;->val$app:Lcom/focus/launcher/AppEntry;

    iget-object p1, p1, Lcom/focus/launcher/AppEntry;->packageName:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Lcom/focus/launcher/Prefs;->setLocked(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 1189
    iget-object p1, p0, Lcom/focus/launcher/LauncherActivity$31;->this$0:Lcom/focus/launcher/LauncherActivity;

    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity$31;->this$0:Lcom/focus/launcher/LauncherActivity;

    iget-object v1, p0, Lcom/focus/launcher/LauncherActivity$31;->val$app:Lcom/focus/launcher/AppEntry;

    iget-object v1, v1, Lcom/focus/launcher/AppEntry;->label:Ljava/lang/String;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const v2, 0x7f090015

    invoke-virtual {v0, v2, v1}, Lcom/focus/launcher/LauncherActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/focus/launcher/LauncherActivity;->access$4200(Lcom/focus/launcher/LauncherActivity;Ljava/lang/String;)V

    .line 1190
    return-void

    .line 1192
    :cond_0
    invoke-static {v0}, Lcom/focus/launcher/PinManager;->hasPin(Landroid/content/Context;)Z

    move-result p1

    .line 1197
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity$31;->this$0:Lcom/focus/launcher/LauncherActivity;

    .line 1192
    const/4 v1, 0x1

    if-nez p1, :cond_1

    .line 1193
    iget-object p1, p0, Lcom/focus/launcher/LauncherActivity$31;->this$0:Lcom/focus/launcher/LauncherActivity;

    const v2, 0x7f09000f

    invoke-virtual {p1, v2}, Lcom/focus/launcher/LauncherActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/focus/launcher/LauncherActivity;->access$4200(Lcom/focus/launcher/LauncherActivity;Ljava/lang/String;)V

    .line 1194
    iget-object p1, p0, Lcom/focus/launcher/LauncherActivity$31;->this$0:Lcom/focus/launcher/LauncherActivity;

    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity$31;->this$0:Lcom/focus/launcher/LauncherActivity;

    iget-object v2, p0, Lcom/focus/launcher/LauncherActivity$31;->val$app:Lcom/focus/launcher/AppEntry;

    iget-object v2, v2, Lcom/focus/launcher/AppEntry;->packageName:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/focus/launcher/PinActivity;->createIntent(Landroid/content/Context;ILjava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/focus/launcher/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    .line 1195
    return-void

    .line 1197
    :cond_1
    iget-object p1, p0, Lcom/focus/launcher/LauncherActivity$31;->val$app:Lcom/focus/launcher/AppEntry;

    iget-object p1, p1, Lcom/focus/launcher/AppEntry;->packageName:Ljava/lang/String;

    invoke-static {v0, p1, v1}, Lcom/focus/launcher/Prefs;->setLocked(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 1198
    iget-object p1, p0, Lcom/focus/launcher/LauncherActivity$31;->this$0:Lcom/focus/launcher/LauncherActivity;

    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity$31;->this$0:Lcom/focus/launcher/LauncherActivity;

    iget-object v1, p0, Lcom/focus/launcher/LauncherActivity$31;->val$app:Lcom/focus/launcher/AppEntry;

    iget-object v1, v1, Lcom/focus/launcher/AppEntry;->label:Ljava/lang/String;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const v2, 0x7f090014

    invoke-virtual {v0, v2, v1}, Lcom/focus/launcher/LauncherActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/focus/launcher/LauncherActivity;->access$4200(Lcom/focus/launcher/LauncherActivity;Ljava/lang/String;)V

    .line 1199
    return-void
.end method
