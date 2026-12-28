.class final Lcom/focus/launcher/ShizukuShell$Result;
.super Ljava/lang/Object;
.source "ShizukuShell.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/focus/launcher/ShizukuShell;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Result"
.end annotation


# instance fields
.field final ok:Z

.field final output:Ljava/lang/String;


# direct methods
.method constructor <init>(ZLjava/lang/String;)V
    .locals 0

    .line 173
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 174
    iput-boolean p1, p0, Lcom/focus/launcher/ShizukuShell$Result;->ok:Z

    .line 175
    iput-object p2, p0, Lcom/focus/launcher/ShizukuShell$Result;->output:Ljava/lang/String;

    .line 176
    return-void
.end method
