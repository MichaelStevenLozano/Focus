.class Lcom/focus/launcher/LauncherActivity$3;
.super Ljava/lang/Object;
.source "LauncherActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/focus/launcher/LauncherActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/focus/launcher/LauncherActivity;


# direct methods
.method constructor <init>(Lcom/focus/launcher/LauncherActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 170
    iput-object p1, p0, Lcom/focus/launcher/LauncherActivity$3;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 173
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity$3;->this$0:Lcom/focus/launcher/LauncherActivity;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lcom/focus/launcher/LauncherActivity;->haptic(Landroid/view/View;Z)V

    .line 174
    iget-object p1, p0, Lcom/focus/launcher/LauncherActivity$3;->this$0:Lcom/focus/launcher/LauncherActivity;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/focus/launcher/LauncherActivity;->access$100(Lcom/focus/launcher/LauncherActivity;Z)V

    .line 175
    return-void
.end method
