.class Lcom/focus/launcher/LauncherActivity$4;
.super Ljava/lang/Object;
.source "LauncherActivity.java"

# interfaces
.implements Lcom/focus/launcher/SnapPager$OnPageChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/focus/launcher/LauncherActivity;->setupPager()V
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

    .line 202
    iput-object p1, p0, Lcom/focus/launcher/LauncherActivity$4;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageChanged(I)V
    .locals 2

    .line 205
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity$4;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-virtual {v0}, Lcom/focus/launcher/LauncherActivity;->getCurrentFocus()Landroid/view/View;

    move-result-object v0

    .line 206
    if-eqz v0, :cond_0

    .line 207
    invoke-virtual {v0}, Landroid/view/View;->clearFocus()V

    .line 209
    :cond_0
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity$4;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-static {v0}, Lcom/focus/launcher/LauncherActivity;->access$400(Lcom/focus/launcher/LauncherActivity;)V

    .line 210
    if-eqz p1, :cond_1

    .line 211
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity$4;->this$0:Lcom/focus/launcher/LauncherActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/focus/launcher/LauncherActivity;->access$500(Lcom/focus/launcher/LauncherActivity;Z)V

    .line 213
    :cond_1
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity$4;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-static {v0}, Lcom/focus/launcher/LauncherActivity;->access$600(Lcom/focus/launcher/LauncherActivity;)Lcom/focus/launcher/ToolsController;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 214
    nop

    .line 217
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity$4;->this$0:Lcom/focus/launcher/LauncherActivity;

    .line 214
    const/4 v1, 0x1

    if-ne p1, v1, :cond_2

    .line 215
    invoke-static {v0}, Lcom/focus/launcher/LauncherActivity;->access$600(Lcom/focus/launcher/LauncherActivity;)Lcom/focus/launcher/ToolsController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/focus/launcher/ToolsController;->onPageShown()V

    goto :goto_0

    .line 217
    :cond_2
    invoke-static {v0}, Lcom/focus/launcher/LauncherActivity;->access$600(Lcom/focus/launcher/LauncherActivity;)Lcom/focus/launcher/ToolsController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/focus/launcher/ToolsController;->onPageHidden()V

    .line 220
    :cond_3
    :goto_0
    return-void
.end method
