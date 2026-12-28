.class Lcom/focus/launcher/ShizukuShell$4$1;
.super Ljava/lang/Object;
.source "ShizukuShell.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/focus/launcher/ShizukuShell$4;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/focus/launcher/ShizukuShell$4;

.field final synthetic val$result:Lcom/focus/launcher/ShizukuShell$Result;


# direct methods
.method constructor <init>(Lcom/focus/launcher/ShizukuShell$4;Lcom/focus/launcher/ShizukuShell$Result;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 158
    iput-object p1, p0, Lcom/focus/launcher/ShizukuShell$4$1;->this$0:Lcom/focus/launcher/ShizukuShell$4;

    iput-object p2, p0, Lcom/focus/launcher/ShizukuShell$4$1;->val$result:Lcom/focus/launcher/ShizukuShell$Result;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 161
    iget-object v0, p0, Lcom/focus/launcher/ShizukuShell$4$1;->this$0:Lcom/focus/launcher/ShizukuShell$4;

    iget-object v0, v0, Lcom/focus/launcher/ShizukuShell$4;->val$callback:Lcom/focus/launcher/ShizukuShell$Callback;

    iget-object v1, p0, Lcom/focus/launcher/ShizukuShell$4$1;->val$result:Lcom/focus/launcher/ShizukuShell$Result;

    iget-boolean v1, v1, Lcom/focus/launcher/ShizukuShell$Result;->ok:Z

    iget-object v2, p0, Lcom/focus/launcher/ShizukuShell$4$1;->val$result:Lcom/focus/launcher/ShizukuShell$Result;

    iget-object v2, v2, Lcom/focus/launcher/ShizukuShell$Result;->output:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Lcom/focus/launcher/ShizukuShell$Callback;->onResult(ZLjava/lang/String;)V

    .line 162
    return-void
.end method
