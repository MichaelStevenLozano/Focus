.class Lcom/focus/launcher/SettingsActivity$33;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Lcom/focus/launcher/SettingsActivity$ValueSetter;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/focus/launcher/SettingsActivity;->build()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/focus/launcher/SettingsActivity;

.field final synthetic val$tool:Lcom/focus/launcher/Tool;


# direct methods
.method constructor <init>(Lcom/focus/launcher/SettingsActivity;Lcom/focus/launcher/Tool;)V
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

    .line 321
    iput-object p1, p0, Lcom/focus/launcher/SettingsActivity$33;->this$0:Lcom/focus/launcher/SettingsActivity;

    iput-object p2, p0, Lcom/focus/launcher/SettingsActivity$33;->val$tool:Lcom/focus/launcher/Tool;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public set(Z)V
    .locals 2

    .line 324
    iget-object v0, p0, Lcom/focus/launcher/SettingsActivity$33;->this$0:Lcom/focus/launcher/SettingsActivity;

    iget-object v1, p0, Lcom/focus/launcher/SettingsActivity$33;->val$tool:Lcom/focus/launcher/Tool;

    invoke-interface {v1}, Lcom/focus/launcher/Tool;->id()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, p1}, Lcom/focus/launcher/ToolsStore;->setEnabled(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 325
    return-void
.end method
