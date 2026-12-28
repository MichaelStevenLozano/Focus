.class public final synthetic Lcom/focus/launcher/WidgetsTool$11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnLayoutChangeListener;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/focus/launcher/WidgetsTool;"
    method = "lambda$createContent$2"
    proto = "(Landroid/view/View;IIIIIIII)V"
.end annotation


# instance fields
.field public final synthetic f$0:Lcom/focus/launcher/WidgetsTool;


# direct methods
.method public synthetic constructor <init>(Lcom/focus/launcher/WidgetsTool;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/focus/launcher/WidgetsTool$11;->f$0:Lcom/focus/launcher/WidgetsTool;

    return-void
.end method


# virtual methods
.method public final onLayoutChange(Landroid/view/View;IIIIIIII)V
    .registers 20

    .line 0
    iget-object v0, p0, Lcom/focus/launcher/WidgetsTool$11;->f$0:Lcom/focus/launcher/WidgetsTool;

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, p9

    invoke-virtual/range {v0 .. v9}, Lcom/focus/launcher/WidgetsTool;->lambda$createContent$2$com-focus-launcher-WidgetsTool(Landroid/view/View;IIIIIIII)V

    return-void
.end method
