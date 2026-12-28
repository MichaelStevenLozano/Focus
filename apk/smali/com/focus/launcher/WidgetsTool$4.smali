.class public final synthetic Lcom/focus/launcher/WidgetsTool$4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/focus/launcher/WidgetsTool$ProgressCallback;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/focus/launcher/WidgetsTool;"
    method = "lambda$showSizeDialog$12"
    proto = "(IILandroid/widget/TextView;[Z[Landroid/widget/TextView;IZ)V"
.end annotation


# instance fields
.field public final synthetic f$0:Lcom/focus/launcher/WidgetsTool;

.field public final synthetic f$1:I

.field public final synthetic f$2:I

.field public final synthetic f$3:Landroid/widget/TextView;

.field public final synthetic f$4:[Z

.field public final synthetic f$5:[Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Lcom/focus/launcher/WidgetsTool;IILandroid/widget/TextView;[Z[Landroid/widget/TextView;)V
    .registers 7

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/focus/launcher/WidgetsTool$4;->f$0:Lcom/focus/launcher/WidgetsTool;

    iput p2, p0, Lcom/focus/launcher/WidgetsTool$4;->f$1:I

    iput p3, p0, Lcom/focus/launcher/WidgetsTool$4;->f$2:I

    iput-object p4, p0, Lcom/focus/launcher/WidgetsTool$4;->f$3:Landroid/widget/TextView;

    iput-object p5, p0, Lcom/focus/launcher/WidgetsTool$4;->f$4:[Z

    iput-object p6, p0, Lcom/focus/launcher/WidgetsTool$4;->f$5:[Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final onProgress(IZ)V
    .registers 11

    .line 0
    iget-object v0, p0, Lcom/focus/launcher/WidgetsTool$4;->f$0:Lcom/focus/launcher/WidgetsTool;

    iget v1, p0, Lcom/focus/launcher/WidgetsTool$4;->f$1:I

    iget v2, p0, Lcom/focus/launcher/WidgetsTool$4;->f$2:I

    iget-object v3, p0, Lcom/focus/launcher/WidgetsTool$4;->f$3:Landroid/widget/TextView;

    iget-object v4, p0, Lcom/focus/launcher/WidgetsTool$4;->f$4:[Z

    iget-object v5, p0, Lcom/focus/launcher/WidgetsTool$4;->f$5:[Landroid/widget/TextView;

    move v6, p1

    move v7, p2

    invoke-virtual/range {v0 .. v7}, Lcom/focus/launcher/WidgetsTool;->lambda$showSizeDialog$12$com-focus-launcher-WidgetsTool(IILandroid/widget/TextView;[Z[Landroid/widget/TextView;IZ)V

    return-void
.end method
