.class Lcom/focus/launcher/SystemLock$4;
.super Ljava/lang/Object;
.source "SystemLock.java"

# interfaces
.implements Lcom/focus/launcher/ShizukuShell$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/focus/launcher/SystemLock;->protect(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$c:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 117
    iput-object p1, p0, Lcom/focus/launcher/SystemLock$4;->val$c:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResult(ZLjava/lang/String;)V
    .locals 0

    .line 120
    if-eqz p1, :cond_0

    .line 121
    iget-object p1, p0, Lcom/focus/launcher/SystemLock$4;->val$c:Landroid/content/Context;

    const/4 p2, 0x1

    invoke-static {p1, p2}, Lcom/focus/launcher/Prefs;->setSettingsAppliedDisabled(Landroid/content/Context;Z)V

    .line 123
    :cond_0
    return-void
.end method
