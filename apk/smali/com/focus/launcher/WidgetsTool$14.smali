.class public final synthetic Lcom/focus/launcher/WidgetsTool$14;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/focus/launcher/WidgetsTool;"
    method = "lambda$showWidgetMenu$4"
    proto = "(Landroid/app/Dialog;ILjava/lang/String;Lcom/focus/launcher/WidgetsTool$WidgetEntry;Landroid/view/View;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Lcom/focus/launcher/WidgetsTool;

.field public final synthetic f$1:Landroid/app/Dialog;

.field public final synthetic f$2:I

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Lcom/focus/launcher/WidgetsTool$WidgetEntry;


# direct methods
.method public synthetic constructor <init>(Lcom/focus/launcher/WidgetsTool;Landroid/app/Dialog;ILjava/lang/String;Lcom/focus/launcher/WidgetsTool$WidgetEntry;)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/focus/launcher/WidgetsTool$14;->f$0:Lcom/focus/launcher/WidgetsTool;

    iput-object p2, p0, Lcom/focus/launcher/WidgetsTool$14;->f$1:Landroid/app/Dialog;

    iput p3, p0, Lcom/focus/launcher/WidgetsTool$14;->f$2:I

    iput-object p4, p0, Lcom/focus/launcher/WidgetsTool$14;->f$3:Ljava/lang/String;

    iput-object p5, p0, Lcom/focus/launcher/WidgetsTool$14;->f$4:Lcom/focus/launcher/WidgetsTool$WidgetEntry;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 8

    .line 0
    iget-object v0, p0, Lcom/focus/launcher/WidgetsTool$14;->f$0:Lcom/focus/launcher/WidgetsTool;

    iget-object v1, p0, Lcom/focus/launcher/WidgetsTool$14;->f$1:Landroid/app/Dialog;

    iget v2, p0, Lcom/focus/launcher/WidgetsTool$14;->f$2:I

    iget-object v3, p0, Lcom/focus/launcher/WidgetsTool$14;->f$3:Ljava/lang/String;

    iget-object v4, p0, Lcom/focus/launcher/WidgetsTool$14;->f$4:Lcom/focus/launcher/WidgetsTool$WidgetEntry;

    move-object v5, p1

    invoke-virtual/range {v0 .. v5}, Lcom/focus/launcher/WidgetsTool;->lambda$showWidgetMenu$4$com-focus-launcher-WidgetsTool(Landroid/app/Dialog;ILjava/lang/String;Lcom/focus/launcher/WidgetsTool$WidgetEntry;Landroid/view/View;)V

    return-void
.end method
