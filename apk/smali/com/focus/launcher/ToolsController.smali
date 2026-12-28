.class final Lcom/focus/launcher/ToolsController;
.super Ljava/lang/Object;
.source "ToolsController.java"


# instance fields
.field private final activity:Lcom/focus/launcher/LauncherActivity;

.field private final container:Landroid/widget/LinearLayout;

.field private final contents:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private dragCard:Landroid/view/View;

.field private final empty:Landroid/view/View;

.field private final inflater:Landroid/view/LayoutInflater;

.field private final onContentChanged:Ljava/lang/Runnable;

.field private pageShown:Z

.field private final scroll:Landroid/widget/ScrollView;

.field private final tools:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/focus/launcher/Tool;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lcom/focus/launcher/LauncherActivity;Landroid/widget/ScrollView;Landroid/widget/LinearLayout;Landroid/view/View;)V
    .locals 2

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    invoke-static {}, Lcom/focus/launcher/ToolsRegistry;->available()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/focus/launcher/ToolsController;->tools:Ljava/util/List;

    .line 36
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/focus/launcher/ToolsController;->contents:Ljava/util/HashMap;

    .line 42
    iput-object p1, p0, Lcom/focus/launcher/ToolsController;->activity:Lcom/focus/launcher/LauncherActivity;

    .line 43
    iput-object p2, p0, Lcom/focus/launcher/ToolsController;->scroll:Landroid/widget/ScrollView;

    .line 44
    iput-object p3, p0, Lcom/focus/launcher/ToolsController;->container:Landroid/widget/LinearLayout;

    .line 45
    iput-object p4, p0, Lcom/focus/launcher/ToolsController;->empty:Landroid/view/View;

    .line 46
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    iput-object p2, p0, Lcom/focus/launcher/ToolsController;->inflater:Landroid/view/LayoutInflater;

    .line 47
    new-instance p2, Landroid/animation/LayoutTransition;

    invoke-direct {p2}, Landroid/animation/LayoutTransition;-><init>()V

    .line 48
    const-wide/16 v0, 0xa0

    invoke-virtual {p2, v0, v1}, Landroid/animation/LayoutTransition;->setDuration(J)V

    .line 49
    const/4 p4, 0x2

    invoke-virtual {p2, p4}, Landroid/animation/LayoutTransition;->disableTransitionType(I)V

    .line 50
    const/4 p4, 0x3

    invoke-virtual {p2, p4}, Landroid/animation/LayoutTransition;->disableTransitionType(I)V

    .line 51
    const/4 p4, 0x4

    invoke-virtual {p2, p4}, Landroid/animation/LayoutTransition;->enableTransitionType(I)V

    .line 52
    invoke-virtual {p3, p2}, Landroid/widget/LinearLayout;->setLayoutTransition(Landroid/animation/LayoutTransition;)V

    .line 53
    new-instance p2, Lcom/focus/launcher/ToolsController$1;

    invoke-direct {p2, p0, p1}, Lcom/focus/launcher/ToolsController$1;-><init>(Lcom/focus/launcher/ToolsController;Lcom/focus/launcher/LauncherActivity;)V

    iput-object p2, p0, Lcom/focus/launcher/ToolsController;->onContentChanged:Ljava/lang/Runnable;

    .line 60
    new-instance p1, Lcom/focus/launcher/ToolsController$2;

    invoke-direct {p1, p0}, Lcom/focus/launcher/ToolsController$2;-><init>(Lcom/focus/launcher/ToolsController;)V

    invoke-virtual {p3, p1}, Landroid/widget/LinearLayout;->setOnDragListener(Landroid/view/View$OnDragListener;)V

    .line 80
    return-void
.end method

.method static synthetic access$000(Lcom/focus/launcher/ToolsController;F)V
    .locals 0

    .line 28
    invoke-direct {p0, p1}, Lcom/focus/launcher/ToolsController;->moveDragCard(F)V

    return-void
.end method

