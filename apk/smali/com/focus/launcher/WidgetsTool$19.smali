.class public final synthetic Lcom/focus/launcher/WidgetsTool$19;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/focus/launcher/WidgetsTool;"
    method = "lambda$showWidgetMenu$9"
    proto = "(Landroid/app/Dialog;ILjava/util/List;Landroid/view/View;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Lcom/focus/launcher/WidgetsTool;

.field public final synthetic f$1:Landroid/app/Dialog;

.field public final synthetic f$2:I

.field public final synthetic f$3:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Lcom/focus/launcher/WidgetsTool;Landroid/app/Dialog;ILjava/util/List;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/focus/launcher/WidgetsTool$19;->f$0:Lcom/focus/launcher/WidgetsTool;

    iput-object p2, p0, Lcom/focus/launcher/WidgetsTool$19;->f$1:Landroid/app/Dialog;

    iput p3, p0, Lcom/focus/launcher/WidgetsTool$19;->f$2:I

    iput-object p4, p0, Lcom/focus/launcher/WidgetsTool$19;->f$3:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 6

    .line 0
    iget-object v0, p0, Lcom/focus/launcher/WidgetsTool$19;->f$0:Lcom/focus/launcher/WidgetsTool;

    iget-object v1, p0, Lcom/focus/launcher/WidgetsTool$19;->f$1:Landroid/app/Dialog;

    iget v2, p0, Lcom/focus/launcher/WidgetsTool$19;->f$2:I

    iget-object v3, p0, Lcom/focus/launcher/WidgetsTool$19;->f$3:Ljava/util/List;

    invoke-virtual {v0, v1, v2, v3, p1}, Lcom/focus/launcher/WidgetsTool;->lambda$showWidgetMenu$9$com-focus-launcher-WidgetsTool(Landroid/app/Dialog;ILjava/util/List;Landroid/view/View;)V

    return-void
.end method
