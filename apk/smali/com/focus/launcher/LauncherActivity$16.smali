.class Lcom/focus/launcher/LauncherActivity$16;
.super Ljava/lang/Object;
.source "LauncherActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/focus/launcher/LauncherActivity;->setupTools()V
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

    .line 381
    iput-object p1, p0, Lcom/focus/launcher/LauncherActivity$16;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 384
    iget-object p1, p0, Lcom/focus/launcher/LauncherActivity$16;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-static {p1}, Lcom/focus/launcher/LauncherActivity;->access$600(Lcom/focus/launcher/LauncherActivity;)Lcom/focus/launcher/ToolsController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/focus/launcher/ToolsController;->showManage()V

    .line 385
    return-void
.end method
