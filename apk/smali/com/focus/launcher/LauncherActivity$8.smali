.class Lcom/focus/launcher/LauncherActivity$8;
.super Ljava/lang/Object;
.source "LauncherActivity.java"

# interfaces
.implements Landroid/text/TextWatcher;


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

    .line 271
    iput-object p1, p0, Lcom/focus/launcher/LauncherActivity$8;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 0

    .line 286
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 274
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 278
    iget-object p2, p0, Lcom/focus/launcher/LauncherActivity$8;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-static {p2}, Lcom/focus/launcher/LauncherActivity;->access$700(Lcom/focus/launcher/LauncherActivity;)Lcom/focus/launcher/AppListAdapter;

    move-result-object p2

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/focus/launcher/AppListAdapter;->setQuery(Ljava/lang/String;)V

    .line 279
    iget-object p1, p0, Lcom/focus/launcher/LauncherActivity$8;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-static {p1}, Lcom/focus/launcher/LauncherActivity;->access$1200(Lcom/focus/launcher/LauncherActivity;)Landroid/widget/ListView;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/ListView;->setSelection(I)V

    .line 280
    iget-object p1, p0, Lcom/focus/launcher/LauncherActivity$8;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-static {p1}, Lcom/focus/launcher/LauncherActivity;->access$1300(Lcom/focus/launcher/LauncherActivity;)V

    .line 281
    iget-object p1, p0, Lcom/focus/launcher/LauncherActivity$8;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-static {p1}, Lcom/focus/launcher/LauncherActivity;->access$1400(Lcom/focus/launcher/LauncherActivity;)V

    .line 282
    return-void
.end method
