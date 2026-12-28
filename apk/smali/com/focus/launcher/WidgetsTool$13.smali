.class public final synthetic Lcom/focus/launcher/WidgetsTool$13;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/focus/launcher/WidgetLongPressLayout$Listener;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/focus/launcher/WidgetsTool;"
    method = "lambda$createEntry$3"
    proto = "(I)V"
.end annotation


# instance fields
.field public final synthetic f$0:Lcom/focus/launcher/WidgetsTool;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/focus/launcher/WidgetsTool;I)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/focus/launcher/WidgetsTool$13;->f$0:Lcom/focus/launcher/WidgetsTool;

    iput p2, p0, Lcom/focus/launcher/WidgetsTool$13;->f$1:I

    return-void
.end method


# virtual methods
.method public final onWidgetLongPress()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/focus/launcher/WidgetsTool$13;->f$0:Lcom/focus/launcher/WidgetsTool;

    iget v1, p0, Lcom/focus/launcher/WidgetsTool$13;->f$1:I

    invoke-virtual {v0, v1}, Lcom/focus/launcher/WidgetsTool;->lambda$createEntry$3$com-focus-launcher-WidgetsTool(I)V

    return-void
.end method
