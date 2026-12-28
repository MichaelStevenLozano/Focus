.class final Lcom/focus/launcher/AppPickerActivity$PickAdapter;
.super Landroid/widget/BaseAdapter;
.source "AppPickerActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/focus/launcher/AppPickerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "PickAdapter"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/focus/launcher/AppPickerActivity;


# direct methods
.method private constructor <init>(Lcom/focus/launcher/AppPickerActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 185
    iput-object p1, p0, Lcom/focus/launcher/AppPickerActivity$PickAdapter;->this$0:Lcom/focus/launcher/AppPickerActivity;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/focus/launcher/AppPickerActivity;Lcom/focus/launcher/AppPickerActivity$1;)V
    .locals 0

    .line 185
    invoke-direct {p0, p1}, Lcom/focus/launcher/AppPickerActivity$PickAdapter;-><init>(Lcom/focus/launcher/AppPickerActivity;)V

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 189
    iget-object v0, p0, Lcom/focus/launcher/AppPickerActivity$PickAdapter;->this$0:Lcom/focus/launcher/AppPickerActivity;

    invoke-static {v0}, Lcom/focus/launcher/AppPickerActivity;->access$100(Lcom/focus/launcher/AppPickerActivity;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 194
    iget-object v0, p0, Lcom/focus/launcher/AppPickerActivity$PickAdapter;->this$0:Lcom/focus/launcher/AppPickerActivity;

    invoke-static {v0}, Lcom/focus/launcher/AppPickerActivity;->access$100(Lcom/focus/launcher/AppPickerActivity;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    .line 199
    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 2

    .line 204
    nop

    .line 205
    if-nez p2, :cond_0

    .line 206
    iget-object p2, p0, Lcom/focus/launcher/AppPickerActivity$PickAdapter;->this$0:Lcom/focus/launcher/AppPickerActivity;

    invoke-virtual {p2}, Lcom/focus/launcher/AppPickerActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object p2

    const v0, 0x7f050014

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p3, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    .line 208
    :cond_0
    iget-object p3, p0, Lcom/focus/launcher/AppPickerActivity$PickAdapter;->this$0:Lcom/focus/launcher/AppPickerActivity;

    invoke-static {p3}, Lcom/focus/launcher/AppPickerActivity;->access$100(Lcom/focus/launcher/AppPickerActivity;)Ljava/util/ArrayList;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/focus/launcher/AppEntry;

    .line 209
    const p3, 0x7f0d006c

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    iget-object v0, p1, Lcom/focus/launcher/AppEntry;->label:Ljava/lang/String;

    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 210
    const p3, 0x7f0d006d

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/CheckBox;

    .line 211
    iget-object v0, p0, Lcom/focus/launcher/AppPickerActivity$PickAdapter;->this$0:Lcom/focus/launcher/AppPickerActivity;

    invoke-static {v0, p1}, Lcom/focus/launcher/AppPickerActivity;->access$500(Lcom/focus/launcher/AppPickerActivity;Lcom/focus/launcher/AppEntry;)Z

    move-result p1

    invoke-virtual {p3, p1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 212
    invoke-virtual {p3}, Landroid/widget/CheckBox;->getButtonDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iget-object p3, p0, Lcom/focus/launcher/AppPickerActivity$PickAdapter;->this$0:Lcom/focus/launcher/AppPickerActivity;

    invoke-static {p3}, Lcom/focus/launcher/Ui;->accent(Landroid/content/Context;)I

    move-result p3

    invoke-virtual {p1, p3}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 213
    return-object p2
.end method
