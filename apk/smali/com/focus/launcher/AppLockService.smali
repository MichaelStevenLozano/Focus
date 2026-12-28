.class public Lcom/focus/launcher/AppLockService;
.super Landroid/app/Service;
.source "AppLockService.java"


# static fields
.field static final ACTION_START:Ljava/lang/String; = "com.focus.launcher.action.APP_LOCK_START"

.field static final ACTION_STOP:Ljava/lang/String; = "com.focus.launcher.action.APP_LOCK_STOP"

.field private static final CHANNEL_ID:Ljava/lang/String; = "protection"

.field private static final LAUNCHABLE_REFRESH_MS:J = 0xea60L

.field private static final NOTIFICATION_ID:I = 0x7d1

.field private static final POLL_MS:J = 0xfaL


# instance fields
.field private final handler:Landroid/os/Handler;

.field private lastEventTime:J

.field private launchable:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private launchableAt:J

.field private final poll:Ljava/lang/Runnable;

.field private polling:Z

.field private powerManager:Landroid/os/PowerManager;

.field private screenReceiver:Landroid/content/BroadcastReceiver;

.field private usageStats:Landroid/app/usage/UsageStatsManager;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 27
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 37
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/focus/launcher/AppLockService;->handler:Landroid/os/Handler;

    .line 41
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/focus/launcher/AppLockService;->launchable:Ljava/util/Set;

    .line 46
    new-instance v0, Lcom/focus/launcher/AppLockService$1;

    invoke-direct {v0, p0}, Lcom/focus/launcher/AppLockService$1;-><init>(Lcom/focus/launcher/AppLockService;)V

    iput-object v0, p0, Lcom/focus/launcher/AppLockService;->poll:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic access$000(Lcom/focus/launcher/AppLockService;)Z
    .locals 0

    .line 27
    iget-boolean p0, p0, Lcom/focus/launcher/AppLockService;->polling:Z

    return p0
.end method

.method static synthetic access$100(Lcom/focus/launcher/AppLockService;)V
    .locals 0

    .line 27
    invoke-direct {p0}, Lcom/focus/launcher/AppLockService;->checkForeground()V

    return-void
.end method

.method static synthetic access$200(Lcom/focus/launcher/AppLockService;)Landroid/os/Handler;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/focus/launcher/AppLockService;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$300(Lcom/focus/launcher/AppLockService;J)V
    .locals 0

    .line 27
    invoke-direct {p0, p1, p2}, Lcom/focus/launcher/AppLockService;->checkForegroundFrom(J)V

    return-void
.end method

.method private checkForeground()V
    .locals 2

    .line 177
    iget-object v0, p0, Lcom/focus/launcher/AppLockService;->powerManager:Landroid/os/PowerManager;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/focus/launcher/AppLockService;->powerManager:Landroid/os/PowerManager;

    invoke-virtual {v0}, Landroid/os/PowerManager;->isInteractive()Z

    move-result v0

    if-nez v0, :cond_0

    .line 178
    return-void

    .line 180
    :cond_0
    iget-wide v0, p0, Lcom/focus/launcher/AppLockService;->lastEventTime:J

    invoke-direct {p0, v0, v1}, Lcom/focus/launcher/AppLockService;->checkForegroundFrom(J)V

    .line 181
    return-void
.end method

