.class Lcom/focus/launcher/LauncherActivity$10;
.super Ljava/lang/Object;
.source "LauncherActivity.java"

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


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

    .line 304
    iput-object p1, p0, Lcom/focus/launcher/LauncherActivity$10;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 307
    const/4 p1, 0x6

    if-ne p2, p1, :cond_1

    .line 308
    iget-object p1, p0, Lcom/focus/launcher/LauncherActivity$10;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-static {p1}, Lcom/focus/launcher/LauncherActivity;->access$700(Lcom/focus/launcher/LauncherActivity;)Lcom/focus/launcher/AppListAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lcom/focus/launcher/AppListAdapter;->firstApp()Lcom/focus/launcher/AppEntry;

    move-result-object p1

    .line 309
    if-eqz p1, :cond_0

    .line 310
    iget-object p2, p0, Lcom/focus/launcher/LauncherActivity$10;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-static {p2, p1}, Lcom/focus/launcher/LauncherActivity;->access$800(Lcom/focus/launcher/LauncherActivity;Lcom/focus/launcher/AppEntry;)V

    .line 312
    :cond_0
    const/4 p1, 0x1

    return p1

    .line 314
    :cond_1
    const/4 p1, 0x0

    return p1
.end method
