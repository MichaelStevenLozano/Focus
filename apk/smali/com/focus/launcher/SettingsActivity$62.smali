.class Lcom/focus/launcher/SettingsActivity$62;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/focus/launcher/SettingsActivity;->setSettingsLock(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/focus/launcher/SettingsActivity;


# direct methods
.method constructor <init>(Lcom/focus/launcher/SettingsActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/focus/launcher/SettingsActivity$62;->this$0:Lcom/focus/launcher/SettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/focus/launcher/SettingsActivity$62;->this$0:Lcom/focus/launcher/SettingsActivity;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/focus/launcher/SettingsActivity;->applySettingsLock(Z)V

    return-void
.end method
