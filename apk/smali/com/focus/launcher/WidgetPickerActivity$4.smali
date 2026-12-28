.class public final synthetic Lcom/focus/launcher/WidgetPickerActivity$4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/focus/launcher/WidgetPickerActivity;"
    method = "lambda$onCreate$1"
    proto = "(Landroid/widget/AdapterView;Landroid/view/View;IJ)V"
.end annotation


# instance fields
.field public final synthetic f$0:Lcom/focus/launcher/WidgetPickerActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/focus/launcher/WidgetPickerActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/focus/launcher/WidgetPickerActivity$4;->f$0:Lcom/focus/launcher/WidgetPickerActivity;

    return-void
.end method


# virtual methods
.method public final onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .registers 12

    .line 0
    iget-object v0, p0, Lcom/focus/launcher/WidgetPickerActivity$4;->f$0:Lcom/focus/launcher/WidgetPickerActivity;

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lcom/focus/launcher/WidgetPickerActivity;->lambda$onCreate$1$com-focus-launcher-WidgetPickerActivity(Landroid/widget/AdapterView;Landroid/view/View;IJ)V

    return-void
.end method
