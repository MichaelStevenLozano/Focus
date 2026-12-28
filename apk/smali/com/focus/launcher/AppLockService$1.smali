.class Lcom/focus/launcher/AppLockService$1;
.super Ljava/lang/Object;
.source "AppLockService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/focus/launcher/AppLockService;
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

    .line 46
    iput-object p1, p0, Lcom/focus/launcher/AppLockService$1;->this$0:Lcom/focus/launcher/AppLockService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 49
    iget-object v0, p0, Lcom/focus/launcher/AppLockService$1;->this$0:Lcom/focus/launcher/AppLockService;

    invoke-static {v0}, Lcom/focus/launcher/AppLockService;->access$000(Lcom/focus/launcher/AppLockService;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 50
    return-void

    .line 53
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/focus/launcher/AppLockService$1;->this$0:Lcom/focus/launcher/AppLockService;

    invoke-static {v0}, Lcom/focus/launcher/AppLockService;->access$100(Lcom/focus/launcher/AppLockService;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 55
    goto :goto_0

    .line 54
    :catchall_0
    move-exception v0

    .line 56
    :goto_0
    iget-object v0, p0, Lcom/focus/launcher/AppLockService$1;->this$0:Lcom/focus/launcher/AppLockService;

    invoke-static {v0}, Lcom/focus/launcher/AppLockService;->access$200(Lcom/focus/launcher/AppLockService;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0xfa

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 57
    return-void
.end method
