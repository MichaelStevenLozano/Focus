.class Lcom/focus/launcher/LauncherActivity$32;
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


# direct methods
.method constructor <init>(Lcom/focus/launcher/LauncherActivity;Landroid/app/Dialog;Lcom/focus/launcher/AppEntry;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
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

    .line 1201
    iput-object p1, p0, Lcom/focus/launcher/LauncherActivity$32;->this$0:Lcom/focus/launcher/LauncherActivity;

    iput-object p2, p0, Lcom/focus/launcher/LauncherActivity$32;->val$dialog:Landroid/app/Dialog;

    iput-object p3, p0, Lcom/focus/launcher/LauncherActivity$32;->val$app:Lcom/focus/launcher/AppEntry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 1204
    iget-object p1, p0, Lcom/focus/launcher/LauncherActivity$32;->val$dialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 1205
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity$32;->val$app:Lcom/focus/launcher/AppEntry;

    iget-object v0, v0, Lcom/focus/launcher/AppEntry;->packageName:Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "package"

    invoke-static {v2, v0, v1}, Landroid/net/Uri;->fromParts(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    const-string v1, "android.settings.APPLICATION_DETAILS_SETTINGS"

    invoke-direct {p1, v1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 1206
    const/high16 v0, 0x10000000

    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1207
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity$32;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-static {v0, p1}, Lcom/focus/launcher/SystemLock;->openSettings(Landroid/app/Activity;Landroid/content/Intent;)V

    .line 1208
    return-void
.end method
