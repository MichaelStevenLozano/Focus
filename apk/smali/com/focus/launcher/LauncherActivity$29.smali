.class Lcom/focus/launcher/LauncherActivity$29;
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

.field final synthetic val$pinned:Z


# direct methods
.method constructor <init>(Lcom/focus/launcher/LauncherActivity;Landroid/app/Dialog;Lcom/focus/launcher/AppEntry;Z)V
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

    .line 1165
    iput-object p1, p0, Lcom/focus/launcher/LauncherActivity$29;->this$0:Lcom/focus/launcher/LauncherActivity;

    iput-object p2, p0, Lcom/focus/launcher/LauncherActivity$29;->val$dialog:Landroid/app/Dialog;

    iput-object p3, p0, Lcom/focus/launcher/LauncherActivity$29;->val$app:Lcom/focus/launcher/AppEntry;

    iput-boolean p4, p0, Lcom/focus/launcher/LauncherActivity$29;->val$pinned:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 1168
    iget-object p1, p0, Lcom/focus/launcher/LauncherActivity$29;->val$dialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 1169
    iget-object p1, p0, Lcom/focus/launcher/LauncherActivity$29;->this$0:Lcom/focus/launcher/LauncherActivity;

    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity$29;->val$app:Lcom/focus/launcher/AppEntry;

    iget-object v0, v0, Lcom/focus/launcher/AppEntry;->packageName:Ljava/lang/String;

    iget-boolean v1, p0, Lcom/focus/launcher/LauncherActivity$29;->val$pinned:Z

    xor-int/lit8 v1, v1, 0x1

    invoke-static {p1, v0, v1}, Lcom/focus/launcher/Prefs;->setPinned(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 1170
    iget-object p1, p0, Lcom/focus/launcher/LauncherActivity$29;->this$0:Lcom/focus/launcher/LauncherActivity;

    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity$29;->this$0:Lcom/focus/launcher/LauncherActivity;

    iget-boolean v1, p0, Lcom/focus/launcher/LauncherActivity$29;->val$pinned:Z

    if-eqz v1, :cond_0

    const v1, 0x7f090011

    goto :goto_0

    :cond_0
    const v1, 0x7f090010

    :goto_0
    iget-object v2, p0, Lcom/focus/launcher/LauncherActivity$29;->val$app:Lcom/focus/launcher/AppEntry;

    iget-object v2, v2, Lcom/focus/launcher/AppEntry;->label:Ljava/lang/String;

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/focus/launcher/LauncherActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/focus/launcher/LauncherActivity;->access$4200(Lcom/focus/launcher/LauncherActivity;Ljava/lang/String;)V

    .line 1171
    iget-object p1, p0, Lcom/focus/launcher/LauncherActivity$29;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-static {p1}, Lcom/focus/launcher/LauncherActivity;->access$4000(Lcom/focus/launcher/LauncherActivity;)V

    .line 1172
    return-void
.end method
