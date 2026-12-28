.class public final synthetic Lcom/focus/launcher/WidgetsTool$20;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/focus/launcher/WidgetsTool;"
    method = "lambda$showWidgetMenu$10"
    proto = "(Landroid/app/Dialog;ILandroid/view/View;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Lcom/focus/launcher/WidgetsTool;

.field public final synthetic f$1:Landroid/app/Dialog;

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lcom/focus/launcher/WidgetsTool;Landroid/app/Dialog;I)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/focus/launcher/WidgetsTool$20;->f$0:Lcom/focus/launcher/WidgetsTool;

    iput-object p2, p0, Lcom/focus/launcher/WidgetsTool$20;->f$1:Landroid/app/Dialog;

    iput p3, p0, Lcom/focus/launcher/WidgetsTool$20;->f$2:I

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/focus/launcher/WidgetsTool$20;->f$0:Lcom/focus/launcher/WidgetsTool;

    iget-object v1, p0, Lcom/focus/launcher/WidgetsTool$20;->f$1:Landroid/app/Dialog;

    iget v2, p0, Lcom/focus/launcher/WidgetsTool$20;->f$2:I

    invoke-virtual {v0, v1, v2, p1}, Lcom/focus/launcher/WidgetsTool;->lambda$showWidgetMenu$10$com-focus-launcher-WidgetsTool(Landroid/app/Dialog;ILandroid/view/View;)V

    return-void
.end method
