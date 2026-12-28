.class Lcom/focus/launcher/ShizukuShell$4;
.super Ljava/lang/Object;
.source "ShizukuShell.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/focus/launcher/ShizukuShell;->run(Lcom/focus/launcher/ShizukuShell$Callback;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$callback:Lcom/focus/launcher/ShizukuShell$Callback;

.field final synthetic val$script:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Lcom/focus/launcher/ShizukuShell$Callback;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 153
    iput-object p1, p0, Lcom/focus/launcher/ShizukuShell$4;->val$script:Ljava/lang/String;

    iput-object p2, p0, Lcom/focus/launcher/ShizukuShell$4;->val$callback:Lcom/focus/launcher/ShizukuShell$Callback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 156
    iget-object v0, p0, Lcom/focus/launcher/ShizukuShell$4;->val$script:Ljava/lang/String;

    invoke-static {v0}, Lcom/focus/launcher/ShizukuShell;->access$100(Ljava/lang/String;)Lcom/focus/launcher/ShizukuShell$Result;

    move-result-object v0

    .line 157
    iget-object v1, p0, Lcom/focus/launcher/ShizukuShell$4;->val$callback:Lcom/focus/launcher/ShizukuShell$Callback;

    if-eqz v1, :cond_0

    .line 158
    invoke-static {}, Lcom/focus/launcher/ShizukuShell;->access$200()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/focus/launcher/ShizukuShell$4$1;

    invoke-direct {v2, p0, v0}, Lcom/focus/launcher/ShizukuShell$4$1;-><init>(Lcom/focus/launcher/ShizukuShell$4;Lcom/focus/launcher/ShizukuShell$Result;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 165
    :cond_0
    return-void
.end method
