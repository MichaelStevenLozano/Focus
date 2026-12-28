.class public final synthetic Lcom/focus/launcher/WidgetsTool$6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/focus/launcher/WidgetsTool$ProgressCallback;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/focus/launcher/WidgetsTool;"
    method = "lambda$showSizeDialog$14"
    proto = "(Landroid/widget/TextView;IZ)V"
.end annotation


# instance fields
.field public final synthetic f$0:Lcom/focus/launcher/WidgetsTool;

.field public final synthetic f$1:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Lcom/focus/launcher/WidgetsTool;Landroid/widget/TextView;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/focus/launcher/WidgetsTool$6;->f$0:Lcom/focus/launcher/WidgetsTool;

    iput-object p2, p0, Lcom/focus/launcher/WidgetsTool$6;->f$1:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final onProgress(IZ)V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/focus/launcher/WidgetsTool$6;->f$0:Lcom/focus/launcher/WidgetsTool;

    iget-object v1, p0, Lcom/focus/launcher/WidgetsTool$6;->f$1:Landroid/widget/TextView;

    invoke-virtual {v0, v1, p1, p2}, Lcom/focus/launcher/WidgetsTool;->lambda$showSizeDialog$14$com-focus-launcher-WidgetsTool(Landroid/widget/TextView;IZ)V

    return-void
.end method
