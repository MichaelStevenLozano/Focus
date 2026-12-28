.class final Lcom/focus/launcher/PinDialog;
.super Ljava/lang/Object;
.source "PinDialog.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    return-void
.end method

.method static synthetic access$000(Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 0

    .line 16
    invoke-static {p0, p1}, Lcom/focus/launcher/PinDialog;->showError(Landroid/widget/TextView;Ljava/lang/String;)V

    return-void
.end method

.method static show(Landroid/app/Activity;Lcom/focus/launcher/AppEntry;Ljava/lang/Runnable;)V
    .locals 1

    .line 22
    iget-object v0, p1, Lcom/focus/launcher/AppEntry;->label:Ljava/lang/String;

    iget-object p1, p1, Lcom/focus/launcher/AppEntry;->packageName:Ljava/lang/String;

    invoke-static {p0, v0, p1, p2}, Lcom/focus/launcher/PinDialog;->show(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 23
    return-void
.end method

.method static show(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 8

    .line 26
    new-instance v5, Landroid/app/Dialog;

    const v0, 0x7f0c0002

    invoke-direct {v5, p0, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 27
    const v0, 0x7f05000a

    invoke-virtual {v5, v0}, Landroid/app/Dialog;->setContentView(I)V

    .line 28
    const/4 v7, 0x0

    invoke-virtual {v5, v7}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 30
    const v0, 0x7f0d0033

    invoke-virtual {v5, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Landroid/widget/EditText;

    .line 31
    const v0, 0x7f0d0034

    invoke-virtual {v5, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Landroid/widget/TextView;

    .line 32
    const v0, 0x7f0d0032

    invoke-virtual {v5, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 33
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 35
    const p1, 0x7f0d0035

    invoke-virtual {v5, p1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/focus/launcher/PinDialog$1;

    invoke-direct {v0, v5}, Lcom/focus/launcher/PinDialog$1;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 41
    const p1, 0x7f0d0036

    invoke-virtual {v5, p1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/focus/launcher/PinDialog$2;

    move-object v1, p0

    move-object v4, p2

    move-object v6, p3

    invoke-direct/range {v0 .. v6}, Lcom/focus/launcher/PinDialog$2;-><init>(Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/EditText;Ljava/lang/String;Landroid/app/Dialog;Ljava/lang/Runnable;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 65
    invoke-virtual {v5}, Landroid/app/Dialog;->show()V

    .line 66
    invoke-virtual {v5}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    .line 67
    if-eqz p0, :cond_0

    .line 68
    new-instance p1, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {p1, v7}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p0, p1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 69
    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    .line 70
    iget p1, p1, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float p1, p1

    const p2, 0x3f666666    # 0.9f

    mul-float/2addr p1, p2

    float-to-int p1, p1

    const/4 p2, -0x2

    invoke-virtual {p0, p1, p2}, Landroid/view/Window;->setLayout(II)V

    .line 71
    invoke-virtual {p0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    .line 72
    const p2, 0x3f19999a    # 0.6f

    iput p2, p1, Landroid/view/WindowManager$LayoutParams;->dimAmount:F

    .line 73
    invoke-virtual {p0, p1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 74
    const/4 p1, 0x2

    invoke-virtual {p0, p1}, Landroid/view/Window;->addFlags(I)V

    .line 75
    const/4 p1, 0x5

    invoke-virtual {p0, p1}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 76
    invoke-virtual {v3}, Landroid/widget/EditText;->requestFocus()Z

    .line 78
    :cond_0
    return-void
.end method

.method private static showError(Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 0

    .line 81
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 82
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 83
    return-void
.end method
