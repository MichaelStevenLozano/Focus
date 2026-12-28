.class Lcom/focus/launcher/AppPickerActivity$4;
.super Ljava/lang/Object;
.source "AppPickerActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/focus/launcher/AppPickerActivity;->loadApps()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/focus/launcher/AppPickerActivity;


# direct methods
.method constructor <init>(Lcom/focus/launcher/AppPickerActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 111
    iput-object p1, p0, Lcom/focus/launcher/AppPickerActivity$4;->this$0:Lcom/focus/launcher/AppPickerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 114
    iget-object v0, p0, Lcom/focus/launcher/AppPickerActivity$4;->this$0:Lcom/focus/launcher/AppPickerActivity;

    invoke-static {v0}, Lcom/focus/launcher/AppRepository;->load(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 115
    iget-object v1, p0, Lcom/focus/launcher/AppPickerActivity$4;->this$0:Lcom/focus/launcher/AppPickerActivity;

    new-instance v2, Lcom/focus/launcher/AppPickerActivity$4$1;

    invoke-direct {v2, p0, v0}, Lcom/focus/launcher/AppPickerActivity$4$1;-><init>(Lcom/focus/launcher/AppPickerActivity$4;Ljava/util/List;)V

    invoke-virtual {v1, v2}, Lcom/focus/launcher/AppPickerActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 123
    return-void
.end method
