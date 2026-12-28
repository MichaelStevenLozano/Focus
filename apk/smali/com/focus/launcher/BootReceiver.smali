.class public Lcom/focus/launcher/BootReceiver;
.super Landroid/content/BroadcastReceiver;
.source "BootReceiver.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2

    .line 11
    invoke-static {p1}, Lcom/focus/launcher/Prefs;->appLockEnabled(Landroid/content/Context;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 12
    invoke-static {p1}, Lcom/focus/launcher/AppLockService;->start(Landroid/content/Context;)V

    .line 14
    :cond_0
    invoke-static {p1}, Lcom/focus/launcher/Prefs;->settingsProtection(Landroid/content/Context;)Z

    move-result p2

    if-eqz p2, :cond_1

    .line 15
    const-wide/16 v0, 0x0

    invoke-static {p1, v0, v1}, Lcom/focus/launcher/Prefs;->setSettingsUnlockUntil(Landroid/content/Context;J)V

    .line 16
    invoke-static {p1}, Lcom/focus/launcher/SystemLock;->reprotectIfNeeded(Landroid/content/Context;)V

    .line 18
    :cond_1
    return-void
.end method