.method private checkForegroundFrom(J)V
    .locals 6

    .line 184
    iget-object v0, p0, Lcom/focus/launcher/AppLockService;->usageStats:Landroid/app/usage/UsageStatsManager;

    if-nez v0, :cond_0

    .line 185
    return-void

    .line 187
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 188
    iget-wide v2, p0, Lcom/focus/launcher/AppLockService;->launchableAt:J

    sub-long v2, v0, v2

    const-wide/32 v4, 0xea60

    cmp-long v2, v2, v4

    if-lez v2, :cond_1

    .line 189
    iput-wide v0, p0, Lcom/focus/launcher/AppLockService;->launchableAt:J

    .line 190
    invoke-direct {p0}, Lcom/focus/launcher/AppLockService;->refreshLaunchable()V

    .line 192
    :cond_1
    iget-object v2, p0, Lcom/focus/launcher/AppLockService;->usageStats:Landroid/app/usage/UsageStatsManager;

    invoke-virtual {v2, p1, p2, v0, v1}, Landroid/app/usage/UsageStatsManager;->queryEvents(JJ)Landroid/app/usage/UsageEvents;

    move-result-object p1

    .line 193
    if-nez p1, :cond_2

    .line 194
    iput-wide v0, p0, Lcom/focus/launcher/AppLockService;->lastEventTime:J

    .line 195
    return-void

    .line 197
    :cond_2
    new-instance p2, Landroid/app/usage/UsageEvents$Event;

    invoke-direct {p2}, Landroid/app/usage/UsageEvents$Event;-><init>()V

    .line 198
    const/4 v0, 0x0

    .line 199
    :goto_0
    invoke-virtual {p1, p2}, Landroid/app/usage/UsageEvents;->getNextEvent(Landroid/app/usage/UsageEvents$Event;)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 200
    invoke-virtual {p2}, Landroid/app/usage/UsageEvents$Event;->getTimeStamp()J

    move-result-wide v1

    iget-wide v3, p0, Lcom/focus/launcher/AppLockService;->lastEventTime:J

    cmp-long v1, v1, v3

    if-lez v1, :cond_3

    .line 201
    invoke-virtual {p2}, Landroid/app/usage/UsageEvents$Event;->getTimeStamp()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/focus/launcher/AppLockService;->lastEventTime:J

    .line 204
    :cond_3
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1d

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-lt v1, v2, :cond_4

    .line 205
    invoke-virtual {p2}, Landroid/app/usage/UsageEvents$Event;->getEventType()I

    move-result v1

    if-ne v1, v4, :cond_5

    move v3, v4

    goto :goto_1

    .line 207
    :cond_4
    invoke-virtual {p2}, Landroid/app/usage/UsageEvents$Event;->getEventType()I

    move-result v1

    if-ne v1, v4, :cond_5

    move v3, v4

    .line 209
    :cond_5
    :goto_1
    if-eqz v3, :cond_6

    .line 210
    invoke-virtual {p2}, Landroid/app/usage/UsageEvents$Event;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 212
    :cond_6
    goto :goto_0

    .line 213
    :cond_7
    if-eqz v0, :cond_8

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_8

    .line 214
    invoke-direct {p0, v0}, Lcom/focus/launcher/AppLockService;->handleForeground(Ljava/lang/String;)V

    .line 216
    :cond_8
    return-void
.end method

