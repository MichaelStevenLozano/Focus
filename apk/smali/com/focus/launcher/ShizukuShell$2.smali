.class Lcom/focus/launcher/ShizukuShell$2;
.super Ljava/lang/Object;
.source "ShizukuShell.java"

# interfaces
.implements Lrikka/shizuku/Shizuku$OnBinderDeadListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/focus/launcher/ShizukuShell;->init()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onBinderDead()V
    .locals 1

    .line 62
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/focus/launcher/ShizukuShell;->access$002(Z)Z

    .line 63
    return-void
.end method
