.class public Lcom/focus/launcher/PinActivity;
.super Landroid/app/Activity;
.source "PinActivity.java"


# static fields
.field public static final EXTRA_LOCK_PACKAGE:Ljava/lang/String; = "lock_package"

.field public static final EXTRA_MODE:Ljava/lang/String; = "mode"

.field public static final MODE_CHANGE:I = 0x2

.field public static final MODE_CREATE:I = 0x1

.field public static final MODE_REMOVE:I = 0x3

.field private static final PHASE_CONFIRM:I = 0x2

.field private static final PHASE_NEW:I = 0x1

.field private static final PHASE_VERIFY:I


# instance fields
.field private continueButton:Landroid/widget/TextView;

.field private error:Landroid/widget/TextView;

.field private firstPin:Ljava/lang/String;

.field private input:Landroid/widget/EditText;

.field private lockPackage:Ljava/lang/String;

.field private message:Landroid/widget/TextView;

.field private mode:I

.field private phase:I

.field private title:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/focus/launcher/PinActivity;)V
    .locals 0

    .line 14
    invoke-direct {p0}, Lcom/focus/launcher/PinActivity;->submit()V

    return-void
.end method

.method public static createIntent(Landroid/content/Context;ILjava/lang/String;)Landroid/content/Intent;
    .locals 2

    .line 38
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/focus/launcher/PinActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 39
    const-string p0, "mode"

    invoke-virtual {v0, p0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 40
    if-eqz p2, :cond_0

    .line 41
    const-string p0, "lock_package"

    invoke-virtual {v0, p0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 43
    :cond_0
    return-object v0
.end method

.method private showError(Ljava/lang/String;)V
    .locals 1

    .line 165
    iget-object v0, p0, Lcom/focus/launcher/PinActivity;->error:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 166
    iget-object p1, p0, Lcom/focus/launcher/PinActivity;->error:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 167
    return-void
.end method

.method private submit()V
    .locals 4

    .line 117
    iget-object v0, p0, Lcom/focus/launcher/PinActivity;->input:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 118
    iget-object v1, p0, Lcom/focus/launcher/PinActivity;->error:Landroid/widget/TextView;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 119
    iget v1, p0, Lcom/focus/launcher/PinActivity;->phase:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-nez v1, :cond_3

    .line 120
    invoke-static {p0, v0}, Lcom/focus/launcher/PinManager;->verify(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    .line 121
    if-nez v0, :cond_1

    .line 122
    iget v0, p0, Lcom/focus/launcher/PinActivity;->mode:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    .line 123
    invoke-static {p0}, Lcom/focus/launcher/PinManager;->clearPin(Landroid/content/Context;)V

    .line 124
    invoke-static {p0}, Lcom/focus/launcher/Prefs;->clearLocked(Landroid/content/Context;)V

    const/4 v1, 0x0

    invoke-static {p0, v1}, Lcom/focus/launcher/Prefs;->setSettingsProtection(Landroid/content/Context;Z)V

    invoke-static {p0, v1}, Lcom/focus/launcher/Prefs;->setAppLockEnabled(Landroid/content/Context;Z)V

    invoke-static {p0}, Lcom/focus/launcher/AppLockService;->stop(Landroid/content/Context;)V

    .line 125
    const v0, 0x7f0900fa

    invoke-virtual {p0, v0}, Lcom/focus/launcher/PinActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/focus/launcher/PinActivity;->toast(Ljava/lang/String;)V

    .line 126
    invoke-virtual {p0}, Lcom/focus/launcher/PinActivity;->finish()V

    goto :goto_0

    .line 128
    :cond_0
    iput v3, p0, Lcom/focus/launcher/PinActivity;->phase:I

    .line 129
    invoke-direct {p0}, Lcom/focus/launcher/PinActivity;->updateUi()V

    goto :goto_0

    .line 131
    :cond_1
    if-ne v0, v2, :cond_2

    .line 132
    invoke-static {p0}, Lcom/focus/launcher/PinManager;->lockRemainingMs(Landroid/content/Context;)J

    move-result-wide v0

    const-wide/16 v2, 0x3e7

    add-long/2addr v0, v2

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const v1, 0x7f0900fe

    invoke-virtual {p0, v1, v0}, Lcom/focus/launcher/PinActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/focus/launcher/PinActivity;->showError(Ljava/lang/String;)V

    goto :goto_0

    .line 134
    :cond_2
    const v0, 0x7f0900fb

    invoke-virtual {p0, v0}, Lcom/focus/launcher/PinActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/focus/launcher/PinActivity;->showError(Ljava/lang/String;)V

    .line 135
    iget-object v0, p0, Lcom/focus/launcher/PinActivity;->input:Landroid/widget/EditText;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 137
    :goto_0
    return-void

    .line 139
    :cond_3
    iget v1, p0, Lcom/focus/launcher/PinActivity;->phase:I

    if-ne v1, v3, :cond_5

    .line 140
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v3, 0xc

    if-ge v1, v3, :cond_4

    .line 141
    const v0, 0x7f0900fd

    invoke-virtual {p0, v0}, Lcom/focus/launcher/PinActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/focus/launcher/PinActivity;->showError(Ljava/lang/String;)V

    .line 142
    return-void

    .line 144
    :cond_4
    iput-object v0, p0, Lcom/focus/launcher/PinActivity;->firstPin:Ljava/lang/String;

    .line 145
    iput v2, p0, Lcom/focus/launcher/PinActivity;->phase:I

    .line 146
    invoke-direct {p0}, Lcom/focus/launcher/PinActivity;->updateUi()V

    .line 147
    return-void

    .line 149
    :cond_5
    iget-object v1, p0, Lcom/focus/launcher/PinActivity;->firstPin:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    .line 150
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/focus/launcher/PinActivity;->firstPin:Ljava/lang/String;

    .line 151
    iput v3, p0, Lcom/focus/launcher/PinActivity;->phase:I

    .line 152
    invoke-direct {p0}, Lcom/focus/launcher/PinActivity;->updateUi()V

    .line 153
    const v0, 0x7f0900fc

    invoke-virtual {p0, v0}, Lcom/focus/launcher/PinActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/focus/launcher/PinActivity;->showError(Ljava/lang/String;)V

    .line 154
    return-void

    .line 156
    :cond_6
    invoke-static {p0, v0}, Lcom/focus/launcher/PinManager;->setPin(Landroid/content/Context;Ljava/lang/String;)V

    .line 157
    iget-object v0, p0, Lcom/focus/launcher/PinActivity;->lockPackage:Ljava/lang/String;

    if-eqz v0, :cond_7

    .line 158
    iget-object v0, p0, Lcom/focus/launcher/PinActivity;->lockPackage:Ljava/lang/String;

    invoke-static {p0, v0, v3}, Lcom/focus/launcher/Prefs;->setLocked(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 160
    :cond_7
    iget v0, p0, Lcom/focus/launcher/PinActivity;->mode:I

    if-ne v0, v2, :cond_8

    const v0, 0x7f0900f9

    goto :goto_1

    :cond_8
    const v0, 0x7f0900f8

    :goto_1
    invoke-virtual {p0, v0}, Lcom/focus/launcher/PinActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/focus/launcher/PinActivity;->toast(Ljava/lang/String;)V

    .line 161
    invoke-virtual {p0}, Lcom/focus/launcher/PinActivity;->finish()V

    .line 162
    return-void
.end method

.method private toast(Ljava/lang/String;)V
    .locals 1

    .line 170
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 171
    return-void
.end method

.method private updateUi()V
    .locals 4

    .line 101
    iget v0, p0, Lcom/focus/launcher/PinActivity;->phase:I

    const v1, 0x7f0900ef

    if-nez v0, :cond_1

    .line 102
    iget-object v0, p0, Lcom/focus/launcher/PinActivity;->message:Landroid/widget/TextView;

    const v2, 0x7f0900f5

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(I)V

    .line 103
    iget-object v0, p0, Lcom/focus/launcher/PinActivity;->continueButton:Landroid/widget/TextView;

    iget v2, p0, Lcom/focus/launcher/PinActivity;->mode:I

    const/4 v3, 0x3

    if-ne v2, v3, :cond_0

    const v1, 0x7f09001d

    :cond_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    goto :goto_1

    .line 104
    :cond_1
    iget v0, p0, Lcom/focus/launcher/PinActivity;->phase:I

    .line 108
    iget-object v2, p0, Lcom/focus/launcher/PinActivity;->message:Landroid/widget/TextView;

    .line 104
    const/4 v3, 0x1

    if-ne v0, v3, :cond_3

    .line 105
    iget v0, p0, Lcom/focus/launcher/PinActivity;->mode:I

    const/4 v3, 0x2

    if-ne v0, v3, :cond_2

    const v0, 0x7f0900f6

    goto :goto_0

    :cond_2
    const v0, 0x7f0900ee

    :goto_0
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(I)V

    .line 106
    iget-object v0, p0, Lcom/focus/launcher/PinActivity;->continueButton:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    goto :goto_1

    .line 108
    :cond_3
    const v0, 0x7f0900f7

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(I)V

    .line 109
    iget-object v0, p0, Lcom/focus/launcher/PinActivity;->continueButton:Landroid/widget/TextView;

    const v1, 0x7f09001c

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    .line 111
    :goto_1
    iget-object v0, p0, Lcom/focus/launcher/PinActivity;->error:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 112
    iget-object v0, p0, Lcom/focus/launcher/PinActivity;->input:Landroid/widget/EditText;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 113
    iget-object v0, p0, Lcom/focus/launcher/PinActivity;->input:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    .line 114
    return-void
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 0

    .line 48
    invoke-static {p1}, Lcom/focus/launcher/LocaleHelper;->wrap(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/app/Activity;->attachBaseContext(Landroid/content/Context;)V

    .line 49
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 53
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 54
    invoke-virtual {p0}, Lcom/focus/launcher/PinActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "mode"

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/focus/launcher/PinActivity;->mode:I

    .line 55
    invoke-virtual {p0}, Lcom/focus/launcher/PinActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "lock_package"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/focus/launcher/PinActivity;->lockPackage:Ljava/lang/String;

    .line 56
    iget p1, p0, Lcom/focus/launcher/PinActivity;->mode:I

    if-eq p1, v1, :cond_0

    invoke-static {p0}, Lcom/focus/launcher/PinManager;->hasPin(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 57
    invoke-virtual {p0}, Lcom/focus/launcher/PinActivity;->finish()V

    .line 58
    return-void

    .line 60
    :cond_0
    const p1, 0x7f050003

    invoke-virtual {p0, p1}, Lcom/focus/launcher/PinActivity;->setContentView(I)V

    .line 61
    const p1, 0x7f0d0013

    invoke-virtual {p0, p1}, Lcom/focus/launcher/PinActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcom/focus/launcher/PinActivity;->input:Landroid/widget/EditText;

    .line 62
    const p1, 0x7f0d0011

    invoke-virtual {p0, p1}, Lcom/focus/launcher/PinActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/focus/launcher/PinActivity;->title:Landroid/widget/TextView;

    .line 63
    const p1, 0x7f0d0012

    invoke-virtual {p0, p1}, Lcom/focus/launcher/PinActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/focus/launcher/PinActivity;->message:Landroid/widget/TextView;

    .line 64
    const p1, 0x7f0d0014

    invoke-virtual {p0, p1}, Lcom/focus/launcher/PinActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/focus/launcher/PinActivity;->error:Landroid/widget/TextView;

    .line 65
    const p1, 0x7f0d0015

    invoke-virtual {p0, p1}, Lcom/focus/launcher/PinActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/focus/launcher/PinActivity;->continueButton:Landroid/widget/TextView;

    .line 66
    nop

    .line 67
    iget p1, p0, Lcom/focus/launcher/PinActivity;->mode:I

    if-ne p1, v1, :cond_1

    .line 68
    const p1, 0x7f0900f1

    goto :goto_0

    .line 69
    :cond_1
    iget p1, p0, Lcom/focus/launcher/PinActivity;->mode:I

    const/4 v0, 0x2

    if-ne p1, v0, :cond_2

    .line 70
    const p1, 0x7f0900f2

    goto :goto_0

    .line 69
    :cond_2
    const p1, 0x7f0900f3

    .line 72
    :goto_0
    iget-object v0, p0, Lcom/focus/launcher/PinActivity;->title:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(I)V

    .line 74
    const p1, 0x7f0d0010

    invoke-virtual {p0, p1}, Lcom/focus/launcher/PinActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/focus/launcher/PinActivity$1;

    invoke-direct {v0, p0}, Lcom/focus/launcher/PinActivity$1;-><init>(Lcom/focus/launcher/PinActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 80
    iget-object p1, p0, Lcom/focus/launcher/PinActivity;->continueButton:Landroid/widget/TextView;

    new-instance v0, Lcom/focus/launcher/PinActivity$2;

    invoke-direct {v0, p0}, Lcom/focus/launcher/PinActivity$2;-><init>(Lcom/focus/launcher/PinActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 86
    iget-object p1, p0, Lcom/focus/launcher/PinActivity;->input:Landroid/widget/EditText;

    new-instance v0, Lcom/focus/launcher/PinActivity$3;

    invoke-direct {v0, p0}, Lcom/focus/launcher/PinActivity$3;-><init>(Lcom/focus/launcher/PinActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 96
    iget p1, p0, Lcom/focus/launcher/PinActivity;->mode:I

    if-ne p1, v1, :cond_3

    goto :goto_1

    :cond_3
    const/4 v1, 0x0

    :goto_1
    iput v1, p0, Lcom/focus/launcher/PinActivity;->phase:I

    .line 97
    invoke-direct {p0}, Lcom/focus/launcher/PinActivity;->updateUi()V

    .line 98
    return-void
.end method
