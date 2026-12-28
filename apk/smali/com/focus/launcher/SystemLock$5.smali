.class Lcom/focus/launcher/SystemLock$5;
.super Ljava/lang/Object;
.source "SystemLock.java"

# interfaces
.implements Lcom/focus/launcher/ShizukuShell$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/focus/launcher/SystemLock;->runCommand(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;ILjava/lang/StringBuilder;ZLcom/focus/launcher/ShizukuShell$Callback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$c:Landroid/content/Context;

.field final synthetic val$callback:Lcom/focus/launcher/ShizukuShell$Callback;

.field final synthetic val$command:Ljava/lang/String;

.field final synthetic val$commands:[Ljava/lang/String;

.field final synthetic val$enable:Z

.field final synthetic val$index:I

.field final synthetic val$log:Ljava/lang/StringBuilder;

.field final synthetic val$pkg:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/StringBuilder;Ljava/lang/String;ZLandroid/content/Context;Lcom/focus/launcher/ShizukuShell$Callback;Ljava/lang/String;[Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 156
    iput-object p1, p0, Lcom/focus/launcher/SystemLock$5;->val$log:Ljava/lang/StringBuilder;

    iput-object p2, p0, Lcom/focus/launcher/SystemLock$5;->val$command:Ljava/lang/String;

    iput-boolean p3, p0, Lcom/focus/launcher/SystemLock$5;->val$enable:Z

    iput-object p4, p0, Lcom/focus/launcher/SystemLock$5;->val$c:Landroid/content/Context;

    iput-object p5, p0, Lcom/focus/launcher/SystemLock$5;->val$callback:Lcom/focus/launcher/ShizukuShell$Callback;

    iput-object p6, p0, Lcom/focus/launcher/SystemLock$5;->val$pkg:Ljava/lang/String;

    iput-object p7, p0, Lcom/focus/launcher/SystemLock$5;->val$commands:[Ljava/lang/String;

    iput p8, p0, Lcom/focus/launcher/SystemLock$5;->val$index:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResult(ZLjava/lang/String;)V
    .locals 8

    .line 159
    iget-object v0, p0, Lcom/focus/launcher/SystemLock$5;->val$log:Ljava/lang/StringBuilder;

    const-string v1, "$ "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/focus/launcher/SystemLock$5;->val$command:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 160
    if-eqz p2, :cond_0

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 161
    iget-object v0, p0, Lcom/focus/launcher/SystemLock$5;->val$log:Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 163
    :cond_0
    const/4 p2, 0x1

    if-eqz p1, :cond_4

    .line 164
    iget-boolean p1, p0, Lcom/focus/launcher/SystemLock$5;->val$enable:Z

    if-eqz p1, :cond_2

    .line 165
    iget-object p1, p0, Lcom/focus/launcher/SystemLock$5;->val$c:Landroid/content/Context;

    iget-object v0, p0, Lcom/focus/launcher/SystemLock$5;->val$command:Ljava/lang/String;

    const-string v1, "suspend"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    const-string v1, "disable"

    :goto_0
    invoke-static {p1, v1}, Lcom/focus/launcher/Prefs;->setSettingsMechanism(Landroid/content/Context;Ljava/lang/String;)V

    .line 167
    :cond_2
    iget-object p1, p0, Lcom/focus/launcher/SystemLock$5;->val$callback:Lcom/focus/launcher/ShizukuShell$Callback;

    if-eqz p1, :cond_3

    .line 168
    iget-object p1, p0, Lcom/focus/launcher/SystemLock$5;->val$callback:Lcom/focus/launcher/ShizukuShell$Callback;

    iget-object v0, p0, Lcom/focus/launcher/SystemLock$5;->val$log:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, p2, v0}, Lcom/focus/launcher/ShizukuShell$Callback;->onResult(ZLjava/lang/String;)V

    .line 170
    :cond_3
    return-void

    .line 172
    :cond_4
    iget-object v1, p0, Lcom/focus/launcher/SystemLock$5;->val$c:Landroid/content/Context;

    iget-object v2, p0, Lcom/focus/launcher/SystemLock$5;->val$pkg:Ljava/lang/String;

    iget-object v3, p0, Lcom/focus/launcher/SystemLock$5;->val$commands:[Ljava/lang/String;

    iget p1, p0, Lcom/focus/launcher/SystemLock$5;->val$index:I

    add-int/lit8 v4, p1, 0x1

    iget-object v5, p0, Lcom/focus/launcher/SystemLock$5;->val$log:Ljava/lang/StringBuilder;

    iget-boolean v6, p0, Lcom/focus/launcher/SystemLock$5;->val$enable:Z

    iget-object v7, p0, Lcom/focus/launcher/SystemLock$5;->val$callback:Lcom/focus/launcher/ShizukuShell$Callback;

    invoke-static/range {v1 .. v7}, Lcom/focus/launcher/SystemLock;->access$100(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;ILjava/lang/StringBuilder;ZLcom/focus/launcher/ShizukuShell$Callback;)V

    .line 173
    return-void
.end method
