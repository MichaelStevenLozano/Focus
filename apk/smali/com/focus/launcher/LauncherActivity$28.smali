.class Lcom/focus/launcher/LauncherActivity$28;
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

    .line 1158
    iput-object p1, p0, Lcom/focus/launcher/LauncherActivity$28;->this$0:Lcom/focus/launcher/LauncherActivity;

    iput-object p2, p0, Lcom/focus/launcher/LauncherActivity$28;->val$dialog:Landroid/app/Dialog;

    iput-object p3, p0, Lcom/focus/launcher/LauncherActivity$28;->val$app:Lcom/focus/launcher/AppEntry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 1161
    iget-object p1, p0, Lcom/focus/launcher/LauncherActivity$28;->val$dialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 1162
    iget-object p1, p0, Lcom/focus/launcher/LauncherActivity$28;->this$0:Lcom/focus/launcher/LauncherActivity;

    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity$28;->val$app:Lcom/focus/launcher/AppEntry;

    invoke-static {p1, v0}, Lcom/focus/launcher/LauncherActivity;->access$800(Lcom/focus/launcher/LauncherActivity;Lcom/focus/launcher/AppEntry;)V

    .line 1163
    return-void
.end method
