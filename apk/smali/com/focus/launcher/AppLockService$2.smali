.class Lcom/focus/launcher/AppLockService$2;
.super Landroid/content/BroadcastReceiver;
.source "AppLockService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/focus/launcher/AppLockService;->onCreate()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/focus/launcher/AppLockService;


# direct methods
.method constructor <init>(Lcom/focus/launcher/AppLockService;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 85
    iput-object p1, p0, Lcom/focus/launcher/AppLockService$2;->this$0:Lcom/focus/launcher/AppLockService;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 4

    .line 88
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    .line 89
    const-string p2, "android.intent.action.SCREEN_OFF"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 90
    invoke-static {}, Lcom/focus/launcher/LockSession;->lockAll()V

    goto :goto_0

    .line 91
    :cond_0
    const-string p2, "android.intent.action.USER_PRESENT"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 92
    iget-object p1, p0, Lcom/focus/launcher/AppLockService$2;->this$0:Lcom/focus/launcher/AppLockService;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x1388

    sub-long/2addr v0, v2

    invoke-static {p1, v0, v1}, Lcom/focus/launcher/AppLockService;->access$300(Lcom/focus/launcher/AppLockService;J)V

    .line 94
    :cond_1
    :goto_0
    return-void
.end method
