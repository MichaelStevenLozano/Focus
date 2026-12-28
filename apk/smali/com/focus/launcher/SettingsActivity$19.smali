.class Lcom/focus/launcher/SettingsActivity$19;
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


# direct methods
.method constructor <init>(Lcom/focus/launcher/SettingsActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 210
    iput-object p1, p0, Lcom/focus/launcher/SettingsActivity$19;->this$0:Lcom/focus/launcher/SettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public set(Z)V
    .locals 1

    .line 213
    nop

    .line 216
    iget-object v0, p0, Lcom/focus/launcher/SettingsActivity$19;->this$0:Lcom/focus/launcher/SettingsActivity;

    .line 213
    if-eqz p1, :cond_0

    .line 214
    invoke-static {v0}, Lcom/focus/launcher/SettingsActivity;->access$900(Lcom/focus/launcher/SettingsActivity;)V

    goto :goto_0

    .line 216
    :cond_0
    invoke-static {v0}, Lcom/focus/launcher/SettingsActivity;->access$1000(Lcom/focus/launcher/SettingsActivity;)V

    .line 218
    :goto_0
    return-void
.end method
