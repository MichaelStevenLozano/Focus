.class Lcom/focus/launcher/LauncherActivity$12;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "LauncherActivity.java"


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

    .line 326
    iput-object p1, p0, Lcom/focus/launcher/LauncherActivity$12;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onDoubleTap(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 329
    iget-object p1, p0, Lcom/focus/launcher/LauncherActivity$12;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-static {p1}, Lcom/focus/launcher/Prefs;->doubleTapLock(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 330
    iget-object p1, p0, Lcom/focus/launcher/LauncherActivity$12;->this$0:Lcom/focus/launcher/LauncherActivity;

    invoke-static {p1}, Lcom/focus/launcher/LauncherActivity;->access$1700(Lcom/focus/launcher/LauncherActivity;)V

    .line 331
    const/4 p1, 0x1

    return p1

    .line 333
    :cond_0
    const/4 p1, 0x0

    return p1
.end method
