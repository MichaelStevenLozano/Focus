.class public final synthetic Lcom/focus/launcher/WidgetsTool$3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/focus/launcher/WidgetsTool;"
    method = "lambda$showSizeDialog$11"
    proto = "([II[ZILandroid/widget/TextView;Landroid/widget/SeekBar;I[Landroid/widget/TextView;Landroid/view/View;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Lcom/focus/launcher/WidgetsTool;

.field public final synthetic f$1:[I

.field public final synthetic f$2:I

.field public final synthetic f$3:[Z

.field public final synthetic f$4:I

.field public final synthetic f$5:Landroid/widget/TextView;

.field public final synthetic f$6:Landroid/widget/SeekBar;

.field public final synthetic f$7:I

.field public final synthetic f$8:[Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Lcom/focus/launcher/WidgetsTool;[II[ZILandroid/widget/TextView;Landroid/widget/SeekBar;I[Landroid/widget/TextView;)V
    .registers 10

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/focus/launcher/WidgetsTool$3;->f$0:Lcom/focus/launcher/WidgetsTool;

    iput-object p2, p0, Lcom/focus/launcher/WidgetsTool$3;->f$1:[I

    iput p3, p0, Lcom/focus/launcher/WidgetsTool$3;->f$2:I

    iput-object p4, p0, Lcom/focus/launcher/WidgetsTool$3;->f$3:[Z

    iput p5, p0, Lcom/focus/launcher/WidgetsTool$3;->f$4:I

    iput-object p6, p0, Lcom/focus/launcher/WidgetsTool$3;->f$5:Landroid/widget/TextView;

    iput-object p7, p0, Lcom/focus/launcher/WidgetsTool$3;->f$6:Landroid/widget/SeekBar;

    iput p8, p0, Lcom/focus/launcher/WidgetsTool$3;->f$7:I

    iput-object p9, p0, Lcom/focus/launcher/WidgetsTool$3;->f$8:[Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 12

    .line 0
    iget-object v0, p0, Lcom/focus/launcher/WidgetsTool$3;->f$0:Lcom/focus/launcher/WidgetsTool;

    iget-object v1, p0, Lcom/focus/launcher/WidgetsTool$3;->f$1:[I

    iget v2, p0, Lcom/focus/launcher/WidgetsTool$3;->f$2:I

    iget-object v3, p0, Lcom/focus/launcher/WidgetsTool$3;->f$3:[Z

    iget v4, p0, Lcom/focus/launcher/WidgetsTool$3;->f$4:I

    iget-object v5, p0, Lcom/focus/launcher/WidgetsTool$3;->f$5:Landroid/widget/TextView;

    iget-object v6, p0, Lcom/focus/launcher/WidgetsTool$3;->f$6:Landroid/widget/SeekBar;

    iget v7, p0, Lcom/focus/launcher/WidgetsTool$3;->f$7:I

    iget-object v8, p0, Lcom/focus/launcher/WidgetsTool$3;->f$8:[Landroid/widget/TextView;

    move-object v9, p1

    invoke-virtual/range {v0 .. v9}, Lcom/focus/launcher/WidgetsTool;->lambda$showSizeDialog$11$com-focus-launcher-WidgetsTool([II[ZILandroid/widget/TextView;Landroid/widget/SeekBar;I[Landroid/widget/TextView;Landroid/view/View;)V

    return-void
.end method
