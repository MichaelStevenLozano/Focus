.class public final synthetic Lcom/focus/launcher/WidgetsTool$9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/focus/launcher/WidgetsTool;"
    method = "lambda$showSizeDialog$17"
    proto = "(Landroid/widget/SeekBar;ILandroid/widget/SeekBar;[Z[IIILandroid/widget/SeekBar;ILandroid/app/Dialog;Landroid/view/View;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Lcom/focus/launcher/WidgetsTool;

.field public final synthetic f$1:Landroid/widget/SeekBar;

.field public final synthetic f$10:Landroid/app/Dialog;

.field public final synthetic f$2:I

.field public final synthetic f$3:Landroid/widget/SeekBar;

.field public final synthetic f$4:[Z

.field public final synthetic f$5:[I

.field public final synthetic f$6:I

.field public final synthetic f$7:I

.field public final synthetic f$8:Landroid/widget/SeekBar;

.field public final synthetic f$9:I


# direct methods
.method public synthetic constructor <init>(Lcom/focus/launcher/WidgetsTool;Landroid/widget/SeekBar;ILandroid/widget/SeekBar;[Z[IIILandroid/widget/SeekBar;ILandroid/app/Dialog;)V
    .registers 12

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/focus/launcher/WidgetsTool$9;->f$0:Lcom/focus/launcher/WidgetsTool;

    iput-object p2, p0, Lcom/focus/launcher/WidgetsTool$9;->f$1:Landroid/widget/SeekBar;

    iput p3, p0, Lcom/focus/launcher/WidgetsTool$9;->f$2:I

    iput-object p4, p0, Lcom/focus/launcher/WidgetsTool$9;->f$3:Landroid/widget/SeekBar;

    iput-object p5, p0, Lcom/focus/launcher/WidgetsTool$9;->f$4:[Z

    iput-object p6, p0, Lcom/focus/launcher/WidgetsTool$9;->f$5:[I

    iput p7, p0, Lcom/focus/launcher/WidgetsTool$9;->f$6:I

    iput p8, p0, Lcom/focus/launcher/WidgetsTool$9;->f$7:I

    iput-object p9, p0, Lcom/focus/launcher/WidgetsTool$9;->f$8:Landroid/widget/SeekBar;

    iput p10, p0, Lcom/focus/launcher/WidgetsTool$9;->f$9:I

    iput-object p11, p0, Lcom/focus/launcher/WidgetsTool$9;->f$10:Landroid/app/Dialog;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 14

    .line 0
    iget-object v0, p0, Lcom/focus/launcher/WidgetsTool$9;->f$0:Lcom/focus/launcher/WidgetsTool;

    iget-object v1, p0, Lcom/focus/launcher/WidgetsTool$9;->f$1:Landroid/widget/SeekBar;

    iget v2, p0, Lcom/focus/launcher/WidgetsTool$9;->f$2:I

    iget-object v3, p0, Lcom/focus/launcher/WidgetsTool$9;->f$3:Landroid/widget/SeekBar;

    iget-object v4, p0, Lcom/focus/launcher/WidgetsTool$9;->f$4:[Z

    iget-object v5, p0, Lcom/focus/launcher/WidgetsTool$9;->f$5:[I

    iget v6, p0, Lcom/focus/launcher/WidgetsTool$9;->f$6:I

    iget v7, p0, Lcom/focus/launcher/WidgetsTool$9;->f$7:I

    iget-object v8, p0, Lcom/focus/launcher/WidgetsTool$9;->f$8:Landroid/widget/SeekBar;

    iget v9, p0, Lcom/focus/launcher/WidgetsTool$9;->f$9:I

    iget-object v10, p0, Lcom/focus/launcher/WidgetsTool$9;->f$10:Landroid/app/Dialog;

    move-object v11, p1

    invoke-virtual/range {v0 .. v11}, Lcom/focus/launcher/WidgetsTool;->lambda$showSizeDialog$17$com-focus-launcher-WidgetsTool(Landroid/widget/SeekBar;ILandroid/widget/SeekBar;[Z[IIILandroid/widget/SeekBar;ILandroid/app/Dialog;Landroid/view/View;)V

    return-void
.end method
