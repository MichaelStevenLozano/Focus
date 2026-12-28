.class public Lcom/focus/launcher/AppPickerActivity;
.super Landroid/app/Activity;
.source "AppPickerActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/focus/launcher/AppPickerActivity$PickAdapter;
    }
.end annotation


# static fields
.field public static final EXTRA_MODE:Ljava/lang/String; = "mode"

.field public static final MODE_HIDE:I = 0x1

.field public static final MODE_LOCK:I = 0x2

.field public static final MODE_PIN:I = 0x3


# instance fields
.field private adapter:Lcom/focus/launcher/AppPickerActivity$PickAdapter;

.field private final all:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/focus/launcher/AppEntry;",
            ">;"
        }
    .end annotation
.end field

.field private count:Landroid/widget/TextView;

.field private list:Landroid/widget/ListView;

.field private mode:I

.field private search:Landroid/widget/EditText;

.field private final shown:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/focus/launcher/AppEntry;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 23
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 31
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/focus/launcher/AppPickerActivity;->all:Ljava/util/ArrayList;

    .line 32
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/focus/launcher/AppPickerActivity;->shown:Ljava/util/ArrayList;

    return-void
.end method

.method static synthetic access$100(Lcom/focus/launcher/AppPickerActivity;)Ljava/util/ArrayList;
    .locals 0

    .line 23
    iget-object p0, p0, Lcom/focus/launcher/AppPickerActivity;->shown:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic access$200(Lcom/focus/launcher/AppPickerActivity;Lcom/focus/launcher/AppEntry;)V
    .locals 0

    .line 23
    invoke-direct {p0, p1}, Lcom/focus/launcher/AppPickerActivity;->toggle(Lcom/focus/launcher/AppEntry;)V

    return-void
.end method

.method static synthetic access$300(Lcom/focus/launcher/AppPickerActivity;)V
    .locals 0

    .line 23
    invoke-direct {p0}, Lcom/focus/launcher/AppPickerActivity;->filter()V

    return-void
.end method

.method static synthetic access$400(Lcom/focus/launcher/AppPickerActivity;)Ljava/util/ArrayList;
    .locals 0

    .line 23
    iget-object p0, p0, Lcom/focus/launcher/AppPickerActivity;->all:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic access$500(Lcom/focus/launcher/AppPickerActivity;Lcom/focus/launcher/AppEntry;)Z
    .locals 0

    .line 23
    invoke-direct {p0, p1}, Lcom/focus/launcher/AppPickerActivity;->isSelected(Lcom/focus/launcher/AppEntry;)Z

    move-result p0

    return p0
.end method

