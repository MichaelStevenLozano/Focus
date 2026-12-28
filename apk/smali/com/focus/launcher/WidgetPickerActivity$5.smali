.class public final synthetic Lcom/focus/launcher/WidgetPickerActivity$5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/focus/launcher/WidgetPickerActivity;"
    method = "lambda$loadWidgets$3"
    proto = "(Landroid/content/Context;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Lcom/focus/launcher/WidgetPickerActivity;

.field public final synthetic f$1:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(Lcom/focus/launcher/WidgetPickerActivity;Landroid/content/Context;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/focus/launcher/WidgetPickerActivity$5;->f$0:Lcom/focus/launcher/WidgetPickerActivity;

    iput-object p2, p0, Lcom/focus/launcher/WidgetPickerActivity$5;->f$1:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/focus/launcher/WidgetPickerActivity$5;->f$0:Lcom/focus/launcher/WidgetPickerActivity;

    iget-object v1, p0, Lcom/focus/launcher/WidgetPickerActivity$5;->f$1:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/focus/launcher/WidgetPickerActivity;->lambda$loadWidgets$3$com-focus-launcher-WidgetPickerActivity(Landroid/content/Context;)V

    return-void
.end method
