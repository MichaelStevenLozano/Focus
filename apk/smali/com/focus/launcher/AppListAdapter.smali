.class public final Lcom/focus/launcher/AppListAdapter;
.super Landroid/widget/BaseAdapter;
.source "AppListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/focus/launcher/AppListAdapter$Listener;
    }
.end annotation


# instance fields
.field private accent:I

.field private appTypeface:Landroid/graphics/Typeface;

.field private final apps:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/focus/launcher/AppEntry;",
            ">;"
        }
    .end annotation
.end field

.field private gravity:I

.field private hidden:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final inflater:Landroid/view/LayoutInflater;

.field private listener:Lcom/focus/launcher/AppListAdapter$Listener;

.field private mediumTypeface:Landroid/graphics/Typeface;

.field private query:Ljava/lang/String;

.field private final rows:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private showSections:Z

.field private final tasks:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/focus/launcher/Task;",
            ">;"
        }
    .end annotation
.end field

.field private final tasksSection:Ljava/lang/String;

.field private textSizeSp:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 41
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 27
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/focus/launcher/AppListAdapter;->rows:Ljava/util/ArrayList;

    .line 28
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/focus/launcher/AppListAdapter;->apps:Ljava/util/ArrayList;

    .line 29
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/focus/launcher/AppListAdapter;->tasks:Ljava/util/ArrayList;

    .line 31
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lcom/focus/launcher/AppListAdapter;->hidden:Ljava/util/Set;

    .line 32
    const-string v0, ""

    iput-object v0, p0, Lcom/focus/launcher/AppListAdapter;->query:Ljava/lang/String;

    .line 33
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/focus/launcher/AppListAdapter;->showSections:Z

    .line 34
    sget-object v0, Lcom/focus/launcher/Ui;->ACCENTS:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    iput v0, p0, Lcom/focus/launcher/AppListAdapter;->accent:I

    .line 35
    const/16 v0, 0x18

    iput v0, p0, Lcom/focus/launcher/AppListAdapter;->textSizeSp:I

    .line 36
    const/4 v0, 0x3

    iput v0, p0, Lcom/focus/launcher/AppListAdapter;->gravity:I

    .line 42
    const v0, 0x7f090005

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/focus/launcher/AppListAdapter;->tasksSection:Ljava/lang/String;

    .line 43
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    iput-object v0, p0, Lcom/focus/launcher/AppListAdapter;->inflater:Landroid/view/LayoutInflater;

    .line 44
    invoke-static {p1}, Lcom/focus/launcher/Ui;->appTypeface(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Lcom/focus/launcher/AppListAdapter;->appTypeface:Landroid/graphics/Typeface;

    .line 45
    invoke-static {p1}, Lcom/focus/launcher/Ui;->medium(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object p1

    iput-object p1, p0, Lcom/focus/launcher/AppListAdapter;->mediumTypeface:Landroid/graphics/Typeface;

    .line 46
    return-void
.end method

.method static synthetic access$000(Lcom/focus/launcher/AppListAdapter;)Lcom/focus/launcher/AppListAdapter$Listener;
    .locals 0

    .line 18
    iget-object p0, p0, Lcom/focus/launcher/AppListAdapter;->listener:Lcom/focus/launcher/AppListAdapter$Listener;

    return-object p0
.end method

.method private rebuild()V
    .locals 5

    .line 89
    iget-object v0, p0, Lcom/focus/launcher/AppListAdapter;->rows:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 90
    iget-object v0, p0, Lcom/focus/launcher/AppListAdapter;->tasks:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 91
    iget-object v0, p0, Lcom/focus/launcher/AppListAdapter;->rows:Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/focus/launcher/AppListAdapter;->tasksSection:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 92
    iget-object v0, p0, Lcom/focus/launcher/AppListAdapter;->rows:Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/focus/launcher/AppListAdapter;->tasks:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 94
    :cond_0
    nop

    .line 95
    iget-object v0, p0, Lcom/focus/launcher/AppListAdapter;->apps:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/focus/launcher/AppEntry;

    .line 96
    iget-object v3, p0, Lcom/focus/launcher/AppListAdapter;->hidden:Ljava/util/Set;

    iget-object v4, v2, Lcom/focus/launcher/AppEntry;->packageName:Ljava/lang/String;

    invoke-interface {v3, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 97
    goto :goto_0

    .line 99
    :cond_1
    iget-object v3, p0, Lcom/focus/launcher/AppListAdapter;->query:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_2

    .line 100
    iget-object v3, v2, Lcom/focus/launcher/AppEntry;->label:Ljava/lang/String;

    invoke-static {v3}, Lcom/focus/launcher/AppRepository;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    .line 101
    iget-object v4, p0, Lcom/focus/launcher/AppListAdapter;->query:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_2

    .line 102
    goto :goto_0

    .line 105
    :cond_2
    invoke-static {v2}, Lcom/focus/launcher/AppRepository;->initial(Lcom/focus/launcher/AppEntry;)Ljava/lang/String;

    move-result-object v3

    .line 106
    iget-boolean v4, p0, Lcom/focus/launcher/AppListAdapter;->showSections:Z

    if-eqz v4, :cond_3

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    .line 107
    iget-object v1, p0, Lcom/focus/launcher/AppListAdapter;->rows:Ljava/util/ArrayList;

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 108
    move-object v1, v3

    .line 110
    :cond_3
    iget-object v3, p0, Lcom/focus/launcher/AppListAdapter;->rows:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 111
    goto :goto_0

    .line 112
    :cond_4
    invoke-virtual {p0}, Lcom/focus/launcher/AppListAdapter;->notifyDataSetChanged()V

    .line 113
    return-void
.end method


# virtual methods
.method public areAllItemsEnabled()Z
    .locals 1

    .line 155
    const/4 v0, 0x0

    return v0
.end method

.method public firstApp()Lcom/focus/launcher/AppEntry;
    .locals 3

    .line 116
    iget-object v0, p0, Lcom/focus/launcher/AppListAdapter;->rows:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 117
    instance-of v2, v1, Lcom/focus/launcher/AppEntry;

    if-eqz v2, :cond_0

    .line 118
    check-cast v1, Lcom/focus/launcher/AppEntry;

    return-object v1

    .line 120
    :cond_0
    goto :goto_0

    .line 121
    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public getCount()I
    .locals 1

    .line 126
    iget-object v0, p0, Lcom/focus/launcher/AppListAdapter;->rows:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 131
    iget-object v0, p0, Lcom/focus/launcher/AppListAdapter;->rows:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    .line 136
    int-to-long v0, p1

    return-wide v0
.end method

.method public getItemViewType(I)I
    .locals 1

    .line 146
    iget-object v0, p0, Lcom/focus/launcher/AppListAdapter;->rows:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    .line 147
    instance-of v0, p1, Lcom/focus/launcher/AppEntry;

    if-eqz v0, :cond_0

    .line 148
    const/4 p1, 0x0

    return p1

    .line 150
    :cond_0
    instance-of p1, p1, Lcom/focus/launcher/Task;

    if-eqz p1, :cond_1

    const/4 p1, 0x2

    goto :goto_0

    :cond_1
    const/4 p1, 0x1

    :goto_0
    return p1
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 3

    .line 166
    iget-object v0, p0, Lcom/focus/launcher/AppListAdapter;->rows:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    .line 167
    invoke-virtual {p0, p1}, Lcom/focus/launcher/AppListAdapter;->getItemViewType(I)I

    move-result p1

    .line 168
    const/4 v1, 0x0

    if-nez p1, :cond_1

    .line 169
    if-eqz p2, :cond_0

    check-cast p2, Landroid/widget/TextView;

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/focus/launcher/AppListAdapter;->inflater:Landroid/view/LayoutInflater;

    const p2, 0x7f050013

    invoke-virtual {p1, p2, p3, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    move-object p2, p1

    check-cast p2, Landroid/widget/TextView;

    .line 170
    :goto_0
    iget-object p1, p0, Lcom/focus/launcher/AppListAdapter;->appTypeface:Landroid/graphics/Typeface;

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 171
    iget p1, p0, Lcom/focus/launcher/AppListAdapter;->textSizeSp:I

    int-to-float p1, p1

    const/4 p3, 0x2

    invoke-virtual {p2, p3, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 172
    iget p1, p0, Lcom/focus/launcher/AppListAdapter;->gravity:I

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 173
    check-cast v0, Lcom/focus/launcher/AppEntry;

    iget-object p1, v0, Lcom/focus/launcher/AppEntry;->label:Ljava/lang/String;

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 174
    return-object p2

    .line 176
    :cond_1
    const/4 v2, 0x1

    if-ne p1, v2, :cond_3

    .line 177
    if-eqz p2, :cond_2

    check-cast p2, Landroid/widget/TextView;

    goto :goto_1

    :cond_2
    iget-object p1, p0, Lcom/focus/launcher/AppListAdapter;->inflater:Landroid/view/LayoutInflater;

    const p2, 0x7f050015

    invoke-virtual {p1, p2, p3, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    move-object p2, p1

    check-cast p2, Landroid/widget/TextView;

    .line 178
    :goto_1
    iget-object p1, p0, Lcom/focus/launcher/AppListAdapter;->mediumTypeface:Landroid/graphics/Typeface;

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 179
    iget p1, p0, Lcom/focus/launcher/AppListAdapter;->accent:I

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 180
    iget p1, p0, Lcom/focus/launcher/AppListAdapter;->gravity:I

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 181
    check-cast v0, Ljava/lang/String;

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 182
    return-object p2

    .line 184
    :cond_3
    check-cast v0, Lcom/focus/launcher/Task;

    .line 185
    if-eqz p2, :cond_4

    goto :goto_2

    :cond_4
    iget-object p1, p0, Lcom/focus/launcher/AppListAdapter;->inflater:Landroid/view/LayoutInflater;

    invoke-static {p1, p3}, Lcom/focus/launcher/TaskRows;->create(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 186
    :goto_2
    iget p1, p0, Lcom/focus/launcher/AppListAdapter;->accent:I

    iget-object p3, p0, Lcom/focus/launcher/AppListAdapter;->appTypeface:Landroid/graphics/Typeface;

    new-instance v1, Lcom/focus/launcher/AppListAdapter$1;

    invoke-direct {v1, p0, v0}, Lcom/focus/launcher/AppListAdapter$1;-><init>(Lcom/focus/launcher/AppListAdapter;Lcom/focus/launcher/Task;)V

    invoke-static {p2, v0, p1, p3, v1}, Lcom/focus/launcher/TaskRows;->bind(Landroid/view/View;Lcom/focus/launcher/Task;ILandroid/graphics/Typeface;Landroid/view/View$OnClickListener;)V

    .line 194
    return-object p2
.end method

.method public getViewTypeCount()I
    .locals 1

    .line 141
    const/4 v0, 0x3

    return v0
.end method

.method public isEnabled(I)Z
    .locals 1

    .line 160
    iget-object v0, p0, Lcom/focus/launcher/AppListAdapter;->rows:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    .line 161
    instance-of v0, p1, Lcom/focus/launcher/AppEntry;

    if-nez v0, :cond_1

    instance-of p1, p1, Lcom/focus/launcher/Task;

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    return p1
.end method

.method public setAppearance(IIZLandroid/graphics/Typeface;Landroid/graphics/Typeface;I)V
    .locals 0

    .line 79
    iput p1, p0, Lcom/focus/launcher/AppListAdapter;->accent:I

    .line 80
    iput p2, p0, Lcom/focus/launcher/AppListAdapter;->textSizeSp:I

    .line 81
    iput-object p4, p0, Lcom/focus/launcher/AppListAdapter;->appTypeface:Landroid/graphics/Typeface;

    .line 82
    iput-object p5, p0, Lcom/focus/launcher/AppListAdapter;->mediumTypeface:Landroid/graphics/Typeface;

    .line 83
    iput-boolean p3, p0, Lcom/focus/launcher/AppListAdapter;->showSections:Z

    .line 84
    iput p6, p0, Lcom/focus/launcher/AppListAdapter;->gravity:I

    .line 85
    invoke-direct {p0}, Lcom/focus/launcher/AppListAdapter;->rebuild()V

    .line 86
    return-void
.end method

.method public setData(Ljava/util/List;Ljava/util/Set;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/focus/launcher/AppEntry;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 49
    iget-object v0, p0, Lcom/focus/launcher/AppListAdapter;->apps:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 50
    if-eqz p1, :cond_0

    .line 51
    iget-object v0, p0, Lcom/focus/launcher/AppListAdapter;->apps:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 53
    :cond_0
    if-nez p2, :cond_1

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object p2

    :cond_1
    iput-object p2, p0, Lcom/focus/launcher/AppListAdapter;->hidden:Ljava/util/Set;

    .line 54
    invoke-direct {p0}, Lcom/focus/launcher/AppListAdapter;->rebuild()V

    .line 55
    return-void
.end method

.method public setListener(Lcom/focus/launcher/AppListAdapter$Listener;)V
    .locals 0

    .line 75
    iput-object p1, p0, Lcom/focus/launcher/AppListAdapter;->listener:Lcom/focus/launcher/AppListAdapter$Listener;

    .line 76
    return-void
.end method

.method public setQuery(Ljava/lang/String;)V
    .locals 1

    .line 66
    if-nez p1, :cond_0

    const-string p1, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/focus/launcher/AppRepository;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    .line 67
    :goto_0
    iget-object v0, p0, Lcom/focus/launcher/AppListAdapter;->query:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 68
    return-void

    .line 70
    :cond_1
    iput-object p1, p0, Lcom/focus/launcher/AppListAdapter;->query:Ljava/lang/String;

    .line 71
    invoke-direct {p0}, Lcom/focus/launcher/AppListAdapter;->rebuild()V

    .line 72
    return-void
.end method

.method public setTasks(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/focus/launcher/Task;",
            ">;)V"
        }
    .end annotation

    .line 58
    iget-object v0, p0, Lcom/focus/launcher/AppListAdapter;->tasks:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 59
    if-eqz p1, :cond_0

    .line 60
    iget-object v0, p0, Lcom/focus/launcher/AppListAdapter;->tasks:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 62
    :cond_0
    invoke-direct {p0}, Lcom/focus/launcher/AppListAdapter;->rebuild()V

    .line 63
    return-void
.end method
