.class final Lcom/focus/launcher/WidgetPickerActivity$WidgetAdapter;
.super Landroid/widget/BaseAdapter;
.source "WidgetPickerActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/focus/launcher/WidgetPickerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "WidgetAdapter"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/focus/launcher/WidgetPickerActivity;


# direct methods
.method private constructor <init>(Lcom/focus/launcher/WidgetPickerActivity;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 407
    iput-object p1, p0, Lcom/focus/launcher/WidgetPickerActivity$WidgetAdapter;->this$0:Lcom/focus/launcher/WidgetPickerActivity;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/focus/launcher/WidgetPickerActivity;Lcom/focus/launcher/WidgetPickerActivity$1;)V
    .registers 3

    .line 407
    invoke-direct {p0, p1}, Lcom/focus/launcher/WidgetPickerActivity$WidgetAdapter;-><init>(Lcom/focus/launcher/WidgetPickerActivity;)V

    return-void
.end method

.method private buildRow()Landroid/view/View;
    .registers 14

    .line 453
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/focus/launcher/WidgetPickerActivity$WidgetAdapter;->this$0:Lcom/focus/launcher/WidgetPickerActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 454
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 455
    const v2, 0x7f020009

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    .line 456
    iget-object v2, p0, Lcom/focus/launcher/WidgetPickerActivity$WidgetAdapter;->this$0:Lcom/focus/launcher/WidgetPickerActivity;

    const/high16 v3, 0x41e00000    # 28.0f

    invoke-static {v2, v3}, Lcom/focus/launcher/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    iget-object v3, p0, Lcom/focus/launcher/WidgetPickerActivity$WidgetAdapter;->this$0:Lcom/focus/launcher/WidgetPickerActivity;

    const/high16 v4, 0x41400000    # 12.0f

    invoke-static {v3, v4}, Lcom/focus/launcher/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    iget-object v5, p0, Lcom/focus/launcher/WidgetPickerActivity$WidgetAdapter;->this$0:Lcom/focus/launcher/WidgetPickerActivity;

    .line 457
    const/high16 v6, 0x41a00000    # 20.0f

    invoke-static {v5, v6}, Lcom/focus/launcher/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    iget-object v6, p0, Lcom/focus/launcher/WidgetPickerActivity$WidgetAdapter;->this$0:Lcom/focus/launcher/WidgetPickerActivity;

    invoke-static {v6, v4}, Lcom/focus/launcher/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    .line 456
    invoke-virtual {v0, v2, v3, v5, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 459
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/focus/launcher/WidgetPickerActivity$WidgetAdapter;->this$0:Lcom/focus/launcher/WidgetPickerActivity;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 460
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 461
    const/16 v4, 0x10

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 462
    iget-object v5, p0, Lcom/focus/launcher/WidgetPickerActivity$WidgetAdapter;->this$0:Lcom/focus/launcher/WidgetPickerActivity;

    const/high16 v6, 0x41000000    # 8.0f

    invoke-static {v5, v6}, Lcom/focus/launcher/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v2, v3, v3, v3, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 464
    new-instance v5, Landroid/widget/ImageView;

    iget-object v7, p0, Lcom/focus/launcher/WidgetPickerActivity$WidgetAdapter;->this$0:Lcom/focus/launcher/WidgetPickerActivity;

    invoke-direct {v5, v7}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 465
    sget-object v7, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v5, v7}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 466
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v8, p0, Lcom/focus/launcher/WidgetPickerActivity$WidgetAdapter;->this$0:Lcom/focus/launcher/WidgetPickerActivity;

    .line 467
    const/high16 v9, 0x41900000    # 18.0f

    invoke-static {v8, v9}, Lcom/focus/launcher/Ui;->dp(Landroid/content/Context;F)I

    move-result v8

    iget-object v10, p0, Lcom/focus/launcher/WidgetPickerActivity$WidgetAdapter;->this$0:Lcom/focus/launcher/WidgetPickerActivity;

    invoke-static {v10, v9}, Lcom/focus/launcher/Ui;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-direct {v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 468
    iget-object v8, p0, Lcom/focus/launcher/WidgetPickerActivity$WidgetAdapter;->this$0:Lcom/focus/launcher/WidgetPickerActivity;

    const/high16 v9, 0x40e00000    # 7.0f

    invoke-static {v8, v9}, Lcom/focus/launcher/Ui;->dp(Landroid/content/Context;F)I

    move-result v8

    iput v8, v7, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 469
    invoke-virtual {v2, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 471
    new-instance v5, Landroid/widget/TextView;

    iget-object v7, p0, Lcom/focus/launcher/WidgetPickerActivity$WidgetAdapter;->this$0:Lcom/focus/launcher/WidgetPickerActivity;

    invoke-direct {v5, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 472
    const/high16 v7, 0x41300000    # 11.0f

    const/4 v8, 0x2

    invoke-virtual {v5, v8, v7}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 473
    iget-object v7, p0, Lcom/focus/launcher/WidgetPickerActivity$WidgetAdapter;->this$0:Lcom/focus/launcher/WidgetPickerActivity;

    const v9, 0x7f080002

    invoke-virtual {v7, v9}, Lcom/focus/launcher/WidgetPickerActivity;->getColor(I)I

    move-result v7

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 474
    iget-object v7, p0, Lcom/focus/launcher/WidgetPickerActivity$WidgetAdapter;->this$0:Lcom/focus/launcher/WidgetPickerActivity;

    invoke-static {v7}, Lcom/focus/launcher/Ui;->medium(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 475
    const v7, 0x3dcccccd    # 0.1f

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 476
    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 477
    sget-object v7, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 478
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x2

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v7, v3, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 479
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x1

    invoke-direct {v5, v7, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 481
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v5, p0, Lcom/focus/launcher/WidgetPickerActivity$WidgetAdapter;->this$0:Lcom/focus/launcher/WidgetPickerActivity;

    invoke-direct {v2, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 482
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 483
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 484
    iget-object v4, p0, Lcom/focus/launcher/WidgetPickerActivity$WidgetAdapter;->this$0:Lcom/focus/launcher/WidgetPickerActivity;

    const/high16 v5, 0x41c80000    # 25.0f

    invoke-static {v4, v5}, Lcom/focus/launcher/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v2, v4, v3, v3, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 486
    new-instance v4, Landroid/widget/TextView;

    iget-object v5, p0, Lcom/focus/launcher/WidgetPickerActivity$WidgetAdapter;->this$0:Lcom/focus/launcher/WidgetPickerActivity;

    invoke-direct {v4, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 487
    const/high16 v5, 0x41800000    # 16.0f

    invoke-virtual {v4, v8, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 488
    iget-object v5, p0, Lcom/focus/launcher/WidgetPickerActivity$WidgetAdapter;->this$0:Lcom/focus/launcher/WidgetPickerActivity;

    const v12, 0x7f080001

    invoke-virtual {v5, v12}, Lcom/focus/launcher/WidgetPickerActivity;->getColor(I)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 489
    iget-object v5, p0, Lcom/focus/launcher/WidgetPickerActivity$WidgetAdapter;->this$0:Lcom/focus/launcher/WidgetPickerActivity;

    invoke-static {v5, v1}, Lcom/focus/launcher/Ui;->typeface(Landroid/content/Context;I)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 490
    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 491
    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 492
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v3, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 494
    new-instance v3, Landroid/widget/TextView;

    iget-object v4, p0, Lcom/focus/launcher/WidgetPickerActivity$WidgetAdapter;->this$0:Lcom/focus/launcher/WidgetPickerActivity;

    invoke-direct {v3, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 495
    const/high16 v4, 0x41280000    # 10.5f

    invoke-virtual {v3, v8, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 496
    iget-object v4, p0, Lcom/focus/launcher/WidgetPickerActivity$WidgetAdapter;->this$0:Lcom/focus/launcher/WidgetPickerActivity;

    invoke-virtual {v4, v9}, Lcom/focus/launcher/WidgetPickerActivity;->getColor(I)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 497
    iget-object v4, p0, Lcom/focus/launcher/WidgetPickerActivity$WidgetAdapter;->this$0:Lcom/focus/launcher/WidgetPickerActivity;

    invoke-static {v4}, Lcom/focus/launcher/Ui;->regular(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 498
    const v4, 0x7f020001

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 499
    iget-object v4, p0, Lcom/focus/launcher/WidgetPickerActivity$WidgetAdapter;->this$0:Lcom/focus/launcher/WidgetPickerActivity;

    invoke-static {v4, v6}, Lcom/focus/launcher/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    iget-object v5, p0, Lcom/focus/launcher/WidgetPickerActivity$WidgetAdapter;->this$0:Lcom/focus/launcher/WidgetPickerActivity;

    const/high16 v8, 0x40400000    # 3.0f

    invoke-static {v5, v8}, Lcom/focus/launcher/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    iget-object v9, p0, Lcom/focus/launcher/WidgetPickerActivity$WidgetAdapter;->this$0:Lcom/focus/launcher/WidgetPickerActivity;

    .line 500
    invoke-static {v9, v6}, Lcom/focus/launcher/Ui;->dp(Landroid/content/Context;F)I

    move-result v6

    iget-object v9, p0, Lcom/focus/launcher/WidgetPickerActivity$WidgetAdapter;->this$0:Lcom/focus/launcher/WidgetPickerActivity;

    invoke-static {v9, v8}, Lcom/focus/launcher/Ui;->dp(Landroid/content/Context;F)I

    move-result v8

    .line 499
    invoke-virtual {v3, v4, v5, v6, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 501
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 502
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v10, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 504
    iget-object v4, p0, Lcom/focus/launcher/WidgetPickerActivity$WidgetAdapter;->this$0:Lcom/focus/launcher/WidgetPickerActivity;

    const/high16 v5, 0x41200000    # 10.0f

    invoke-static {v4, v5}, Lcom/focus/launcher/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    iput v4, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 505
    invoke-virtual {v2, v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 506
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v7, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 507
    return-object v0
.end method


# virtual methods
.method public getCount()I
    .registers 2

    .line 410
    iget-object v0, p0, Lcom/focus/launcher/WidgetPickerActivity$WidgetAdapter;->this$0:Lcom/focus/launcher/WidgetPickerActivity;

    # getter for: Lcom/focus/launcher/WidgetPickerActivity;->shown:Ljava/util/ArrayList;
    invoke-static {v0}, Lcom/focus/launcher/WidgetPickerActivity;->access$300(Lcom/focus/launcher/WidgetPickerActivity;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .registers 3

    .line 415
    iget-object v0, p0, Lcom/focus/launcher/WidgetPickerActivity$WidgetAdapter;->this$0:Lcom/focus/launcher/WidgetPickerActivity;

    # getter for: Lcom/focus/launcher/WidgetPickerActivity;->shown:Ljava/util/ArrayList;
    invoke-static {v0}, Lcom/focus/launcher/WidgetPickerActivity;->access$300(Lcom/focus/launcher/WidgetPickerActivity;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .registers 4

    .line 420
    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 10

    .line 425
    nop

    .line 426
    if-nez p2, :cond_7

    .line 427
    invoke-direct {p0}, Lcom/focus/launcher/WidgetPickerActivity$WidgetAdapter;->buildRow()Landroid/view/View;

    move-result-object p2

    .line 429
    :cond_7
    iget-object p3, p0, Lcom/focus/launcher/WidgetPickerActivity$WidgetAdapter;->this$0:Lcom/focus/launcher/WidgetPickerActivity;

    # getter for: Lcom/focus/launcher/WidgetPickerActivity;->shown:Ljava/util/ArrayList;
    invoke-static {p3}, Lcom/focus/launcher/WidgetPickerActivity;->access$300(Lcom/focus/launcher/WidgetPickerActivity;)Ljava/util/ArrayList;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/focus/launcher/WidgetPickerActivity$WidgetItem;

    .line 430
    move-object v0, p2

    check-cast v0, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    .line 431
    const/4 v3, 0x1

    if-eqz p1, :cond_3a

    iget-object v4, p3, Lcom/focus/launcher/WidgetPickerActivity$WidgetItem;->packageName:Ljava/lang/String;

    iget-object v5, p0, Lcom/focus/launcher/WidgetPickerActivity$WidgetAdapter;->this$0:Lcom/focus/launcher/WidgetPickerActivity;

    # getter for: Lcom/focus/launcher/WidgetPickerActivity;->shown:Ljava/util/ArrayList;
    invoke-static {v5}, Lcom/focus/launcher/WidgetPickerActivity;->access$300(Lcom/focus/launcher/WidgetPickerActivity;)Ljava/util/ArrayList;

    move-result-object v5

    sub-int/2addr p1, v3

    invoke-virtual {v5, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/focus/launcher/WidgetPickerActivity$WidgetItem;

    iget-object p1, p1, Lcom/focus/launcher/WidgetPickerActivity$WidgetItem;->packageName:Ljava/lang/String;

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_38

    goto :goto_3a

    :cond_38
    move p1, v1

    goto :goto_3b

    :cond_3a
    :goto_3a
    move p1, v3

    .line 432
    :goto_3b
    const/16 v4, 0x8

    if-eqz p1, :cond_41

    move v5, v1

    goto :goto_42

    :cond_41
    move v5, v4

    :goto_42
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 433
    if-eqz p1, :cond_72

    .line 434
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 435
    iget-object v5, p3, Lcom/focus/launcher/WidgetPickerActivity$WidgetItem;->icon:Landroid/graphics/drawable/Drawable;

    if-eqz v5, :cond_5a

    .line 436
    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 437
    iget-object v4, p3, Lcom/focus/launcher/WidgetPickerActivity$WidgetItem;->icon:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1, v4}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_5d

    .line 439
    :cond_5a
    invoke-virtual {p1, v4}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 441
    :goto_5d
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 442
    iget-object v2, p3, Lcom/focus/launcher/WidgetPickerActivity$WidgetItem;->appLabel:Ljava/lang/String;

    iget-object v4, p0, Lcom/focus/launcher/WidgetPickerActivity$WidgetAdapter;->this$0:Lcom/focus/launcher/WidgetPickerActivity;

    invoke-static {v4}, Lcom/focus/launcher/LocaleHelper;->locale(Landroid/content/Context;)Ljava/util/Locale;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 444
    :cond_72
    invoke-virtual {v0, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    .line 445
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 446
    iget-object v1, p3, Lcom/focus/launcher/WidgetPickerActivity$WidgetItem;->widgetLabel:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 447
    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 448
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p3, Lcom/focus/launcher/WidgetPickerActivity$WidgetItem;->cellsWidth:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u00d7 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget p3, p3, Lcom/focus/launcher/WidgetPickerActivity$WidgetItem;->cellsHeight:I

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 449
    return-object p2
.end method
