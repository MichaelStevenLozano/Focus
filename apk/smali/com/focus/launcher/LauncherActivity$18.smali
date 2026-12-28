.class Lcom/focus/launcher/LauncherActivity$18;
.super Ljava/lang/Object;
.source "LauncherActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/focus/launcher/LauncherActivity;->fillPinned()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/focus/launcher/LauncherActivity;

.field final synthetic val$entry:Lcom/focus/launcher/AppEntry;


# direct methods
.method constructor <init>(Lcom/focus/launcher/LauncherActivity;Lcom/focus/launcher/AppEntry;)V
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

    .line 806
    iput-object p1, p0, Lcom/focus/launcher/LauncherActivity$18;->this$0:Lcom/focus/launcher/LauncherActivity;

    iput-object p2, p0, Lcom/focus/launcher/LauncherActivity$18;->val$entry:Lcom/focus/launcher/AppEntry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 809
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity$18;->this$0:Lcom/focus/launcher/LauncherActivity;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lcom/focus/launcher/LauncherActivity;->haptic(Landroid/view/View;Z)V

    .line 810
    iget-object p1, p0, Lcom/focus/launcher/LauncherActivity$18;->this$0:Lcom/focus/launcher/LauncherActivity;

    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity$18;->val$entry:Lcom/focus/launcher/AppEntry;

    invoke-static {p1, v0}, Lcom/focus/launcher/LauncherActivity;->access$800(Lcom/focus/launcher/LauncherActivity;Lcom/focus/launcher/AppEntry;)V

    .line 811
    return-void
.end method
