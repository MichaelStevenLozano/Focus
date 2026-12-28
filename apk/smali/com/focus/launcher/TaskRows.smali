.class final Lcom/focus/launcher/TaskRows;
.super Ljava/lang/Object;
.source "TaskRows.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    return-void
.end method

.method static bind(Landroid/view/View;Lcom/focus/launcher/Task;ILandroid/graphics/Typeface;Landroid/view/View$OnClickListener;)V
    .locals 8

    .line 22
    const v0, 0x7f0d0072

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 23
    const v1, 0x7f0d0073

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 24
    const v2, 0x7f0d0074

    invoke-virtual {p0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 25
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    .line 26
    const/high16 v3, 0x41b00000    # 22.0f

    invoke-static {p0, v3}, Lcom/focus/launcher/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    .line 27
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 28
    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 29
    iget-boolean v6, p1, Lcom/focus/launcher/Task;->done:Z

    if-eqz v6, :cond_0

    .line 30
    invoke-virtual {v4, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    goto :goto_0

    .line 32
    :cond_0
    const/4 v6, 0x0

    invoke-virtual {v4, v6}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 33
    const v6, 0x3fcccccd    # 1.6f

    invoke-static {p0, v6}, Lcom/focus/launcher/Ui;->dp(Landroid/content/Context;F)I

    move-result v6

    const/4 v7, 0x2

    invoke-static {v7, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    invoke-virtual {v4, v6, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 35
    :goto_0
    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 36
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setWidth(I)V

    .line 37
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setHeight(I)V

    .line 38
    iget-boolean v3, p1, Lcom/focus/launcher/Task;->done:Z

    if-eqz v3, :cond_1

    const-string v3, "\u2713"

    goto :goto_1

    :cond_1
    const-string v3, ""

    :goto_1
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 39
    const/high16 v3, 0x41300000    # 11.0f

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 40
    const/high16 v3, -0x1000000

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 41
    const/16 v3, 0x11

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 43
    invoke-virtual {v1, p3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 44
    iget-object v3, p1, Lcom/focus/launcher/Task;->text:Ljava/lang/String;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 45
    iget-boolean v3, p1, Lcom/focus/launcher/Task;->done:Z

    if-eqz v3, :cond_2

    const v3, -0x919192

    goto :goto_2

    :cond_2
    const v3, -0xd0d0e

    :goto_2
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 46
    invoke-virtual {v1}, Landroid/widget/TextView;->getPaintFlags()I

    move-result v3

    .line 47
    iget-boolean v4, p1, Lcom/focus/launcher/Task;->done:Z

    if-eqz v4, :cond_3

    .line 48
    or-int/lit8 v3, v3, 0x10

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setPaintFlags(I)V

    goto :goto_3

    .line 50
    :cond_3
    and-int/lit8 v3, v3, -0x11

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setPaintFlags(I)V

    .line 54
    :goto_3
    invoke-virtual {v2, p3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 55
    iget-object v3, p1, Lcom/focus/launcher/Task;->desc:Ljava/lang/String;

    .line 56
    if-eqz v3, :cond_desc_empty

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_desc_show

    .line 57
    :cond_desc_empty
    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_desc_done

    .line 59
    :cond_desc_show
    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 60
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 61
    iget-boolean v3, p1, Lcom/focus/launcher/Task;->done:Z

    if-eqz v3, :cond_4

    const v3, -0x919192

    goto :goto_4

    :cond_4
    const v3, -0x757576

    :goto_4
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 62
    invoke-virtual {v2}, Landroid/widget/TextView;->getPaintFlags()I

    move-result v3

    .line 63
    iget-boolean v4, p1, Lcom/focus/launcher/Task;->done:Z

    if-eqz v4, :cond_5

    .line 64
    or-int/lit8 v3, v3, 0x10

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setPaintFlags(I)V

    goto :goto_desc_done

    .line 66
    :cond_5
    and-int/lit8 v3, v3, -0x11

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setPaintFlags(I)V

    .line 69
    :goto_desc_done
    if-eqz p4, :cond_6

    .line 70
    invoke-virtual {v0, p4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 71
    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setClickable(Z)V

    goto :goto_5

    .line 73
    :cond_6
    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setClickable(Z)V

    .line 74
    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 76
    :goto_5
    return-void
.end method

.method static create(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 2

    .line 18
    const v0, 0x7f050018

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method
