.class final Lcom/focus/launcher/LockSession;
.super Ljava/lang/Object;
.source "LockSession.java"


# static fields
.field private static overlayPackage:Ljava/lang/String;

.field private static final unlocked:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 8
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcom/focus/launcher/LockSession;->unlocked:Ljava/util/Set;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    return-void
.end method

.method static declared-synchronized isOverlayShowing(Ljava/lang/String;)Z
    .locals 2

    const-class v0, Lcom/focus/launcher/LockSession;

    monitor-enter v0

    .line 29
    if-eqz p0, :cond_0

    :try_start_0
    sget-object v1, Lcom/focus/launcher/LockSession;->overlayPackage:Ljava/lang/String;

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    .line 29
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    .line 29
    :cond_0
    const/4 p0, 0x0

    :goto_0
    monitor-exit v0

    return p0
.end method

.method static declared-synchronized isUnlocked(Ljava/lang/String;)Z
    .locals 2

    const-class v0, Lcom/focus/launcher/LockSession;

    monitor-enter v0

    .line 21
    if-eqz p0, :cond_0

    :try_start_0
    sget-object v1, Lcom/focus/launcher/LockSession;->unlocked:Ljava/util/Set;

    invoke-interface {v1, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    .line 21
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    .line 21
    :cond_0
    const/4 p0, 0x0

    :goto_0
    monitor-exit v0

    return p0
.end method

.method static declared-synchronized lockAll()V
    .locals 2

    const-class v0, Lcom/focus/launcher/LockSession;

    monitor-enter v0

    .line 25
    :try_start_0
    sget-object v1, Lcom/focus/launcher/LockSession;->unlocked:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->clear()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 26
    monitor-exit v0

    return-void

    .line 24
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method static declared-synchronized setOverlayPackage(Ljava/lang/String;)V
    .locals 1

    const-class v0, Lcom/focus/launcher/LockSession;

    monitor-enter v0

    .line 33
    :try_start_0
    sput-object p0, Lcom/focus/launcher/LockSession;->overlayPackage:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 34
    monitor-exit v0

    return-void

    .line 32
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method static declared-synchronized unlock(Ljava/lang/String;)V
    .locals 2

    const-class v0, Lcom/focus/launcher/LockSession;

    monitor-enter v0

    .line 15
    if-eqz p0, :cond_0

    .line 16
    :try_start_0
    sget-object v1, Lcom/focus/launcher/LockSession;->unlocked:Ljava/util/Set;

    invoke-interface {v1, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 14
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    .line 18
    :cond_0
    :goto_0
    monitor-exit v0

    return-void
.end method
