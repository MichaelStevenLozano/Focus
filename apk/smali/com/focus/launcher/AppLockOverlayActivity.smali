.class public Lcom/focus/launcher/AppLockOverlayActivity;
.super Landroid/app/Activity;
.source "AppLockOverlayActivity.java"


# static fields
.field static final EXTRA_PACKAGE:Ljava/lang/String; = "locked_package"


# instance fields
.field private error:Landroid/widget/TextView;

.field private input:Landroid/widget/EditText;

.field private lockedPackage:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/focus/launcher/AppLockOverlayActivity;)V
    .locals 0

    .line 14
    invoke-direct {p0}, Lcom/focus/launcher/AppLockOverlayActivity;->submit()V

    return-void
.end method

.method static synthetic access$100(Lcom/focus/launcher/AppLockOverlayActivity;)V
    .locals 0

    .line 14
    invoke-direct {p0}, Lcom/focus/launcher/AppLockOverlayActivity;->goHome()V

    return-void
.end method

.method private goHome()V
    .locals 2

    .line 120
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/focus/launcher/LockSession;->setOverlayPackage(Ljava/lang/String;)V

    .line 122
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.MAIN"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 123
    const-string v1, "android.intent.category.HOME"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 124
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 125
    invoke-virtual {p0, v0}, Lcom/focus/launcher/AppLockOverlayActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 127
    goto :goto_0

    .line 126
    :catchall_0
    move-exception v0

    .line 128
    :goto_0
    invoke-virtual {p0}, Lcom/focus/launcher/AppLockOverlayActivity;->finish()V

    .line 129
    return-void
.end method

.method private showError(Ljava/lang/String;)V
    .locals 1

    .line 115
    iget-object v0, p0, Lcom/focus/launcher/AppLockOverlayActivity;->error:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 116
    iget-object p1, p0, Lcom/focus/launcher/AppLockOverlayActivity;->error:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 117
    return-void
.end method

