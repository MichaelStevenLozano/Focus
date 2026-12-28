.class Lcom/focus/launcher/WidgetPickerActivity$1;
.super Ljava/lang/Object;
.source "WidgetPickerActivity.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/focus/launcher/WidgetPickerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/focus/launcher/WidgetPickerActivity$WidgetItem;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/focus/launcher/WidgetPickerActivity$WidgetItem;Lcom/focus/launcher/WidgetPickerActivity$WidgetItem;)I
    .registers 5

    .line 44
    iget-object v0, p1, Lcom/focus/launcher/WidgetPickerActivity$WidgetItem;->appLabel:Ljava/lang/String;

    iget-object v1, p2, Lcom/focus/launcher/WidgetPickerActivity$WidgetItem;->appLabel:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v0

    .line 45
    if-eqz v0, :cond_b

    .line 46
    return v0

    .line 48
    :cond_b
    iget-object v0, p1, Lcom/focus/launcher/WidgetPickerActivity$WidgetItem;->widgetLabel:Ljava/lang/String;

    iget-object v1, p2, Lcom/focus/launcher/WidgetPickerActivity$WidgetItem;->widgetLabel:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v0

    .line 49
    if-eqz v0, :cond_16

    .line 50
    return v0

    .line 52
    :cond_16
    iget-object p1, p1, Lcom/focus/launcher/WidgetPickerActivity$WidgetItem;->packageName:Ljava/lang/String;

    iget-object p2, p2, Lcom/focus/launcher/WidgetPickerActivity$WidgetItem;->packageName:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 41
    check-cast p1, Lcom/focus/launcher/WidgetPickerActivity$WidgetItem;

    check-cast p2, Lcom/focus/launcher/WidgetPickerActivity$WidgetItem;

    invoke-virtual {p0, p1, p2}, Lcom/focus/launcher/WidgetPickerActivity$1;->compare(Lcom/focus/launcher/WidgetPickerActivity$WidgetItem;Lcom/focus/launcher/WidgetPickerActivity$WidgetItem;)I

    move-result p1

    return p1
.end method
