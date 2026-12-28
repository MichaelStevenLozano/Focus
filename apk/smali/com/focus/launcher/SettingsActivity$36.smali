.class Lcom/focus/launcher/SettingsActivity$36;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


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

    .line 342
    iput-object p1, p0, Lcom/focus/launcher/SettingsActivity$36;->this$0:Lcom/focus/launcher/SettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 345
    iget-object v0, p0, Lcom/focus/launcher/SettingsActivity$36;->this$0:Lcom/focus/launcher/SettingsActivity;

    invoke-static {v0}, Lcom/focus/launcher/SettingsActivity;->access$2100(Lcom/focus/launcher/SettingsActivity;)V

    .line 346
    return-void
.end method
