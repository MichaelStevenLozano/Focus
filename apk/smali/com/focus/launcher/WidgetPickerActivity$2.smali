.class Lcom/focus/launcher/WidgetPickerActivity$2;
.super Ljava/lang/Object;
.source "WidgetPickerActivity.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/focus/launcher/WidgetPickerActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/focus/launcher/WidgetPickerActivity;


# direct methods
.method constructor <init>(Lcom/focus/launcher/WidgetPickerActivity;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 125
    iput-object p1, p0, Lcom/focus/launcher/WidgetPickerActivity$2;->this$0:Lcom/focus/launcher/WidgetPickerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .registers 2

    .line 137
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5

    .line 128
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5

    .line 132
    iget-object p1, p0, Lcom/focus/launcher/WidgetPickerActivity$2;->this$0:Lcom/focus/launcher/WidgetPickerActivity;

    # invokes: Lcom/focus/launcher/WidgetPickerActivity;->filter()V
    invoke-static {p1}, Lcom/focus/launcher/WidgetPickerActivity;->access$200(Lcom/focus/launcher/WidgetPickerActivity;)V

    .line 133
    return-void
.end method
