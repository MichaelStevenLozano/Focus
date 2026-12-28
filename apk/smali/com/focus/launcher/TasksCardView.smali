.class public final Lcom/focus/launcher/TasksCardView;
.super Landroid/widget/LinearLayout;
.source "TasksCardView.java"


# instance fields
.field private final empty:Landroid/widget/TextView;

.field private final inflater:Landroid/view/LayoutInflater;

.field private final input:Landroid/widget/EditText;

.field private onChanged:Ljava/lang/Runnable;

.field private final rows:Landroid/widget/LinearLayout;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 23
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 24
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/focus/launcher/TasksCardView;->setOrientation(I)V

    .line 25
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    iput-object v1, p0, Lcom/focus/launcher/TasksCardView;->inflater:Landroid/view/LayoutInflater;

    .line 26
    iget-object v1, p0, Lcom/focus/launcher/TasksCardView;->inflater:Landroid/view/LayoutInflater;

    const v2, 0x7f050006

    invoke-virtual {v1, v2, p0, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    .line 27
    const v0, 0x7f0d001e

    invoke-virtual {p0, v0}, Lcom/focus/launcher/TasksCardView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/focus/launcher/TasksCardView;->rows:Landroid/widget/LinearLayout;

    .line 28
    const v0, 0x7f0d001f

    invoke-virtual {p0, v0}, Lcom/focus/launcher/TasksCardView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/focus/launcher/TasksCardView;->empty:Landroid/widget/TextView;

    .line 29
    const v0, 0x7f0d0020

    invoke-virtual {p0, v0}, Lcom/focus/launcher/TasksCardView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/focus/launcher/TasksCardView;->input:Landroid/widget/EditText;

    .line 30
    iget-object v0, p0, Lcom/focus/launcher/TasksCardView;->input:Landroid/widget/EditText;

    invoke-static {p1}, Lcom/focus/launcher/Ui;->regular(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;)V

    .line 31
    iget-object v0, p0, Lcom/focus/launcher/TasksCardView;->input:Landroid/widget/EditText;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setRevealOnFocusHint(Z)V

    .line 32
    iget-object v0, p0, Lcom/focus/launcher/TasksCardView;->empty:Landroid/widget/TextView;

    invoke-static {p1}, Lcom/focus/launcher/Ui;->regular(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 33
    const p1, 0x7f0d0021

    invoke-virtual {p0, p1}, Lcom/focus/launcher/TasksCardView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/focus/launcher/TasksCardView$1;

    invoke-direct {v0, p0}, Lcom/focus/launcher/TasksCardView$1;-><init>(Lcom/focus/launcher/TasksCardView;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 39
    iget-object p1, p0, Lcom/focus/launcher/TasksCardView;->input:Landroid/widget/EditText;

    new-instance v0, Lcom/focus/launcher/TasksCardView$2;

    invoke-direct {v0, p0}, Lcom/focus/launcher/TasksCardView$2;-><init>(Lcom/focus/launcher/TasksCardView;)V

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 49
    return-void
.end method

.method static synthetic access$000(Lcom/focus/launcher/TasksCardView;)V
    .locals 0

    .line 14
    invoke-direct {p0}, Lcom/focus/launcher/TasksCardView;->add()V

    return-void
.end method

.method static synthetic access$100(Lcom/focus/launcher/TasksCardView;)V
    .locals 0

    .line 14
    invoke-direct {p0}, Lcom/focus/launcher/TasksCardView;->notifyChanged()V

    return-void
.end method

.method static synthetic access$200(Lcom/focus/launcher/TasksCardView;)Ljava/lang/Runnable;
    .locals 0

    .line 14
    invoke-direct {p0}, Lcom/focus/launcher/TasksCardView;->changedCallback()Ljava/lang/Runnable;

    move-result-object p0

    return-object p0
.end method

.method private add()V
    .locals 3

    .line 103
    iget-object v0, p0, Lcom/focus/launcher/TasksCardView;->input:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 104
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 105
    return-void

    .line 107
    :cond_0
    invoke-virtual {p0}, Lcom/focus/launcher/TasksCardView;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, ""

    invoke-static {v1, v0, v2}, Lcom/focus/launcher/TasksStore;->add(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Lcom/focus/launcher/Task;

    .line 108
    iget-object v0, p0, Lcom/focus/launcher/TasksCardView;->input:Landroid/widget/EditText;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 109
    invoke-direct {p0}, Lcom/focus/launcher/TasksCardView;->notifyChanged()V

    .line 110
    return-void
.end method

.method private changedCallback()Ljava/lang/Runnable;
    .locals 1

    .line 87
    new-instance v0, Lcom/focus/launcher/TasksCardView$6;

    invoke-direct {v0, p0}, Lcom/focus/launcher/TasksCardView$6;-><init>(Lcom/focus/launcher/TasksCardView;)V

    return-object v0
.end method

.method private notifyChanged()V
    .locals 1

    .line 96
    invoke-virtual {p0}, Lcom/focus/launcher/TasksCardView;->refresh()V

    .line 97
    iget-object v0, p0, Lcom/focus/launcher/TasksCardView;->onChanged:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 98
    iget-object v0, p0, Lcom/focus/launcher/TasksCardView;->onChanged:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 100
    :cond_0
    return-void
.end method


# virtual methods
.method public refresh()V
    .locals 8

    .line 56
    invoke-virtual {p0}, Lcom/focus/launcher/TasksCardView;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 57
    iget-object v1, p0, Lcom/focus/launcher/TasksCardView;->rows:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 58
    invoke-static {v0}, Lcom/focus/launcher/TasksStore;->sorted(Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    .line 59
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/focus/launcher/Task;

    .line 60
    iget-object v4, p0, Lcom/focus/launcher/TasksCardView;->inflater:Landroid/view/LayoutInflater;

    iget-object v5, p0, Lcom/focus/launcher/TasksCardView;->rows:Landroid/widget/LinearLayout;

    invoke-static {v4, v5}, Lcom/focus/launcher/TaskRows;->create(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v4

    .line 61
    invoke-static {v0}, Lcom/focus/launcher/Ui;->accent(Landroid/content/Context;)I

    move-result v5

    invoke-static {v0}, Lcom/focus/launcher/Ui;->appTypeface(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v6

    new-instance v7, Lcom/focus/launcher/TasksCardView$3;

    invoke-direct {v7, p0, v3}, Lcom/focus/launcher/TasksCardView$3;-><init>(Lcom/focus/launcher/TasksCardView;Lcom/focus/launcher/Task;)V

    invoke-static {v4, v3, v5, v6, v7}, Lcom/focus/launcher/TaskRows;->bind(Landroid/view/View;Lcom/focus/launcher/Task;ILandroid/graphics/Typeface;Landroid/view/View$OnClickListener;)V

    .line 68
    new-instance v5, Lcom/focus/launcher/TasksCardView$4;

    invoke-direct {v5, p0, v3}, Lcom/focus/launcher/TasksCardView$4;-><init>(Lcom/focus/launcher/TasksCardView;Lcom/focus/launcher/Task;)V

    invoke-virtual {v4, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 74
    new-instance v5, Lcom/focus/launcher/TasksCardView$5;

    invoke-direct {v5, p0, v3}, Lcom/focus/launcher/TasksCardView$5;-><init>(Lcom/focus/launcher/TasksCardView;Lcom/focus/launcher/Task;)V

    invoke-virtual {v4, v5}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 81
    iget-object v3, p0, Lcom/focus/launcher/TasksCardView;->rows:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 82
    goto :goto_0

    .line 83
    :cond_0
    iget-object v0, p0, Lcom/focus/launcher/TasksCardView;->empty:Landroid/widget/TextView;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    goto :goto_1

    :cond_1
    const/16 v1, 0x8

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 84
    return-void
.end method

.method public setOnChanged(Ljava/lang/Runnable;)V
    .locals 0

    .line 52
    iput-object p1, p0, Lcom/focus/launcher/TasksCardView;->onChanged:Ljava/lang/Runnable;

    .line 53
    return-void
.end method
