.class Lcom/focus/launcher/AppPickerActivity$4$1;
.super Ljava/lang/Object;
.source "AppPickerActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/focus/launcher/AppPickerActivity$4;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/focus/launcher/AppPickerActivity$4;

.field final synthetic val$loaded:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/focus/launcher/AppPickerActivity$4;Ljava/util/List;)V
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

    .line 115
    iput-object p1, p0, Lcom/focus/launcher/AppPickerActivity$4$1;->this$1:Lcom/focus/launcher/AppPickerActivity$4;

    iput-object p2, p0, Lcom/focus/launcher/AppPickerActivity$4$1;->val$loaded:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 118
    iget-object v0, p0, Lcom/focus/launcher/AppPickerActivity$4$1;->this$1:Lcom/focus/launcher/AppPickerActivity$4;

    iget-object v0, v0, Lcom/focus/launcher/AppPickerActivity$4;->this$0:Lcom/focus/launcher/AppPickerActivity;

    invoke-static {v0}, Lcom/focus/launcher/AppPickerActivity;->access$400(Lcom/focus/launcher/AppPickerActivity;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 119
    iget-object v0, p0, Lcom/focus/launcher/AppPickerActivity$4$1;->this$1:Lcom/focus/launcher/AppPickerActivity$4;

    iget-object v0, v0, Lcom/focus/launcher/AppPickerActivity$4;->this$0:Lcom/focus/launcher/AppPickerActivity;

    invoke-static {v0}, Lcom/focus/launcher/AppPickerActivity;->access$400(Lcom/focus/launcher/AppPickerActivity;)Ljava/util/ArrayList;

    move-result-object v0

    iget-object v1, p0, Lcom/focus/launcher/AppPickerActivity$4$1;->val$loaded:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 120
    iget-object v0, p0, Lcom/focus/launcher/AppPickerActivity$4$1;->this$1:Lcom/focus/launcher/AppPickerActivity$4;

    iget-object v0, v0, Lcom/focus/launcher/AppPickerActivity$4;->this$0:Lcom/focus/launcher/AppPickerActivity;

    invoke-static {v0}, Lcom/focus/launcher/AppPickerActivity;->access$300(Lcom/focus/launcher/AppPickerActivity;)V

    .line 121
    return-void
.end method
