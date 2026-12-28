.class Lcom/focus/launcher/SystemLock$6;
.super Ljava/lang/Object;
.source "SystemLock.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/focus/launcher/SystemLock;->openSettings(Landroid/app/Activity;Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$intent:Landroid/content/Intent;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/content/Intent;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/focus/launcher/SystemLock$6;->val$activity:Landroid/app/Activity;

    iput-object p2, p0, Lcom/focus/launcher/SystemLock$6;->val$intent:Landroid/content/Intent;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/focus/launcher/SystemLock$6;->val$activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/focus/launcher/SystemLock;->settingsPackage(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/focus/launcher/LockSession;->unlock(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/focus/launcher/SystemLock$6;->val$intent:Landroid/content/Intent;

    invoke-static {v0, v1}, Lcom/focus/launcher/SystemLock;->access$000(Landroid/app/Activity;Landroid/content/Intent;)Z

    return-void
.end method
