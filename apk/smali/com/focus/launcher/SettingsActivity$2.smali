.class Lcom/focus/launcher/SettingsActivity$2;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Lrikka/shizuku/Shizuku$OnRequestPermissionResultListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/focus/launcher/SettingsActivity;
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

    .line 82
    iput-object p1, p0, Lcom/focus/launcher/SettingsActivity$2;->this$0:Lcom/focus/launcher/SettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onRequestPermissionResult(II)V
    .locals 0

    .line 85
    const/16 p2, 0xfa1

    if-ne p1, p2, :cond_0

    .line 86
    iget-object p1, p0, Lcom/focus/launcher/SettingsActivity$2;->this$0:Lcom/focus/launcher/SettingsActivity;

    invoke-static {p1}, Lcom/focus/launcher/SettingsActivity;->access$000(Lcom/focus/launcher/SettingsActivity;)V

    .line 88
    :cond_0
    return-void
.end method
