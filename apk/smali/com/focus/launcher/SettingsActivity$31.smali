.class Lcom/focus/launcher/SettingsActivity$31;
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

    .line 306
    iput-object p1, p0, Lcom/focus/launcher/SettingsActivity$31;->this$0:Lcom/focus/launcher/SettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public set(Z)V
    .locals 1

    .line 309
    iget-object v0, p0, Lcom/focus/launcher/SettingsActivity$31;->this$0:Lcom/focus/launcher/SettingsActivity;

    invoke-static {v0, p1}, Lcom/focus/launcher/Prefs;->setShowScreenTime(Landroid/content/Context;Z)V

    .line 310
    return-void
.end method
