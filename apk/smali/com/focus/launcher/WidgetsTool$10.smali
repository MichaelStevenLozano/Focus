.class public final synthetic Lcom/focus/launcher/WidgetsTool$10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/focus/launcher/WidgetsTool;"
    method = "lambda$createContent$1"
    proto = "(Landroid/view/View;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Lcom/focus/launcher/WidgetsTool;


# direct methods
.method public synthetic constructor <init>(Lcom/focus/launcher/WidgetsTool;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/focus/launcher/WidgetsTool$10;->f$0:Lcom/focus/launcher/WidgetsTool;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/focus/launcher/WidgetsTool$10;->f$0:Lcom/focus/launcher/WidgetsTool;

    invoke-virtual {v0, p1}, Lcom/focus/launcher/WidgetsTool;->lambda$createContent$1$com-focus-launcher-WidgetsTool(Landroid/view/View;)V

    return-void
.end method