.method private handleForeground(Ljava/lang/String;)V
    .locals 2

    invoke-virtual {p0}, Lcom/focus/launcher/AppLockService;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {p1}, Lcom/focus/launcher/LockSession;->isUnlocked(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    invoke-static {p0}, Lcom/focus/launcher/Prefs;->settingsProtection(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-static {p0}, Lcom/focus/launcher/SystemLock;->settingsPackage(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    :cond_2
    if-eqz v1, :cond_ui_filter

    goto :cond_3

    :cond_ui_filter
    invoke-direct {p0, p1}, Lcom/focus/launcher/AppLockService;->isSystemUi(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    return-void

    :cond_3
    invoke-static {}, Lcom/focus/launcher/LockSession;->lockAll()V

    if-nez v1, :cond_4

    invoke-static {p0}, Lcom/focus/launcher/Prefs;->appLockEnabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-static {p0, p1}, Lcom/focus/launcher/Prefs;->isLocked(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4

    return-void

    :cond_4
    invoke-static {p0}, Lcom/focus/launcher/PinManager;->hasPin(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_5

    return-void

    :cond_5
    invoke-static {p1}, Lcom/focus/launcher/LockSession;->isOverlayShowing(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    return-void

    :cond_6
    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_overlay_missing

    .line 239
    invoke-static {p1}, Lcom/focus/launcher/LockSession;->setOverlayPackage(Ljava/lang/String;)V

    .line 240
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/focus/launcher/AppLockOverlayActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 241
    const-string v1, "locked_package"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 242
    const/high16 p1, 0x14810000

    invoke-virtual {v0, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 245
    :try_start_0
    invoke-virtual {p0, v0}, Lcom/focus/launcher/AppLockService;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 248
    goto :goto_0

    .line 246
    :catchall_0
    move-exception p1

    .line 247
    const/4 p1, 0x0

    invoke-static {p1}, Lcom/focus/launcher/LockSession;->setOverlayPackage(Ljava/lang/String;)V

    goto :goto_0

    .line 249
    :cond_overlay_missing
    invoke-static {}, Lcom/focus/launcher/ShizukuShell;->isReady()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 250
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "am force-stop "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/focus/launcher/ShizukuShell;->runSilently(Ljava/lang/String;)V

    goto :goto_1

    .line 249
    :cond_7
    :goto_0
    nop

    .line 252
    :goto_1
    return-void

    .line 230
    :cond_8
    :goto_2
    return-void
.end method

.method private isSystemUi(Ljava/lang/String;)Z
    .locals 3

    .line 255
    invoke-virtual {p0}, Lcom/focus/launcher/AppLockService;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 256
    return v1

    .line 258
    :cond_0
    const-string v0, "com.android.systemui"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    const-string v0, "android"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_1

    .line 261
    :cond_1
    const-string v0, "permissioncontroller"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 262
    return v1

    .line 264
    :cond_2
    iget-object v0, p0, Lcom/focus/launcher/AppLockService;->launchable:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_3

    .line 265
    return v2

    .line 268
    :cond_3
    :try_start_0
    invoke-virtual {p0}, Lcom/focus/launcher/AppLockService;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v0, p1, v2}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p1

    .line 269
    iget p1, p1, Landroid/content/pm/ApplicationInfo;->flags:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    and-int/2addr p1, v1

    if-eqz p1, :cond_4

    goto :goto_0

    :cond_4
    move v1, v2

    :goto_0
    return v1

    .line 270
    :catchall_0
    move-exception p1

    .line 271
    return v1

    .line 259
    :cond_5
    :goto_1
    return v1
.end method

.method private refreshLaunchable()V
    .locals 4

    .line 277
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.MAIN"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 278
    const-string v1, "android.intent.category.LAUNCHER"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 279
    invoke-virtual {p0}, Lcom/focus/launcher/AppLockService;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v0

    .line 280
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 281
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/pm/ResolveInfo;

    .line 282
    iget-object v3, v2, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    if-eqz v3, :cond_0

    iget-object v3, v2, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v3, v3, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    if-eqz v3, :cond_0

    .line 283
    iget-object v2, v2, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v2, v2, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 285
    :cond_0
    goto :goto_0

    .line 286
    :cond_1
    iput-object v1, p0, Lcom/focus/launcher/AppLockService;->launchable:Ljava/util/Set;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 288
    goto :goto_1

    .line 287
    :catchall_0
    move-exception v0

    .line 289
    :goto_1
    return-void
.end method

.method static start(Landroid/content/Context;)V
    .locals 2

    .line 62
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/focus/launcher/AppLockService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 63
    const-string v1, "com.focus.launcher.action.APP_LOCK_START"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 64
    nop

    .line 65
    invoke-virtual {p0, v0}, Landroid/content/Context;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 70
    goto :goto_0

    .line 69
    :catchall_0
    move-exception p0

    .line 71
    :goto_0
    return-void
.end method

.method private startProtectionNotification()V
    .locals 6

    .line 142
    const v0, 0x7f0900d8

    invoke-virtual {p0, v0}, Lcom/focus/launcher/AppLockService;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 143
    const-string v1, "notification"

    invoke-virtual {p0, v1}, Lcom/focus/launcher/AppLockService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/NotificationManager;

    .line 144
    const/4 v2, 0x2

    const-string v3, "protection"

    if-eqz v1, :cond_2

    .line 145
    invoke-virtual {v1, v3}, Landroid/app/NotificationManager;->getNotificationChannel(Ljava/lang/String;)Landroid/app/NotificationChannel;

    move-result-object v4

    .line 146
    if-eqz v4, :cond_0

    invoke-virtual {v4}, Landroid/app/NotificationChannel;->getName()Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_2

    .line 147
    :cond_0
    if-eqz v4, :cond_1

    .line 148
    invoke-virtual {v1, v3}, Landroid/app/NotificationManager;->deleteNotificationChannel(Ljava/lang/String;)V

    .line 150
    :cond_1
    new-instance v4, Landroid/app/NotificationChannel;

    invoke-direct {v4, v3, v0, v2}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 151
    const v5, 0x7f0900da

    invoke-virtual {p0, v5}, Lcom/focus/launcher/AppLockService;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/app/NotificationChannel;->setDescription(Ljava/lang/String;)V

    .line 152
    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/app/NotificationChannel;->enableVibration(Z)V

    .line 153
    const/4 v5, 0x0

    invoke-virtual {v4, v5, v5}, Landroid/app/NotificationChannel;->setSound(Landroid/net/Uri;Landroid/media/AudioAttributes;)V

    .line 154
    invoke-virtual {v1, v4}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 157
    :cond_2
    new-instance v1, Landroid/content/Intent;

    const-class v4, Lcom/focus/launcher/SettingsActivity;

    invoke-direct {v1, p0, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 158
    const/high16 v4, 0x10000000

    invoke-virtual {v1, v4}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 159
    nop

    .line 160
    nop

    .line 161
    nop

    .line 163
    const/high16 v4, 0xc000000

    invoke-static {p0, v2, v1, v4}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    .line 164
    new-instance v2, Landroid/app/Notification$Builder;

    invoke-direct {v2, p0, v3}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 165
    const v3, 0x7f020008

    invoke-virtual {v2, v3}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v2

    .line 166
    invoke-virtual {v2, v0}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 167
    const v2, 0x7f0900d9

    invoke-virtual {p0, v2}, Lcom/focus/launcher/AppLockService;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 168
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 169
    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 171
    :try_start_0
    invoke-virtual {v0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    const/16 v1, 0x7d1

    invoke-virtual {p0, v1, v0}, Lcom/focus/launcher/AppLockService;->startForeground(ILandroid/app/Notification;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 173
    goto :goto_0

    .line 172
    :catchall_0
    move-exception v0

    .line 174
    :goto_0
    return-void
.end method

.method static stop(Landroid/content/Context;)V
    .locals 2

    invoke-static {p0}, Lcom/focus/launcher/Prefs;->appLockEnabled(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_keep

    invoke-static {p0}, Lcom/focus/launcher/Prefs;->settingsProtection(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_do_stop

    :cond_keep
    return-void

    :cond_do_stop
    .line 75
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/focus/launcher/AppLockService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Landroid/content/Context;->stopService(Landroid/content/Intent;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 77
    goto :goto_0

    .line 76
    :catchall_0
    move-exception p0

    .line 78
    :goto_0
    return-void
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    .line 138
    const/4 p1, 0x0

    return-object p1
.end method

.method public onCreate()V
    .locals 2

    .line 82
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 83
    const-string v0, "usagestats"

    invoke-virtual {p0, v0}, Lcom/focus/launcher/AppLockService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/usage/UsageStatsManager;

    iput-object v0, p0, Lcom/focus/launcher/AppLockService;->usageStats:Landroid/app/usage/UsageStatsManager;

    .line 84
    const-string v0, "power"

    invoke-virtual {p0, v0}, Lcom/focus/launcher/AppLockService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    iput-object v0, p0, Lcom/focus/launcher/AppLockService;->powerManager:Landroid/os/PowerManager;

    .line 85
    new-instance v0, Lcom/focus/launcher/AppLockService$2;

    invoke-direct {v0, p0}, Lcom/focus/launcher/AppLockService$2;-><init>(Lcom/focus/launcher/AppLockService;)V

    iput-object v0, p0, Lcom/focus/launcher/AppLockService;->screenReceiver:Landroid/content/BroadcastReceiver;

    .line 96
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 97
    const-string v1, "android.intent.action.SCREEN_OFF"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 98
    const-string v1, "android.intent.action.USER_PRESENT"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 100
    :try_start_0
    iget-object v1, p0, Lcom/focus/launcher/AppLockService;->screenReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Lcom/focus/launcher/AppLockService;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 102
    goto :goto_0

    .line 101
    :catchall_0
    move-exception v0

    .line 103
    :goto_0
    return-void
.end method

.method public onDestroy()V
    .locals 2

    .line 125
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/focus/launcher/AppLockService;->polling:Z

    .line 126
    iget-object v0, p0, Lcom/focus/launcher/AppLockService;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/focus/launcher/AppLockService;->poll:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 127
    iget-object v0, p0, Lcom/focus/launcher/AppLockService;->screenReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_0

    .line 129
    :try_start_0
    iget-object v0, p0, Lcom/focus/launcher/AppLockService;->screenReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Lcom/focus/launcher/AppLockService;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 131
    goto :goto_0

    .line 130
    :catchall_0
    move-exception v0

    .line 133
    :cond_0
    :goto_0
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    .line 134
    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 2

    .line 107
    const/4 p2, 0x2

    if-eqz p1, :cond_0

    const-string p3, "com.focus.launcher.action.APP_LOCK_STOP"

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 108
    invoke-virtual {p0}, Lcom/focus/launcher/AppLockService;->stopSelf()V

    .line 109
    return p2

    .line 111
    :cond_0
    invoke-static {p0}, Lcom/focus/launcher/Prefs;->appLockEnabled(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_settings_check

    goto :cond_1

    :cond_settings_check
    invoke-static {p0}, Lcom/focus/launcher/Prefs;->settingsProtection(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_stop

    goto :cond_1

    :cond_stop
    .line 112
    invoke-virtual {p0}, Lcom/focus/launcher/AppLockService;->stopSelf()V

    .line 113
    return p2

    .line 115
    :cond_1
    invoke-direct {p0}, Lcom/focus/launcher/AppLockService;->startProtectionNotification()V

    .line 116
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    const-wide/16 v0, 0x1388

    sub-long/2addr p1, v0

    iput-wide p1, p0, Lcom/focus/launcher/AppLockService;->lastEventTime:J

    .line 117
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/focus/launcher/AppLockService;->polling:Z

    .line 118
    iget-object p2, p0, Lcom/focus/launcher/AppLockService;->handler:Landroid/os/Handler;

    iget-object p3, p0, Lcom/focus/launcher/AppLockService;->poll:Ljava/lang/Runnable;

    invoke-virtual {p2, p3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 119
    iget-object p2, p0, Lcom/focus/launcher/AppLockService;->handler:Landroid/os/Handler;

    iget-object p3, p0, Lcom/focus/launcher/AppLockService;->poll:Ljava/lang/Runnable;

    invoke-virtual {p2, p3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 120
    return p1
.end method
