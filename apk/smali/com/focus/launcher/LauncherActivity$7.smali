.class Lcom/focus/launcher/LauncherActivity$7;
.super Ljava/lang/Object;
.source "LauncherActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/focus/launcher/LauncherActivity;->setupHome()V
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

    .line 251
    iput-object p1, p0, Lcom/focus/launcher/LauncherActivity$7;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemLongClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)Z"
        }
    .end annotation

    .line 254
    iget-object p1, p0, Lcom/focus/launcher/LauncherActivity$7;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-static {p1}, Lcom/focus/launcher/LauncherActivity;->access$700(Lcom/focus/launcher/LauncherActivity;)Lcom/focus/launcher/AppListAdapter;

    move-result-object p1

    invoke-virtual {p1, p3}, Lcom/focus/launcher/AppListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    .line 255
    instance-of p3, p1, Lcom/focus/launcher/AppEntry;

    const/4 p4, 0x1

    if-eqz p3, :cond_0

    .line 256
    iget-object p3, p0, Lcom/focus/launcher/LauncherActivity$7;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-virtual {p3, p2, p4}, Lcom/focus/launcher/LauncherActivity;->haptic(Landroid/view/View;Z)V

    .line 257
    iget-object p2, p0, Lcom/focus/launcher/LauncherActivity$7;->this$0:Lcom/focus/launcher/LauncherActivity;

    check-cast p1, Lcom/focus/launcher/AppEntry;

    invoke-static {p2, p1}, Lcom/focus/launcher/LauncherActivity;->access$1000(Lcom/focus/launcher/LauncherActivity;Lcom/focus/launcher/AppEntry;)V

    .line 258
    return p4

    .line 260
    :cond_0
    instance-of p3, p1, Lcom/focus/launcher/Task;

    if-eqz p3, :cond_1

    .line 261
    iget-object p3, p0, Lcom/focus/launcher/LauncherActivity$7;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-virtual {p3, p2, p4}, Lcom/focus/launcher/LauncherActivity;->haptic(Landroid/view/View;Z)V

    .line 262
    iget-object p2, p0, Lcom/focus/launcher/LauncherActivity$7;->this$0:Lcom/focus/launcher/LauncherActivity;

    check-cast p1, Lcom/focus/launcher/Task;

    invoke-static {p2, p1}, Lcom/focus/launcher/LauncherActivity;->access$1100(Lcom/focus/launcher/LauncherActivity;Lcom/focus/launcher/Task;)V

    .line 263
    return p4

    .line 265
    :cond_1
    const/4 p1, 0x0

    return p1
.end method
