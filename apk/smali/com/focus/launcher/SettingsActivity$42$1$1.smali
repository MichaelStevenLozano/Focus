.class Lcom/focus/launcher/SettingsActivity$42$1$1;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/focus/launcher/SettingsActivity$42$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/focus/launcher/SettingsActivity$42$1;

.field final synthetic val$found:Ljava/util/List;

.field final synthetic val$message:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/focus/launcher/SettingsActivity$42$1;Ljava/lang/String;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 553
    iput-object p1, p0, Lcom/focus/launcher/SettingsActivity$42$1$1;->this$2:Lcom/focus/launcher/SettingsActivity$42$1;

    iput-object p2, p0, Lcom/focus/launcher/SettingsActivity$42$1$1;->val$message:Ljava/lang/String;

    iput-object p3, p0, Lcom/focus/launcher/SettingsActivity$42$1$1;->val$found:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 556
    iget-object v0, p0, Lcom/focus/launcher/SettingsActivity$42$1$1;->this$2:Lcom/focus/launcher/SettingsActivity$42$1;

    iget-object v0, v0, Lcom/focus/launcher/SettingsActivity$42$1;->this$1:Lcom/focus/launcher/SettingsActivity$42;

    iget-object v0, v0, Lcom/focus/launcher/SettingsActivity$42;->val$dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 557
    return-void

    .line 559
    :cond_0
    iget-object v0, p0, Lcom/focus/launcher/SettingsActivity$42$1$1;->this$2:Lcom/focus/launcher/SettingsActivity$42$1;

    iget-object v0, v0, Lcom/focus/launcher/SettingsActivity$42$1;->this$1:Lcom/focus/launcher/SettingsActivity$42;

    iget-object v0, v0, Lcom/focus/launcher/SettingsActivity$42;->val$results:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 560
    iget-object v0, p0, Lcom/focus/launcher/SettingsActivity$42$1$1;->val$message:Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 561
    iget-object v0, p0, Lcom/focus/launcher/SettingsActivity$42$1$1;->this$2:Lcom/focus/launcher/SettingsActivity$42$1;

    iget-object v0, v0, Lcom/focus/launcher/SettingsActivity$42$1;->this$1:Lcom/focus/launcher/SettingsActivity$42;

    iget-object v0, v0, Lcom/focus/launcher/SettingsActivity$42;->val$status:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/focus/launcher/SettingsActivity$42$1$1;->this$2:Lcom/focus/launcher/SettingsActivity$42$1;

    iget-object v2, v2, Lcom/focus/launcher/SettingsActivity$42$1;->this$1:Lcom/focus/launcher/SettingsActivity$42;

    iget-object v2, v2, Lcom/focus/launcher/SettingsActivity$42;->this$0:Lcom/focus/launcher/SettingsActivity;

    iget-object v3, p0, Lcom/focus/launcher/SettingsActivity$42$1$1;->val$message:Ljava/lang/String;

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const v4, 0x7f0900b8

    invoke-virtual {v2, v4, v3}, Lcom/focus/launcher/SettingsActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 562
    iget-object v0, p0, Lcom/focus/launcher/SettingsActivity$42$1$1;->this$2:Lcom/focus/launcher/SettingsActivity$42$1;

    iget-object v0, v0, Lcom/focus/launcher/SettingsActivity$42$1;->this$1:Lcom/focus/launcher/SettingsActivity$42;

    iget-object v0, v0, Lcom/focus/launcher/SettingsActivity$42;->val$status:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 563
    return-void

    .line 565
    :cond_1
    iget-object v0, p0, Lcom/focus/launcher/SettingsActivity$42$1$1;->val$found:Ljava/util/List;

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/focus/launcher/SettingsActivity$42$1$1;->val$found:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    goto/16 :goto_3

    .line 570
    :cond_2
    iget-object v0, p0, Lcom/focus/launcher/SettingsActivity$42$1$1;->this$2:Lcom/focus/launcher/SettingsActivity$42$1;

    iget-object v0, v0, Lcom/focus/launcher/SettingsActivity$42$1;->this$1:Lcom/focus/launcher/SettingsActivity$42;

    iget-object v0, v0, Lcom/focus/launcher/SettingsActivity$42;->val$status:Landroid/widget/TextView;

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 571
    iget-object v0, p0, Lcom/focus/launcher/SettingsActivity$42$1$1;->val$found:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/focus/launcher/WeatherClient$Place;

    .line 572
    iget-object v4, p0, Lcom/focus/launcher/SettingsActivity$42$1$1;->this$2:Lcom/focus/launcher/SettingsActivity$42$1;

    iget-object v4, v4, Lcom/focus/launcher/SettingsActivity$42$1;->this$1:Lcom/focus/launcher/SettingsActivity$42;

    iget-object v4, v4, Lcom/focus/launcher/SettingsActivity$42;->this$0:Lcom/focus/launcher/SettingsActivity;

    invoke-virtual {v4}, Lcom/focus/launcher/SettingsActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v4

    iget-object v5, p0, Lcom/focus/launcher/SettingsActivity$42$1$1;->this$2:Lcom/focus/launcher/SettingsActivity$42$1;

    iget-object v5, v5, Lcom/focus/launcher/SettingsActivity$42$1;->this$1:Lcom/focus/launcher/SettingsActivity$42;

    iget-object v5, v5, Lcom/focus/launcher/SettingsActivity$42;->val$results:Landroid/widget/LinearLayout;

    const v6, 0x7f050016

    invoke-virtual {v4, v6, v5, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v4

    .line 573
    const v5, 0x7f0d006f

    invoke-virtual {v4, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    .line 574
    const v6, 0x7f0d0070

    invoke-virtual {v4, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    .line 575
    iget-object v7, p0, Lcom/focus/launcher/SettingsActivity$42$1$1;->this$2:Lcom/focus/launcher/SettingsActivity$42$1;

    iget-object v7, v7, Lcom/focus/launcher/SettingsActivity$42$1;->this$1:Lcom/focus/launcher/SettingsActivity$42;

    iget-object v7, v7, Lcom/focus/launcher/SettingsActivity$42;->this$0:Lcom/focus/launcher/SettingsActivity;

    invoke-static {v7}, Lcom/focus/launcher/Ui;->appTypeface(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 576
    iget-object v7, p0, Lcom/focus/launcher/SettingsActivity$42$1$1;->this$2:Lcom/focus/launcher/SettingsActivity$42$1;

    iget-object v7, v7, Lcom/focus/launcher/SettingsActivity$42$1;->this$1:Lcom/focus/launcher/SettingsActivity$42;

    iget-object v7, v7, Lcom/focus/launcher/SettingsActivity$42;->this$0:Lcom/focus/launcher/SettingsActivity;

    invoke-static {v7}, Lcom/focus/launcher/Ui;->regular(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 577
    iget-object v7, v3, Lcom/focus/launcher/WeatherClient$Place;->name:Ljava/lang/String;

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 578
    iget-object v5, v3, Lcom/focus/launcher/WeatherClient$Place;->region:Ljava/lang/String;

    .line 579
    iget-object v7, v3, Lcom/focus/launcher/WeatherClient$Place;->country:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_4

    .line 580
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_3

    iget-object v5, v3, Lcom/focus/launcher/WeatherClient$Place;->country:Ljava/lang/String;

    goto :goto_1

    :cond_3
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, " \u00b7 "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v7, v3, Lcom/focus/launcher/WeatherClient$Place;->country:Ljava/lang/String;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 582
    :cond_4
    :goto_1
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_5

    .line 583
    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_2

    .line 585
    :cond_5
    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 586
    invoke-virtual {v6, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 588
    :goto_2
    new-instance v5, Lcom/focus/launcher/SettingsActivity$42$1$1$1;

    invoke-direct {v5, p0, v3}, Lcom/focus/launcher/SettingsActivity$42$1$1$1;-><init>(Lcom/focus/launcher/SettingsActivity$42$1$1;Lcom/focus/launcher/WeatherClient$Place;)V

    invoke-virtual {v4, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 599
    iget-object v3, p0, Lcom/focus/launcher/SettingsActivity$42$1$1;->this$2:Lcom/focus/launcher/SettingsActivity$42$1;

    iget-object v3, v3, Lcom/focus/launcher/SettingsActivity$42$1;->this$1:Lcom/focus/launcher/SettingsActivity$42;

    iget-object v3, v3, Lcom/focus/launcher/SettingsActivity$42;->val$results:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 600
    goto/16 :goto_0

    .line 601
    :cond_6
    return-void

    .line 566
    :cond_7
    :goto_3
    iget-object v0, p0, Lcom/focus/launcher/SettingsActivity$42$1$1;->this$2:Lcom/focus/launcher/SettingsActivity$42$1;

    iget-object v0, v0, Lcom/focus/launcher/SettingsActivity$42$1;->this$1:Lcom/focus/launcher/SettingsActivity$42;

    iget-object v0, v0, Lcom/focus/launcher/SettingsActivity$42;->val$status:Landroid/widget/TextView;

    const v2, 0x7f090002

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(I)V

    .line 567
    iget-object v0, p0, Lcom/focus/launcher/SettingsActivity$42$1$1;->this$2:Lcom/focus/launcher/SettingsActivity$42$1;

    iget-object v0, v0, Lcom/focus/launcher/SettingsActivity$42$1;->this$1:Lcom/focus/launcher/SettingsActivity$42;

    iget-object v0, v0, Lcom/focus/launcher/SettingsActivity$42;->val$status:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 568
    return-void
.end method
