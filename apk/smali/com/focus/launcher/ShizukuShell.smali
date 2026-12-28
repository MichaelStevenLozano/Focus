.class final Lcom/focus/launcher/ShizukuShell;
.super Ljava/lang/Object;
.source "ShizukuShell.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/focus/launcher/ShizukuShell$Result;,
        Lcom/focus/launcher/ShizukuShell$Callback;
    }
.end annotation


# static fields
.field private static final ENVIRONMENT:[Ljava/lang/String;

.field private static final EXECUTOR:Ljava/util/concurrent/ExecutorService;

.field private static final MAIN:Landroid/os/Handler;

.field static final MANAGER_PACKAGE:Ljava/lang/String; = "moe.shizuku.privileged.api"

.field static final REQUEST_CODE:I = 0xfa1

.field static final STATE_GRANTED:I = 0x3

.field static final STATE_NOT_INSTALLED:I = 0x0

.field static final STATE_NOT_RUNNING:I = 0x1

.field static final STATE_NO_PERMISSION:I = 0x2

.field static final STATE_UNSUPPORTED:I = 0x4

.field private static volatile binderAlive:Z

.field private static volatile initialized:Z


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 32
    const-string v0, "HOME=/"

    const-string v1, "TMPDIR=/data/local/tmp"

    const-string v2, "PATH=/system/bin:/system/xbin:/system/sbin:/sbin:/vendor/bin"

    const-string v3, "ANDROID_ROOT=/system"

    const-string v4, "ANDROID_DATA=/data"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/focus/launcher/ShizukuShell;->ENVIRONMENT:[Ljava/lang/String;

    .line 39
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/focus/launcher/ShizukuShell;->EXECUTOR:Ljava/util/concurrent/ExecutorService;

    .line 40
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/focus/launcher/ShizukuShell;->MAIN:Landroid/os/Handler;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    return-void
.end method

.method static synthetic access$002(Z)Z
    .locals 0

    .line 17
    sput-boolean p0, Lcom/focus/launcher/ShizukuShell;->binderAlive:Z

    return p0
.end method

.method static synthetic access$100(Ljava/lang/String;)Lcom/focus/launcher/ShizukuShell$Result;
    .locals 0

    .line 17
    invoke-static {p0}, Lcom/focus/launcher/ShizukuShell;->exec(Ljava/lang/String;)Lcom/focus/launcher/ShizukuShell$Result;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200()Landroid/os/Handler;
    .locals 1

    .line 17
    sget-object v0, Lcom/focus/launcher/ShizukuShell;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method static addPermissionListener(Lrikka/shizuku/Shizuku$OnRequestPermissionResultListener;)V
    .locals 0

    .line 131
    :try_start_0
    invoke-static {p0}, Lrikka/shizuku/Shizuku;->addRequestPermissionResultListener(Lrikka/shizuku/Shizuku$OnRequestPermissionResultListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 133
    goto :goto_0

    .line 132
    :catchall_0
    move-exception p0

    .line 134
    :goto_0
    return-void
.end method

.method private static exec(Ljava/lang/String;)Lcom/focus/launcher/ShizukuShell$Result;
    .locals 6

    .line 181
    sget-boolean v0, Lcom/focus/launcher/ShizukuShell;->binderAlive:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 182
    new-instance p0, Lcom/focus/launcher/ShizukuShell$Result;

    const-string v0, "shizuku-not-ready"

    invoke-direct {p0, v1, v0}, Lcom/focus/launcher/ShizukuShell$Result;-><init>(ZLjava/lang/String;)V

    return-object p0

    .line 184
    :cond_0
    nop

    .line 185
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 186
    nop

    .line 188
    const/4 v2, 0x0

    :try_start_0
    const-string v3, "/system/bin/sh"

    const-string v4, "-c"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v5, " 2>&1"

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {v3, v4, p0}, [Ljava/lang/String;

    move-result-object p0

    sget-object v3, Lcom/focus/launcher/ShizukuShell;->ENVIRONMENT:[Ljava/lang/String;

    invoke-static {p0, v3, v2}, Lrikka/shizuku/Shizuku;->newProcess([Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Lrikka/shizuku/ShizukuRemoteProcess;

    move-result-object v2

    .line 189
    new-instance p0, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/InputStreamReader;

    invoke-virtual {v2}, Lrikka/shizuku/ShizukuRemoteProcess;->getInputStream()Ljava/io/InputStream;

    move-result-object v4

    const-string v5, "UTF-8"

    invoke-direct {v3, v4, v5}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {p0, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 191
    :goto_0
    invoke-virtual {p0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 192
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v4, 0xa

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 194
    :cond_1
    sget-object p0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0xa

    invoke-virtual {v2, v3, v4, p0}, Lrikka/shizuku/ShizukuRemoteProcess;->waitForTimeout(JLjava/util/concurrent/TimeUnit;)Z

    move-result p0

    .line 195
    if-eqz p0, :cond_2

    invoke-virtual {v2}, Lrikka/shizuku/ShizukuRemoteProcess;->exitValue()I

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    goto :goto_1

    :cond_2
    const/4 v3, -0x1

    .line 196
    :goto_1
    if-eqz p0, :cond_3

    if-nez v3, :cond_3

    const/4 p0, 0x1

    move v1, p0

    .line 204
    :cond_3
    if-eqz v2, :cond_5

    .line 206
    :goto_2
    :try_start_1
    invoke-virtual {v2}, Lrikka/shizuku/ShizukuRemoteProcess;->destroy()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 208
    :goto_3
    goto :goto_4

    .line 207
    :catchall_0
    move-exception p0

    goto :goto_3

    .line 197
    :catchall_1
    move-exception p0

    .line 198
    :try_start_2
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    .line 199
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 200
    if-eqz v3, :cond_4

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_4

    .line 201
    const-string p0, ": "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 204
    :cond_4
    if-eqz v2, :cond_5

    .line 206
    goto :goto_2

    .line 211
    :cond_5
    :goto_4
    new-instance p0, Lcom/focus/launcher/ShizukuShell$Result;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v1, v0}, Lcom/focus/launcher/ShizukuShell$Result;-><init>(ZLjava/lang/String;)V

    return-object p0

    .line 204
    :catchall_2
    move-exception p0

    if-eqz v2, :cond_6

    .line 206
    :try_start_3
    invoke-virtual {v2}, Lrikka/shizuku/ShizukuRemoteProcess;->destroy()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 208
    goto :goto_5

    .line 207
    :catchall_3
    move-exception v0

    .line 210
    :cond_6
    :goto_5
    throw p0
.end method

.method static hasPermission(Landroid/content/Context;)Z
    .locals 1

    .line 103
    invoke-static {p0}, Lcom/focus/launcher/ShizukuShell;->state(Landroid/content/Context;)I

    move-result p0

    const/4 v0, 0x3

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static init()V
    .locals 1

    .line 48
    sget-boolean v0, Lcom/focus/launcher/ShizukuShell;->initialized:Z

    if-eqz v0, :cond_0

    .line 49
    return-void

    .line 51
    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lcom/focus/launcher/ShizukuShell;->initialized:Z

    .line 53
    :try_start_0
    new-instance v0, Lcom/focus/launcher/ShizukuShell$1;

    invoke-direct {v0}, Lcom/focus/launcher/ShizukuShell$1;-><init>()V

    invoke-static {v0}, Lrikka/shizuku/Shizuku;->addBinderReceivedListenerSticky(Lrikka/shizuku/Shizuku$OnBinderReceivedListener;)V

    .line 59
    new-instance v0, Lcom/focus/launcher/ShizukuShell$2;

    invoke-direct {v0}, Lcom/focus/launcher/ShizukuShell$2;-><init>()V

    invoke-static {v0}, Lrikka/shizuku/Shizuku;->addBinderDeadListener(Lrikka/shizuku/Shizuku$OnBinderDeadListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 66
    goto :goto_0

    .line 65
    :catchall_0
    move-exception v0

    .line 67
    :goto_0
    return-void
.end method

.method static isInstalled(Landroid/content/Context;)Z
    .locals 2

    .line 71
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const-string v1, "moe.shizuku.privileged.api"

    invoke-virtual {p0, v1, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 72
    const/4 p0, 0x1

    return p0

    .line 73
    :catchall_0
    move-exception p0

    .line 74
    return v0
.end method

.method static isReady()Z
    .locals 1

    .line 79
    sget-boolean v0, Lcom/focus/launcher/ShizukuShell;->binderAlive:Z

    return v0
.end method

.method static removePermissionListener(Lrikka/shizuku/Shizuku$OnRequestPermissionResultListener;)V
    .locals 0

    .line 138
    :try_start_0
    invoke-static {p0}, Lrikka/shizuku/Shizuku;->removeRequestPermissionResultListener(Lrikka/shizuku/Shizuku$OnRequestPermissionResultListener;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 140
    goto :goto_0

    .line 139
    :catchall_0
    move-exception p0

    .line 141
    :goto_0
    return-void
.end method

.method static requestPermission(I)V
    .locals 0

    .line 124
    :try_start_0
    invoke-static {p0}, Lrikka/shizuku/Shizuku;->requestPermission(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 126
    goto :goto_0

    .line 125
    :catchall_0
    move-exception p0

    .line 127
    :goto_0
    return-void
.end method

.method static run(Lcom/focus/launcher/ShizukuShell$Callback;Ljava/lang/String;)V
    .locals 2

    .line 153
    sget-object v0, Lcom/focus/launcher/ShizukuShell;->EXECUTOR:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/focus/launcher/ShizukuShell$4;

    invoke-direct {v1, p1, p0}, Lcom/focus/launcher/ShizukuShell$4;-><init>(Ljava/lang/String;Lcom/focus/launcher/ShizukuShell$Callback;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 167
    return-void
.end method

.method static runSilently(Ljava/lang/String;)V
    .locals 2

    .line 144
    sget-object v0, Lcom/focus/launcher/ShizukuShell;->EXECUTOR:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/focus/launcher/ShizukuShell$3;

    invoke-direct {v1, p0}, Lcom/focus/launcher/ShizukuShell$3;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 150
    return-void
.end method

.method static shouldShowRationale()Z
    .locals 1

    .line 108
    :try_start_0
    invoke-static {}, Lrikka/shizuku/Shizuku;->shouldShowRequestPermissionRationale()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    .line 109
    :catchall_0
    move-exception v0

    .line 110
    const/4 v0, 0x0

    return v0
.end method

.method static state(Landroid/content/Context;)I
    .locals 1

    .line 83
    invoke-static {p0}, Lcom/focus/launcher/ShizukuShell;->isInstalled(Landroid/content/Context;)Z

    move-result p0

    if-nez p0, :cond_0

    .line 84
    const/4 p0, 0x0

    return p0

    .line 86
    :cond_0
    sget-boolean p0, Lcom/focus/launcher/ShizukuShell;->binderAlive:Z

    const/4 v0, 0x1

    if-nez p0, :cond_1

    .line 87
    return v0

    .line 90
    :cond_1
    :try_start_0
    invoke-static {}, Lrikka/shizuku/Shizuku;->isPreV11()Z

    move-result p0

    if-eqz p0, :cond_2

    .line 91
    const/4 p0, 0x4

    return p0

    .line 93
    :cond_2
    invoke-static {}, Lrikka/shizuku/Shizuku;->checkSelfPermission()I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p0, :cond_3

    .line 94
    const/4 p0, 0x3

    return p0

    .line 96
    :cond_3
    const/4 p0, 0x2

    return p0

    .line 97
    :catchall_0
    move-exception p0

    .line 98
    return v0
.end method

.method static version()I
    .locals 1

    .line 116
    :try_start_0
    invoke-static {}, Lrikka/shizuku/Shizuku;->getVersion()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    .line 117
    :catchall_0
    move-exception v0

    .line 118
    const/4 v0, -0x1

    return v0
.end method
