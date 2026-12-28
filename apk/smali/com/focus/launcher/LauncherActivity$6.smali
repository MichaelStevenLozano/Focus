.class Lcom/focus/launcher/LauncherActivity$6;
.super Ljava/lang/Object;
.source "LauncherActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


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

    .line 238
    iput-object p1, p0, Lcom/focus/launcher/LauncherActivity$6;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 241
    iget-object p1, p0, Lcom/focus/launcher/LauncherActivity$6;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-static {p1}, Lcom/focus/launcher/LauncherActivity;->access$700(Lcom/focus/launcher/LauncherActivity;)Lcom/focus/launcher/AppListAdapter;

    move-result-object p1

    invoke-virtual {p1, p3}, Lcom/focus/launcher/AppListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    .line 242
    instance-of p3, p1, Lcom/focus/launcher/AppEntry;

    const/4 p4, 0x0

    if-eqz p3, :cond_0

    .line 243
    iget-object p3, p0, Lcom/focus/launcher/LauncherActivity$6;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-virtual {p3, p2, p4}, Lcom/focus/launcher/LauncherActivity;->haptic(Landroid/view/View;Z)V

    .line 244
    iget-object p2, p0, Lcom/focus/launcher/LauncherActivity$6;->this$0:Lcom/focus/launcher/LauncherActivity;

    check-cast p1, Lcom/focus/launcher/AppEntry;

    invoke-static {p2, p1}, Lcom/focus/launcher/LauncherActivity;->access$800(Lcom/focus/launcher/LauncherActivity;Lcom/focus/launcher/AppEntry;)V

    goto :goto_0

    .line 245
    :cond_0
    instance-of p3, p1, Lcom/focus/launcher/Task;

    if-eqz p3, :cond_1

    .line 246
    iget-object p3, p0, Lcom/focus/launcher/LauncherActivity$6;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-virtual {p3, p2, p4}, Lcom/focus/launcher/LauncherActivity;->haptic(Landroid/view/View;Z)V

    .line 247
    iget-object p2, p0, Lcom/focus/launcher/LauncherActivity$6;->this$0:Lcom/focus/launcher/LauncherActivity;

    check-cast p1, Lcom/focus/launcher/Task;

    invoke-static {p2, p1}, Lcom/focus/launcher/LauncherActivity;->access$900(Lcom/focus/launcher/LauncherActivity;Lcom/focus/launcher/Task;)V

    .line 249
    :cond_1
    :goto_0
    return-void
.end method