.method static synthetic access$100(Lcom/focus/launcher/ToolsController;F)V
    .locals 0

    .line 28
    invoke-direct {p0, p1}, Lcom/focus/launcher/ToolsController;->autoScroll(F)V

    return-void
.end method

.method static synthetic access$200(Lcom/focus/launcher/ToolsController;)Landroid/view/View;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/focus/launcher/ToolsController;->dragCard:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$202(Lcom/focus/launcher/ToolsController;Landroid/view/View;)Landroid/view/View;
    .locals 0

    .line 28
    iput-object p1, p0, Lcom/focus/launcher/ToolsController;->dragCard:Landroid/view/View;

    return-object p1
.end method

.method static synthetic access$300(Lcom/focus/launcher/ToolsController;)V
    .locals 0

    .line 28
    invoke-direct {p0}, Lcom/focus/launcher/ToolsController;->persistOrder()V

    return-void
.end method

.method static synthetic access$400(Lcom/focus/launcher/ToolsController;Landroid/view/View;)V
    .locals 0

    .line 28
    invoke-direct {p0, p1}, Lcom/focus/launcher/ToolsController;->startDrag(Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$500(Lcom/focus/launcher/ToolsController;Lcom/focus/launcher/Tool;)V
    .locals 0

    .line 28
    invoke-direct {p0, p1}, Lcom/focus/launcher/ToolsController;->showToolMenu(Lcom/focus/launcher/Tool;)V

    return-void
.end method

.method static synthetic access$600(Lcom/focus/launcher/ToolsController;)Lcom/focus/launcher/LauncherActivity;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/focus/launcher/ToolsController;->activity:Lcom/focus/launcher/LauncherActivity;

    return-object p0
.end method

.method static synthetic access$700(Lcom/focus/launcher/ToolsController;)Ljava/lang/Runnable;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/focus/launcher/ToolsController;->onContentChanged:Ljava/lang/Runnable;

    return-object p0
.end method

.method private addCard(Lcom/focus/launcher/Tool;)V
    .locals 5

    .line 158
    iget-object v0, p0, Lcom/focus/launcher/ToolsController;->contents:Ljava/util/HashMap;

    invoke-interface {p1}, Lcom/focus/launcher/Tool;->id()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 159
    if-nez v0, :cond_0

    .line 160
    iget-object v0, p0, Lcom/focus/launcher/ToolsController;->activity:Lcom/focus/launcher/LauncherActivity;

    iget-object v1, p0, Lcom/focus/launcher/ToolsController;->inflater:Landroid/view/LayoutInflater;

    iget-object v2, p0, Lcom/focus/launcher/ToolsController;->container:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/focus/launcher/ToolsController;->onContentChanged:Ljava/lang/Runnable;

    invoke-interface {p1, v0, v1, v2, v3}, Lcom/focus/launcher/Tool;->createContent(Landroid/app/Activity;Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v0

    .line 161
    iget-object v1, p0, Lcom/focus/launcher/ToolsController;->contents:Ljava/util/HashMap;

    invoke-interface {p1}, Lcom/focus/launcher/Tool;->id()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 163
    :cond_0
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 164
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 166
    :cond_1
    invoke-interface {p1}, Lcom/focus/launcher/Tool;->id()Ljava/lang/String;

    move-result-object v1

    const-string v2, "widgets"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_widgets_card

    iget-object v1, p0, Lcom/focus/launcher/ToolsController;->container:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void

    :cond_widgets_card
    iget-object v1, p0, Lcom/focus/launcher/ToolsController;->inflater:Landroid/view/LayoutInflater;

    iget-object v2, p0, Lcom/focus/launcher/ToolsController;->container:Landroid/widget/LinearLayout;

    const/4 v3, 0x0

    const v4, 0x7f050007

    invoke-virtual {v1, v4, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v1

    .line 167
    invoke-interface {p1}, Lcom/focus/launcher/Tool;->id()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 168
    const v2, 0x7f0d0022

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 169
    iget-object v3, p0, Lcom/focus/launcher/ToolsController;->activity:Lcom/focus/launcher/LauncherActivity;

    invoke-static {v3}, Lcom/focus/launcher/Ui;->medium(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 170
    iget-object v3, p0, Lcom/focus/launcher/ToolsController;->activity:Lcom/focus/launcher/LauncherActivity;

    invoke-interface {p1, v3}, Lcom/focus/launcher/Tool;->title(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 171
    const v2, 0x7f0d0023

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 172
    iget-object v3, p0, Lcom/focus/launcher/ToolsController;->activity:Lcom/focus/launcher/LauncherActivity;

    invoke-static {v3}, Lcom/focus/launcher/Ui;->regular(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 173
    invoke-direct {p0, v2, p1}, Lcom/focus/launcher/ToolsController;->applyBadge(Landroid/widget/TextView;Lcom/focus/launcher/Tool;)V

    .line 174
    const v2, 0x7f0d0076

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/focus/launcher/ToolsController;->activity:Lcom/focus/launcher/LauncherActivity;

    invoke-static {v3}, Lcom/focus/launcher/Ui;->regular(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    iget-object v3, p0, Lcom/focus/launcher/ToolsController;->activity:Lcom/focus/launcher/LauncherActivity;

    invoke-interface {p1, v3}, Lcom/focus/launcher/Tool;->description(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 175
    const v2, 0x7f0d0026

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/FrameLayout;

    invoke-virtual {v2, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 175
    const v0, 0x7f0d0024

    invoke-virtual {v1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v2, Lcom/focus/launcher/ToolsController$3;

    invoke-direct {v2, p0, v1}, Lcom/focus/launcher/ToolsController$3;-><init>(Lcom/focus/launcher/ToolsController;Landroid/view/View;)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 181
    const v0, 0x7f0d0077

    invoke-virtual {v1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v2, Lcom/focus/launcher/ToolsController$3;

    invoke-direct {v2, p0, v1}, Lcom/focus/launcher/ToolsController$3;-><init>(Lcom/focus/launcher/ToolsController;Landroid/view/View;)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 182
    const v0, 0x7f0d0025

    invoke-virtual {v1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v2, Lcom/focus/launcher/ToolsController$4;

    invoke-direct {v2, p0, p1}, Lcom/focus/launcher/ToolsController$4;-><init>(Lcom/focus/launcher/ToolsController;Lcom/focus/launcher/Tool;)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 188
    iget-object p1, p0, Lcom/focus/launcher/ToolsController;->container:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 189
    return-void
.end method

.method private applyBadge(Landroid/widget/TextView;Lcom/focus/launcher/Tool;)V
    .locals 1

    .line 192
    iget-object v0, p0, Lcom/focus/launcher/ToolsController;->activity:Lcom/focus/launcher/LauncherActivity;

    invoke-interface {p2, v0}, Lcom/focus/launcher/Tool;->badge(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p2

    .line 193
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 194
    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    .line 196
    :cond_0
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 197
    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 199
    :goto_0
    return-void
.end method

.method private autoScroll(F)V
    .locals 6

    .line 234
    iget-object v0, p0, Lcom/focus/launcher/ToolsController;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v0}, Landroid/widget/ScrollView;->getScrollY()I

    move-result v0

    .line 235
    iget-object v1, p0, Lcom/focus/launcher/ToolsController;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v1}, Landroid/widget/ScrollView;->getHeight()I

    move-result v1

    .line 236
    iget-object v2, p0, Lcom/focus/launcher/ToolsController;->activity:Lcom/focus/launcher/LauncherActivity;

    const/high16 v3, 0x42900000    # 72.0f

    invoke-static {v2, v3}, Lcom/focus/launcher/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    .line 237
    iget-object v3, p0, Lcom/focus/launcher/ToolsController;->activity:Lcom/focus/launcher/LauncherActivity;

    const/high16 v4, 0x41400000    # 12.0f

    invoke-static {v3, v4}, Lcom/focus/launcher/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    .line 238
    add-int v4, v0, v2

    int-to-float v4, v4

    cmpg-float v4, p1, v4

    const/4 v5, 0x0

    if-gez v4, :cond_0

    .line 239
    iget-object p1, p0, Lcom/focus/launcher/ToolsController;->scroll:Landroid/widget/ScrollView;

    neg-int v0, v3

    invoke-virtual {p1, v5, v0}, Landroid/widget/ScrollView;->scrollBy(II)V

    goto :goto_0

    .line 240
    :cond_0
    add-int/2addr v0, v1

    sub-int/2addr v0, v2

    int-to-float v0, v0

    cmpl-float p1, p1, v0

    if-lez p1, :cond_1

    .line 241
    iget-object p1, p0, Lcom/focus/launcher/ToolsController;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {p1, v5, v3}, Landroid/widget/ScrollView;->scrollBy(II)V

    .line 243
    :cond_1
    :goto_0
    return-void
.end method

.method private findTool(Ljava/lang/String;)Lcom/focus/launcher/Tool;
    .locals 3

    .line 149
    iget-object v0, p0, Lcom/focus/launcher/ToolsController;->tools:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/focus/launcher/Tool;

    .line 150
    invoke-interface {v1}, Lcom/focus/launcher/Tool;->id()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 151
    return-object v1

    .line 153
    :cond_0
    goto :goto_0

    .line 154
    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method private moveDragCard(F)V
    .locals 5

    .line 211
    iget-object v0, p0, Lcom/focus/launcher/ToolsController;->dragCard:Landroid/view/View;

    if-nez v0, :cond_0

    .line 212
    return-void

    .line 214
    :cond_0
    nop

    .line 215
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v2, p0, Lcom/focus/launcher/ToolsController;->container:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    if-ge v0, v2, :cond_3

    .line 216
    iget-object v2, p0, Lcom/focus/launcher/ToolsController;->container:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 217
    iget-object v3, p0, Lcom/focus/launcher/ToolsController;->dragCard:Landroid/view/View;

    if-ne v2, v3, :cond_1

    .line 218
    goto :goto_1

    .line 220
    :cond_1
    invoke-virtual {v2}, Landroid/view/View;->getY()F

    move-result v3

    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v2, v4

    add-float/2addr v3, v2

    .line 221
    cmpg-float v2, p1, v3

    if-gez v2, :cond_2

    .line 222
    goto :goto_2

    .line 224
    :cond_2
    add-int/lit8 v1, v1, 0x1

    .line 215
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 226
    :cond_3
    :goto_2
    iget-object p1, p0, Lcom/focus/launcher/ToolsController;->container:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/focus/launcher/ToolsController;->dragCard:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->indexOfChild(Landroid/view/View;)I

    move-result p1

    .line 227
    if-eq v1, p1, :cond_4

    .line 228
    iget-object p1, p0, Lcom/focus/launcher/ToolsController;->container:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/focus/launcher/ToolsController;->dragCard:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    .line 229
    iget-object p1, p0, Lcom/focus/launcher/ToolsController;->container:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/focus/launcher/ToolsController;->dragCard:Landroid/view/View;

    iget-object v2, p0, Lcom/focus/launcher/ToolsController;->container:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V

    .line 231
    :cond_4
    return-void
.end method

.method private persistOrder()V
    .locals 3

    .line 246
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 247
    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Lcom/focus/launcher/ToolsController;->container:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 248
    iget-object v2, p0, Lcom/focus/launcher/ToolsController;->container:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    .line 249
    if-eqz v2, :cond_0

    .line 250
    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 247
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 253
    :cond_1
    iget-object v1, p0, Lcom/focus/launcher/ToolsController;->activity:Lcom/focus/launcher/LauncherActivity;

    invoke-static {v1, v0}, Lcom/focus/launcher/ToolsStore;->setOrder(Landroid/content/Context;Ljava/util/List;)V

    .line 254
    invoke-virtual {p0}, Lcom/focus/launcher/ToolsController;->refreshBadges()V

    .line 255
    return-void
.end method

.method private showToolMenu(Lcom/focus/launcher/Tool;)V
    .locals 7

    .line 258
    new-instance v0, Landroid/app/Dialog;

    iget-object v1, p0, Lcom/focus/launcher/ToolsController;->activity:Lcom/focus/launcher/LauncherActivity;

    const v2, 0x7f0c0002

    invoke-direct {v0, v1, v2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 259
    const v1, 0x7f05000e

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setContentView(I)V

    .line 260
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    .line 261
    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 262
    new-instance v3, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v3, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v1, v3}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 264
    :cond_0
    const v1, 0x7f0d0042

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 265
    iget-object v3, p0, Lcom/focus/launcher/ToolsController;->activity:Lcom/focus/launcher/LauncherActivity;

    invoke-static {v3}, Lcom/focus/launcher/Ui;->regular(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 266
    iget-object v3, p0, Lcom/focus/launcher/ToolsController;->activity:Lcom/focus/launcher/LauncherActivity;

    invoke-interface {p1, v3}, Lcom/focus/launcher/Tool;->title(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 267
    const v1, 0x7f0d0043

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 268
    const v3, 0x7f0d0044

    invoke-virtual {v0, v3}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 269
    const v4, 0x7f0d0045

    invoke-virtual {v0, v4}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    .line 270
    const v5, 0x7f0d0046

    invoke-virtual {v0, v5}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    .line 271
    iget-object v6, p0, Lcom/focus/launcher/ToolsController;->activity:Lcom/focus/launcher/LauncherActivity;

    invoke-static {v6}, Lcom/focus/launcher/Ui;->appTypeface(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v6

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 272
    iget-object v6, p0, Lcom/focus/launcher/ToolsController;->activity:Lcom/focus/launcher/LauncherActivity;

    invoke-static {v6}, Lcom/focus/launcher/Ui;->appTypeface(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 273
    iget-object v6, p0, Lcom/focus/launcher/ToolsController;->activity:Lcom/focus/launcher/LauncherActivity;

    invoke-static {v6}, Lcom/focus/launcher/Ui;->appTypeface(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 274
    iget-object v6, p0, Lcom/focus/launcher/ToolsController;->activity:Lcom/focus/launcher/LauncherActivity;

    invoke-static {v6}, Lcom/focus/launcher/Ui;->appTypeface(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 275
    invoke-interface {p1}, Lcom/focus/launcher/Tool;->hasSettings()Z

    move-result v6

    if-eqz v6, :cond_1

    goto :goto_0

    :cond_1
    const/16 v2, 0x8

    :goto_0
    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 276
    const v2, -0x1f7a7b

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 278
    new-instance v2, Lcom/focus/launcher/ToolsController$5;

    invoke-direct {v2, p0, v0, p1}, Lcom/focus/launcher/ToolsController$5;-><init>(Lcom/focus/launcher/ToolsController;Landroid/app/Dialog;Lcom/focus/launcher/Tool;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 286
    new-instance v1, Lcom/focus/launcher/ToolsController$6;

    invoke-direct {v1, p0, v0, p1}, Lcom/focus/launcher/ToolsController$6;-><init>(Lcom/focus/launcher/ToolsController;Landroid/app/Dialog;Lcom/focus/launcher/Tool;)V

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 294
    new-instance v1, Lcom/focus/launcher/ToolsController$7;

    invoke-direct {v1, p0, v0, p1}, Lcom/focus/launcher/ToolsController$7;-><init>(Lcom/focus/launcher/ToolsController;Landroid/app/Dialog;Lcom/focus/launcher/Tool;)V

    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 301
    new-instance v1, Lcom/focus/launcher/ToolsController$8;

    invoke-direct {v1, p0, v0, p1}, Lcom/focus/launcher/ToolsController$8;-><init>(Lcom/focus/launcher/ToolsController;Landroid/app/Dialog;Lcom/focus/launcher/Tool;)V

    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 310
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    .line 311
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    .line 312
    if-eqz p1, :cond_2

    .line 313
    const/4 v0, -0x1

    const/4 v1, -0x2

    invoke-virtual {p1, v0, v1}, Landroid/view/Window;->setLayout(II)V

    .line 314
    const/16 v0, 0x50

    invoke-virtual {p1, v0}, Landroid/view/Window;->setGravity(I)V

    .line 315
    invoke-virtual {p1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 316
    const v1, 0x3f0ccccd    # 0.55f

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->dimAmount:F

    .line 317
    invoke-virtual {p1, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 318
    const/4 v0, 0x2

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    .line 320
    :cond_2
    return-void
.end method

.method private startDrag(Landroid/view/View;)V
    .locals 3

    .line 202
    iput-object p1, p0, Lcom/focus/launcher/ToolsController;->dragCard:Landroid/view/View;

    .line 203
    const v0, 0x3e99999a    # 0.3f

    invoke-virtual {p1, v0}, Landroid/view/View;->setAlpha(F)V

    .line 204
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "tool"

    invoke-static {v1, v0}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v0

    .line 205
    new-instance v1, Landroid/view/View$DragShadowBuilder;

    invoke-direct {v1, p1}, Landroid/view/View$DragShadowBuilder;-><init>(Landroid/view/View;)V

    .line 206
    const/4 v2, 0x0

    invoke-virtual {p1, v0, v1, p1, v2}, Landroid/view/View;->startDrag(Landroid/content/ClipData;Landroid/view/View$DragShadowBuilder;Ljava/lang/Object;I)Z

    .line 207
    iget-object v0, p0, Lcom/focus/launcher/ToolsController;->activity:Lcom/focus/launcher/LauncherActivity;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Lcom/focus/launcher/LauncherActivity;->haptic(Landroid/view/View;Z)V

    .line 208
    return-void
.end method


# virtual methods
.method onPageHidden()V
    .locals 2

    .line 128
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/focus/launcher/ToolsController;->pageShown:Z

    .line 129
    iget-object v0, p0, Lcom/focus/launcher/ToolsController;->tools:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/focus/launcher/Tool;

    .line 130
    invoke-interface {v1}, Lcom/focus/launcher/Tool;->onHidden()V

    .line 131
    goto :goto_0

    .line 132
    :cond_0
    return-void
.end method

.method onPageShown()V
    .locals 2

    .line 120
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/focus/launcher/ToolsController;->pageShown:Z

    .line 121
    iget-object v0, p0, Lcom/focus/launcher/ToolsController;->tools:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/focus/launcher/Tool;

    .line 122
    invoke-interface {v1}, Lcom/focus/launcher/Tool;->onShown()V

    .line 123
    goto :goto_0

    .line 124
    :cond_0
    invoke-virtual {p0}, Lcom/focus/launcher/ToolsController;->refreshBadges()V

    .line 125
    return-void
.end method

.method rebuild()V
    .locals 5

    .line 83
    iget-object v0, p0, Lcom/focus/launcher/ToolsController;->container:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 84
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 85
    iget-object v1, p0, Lcom/focus/launcher/ToolsController;->tools:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/focus/launcher/Tool;

    .line 86
    invoke-interface {v2}, Lcom/focus/launcher/Tool;->id()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 87
    goto :goto_0

    .line 88
    :cond_0
    iget-object v1, p0, Lcom/focus/launcher/ToolsController;->activity:Lcom/focus/launcher/LauncherActivity;

    invoke-static {v1}, Lcom/focus/launcher/ToolsStore;->enabledOrder(Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    .line 89
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 90
    invoke-virtual {v0, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/focus/launcher/Tool;

    .line 91
    if-eqz v3, :cond_1

    .line 92
    invoke-direct {p0, v3}, Lcom/focus/launcher/ToolsController;->addCard(Lcom/focus/launcher/Tool;)V

    .line 94
    :cond_1
    goto :goto_1

    .line 95
    :cond_2
    iget-object v2, p0, Lcom/focus/launcher/ToolsController;->tools:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/focus/launcher/Tool;

    .line 96
    invoke-interface {v3}, Lcom/focus/launcher/Tool;->id()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    .line 97
    invoke-interface {v3}, Lcom/focus/launcher/Tool;->onHidden()V

    .line 99
    :cond_3
    goto :goto_2

    .line 100
    :cond_4
    iget-object v2, p0, Lcom/focus/launcher/ToolsController;->empty:Landroid/view/View;

    iget-object v3, p0, Lcom/focus/launcher/ToolsController;->container:Landroid/widget/LinearLayout;

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v3

    if-nez v3, :cond_5

    const/4 v3, 0x0

    goto :goto_3

    :cond_5
    const/16 v3, 0x8

    :goto_3
    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    .line 101
    iget-boolean v2, p0, Lcom/focus/launcher/ToolsController;->pageShown:Z

    if-eqz v2, :cond_7

    .line 102
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_4
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 103
    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/focus/launcher/Tool;

    .line 104
    if-eqz v2, :cond_6

    .line 105
    invoke-interface {v2}, Lcom/focus/launcher/Tool;->onShown()V

    .line 107
    :cond_6
    goto :goto_4

    .line 109
    :cond_7
    invoke-virtual {p0}, Lcom/focus/launcher/ToolsController;->refreshBadges()V

    .line 110
    return-void
.end method

.method refreshBadges()V
    .locals 4

    .line 135
    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/focus/launcher/ToolsController;->container:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 136
    iget-object v1, p0, Lcom/focus/launcher/ToolsController;->container:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 137
    invoke-virtual {v1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    .line 138
    if-nez v2, :cond_0

    .line 139
    goto :goto_1

    .line 141
    :cond_0
    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/focus/launcher/ToolsController;->findTool(Ljava/lang/String;)Lcom/focus/launcher/Tool;

    move-result-object v2

    .line 142
    if-eqz v2, :cond_1

    .line 143
    const v3, 0x7f0d0023

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    invoke-direct {p0, v1, v2}, Lcom/focus/launcher/ToolsController;->applyBadge(Landroid/widget/TextView;Lcom/focus/launcher/Tool;)V

    .line 135
    :cond_1
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 146
    :cond_2
    return-void
.end method

.method refreshTools()V
    .locals 2

    .line 113
    iget-object v0, p0, Lcom/focus/launcher/ToolsController;->tools:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/focus/launcher/Tool;

    .line 114
    invoke-interface {v1}, Lcom/focus/launcher/Tool;->refresh()V

    .line 115
    goto :goto_0

    .line 116
    :cond_0
    invoke-virtual {p0}, Lcom/focus/launcher/ToolsController;->refreshBadges()V

    .line 117
    return-void
.end method

.method showManage()V
    .locals 9

    .line 323
    new-instance v0, Landroid/app/Dialog;

    iget-object v1, p0, Lcom/focus/launcher/ToolsController;->activity:Lcom/focus/launcher/LauncherActivity;

    const v2, 0x7f0c0002

    invoke-direct {v0, v1, v2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 324
    const v1, 0x7f05000f

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setContentView(I)V

    .line 325
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    .line 326
    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 327
    new-instance v3, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v3, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v1, v3}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 329
    :cond_0
    const v1, 0x7f0d0047

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 330
    iget-object v3, p0, Lcom/focus/launcher/ToolsController;->activity:Lcom/focus/launcher/LauncherActivity;

    invoke-static {v3}, Lcom/focus/launcher/Ui;->regular(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 331
    const v1, 0x7f0d0048

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    .line 332
    iget-object v3, p0, Lcom/focus/launcher/ToolsController;->tools:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/focus/launcher/Tool;

    .line 333
    iget-object v5, p0, Lcom/focus/launcher/ToolsController;->inflater:Landroid/view/LayoutInflater;

    const v6, 0x7f050017

    invoke-virtual {v5, v6, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v5

    .line 334
    const v6, 0x7f0d006f

    invoke-virtual {v5, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    .line 335
    iget-object v7, p0, Lcom/focus/launcher/ToolsController;->activity:Lcom/focus/launcher/LauncherActivity;

    invoke-static {v7}, Lcom/focus/launcher/Ui;->appTypeface(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 336
    iget-object v7, p0, Lcom/focus/launcher/ToolsController;->activity:Lcom/focus/launcher/LauncherActivity;

    invoke-interface {v4, v7}, Lcom/focus/launcher/Tool;->title(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 337
    const v6, 0x7f0d0070

    invoke-virtual {v5, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    .line 338
    iget-object v7, p0, Lcom/focus/launcher/ToolsController;->activity:Lcom/focus/launcher/LauncherActivity;

    invoke-static {v7}, Lcom/focus/launcher/Ui;->regular(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 339
    iget-object v7, p0, Lcom/focus/launcher/ToolsController;->activity:Lcom/focus/launcher/LauncherActivity;

    invoke-interface {v4, v7}, Lcom/focus/launcher/Tool;->description(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 340
    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 341
    const v6, 0x7f0d0071

    invoke-virtual {v5, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/Switch;

    .line 342
    iget-object v7, p0, Lcom/focus/launcher/ToolsController;->activity:Lcom/focus/launcher/LauncherActivity;

    invoke-interface {v4}, Lcom/focus/launcher/Tool;->id()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lcom/focus/launcher/ToolsStore;->isEnabled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v7

    invoke-virtual {v6, v7}, Landroid/widget/Switch;->setChecked(Z)V

    .line 343
    invoke-virtual {v6}, Landroid/widget/Switch;->getThumbDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v7

    iget-object v8, p0, Lcom/focus/launcher/ToolsController;->activity:Lcom/focus/launcher/LauncherActivity;

    invoke-static {v8}, Lcom/focus/launcher/Ui;->accent(Landroid/content/Context;)I

    move-result v8

    invoke-virtual {v7, v8}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 344
    invoke-virtual {v6}, Landroid/widget/Switch;->getTrackDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v7

    const v8, 0x33ffffff

    invoke-virtual {v7, v8}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 345
    new-instance v7, Lcom/focus/launcher/ToolsController$9;

    invoke-direct {v7, p0, v4}, Lcom/focus/launcher/ToolsController$9;-><init>(Lcom/focus/launcher/ToolsController;Lcom/focus/launcher/Tool;)V

    invoke-virtual {v6, v7}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 352
    new-instance v4, Lcom/focus/launcher/ToolsController$10;

    invoke-direct {v4, p0, v6}, Lcom/focus/launcher/ToolsController$10;-><init>(Lcom/focus/launcher/ToolsController;Landroid/widget/Switch;)V

    invoke-virtual {v5, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 358
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 359
    goto/16 :goto_0

    .line 360
    :cond_1
    const v1, 0x7f0d0049

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 361
    iget-object v2, p0, Lcom/focus/launcher/ToolsController;->activity:Lcom/focus/launcher/LauncherActivity;

    invoke-static {v2}, Lcom/focus/launcher/Ui;->appTypeface(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 362
    iget-object v2, p0, Lcom/focus/launcher/ToolsController;->activity:Lcom/focus/launcher/LauncherActivity;

    invoke-static {v2}, Lcom/focus/launcher/Ui;->accent(Landroid/content/Context;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 363
    new-instance v2, Lcom/focus/launcher/ToolsController$11;

    invoke-direct {v2, p0, v0}, Lcom/focus/launcher/ToolsController$11;-><init>(Lcom/focus/launcher/ToolsController;Landroid/app/Dialog;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 369
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    .line 370
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 371
    if-eqz v0, :cond_2

    .line 372
    iget-object v1, p0, Lcom/focus/launcher/ToolsController;->activity:Lcom/focus/launcher/LauncherActivity;

    invoke-virtual {v1}, Lcom/focus/launcher/LauncherActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    .line 373
    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v1, v1

    const v2, 0x3f6b851f    # 0.92f

    mul-float/2addr v1, v2

    float-to-int v1, v1

    const/4 v2, -0x2

    invoke-virtual {v0, v1, v2}, Landroid/view/Window;->setLayout(II)V

    .line 374
    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    .line 375
    const v2, 0x3f19999a    # 0.6f

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->dimAmount:F

    .line 376
    invoke-virtual {v0, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 377
    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 379
    :cond_2
    return-void
.end method
