.class public final synthetic Lcom/focus/launcher/WidgetsTool$7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/focus/launcher/WidgetsTool;"
    method = "lambda$showSizeDialog$15"
    proto = "(ILandroid/app/Dialog;Landroid/view/View;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Lcom/focus/launcher/WidgetsTool;

.field public final synthetic f$1:I

.field public final synthetic f$2:Landroid/app/Dialog;


# direct methods
.method public synthetic constructor <init>(Lcom/focus/launcher/WidgetsTool;ILandroid/app/Dialog;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/focus/launcher/WidgetsTool$7;->f$0:Lcom/focus/launcher/WidgetsTool;

    iput p2, p0, Lcom/focus/launcher/WidgetsTool$7;->f$1:I

    iput-object p3, p0, Lcom/focus/launcher/WidgetsTool$7;->f$2:Landroid/app/Dialog;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/focus/launcher/WidgetsTool$7;->f$0:Lcom/focus/launcher/WidgetsTool;

    iget v1, p0, Lcom/focus/launcher/WidgetsTool$7;->f$1:I

    iget-object v2, p0, Lcom/focus/launcher/WidgetsTool$7;->f$2:Landroid/app/Dialog;

    invoke-virtual {v0, v1, v2, p1}, Lcom/focus/launcher/WidgetsTool;->lambda$showSizeDialog$15$com-focus-launcher-WidgetsTool(ILandroid/app/Dialog;Landroid/view/View;)V

    return-void
.end method
