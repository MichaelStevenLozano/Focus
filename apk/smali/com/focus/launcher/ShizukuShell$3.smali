.class Lcom/focus/launcher/ShizukuShell$3;
.super Ljava/lang/Object;
.source "ShizukuShell.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/focus/launcher/ShizukuShell;->runSilently(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$script:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 144
    iput-object p1, p0, Lcom/focus/launcher/ShizukuShell$3;->val$script:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 147
    iget-object v0, p0, Lcom/focus/launcher/ShizukuShell$3;->val$script:Ljava/lang/String;

    invoke-static {v0}, Lcom/focus/launcher/ShizukuShell;->access$100(Ljava/lang/String;)Lcom/focus/launcher/ShizukuShell$Result;

    .line 148
    return-void
.end method
