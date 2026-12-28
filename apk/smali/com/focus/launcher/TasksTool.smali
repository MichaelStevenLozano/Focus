.class public final Lcom/focus/launcher/TasksTool;
.super Ljava/lang/Object;
.source "TasksTool.java"

# interfaces
.implements Lcom/focus/launcher/Tool;


# instance fields
.field private view:Lcom/focus/launcher/TasksCardView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public badge(Landroid/content/Context;)Ljava/lang/String;
    .locals 3

    .line 30
    invoke-static {p1}, Lcom/focus/launcher/TasksStore;->pendingCount(Landroid/content/Context;)I

    move-result v0

    .line 31
    if-nez v0, :cond_0

    .line 32
    const/4 p1, 0x0

    return-object p1

    .line 34
    :cond_0
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const/high16 v2, 0x7f0a0000

    invoke-virtual {p1, v2, v0, v1}, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public createContent(Landroid/app/Activity;Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Ljava/lang/Runnable;)Landroid/view/View;
    .locals 0

    .line 44
    new-instance p2, Lcom/focus/launcher/TasksCardView;

    invoke-direct {p2, p1}, Lcom/focus/launcher/TasksCardView;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/focus/launcher/TasksTool;->view:Lcom/focus/launcher/TasksCardView;

    .line 45
    iget-object p1, p0, Lcom/focus/launcher/TasksTool;->view:Lcom/focus/launcher/TasksCardView;

    invoke-virtual {p1, p4}, Lcom/focus/launcher/TasksCardView;->setOnChanged(Ljava/lang/Runnable;)V

    .line 46
    iget-object p1, p0, Lcom/focus/launcher/TasksTool;->view:Lcom/focus/launcher/TasksCardView;

    invoke-virtual {p1}, Lcom/focus/launcher/TasksCardView;->refresh()V

    .line 47
    iget-object p1, p0, Lcom/focus/launcher/TasksTool;->view:Lcom/focus/launcher/TasksCardView;

    return-object p1
.end method

.method public description(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    .line 25
    const v0, 0x7f090023

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public hasSettings()Z
    .locals 1

    .line 39
    const/4 v0, 0x0

    return v0
.end method

.method public id()Ljava/lang/String;
    .locals 1

    .line 15
    const-string v0, "tasks"

    return-object v0
.end method

.method public onHidden()V
    .locals 0

    .line 64
    return-void
.end method

.method public onShown()V
    .locals 0

    .line 59
    invoke-virtual {p0}, Lcom/focus/launcher/TasksTool;->refresh()V

    .line 60
    return-void
.end method

.method public openSettings(Landroid/app/Activity;Ljava/lang/Runnable;)V
    .locals 0

    .line 68
    return-void
.end method

.method public refresh()V
    .locals 1

    .line 52
    iget-object v0, p0, Lcom/focus/launcher/TasksTool;->view:Lcom/focus/launcher/TasksCardView;

    if-eqz v0, :cond_0

    .line 53
    iget-object v0, p0, Lcom/focus/launcher/TasksTool;->view:Lcom/focus/launcher/TasksCardView;

    invoke-virtual {v0}, Lcom/focus/launcher/TasksCardView;->refresh()V

    .line 55
    :cond_0
    return-void
.end method

.method public title(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    .line 20
    const v0, 0x7f090022

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