.method private submit()V
    .locals 6

    .line 94
    invoke-static {p0}, Lcom/focus/launcher/PinManager;->lockRemainingMs(Landroid/content/Context;)J

    move-result-wide v0

    .line 95
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    const v3, 0x7f0900fe

    if-lez v2, :cond_0

    .line 96
    const-wide/16 v4, 0x3e7

    add-long/2addr v0, v4

    const-wide/16 v4, 0x3e8

    div-long/2addr v0, v4

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v3, v0}, Lcom/focus/launcher/AppLockOverlayActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/focus/launcher/AppLockOverlayActivity;->showError(Ljava/lang/String;)V

    .line 97
    return-void

    .line 99
    :cond_0
    iget-object v0, p0, Lcom/focus/launcher/AppLockOverlayActivity;->input:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/focus/launcher/PinManager;->verify(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    .line 100
    if-nez v0, :cond_1

    .line 101
    iget-object v0, p0, Lcom/focus/launcher/AppLockOverlayActivity;->lockedPackage:Ljava/lang/String;

    invoke-static {v0}, Lcom/focus/launcher/LockSession;->unlock(Ljava/lang/String;)V

    .line 102
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/focus/launcher/LockSession;->setOverlayPackage(Ljava/lang/String;)V

    .line 103
    invoke-virtual {p0}, Lcom/focus/launcher/AppLockOverlayActivity;->finish()V

    .line 104
    return-void

    .line 106
    :cond_1
    const/4 v1, 0x2

    if-ne v0, v1, :cond_2

    .line 107
    const/16 v0, 0x1e

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v3, v0}, Lcom/focus/launcher/AppLockOverlayActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/focus/launcher/AppLockOverlayActivity;->showError(Ljava/lang/String;)V

    .line 108
    return-void

    .line 110
    :cond_2
    const v0, 0x7f0900fb

    invoke-virtual {p0, v0}, Lcom/focus/launcher/AppLockOverlayActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/focus/launcher/AppLockOverlayActivity;->showError(Ljava/lang/String;)V

    .line 111
    iget-object v0, p0, Lcom/focus/launcher/AppLockOverlayActivity;->input:Landroid/widget/EditText;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 112
    return-void
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 0

    .line 24
    invoke-static {p1}, Lcom/focus/launcher/LocaleHelper;->wrap(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/app/Activity;->attachBaseContext(Landroid/content/Context;)V

    .line 25
    return-void
.end method

.method public onBackPressed()V
    .locals 0

    .line 82
    invoke-direct {p0}, Lcom/focus/launcher/AppLockOverlayActivity;->goHome()V

    .line 83
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    .line 29
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 30
    invoke-virtual {p0}, Lcom/focus/launcher/AppLockOverlayActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    move-object p1, v0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/focus/launcher/AppLockOverlayActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v1, "locked_package"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :goto_0
    iput-object p1, p0, Lcom/focus/launcher/AppLockOverlayActivity;->lockedPackage:Ljava/lang/String;

    .line 31
    iget-object p1, p0, Lcom/focus/launcher/AppLockOverlayActivity;->lockedPackage:Ljava/lang/String;

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/focus/launcher/AppLockOverlayActivity;->lockedPackage:Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/focus/launcher/SystemLock;->isLockedPackage(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-static {p0}, Lcom/focus/launcher/PinManager;->hasPin(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_1

    goto/16 :goto_1

    .line 36
    :cond_1
    const/high16 p1, 0x7f050000

    invoke-virtual {p0, p1}, Lcom/focus/launcher/AppLockOverlayActivity;->setContentView(I)V

    .line 37
    const/high16 p1, 0x7f0d0000

    invoke-virtual {p0, p1}, Lcom/focus/launcher/AppLockOverlayActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 38
    const v0, 0x7f0d0001

    invoke-virtual {p0, v0}, Lcom/focus/launcher/AppLockOverlayActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 39
    const v1, 0x7f0d0002

    invoke-virtual {p0, v1}, Lcom/focus/launcher/AppLockOverlayActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    iput-object v1, p0, Lcom/focus/launcher/AppLockOverlayActivity;->input:Landroid/widget/EditText;

    .line 40
    const v1, 0x7f0d0003

    invoke-virtual {p0, v1}, Lcom/focus/launcher/AppLockOverlayActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/focus/launcher/AppLockOverlayActivity;->error:Landroid/widget/TextView;

    .line 41
    const v1, 0x7f0d0004

    invoke-virtual {p0, v1}, Lcom/focus/launcher/AppLockOverlayActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 42
    const v2, 0x7f0d0005

    invoke-virtual {p0, v2}, Lcom/focus/launcher/AppLockOverlayActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 43
    invoke-static {p0}, Lcom/focus/launcher/Ui;->medium(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 44
    iget-object v3, p0, Lcom/focus/launcher/AppLockOverlayActivity;->lockedPackage:Ljava/lang/String;

    invoke-static {p0, v3}, Lcom/focus/launcher/AppRepository;->labelFor(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 45
    invoke-static {p0}, Lcom/focus/launcher/Ui;->regular(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 46
    iget-object p1, p0, Lcom/focus/launcher/AppLockOverlayActivity;->input:Landroid/widget/EditText;

    invoke-static {p0}, Lcom/focus/launcher/Ui;->regular(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;)V

    .line 47
    iget-object p1, p0, Lcom/focus/launcher/AppLockOverlayActivity;->input:Landroid/widget/EditText;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setRevealOnFocusHint(Z)V

    .line 48
    iget-object p1, p0, Lcom/focus/launcher/AppLockOverlayActivity;->error:Landroid/widget/TextView;

    invoke-static {p0}, Lcom/focus/launcher/Ui;->regular(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 49
    invoke-static {p0}, Lcom/focus/launcher/Ui;->appTypeface(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 50
    invoke-static {p0}, Lcom/focus/launcher/Ui;->appTypeface(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 51
    invoke-static {p0}, Lcom/focus/launcher/Ui;->accent(Landroid/content/Context;)I

    move-result p1

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 52
    new-instance p1, Lcom/focus/launcher/AppLockOverlayActivity$1;

    invoke-direct {p1, p0}, Lcom/focus/launcher/AppLockOverlayActivity$1;-><init>(Lcom/focus/launcher/AppLockOverlayActivity;)V

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 58
    new-instance p1, Lcom/focus/launcher/AppLockOverlayActivity$2;

    invoke-direct {p1, p0}, Lcom/focus/launcher/AppLockOverlayActivity$2;-><init>(Lcom/focus/launcher/AppLockOverlayActivity;)V

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 64
    iget-object p1, p0, Lcom/focus/launcher/AppLockOverlayActivity;->input:Landroid/widget/EditText;

    new-instance v0, Lcom/focus/launcher/AppLockOverlayActivity$3;

    invoke-direct {v0, p0}, Lcom/focus/launcher/AppLockOverlayActivity$3;-><init>(Lcom/focus/launcher/AppLockOverlayActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 74
    iget-object p1, p0, Lcom/focus/launcher/AppLockOverlayActivity;->input:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->requestFocus()Z

    .line 75
    invoke-virtual {p0}, Lcom/focus/launcher/AppLockOverlayActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 76
    invoke-virtual {p0}, Lcom/focus/launcher/AppLockOverlayActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/4 v0, 0x5

    invoke-virtual {p1, v0}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 78
    :cond_2
    return-void

    .line 32
    :cond_3
    :goto_1
    invoke-static {v0}, Lcom/focus/launcher/LockSession;->setOverlayPackage(Ljava/lang/String;)V

    .line 33
    invoke-virtual {p0}, Lcom/focus/launcher/AppLockOverlayActivity;->finish()V

    .line 34
    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 87
    iget-object v0, p0, Lcom/focus/launcher/AppLockOverlayActivity;->lockedPackage:Ljava/lang/String;

    invoke-static {v0}, Lcom/focus/launcher/LockSession;->isOverlayShowing(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 88
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/focus/launcher/LockSession;->setOverlayPackage(Ljava/lang/String;)V

    .line 90
    :cond_0
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 91
    return-void
.end method
