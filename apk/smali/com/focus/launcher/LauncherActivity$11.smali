.class Lcom/focus/launcher/LauncherActivity$11;
.super Ljava/lang/Object;
.source "LauncherActivity.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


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

    .line 318
    iput-object p1, p0, Lcom/focus/launcher/LauncherActivity$11;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 2

    .line 321
    iget-object v0, p0, Lcom/focus/launcher/LauncherActivity$11;->this$0:Lcom/focus/launcher/LauncherActivity;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Lcom/focus/launcher/LauncherActivity;->haptic(Landroid/view/View;Z)V

    .line 322
    iget-object p1, p0, Lcom/focus/launcher/LauncherActivity$11;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-static {p1}, Lcom/focus/launcher/LauncherActivity;->access$1600(Lcom/focus/launcher/LauncherActivity;)V

    .line 323
    return v1
.end method
