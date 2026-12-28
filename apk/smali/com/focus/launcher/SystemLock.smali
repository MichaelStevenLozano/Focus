.class final Lcom/focus/launcher/SystemLock;
.super Ljava/lang/Object;
.source "SystemLock.java"


# static fields
.field private static final MECHANISM_DISABLE:Ljava/lang/String; = "disable"

.field private static final MECHANISM_SUSPEND:Ljava/lang/String; = "suspend"

.field private static final OPEN_WINDOW_MS:J = 0x927c0L

.field private static final PM:Ljava/lang/String; = "/system/bin/pm "


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    return-void
.end method

.method static synthetic access$000(Landroid/app/Activity;Landroid/content/Intent;)Z
    .locals 0

    .line 9
    invoke-static {p0, p1}, Lcom/focus/launcher/SystemLock;->launch(Landroid/app/Activity;Landroid/content/Intent;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$100(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;ILjava/lang/StringBuilder;ZLcom/focus/launcher/ShizukuShell$Callback;)V
    .locals 0

    .line 9
    invoke-static/range {p0 .. p6}, Lcom/focus/launcher/SystemLock;->runCommand(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;ILjava/lang/StringBuilder;ZLcom/focus/launcher/ShizukuShell$Callback;)V

    return-void
.end method


.method static isLockedPackage(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 2

    invoke-static {p0, p1}, Lcom/focus/launcher/Prefs;->isLocked(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    invoke-static {p0}, Lcom/focus/launcher/Prefs;->settingsProtection(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p0}, Lcom/focus/launcher/SystemLock;->settingsPackage(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method private static launch(Landroid/app/Activity;Landroid/content/Intent;)Z
    .locals 0

    .line 179
    :try_start_0
    invoke-virtual {p0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 180
    const/4 p0, 0x1

    return p0

    .line 181
    :catchall_0
    move-exception p0

    .line 182
    const/4 p0, 0x0

    return p0
.end method

.method static onLauncherResumed(Landroid/content/Context;)V
    .locals 1

    invoke-static {p0}, Lcom/focus/launcher/Prefs;->settingsProtection(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_done

    invoke-static {p0}, Lcom/focus/launcher/AppLockService;->start(Landroid/content/Context;)V

    :cond_done
    return-void
.end method

.method static openSettings(Landroid/app/Activity;Landroid/content/Intent;)V
    .locals 3

    invoke-static {p0}, Lcom/focus/launcher/Prefs;->settingsProtection(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_launch

    invoke-static {p0}, Lcom/focus/launcher/PinManager;->hasPin(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_ask

    const v0, 0x7f0900d5

    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    :cond_ask
    const v0, 0x7f0900df

    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    new-instance v2, Lcom/focus/launcher/SystemLock$6;

    invoke-direct {v2, p0, p1}, Lcom/focus/launcher/SystemLock$6;-><init>(Landroid/app/Activity;Landroid/content/Intent;)V

    invoke-static {p0, v0, v1, v2}, Lcom/focus/launcher/PinDialog;->show(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void

    :cond_launch
    invoke-static {p0, p1}, Lcom/focus/launcher/SystemLock;->launch(Landroid/app/Activity;Landroid/content/Intent;)Z

    return-void
.end method

.method private static protect(Landroid/content/Context;)V
    .locals 4

    .line 116
    invoke-static {p0}, Lcom/focus/launcher/SystemLock;->settingsPackage(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 117
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v2, Lcom/focus/launcher/SystemLock$4;

    invoke-direct {v2, p0}, Lcom/focus/launcher/SystemLock$4;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    invoke-static {p0, v0, v3, v1, v2}, Lcom/focus/launcher/SystemLock;->runChain(Landroid/content/Context;Ljava/lang/String;ZLjava/lang/StringBuilder;Lcom/focus/launcher/ShizukuShell$Callback;)V

    .line 125
    return-void
.end method

.method static rememberSettingsPackage(Landroid/content/Context;)V
    .locals 3

    .line 26
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 27
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;

    move-result-object v0

    .line 28
    if-eqz v0, :cond_0

    iget-object v1, v0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    if-eqz v1, :cond_0

    iget-object v1, v0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v1, v1, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 29
    iget-object v0, v0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v0, v0, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    invoke-static {p0, v0}, Lcom/focus/launcher/Prefs;->setSettingsPackage(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 32
    :cond_0
    goto :goto_0

    .line 31
    :catchall_0
    move-exception p0

    .line 33
    :goto_0
    return-void
.end method

.method static reprotectIfNeeded(Landroid/content/Context;)V
    .locals 1

    invoke-static {p0}, Lcom/focus/launcher/Prefs;->settingsProtection(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_done

    invoke-static {p0}, Lcom/focus/launcher/AppLockService;->start(Landroid/content/Context;)V

    :cond_done
    return-void
.end method

.method private static runChain(Landroid/content/Context;Ljava/lang/String;ZLjava/lang/StringBuilder;Lcom/focus/launcher/ShizukuShell$Callback;)V
    .locals 11

    .line 130
    const/4 v0, 0x2

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz p2, :cond_0

    .line 131
    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "/system/bin/pm disable-user --user 0 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "/system/bin/pm disable --user 0 "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v3, v1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "/system/bin/pm suspend --user 0 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v3, v0

    move-object v6, v3

    goto :goto_0

    .line 135
    :cond_0
    const-string v3, "suspend"

    invoke-static {p0}, Lcom/focus/launcher/Prefs;->settingsMechanism(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-string v4, "/system/bin/pm unsuspend --user 0 "

    const-string v5, "/system/bin/pm enable --user 0 "

    if-eqz v3, :cond_1

    .line 136
    new-array v3, v0, [Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v3, v2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v3, v1

    move-object v6, v3

    goto :goto_0

    .line 140
    :cond_1
    new-array v3, v0, [Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v3, v2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v3, v1

    move-object v6, v3

    .line 144
    :goto_0
    const/4 v7, 0x0

    move-object v4, p0

    move-object v5, p1

    move v9, p2

    move-object v8, p3

    move-object v10, p4

    invoke-static/range {v4 .. v10}, Lcom/focus/launcher/SystemLock;->runCommand(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;ILjava/lang/StringBuilder;ZLcom/focus/launcher/ShizukuShell$Callback;)V

    .line 145
    return-void
.end method

.method private static runCommand(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;ILjava/lang/StringBuilder;ZLcom/focus/launcher/ShizukuShell$Callback;)V
    .locals 9

    .line 149
    array-length v0, p2

    if-lt p3, v0, :cond_1

    .line 150
    if-eqz p6, :cond_0

    .line 151
    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x0

    invoke-interface {p6, p1, p0}, Lcom/focus/launcher/ShizukuShell$Callback;->onResult(ZLjava/lang/String;)V

    .line 153
    :cond_0
    return-void

    .line 155
    :cond_1
    aget-object v2, p2, p3

    .line 156
    new-instance v0, Lcom/focus/launcher/SystemLock$5;

    move-object v4, p0

    move-object v6, p1

    move-object v7, p2

    move v8, p3

    move-object v1, p4

    move v3, p5

    move-object v5, p6

    invoke-direct/range {v0 .. v8}, Lcom/focus/launcher/SystemLock$5;-><init>(Ljava/lang/StringBuilder;Ljava/lang/String;ZLandroid/content/Context;Lcom/focus/launcher/ShizukuShell$Callback;Ljava/lang/String;[Ljava/lang/String;I)V

    invoke-static {v0, v2}, Lcom/focus/launcher/ShizukuShell;->run(Lcom/focus/launcher/ShizukuShell$Callback;Ljava/lang/String;)V

    .line 175
    return-void
.end method

.method static setProtection(Landroid/content/Context;ZLcom/focus/launcher/ShizukuShell$Callback;)V
    .locals 2

    invoke-static {p0}, Lcom/focus/launcher/SystemLock;->rememberSettingsPackage(Landroid/content/Context;)V

    invoke-static {p0, p1}, Lcom/focus/launcher/Prefs;->setSettingsProtection(Landroid/content/Context;Z)V

    invoke-static {p0, p1}, Lcom/focus/launcher/Prefs;->setSettingsAppliedDisabled(Landroid/content/Context;Z)V

    if-eqz p1, :cond_start

    invoke-static {p0}, Lcom/focus/launcher/AppLockService;->start(Landroid/content/Context;)V

    goto :goto_callback

    :cond_start
    invoke-static {p0}, Lcom/focus/launcher/AppLockService;->stop(Landroid/content/Context;)V

    :goto_callback
    if-eqz p2, :cond_done

    const/4 v0, 0x1

    const-string v1, ""

    invoke-interface {p2, v0, v1}, Lcom/focus/launcher/ShizukuShell$Callback;->onResult(ZLjava/lang/String;)V

    :cond_done
    return-void
.end method

.method static settingsPackage(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    .line 20
    invoke-static {p0}, Lcom/focus/launcher/Prefs;->settingsPackage(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 21
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    const-string p0, "com.android.settings"

    :cond_1
    return-object p0
.end method