.method public static createIntent(Landroid/content/Context;I)Landroid/content/Intent;
    .locals 2

    .line 39
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/focus/launcher/AppPickerActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 40
    const-string p0, "mode"

    invoke-virtual {v0, p0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 41
    return-object v0
.end method

.method private filter()V
    .locals 5

    .line 128
    iget-object v0, p0, Lcom/focus/launcher/AppPickerActivity;->search:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    if-nez v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/focus/launcher/AppPickerActivity;->search:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/focus/launcher/AppRepository;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 129
    :goto_0
    iget-object v1, p0, Lcom/focus/launcher/AppPickerActivity;->shown:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 130
    iget-object v1, p0, Lcom/focus/launcher/AppPickerActivity;->all:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/focus/launcher/AppEntry;

    .line 131
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1

    iget-object v3, v2, Lcom/focus/launcher/AppEntry;->label:Ljava/lang/String;

    invoke-static {v3}, Lcom/focus/launcher/AppRepository;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 132
    :cond_1
    iget-object v3, p0, Lcom/focus/launcher/AppPickerActivity;->shown:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 134
    :cond_2
    goto :goto_1

    .line 135
    :cond_3
    iget-object v0, p0, Lcom/focus/launcher/AppPickerActivity;->adapter:Lcom/focus/launcher/AppPickerActivity$PickAdapter;

    invoke-virtual {v0}, Lcom/focus/launcher/AppPickerActivity$PickAdapter;->notifyDataSetChanged()V

    .line 136
    invoke-direct {p0}, Lcom/focus/launcher/AppPickerActivity;->updateCount()V

    .line 137
    return-void
.end method

.method private isSelected(Lcom/focus/launcher/AppEntry;)Z
    .locals 2

    .line 140
    iget v0, p0, Lcom/focus/launcher/AppPickerActivity;->mode:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 141
    iget-object p1, p1, Lcom/focus/launcher/AppEntry;->packageName:Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/focus/launcher/Prefs;->isHidden(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p1

    return p1

    .line 143
    :cond_0
    iget v0, p0, Lcom/focus/launcher/AppPickerActivity;->mode:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_1

    .line 144
    iget-object p1, p1, Lcom/focus/launcher/AppEntry;->packageName:Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/focus/launcher/Prefs;->isPinned(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p1

    return p1

    .line 146
    :cond_1
    iget-object p1, p1, Lcom/focus/launcher/AppEntry;->packageName:Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/focus/launcher/Prefs;->isLocked(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method private loadApps()V
    .locals 2

    .line 111
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/focus/launcher/AppPickerActivity$4;

    invoke-direct {v1, p0}, Lcom/focus/launcher/AppPickerActivity$4;-><init>(Lcom/focus/launcher/AppPickerActivity;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 124
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 125
    return-void
.end method

.method private selectionCount()I
    .locals 3

    .line 172
    nop

    .line 173
    iget-object v0, p0, Lcom/focus/launcher/AppPickerActivity;->all:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/focus/launcher/AppEntry;

    .line 174
    invoke-direct {p0, v2}, Lcom/focus/launcher/AppPickerActivity;->isSelected(Lcom/focus/launcher/AppEntry;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 175
    add-int/lit8 v1, v1, 0x1

    .line 177
    :cond_0
    goto :goto_0

    .line 178
    :cond_1
    return v1
.end method

.method private setSelected(Lcom/focus/launcher/AppEntry;Z)V
    .locals 2

    .line 150
    iget v0, p0, Lcom/focus/launcher/AppPickerActivity;->mode:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 151
    iget-object p1, p1, Lcom/focus/launcher/AppEntry;->packageName:Ljava/lang/String;

    invoke-static {p0, p1, p2}, Lcom/focus/launcher/Prefs;->setHidden(Landroid/content/Context;Ljava/lang/String;Z)V

    goto :goto_0

    .line 152
    :cond_0
    iget v0, p0, Lcom/focus/launcher/AppPickerActivity;->mode:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_1

    .line 153
    iget-object p1, p1, Lcom/focus/launcher/AppEntry;->packageName:Ljava/lang/String;

    invoke-static {p0, p1, p2}, Lcom/focus/launcher/Prefs;->setPinned(Landroid/content/Context;Ljava/lang/String;Z)V

    goto :goto_0

    .line 155
    :cond_1
    iget-object p1, p1, Lcom/focus/launcher/AppEntry;->packageName:Ljava/lang/String;

    invoke-static {p0, p1, p2}, Lcom/focus/launcher/Prefs;->setLocked(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 157
    :goto_0
    return-void
.end method

.method private toggle(Lcom/focus/launcher/AppEntry;)V
    .locals 4

    .line 160
    invoke-direct {p0, p1}, Lcom/focus/launcher/AppPickerActivity;->isSelected(Lcom/focus/launcher/AppEntry;)Z

    move-result v0

    .line 161
    const/4 v1, 0x1

    if-nez v0, :cond_0

    iget v2, p0, Lcom/focus/launcher/AppPickerActivity;->mode:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_0

    invoke-static {p0}, Lcom/focus/launcher/PinManager;->hasPin(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 162
    const v0, 0x7f09000f

    const/4 v2, 0x0

    invoke-static {p0, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 163
    iget-object p1, p1, Lcom/focus/launcher/AppEntry;->packageName:Ljava/lang/String;

    invoke-static {p0, v1, p1}, Lcom/focus/launcher/PinActivity;->createIntent(Landroid/content/Context;ILjava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/focus/launcher/AppPickerActivity;->startActivity(Landroid/content/Intent;)V

    .line 164
    return-void

    .line 166
    :cond_0
    xor-int/2addr v0, v1

    invoke-direct {p0, p1, v0}, Lcom/focus/launcher/AppPickerActivity;->setSelected(Lcom/focus/launcher/AppEntry;Z)V

    .line 167
    iget-object p1, p0, Lcom/focus/launcher/AppPickerActivity;->adapter:Lcom/focus/launcher/AppPickerActivity$PickAdapter;

    invoke-virtual {p1}, Lcom/focus/launcher/AppPickerActivity$PickAdapter;->notifyDataSetChanged()V

    .line 168
    invoke-direct {p0}, Lcom/focus/launcher/AppPickerActivity;->updateCount()V

    .line 169
    return-void
.end method

.method private updateCount()V
    .locals 3

    .line 182
    iget-object v0, p0, Lcom/focus/launcher/AppPickerActivity;->count:Landroid/widget/TextView;

    invoke-direct {p0}, Lcom/focus/launcher/AppPickerActivity;->selectionCount()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v2, p0, Lcom/focus/launcher/AppPickerActivity;->all:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const v2, 0x7f090103

    invoke-virtual {p0, v2, v1}, Lcom/focus/launcher/AppPickerActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 183
    return-void
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 0

    .line 46
    invoke-static {p1}, Lcom/focus/launcher/LocaleHelper;->wrap(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/app/Activity;->attachBaseContext(Landroid/content/Context;)V

    .line 47
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 51
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 52
    const p1, 0x7f050002

    invoke-virtual {p0, p1}, Lcom/focus/launcher/AppPickerActivity;->setContentView(I)V

    .line 53
    invoke-virtual {p0}, Lcom/focus/launcher/AppPickerActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "mode"

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/focus/launcher/AppPickerActivity;->mode:I

    .line 55
    const p1, 0x7f0d000c

    invoke-virtual {p0, p1}, Lcom/focus/launcher/AppPickerActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 56
    nop

    .line 57
    iget v0, p0, Lcom/focus/launcher/AppPickerActivity;->mode:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 58
    const v0, 0x7f090102

    goto :goto_0

    .line 59
    :cond_0
    iget v0, p0, Lcom/focus/launcher/AppPickerActivity;->mode:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_1

    .line 60
    const v0, 0x7f090100

    goto :goto_0

    .line 59
    :cond_1
    const v0, 0x7f090101

    .line 62
    :goto_0
    invoke-virtual {p0, v0}, Lcom/focus/launcher/AppPickerActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 63
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 64
    const p1, 0x7f0d000d

    invoke-virtual {p0, p1}, Lcom/focus/launcher/AppPickerActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/focus/launcher/AppPickerActivity;->count:Landroid/widget/TextView;

    .line 65
    const p1, 0x7f0d000e

    invoke-virtual {p0, p1}, Lcom/focus/launcher/AppPickerActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcom/focus/launcher/AppPickerActivity;->search:Landroid/widget/EditText;

    .line 66
    const p1, 0x7f0d000f

    invoke-virtual {p0, p1}, Lcom/focus/launcher/AppPickerActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ListView;

    iput-object p1, p0, Lcom/focus/launcher/AppPickerActivity;->list:Landroid/widget/ListView;

    .line 67
    new-instance p1, Lcom/focus/launcher/AppPickerActivity$PickAdapter;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Lcom/focus/launcher/AppPickerActivity$PickAdapter;-><init>(Lcom/focus/launcher/AppPickerActivity;Lcom/focus/launcher/AppPickerActivity$1;)V

    iput-object p1, p0, Lcom/focus/launcher/AppPickerActivity;->adapter:Lcom/focus/launcher/AppPickerActivity$PickAdapter;

    .line 68
    iget-object p1, p0, Lcom/focus/launcher/AppPickerActivity;->list:Landroid/widget/ListView;

    iget-object v0, p0, Lcom/focus/launcher/AppPickerActivity;->adapter:Lcom/focus/launcher/AppPickerActivity$PickAdapter;

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 70
    const p1, 0x7f0d000b

    invoke-virtual {p0, p1}, Lcom/focus/launcher/AppPickerActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/focus/launcher/AppPickerActivity$1;

    invoke-direct {v0, p0}, Lcom/focus/launcher/AppPickerActivity$1;-><init>(Lcom/focus/launcher/AppPickerActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 76
    iget-object p1, p0, Lcom/focus/launcher/AppPickerActivity;->list:Landroid/widget/ListView;

    new-instance v0, Lcom/focus/launcher/AppPickerActivity$2;

    invoke-direct {v0, p0}, Lcom/focus/launcher/AppPickerActivity$2;-><init>(Lcom/focus/launcher/AppPickerActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 84
    iget-object p1, p0, Lcom/focus/launcher/AppPickerActivity;->search:Landroid/widget/EditText;

    new-instance v0, Lcom/focus/launcher/AppPickerActivity$3;

    invoke-direct {v0, p0}, Lcom/focus/launcher/AppPickerActivity$3;-><init>(Lcom/focus/launcher/AppPickerActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 98
    invoke-direct {p0}, Lcom/focus/launcher/AppPickerActivity;->loadApps()V

    .line 99
    return-void
.end method

.method protected onResume()V
    .locals 1

    .line 103
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 104
    iget-object v0, p0, Lcom/focus/launcher/AppPickerActivity;->adapter:Lcom/focus/launcher/AppPickerActivity$PickAdapter;

    if-eqz v0, :cond_0

    .line 105
    iget-object v0, p0, Lcom/focus/launcher/AppPickerActivity;->adapter:Lcom/focus/launcher/AppPickerActivity$PickAdapter;

    invoke-virtual {v0}, Lcom/focus/launcher/AppPickerActivity$PickAdapter;->notifyDataSetChanged()V

    .line 106
    invoke-direct {p0}, Lcom/focus/launcher/AppPickerActivity;->updateCount()V

    .line 108
    :cond_0
    return-void
.end method
