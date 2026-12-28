.class Lcom/focus/launcher/AppPickerActivity$2;
.super Ljava/lang/Object;
.source "AppPickerActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/focus/launcher/AppPickerActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/focus/launcher/AppPickerActivity;


# direct methods
.method constructor <init>(Lcom/focus/launcher/AppPickerActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 76
    iput-object p1, p0, Lcom/focus/launcher/AppPickerActivity$2;->this$0:Lcom/focus/launcher/AppPickerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 79
    iget-object p1, p0, Lcom/focus/launcher/AppPickerActivity$2;->this$0:Lcom/focus/launcher/AppPickerActivity;

    invoke-static {p1}, Lcom/focus/launcher/AppPickerActivity;->access$100(Lcom/focus/launcher/AppPickerActivity;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/focus/launcher/AppEntry;

    .line 80
    const/4 p3, 0x3

    invoke-virtual {p2, p3}, Landroid/view/View;->performHapticFeedback(I)Z

    .line 81
    iget-object p2, p0, Lcom/focus/launcher/AppPickerActivity$2;->this$0:Lcom/focus/launcher/AppPickerActivity;

    invoke-static {p2, p1}, Lcom/focus/launcher/AppPickerActivity;->access$200(Lcom/focus/launcher/AppPickerActivity;Lcom/focus/launcher/AppEntry;)V

    .line 82
    return-void
.end method
