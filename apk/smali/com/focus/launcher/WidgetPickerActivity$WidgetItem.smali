.class final Lcom/focus/launcher/WidgetPickerActivity$WidgetItem;
.super Ljava/lang/Object;
.source "WidgetPickerActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/focus/launcher/WidgetPickerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "WidgetItem"
.end annotation


# instance fields
.field final appLabel:Ljava/lang/String;

.field final cellsHeight:I

.field final cellsWidth:I

.field final icon:Landroid/graphics/drawable/Drawable;

.field final info:Landroid/appwidget/AppWidgetProviderInfo;

.field final packageName:Ljava/lang/String;

.field final searchKey:Ljava/lang/String;

.field final widgetLabel:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/appwidget/AppWidgetProviderInfo;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/drawable/Drawable;II)V
    .registers 8

    .line 76
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 77
    iput-object p1, p0, Lcom/focus/launcher/WidgetPickerActivity$WidgetItem;->info:Landroid/appwidget/AppWidgetProviderInfo;

    .line 78
    iput-object p2, p0, Lcom/focus/launcher/WidgetPickerActivity$WidgetItem;->packageName:Ljava/lang/String;

    .line 79
    iput-object p3, p0, Lcom/focus/launcher/WidgetPickerActivity$WidgetItem;->appLabel:Ljava/lang/String;

    .line 80
    iput-object p4, p0, Lcom/focus/launcher/WidgetPickerActivity$WidgetItem;->widgetLabel:Ljava/lang/String;

    .line 81
    iput-object p5, p0, Lcom/focus/launcher/WidgetPickerActivity$WidgetItem;->icon:Landroid/graphics/drawable/Drawable;

    .line 82
    iput p6, p0, Lcom/focus/launcher/WidgetPickerActivity$WidgetItem;->cellsWidth:I

    .line 83
    iput p7, p0, Lcom/focus/launcher/WidgetPickerActivity$WidgetItem;->cellsHeight:I

    .line 84
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, " "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    # invokes: Lcom/focus/launcher/WidgetPickerActivity;->normalize(Ljava/lang/String;)Ljava/lang/String;
    invoke-static {p1}, Lcom/focus/launcher/WidgetPickerActivity;->access$000(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/focus/launcher/WidgetPickerActivity$WidgetItem;->searchKey:Ljava/lang/String;

    .line 85
    return-void
.end method
