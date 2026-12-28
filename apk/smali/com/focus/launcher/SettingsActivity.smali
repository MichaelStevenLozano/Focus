.class public Lcom/focus/launcher/SettingsActivity;
.super Landroid/app/Activity;
.source "SettingsActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/focus/launcher/SettingsActivity$ValueSetter;
    }
.end annotation


# instance fields
.field private container:Landroid/widget/LinearLayout;

.field private final shizukuPermissionListener:Lrikka/shizuku/Shizuku$OnRequestPermissionResultListener;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 41
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 81
    new-instance v0, Lcom/focus/launcher/SettingsActivity$2;

    invoke-direct {v0, p0}, Lcom/focus/launcher/SettingsActivity$2;-><init>(Lcom/focus/launcher/SettingsActivity;)V

    iput-object v0, p0, Lcom/focus/launcher/SettingsActivity;->shizukuPermissionListener:Lrikka/shizuku/Shizuku$OnRequestPermissionResultListener;

    return-void
.end method

.method static synthetic access$000(Lcom/focus/launcher/SettingsActivity;)V
    .locals 0

    .line 41
    invoke-direct {p0}, Lcom/focus/launcher/SettingsActivity;->build()V

    return-void
.end method

.method static synthetic access$100(Lcom/focus/launcher/SettingsActivity;)V
    .locals 0

    .line 41
    invoke-direct {p0}, Lcom/focus/launcher/SettingsActivity;->pickLanguage()V

    return-void
.end method

.method static synthetic access$1000(Lcom/focus/launcher/SettingsActivity;)V
    .locals 0

    .line 41
    invoke-direct {p0}, Lcom/focus/launcher/SettingsActivity;->disableDoubleTapLock()V

    return-void
.end method

.method static synthetic access$1100(Lcom/focus/launcher/SettingsActivity;)V
    .locals 0

    .line 41
    invoke-direct {p0}, Lcom/focus/launcher/SettingsActivity;->pinOptions()V

    return-void
.end method

.method static synthetic access$1200(Lcom/focus/launcher/SettingsActivity;)V
    .locals 0

    .line 41
    invoke-direct {p0}, Lcom/focus/launcher/SettingsActivity;->shizukuAction()V

    return-void
.end method

.method static synthetic access$1300(Lcom/focus/launcher/SettingsActivity;)V
    .locals 0

    .line 41
    invoke-direct {p0}, Lcom/focus/launcher/SettingsActivity;->testShizuku()V

    return-void
.end method

.method static synthetic access$1400(Lcom/focus/launcher/SettingsActivity;Z)V
    .locals 0

    .line 41
    invoke-direct {p0, p1}, Lcom/focus/launcher/SettingsActivity;->setAppLock(Z)V

    return-void
.end method

.method static synthetic access$1500(Lcom/focus/launcher/SettingsActivity;Z)V
    .locals 0

    .line 41
    invoke-direct {p0, p1}, Lcom/focus/launcher/SettingsActivity;->setSettingsLock(Z)V

    return-void
.end method

.method static synthetic access$1600(Lcom/focus/launcher/SettingsActivity;)V
    .locals 0

    .line 41
    invoke-direct {p0}, Lcom/focus/launcher/SettingsActivity;->openSystemSettings()V

    return-void
.end method

.method static synthetic access$1700(Lcom/focus/launcher/SettingsActivity;)V
    .locals 0

    .line 41
    invoke-direct {p0}, Lcom/focus/launcher/SettingsActivity;->copyEmergencyCommand()V

    return-void
.end method

.method static synthetic access$1800(Lcom/focus/launcher/SettingsActivity;)V
    .locals 0

    .line 41
    invoke-direct {p0}, Lcom/focus/launcher/SettingsActivity;->showWellbeing()V

    return-void
.end method

.method static synthetic access$1900(Lcom/focus/launcher/SettingsActivity;)V
    .locals 0

    .line 41
    invoke-direct {p0}, Lcom/focus/launcher/SettingsActivity;->requestHomeRole()V

    return-void
.end method

.method static synthetic access$200(Lcom/focus/launcher/SettingsActivity;)V
    .locals 0

    .line 41
    invoke-direct {p0}, Lcom/focus/launcher/SettingsActivity;->pickTextSize()V

    return-void
.end method

.method static synthetic access$2000(Lcom/focus/launcher/SettingsActivity;)V
    .locals 0

    .line 41
    invoke-direct {p0}, Lcom/focus/launcher/SettingsActivity;->openBatterySettings()V

    return-void
.end method

.method static synthetic access$2100(Lcom/focus/launcher/SettingsActivity;)V
    .locals 0

    .line 41
    invoke-direct {p0}, Lcom/focus/launcher/SettingsActivity;->showAbout()V

    return-void
.end method

.method static synthetic access$2200(Lcom/focus/launcher/SettingsActivity;)V
    .locals 0

    .line 41
    invoke-direct {p0}, Lcom/focus/launcher/SettingsActivity;->showLastError()V

    return-void
.end method

.method static synthetic access$2300(Lcom/focus/launcher/SettingsActivity;Ljava/lang/String;)V
    .locals 0

    .line 41
    invoke-direct {p0, p1}, Lcom/focus/launcher/SettingsActivity;->applyLanguage(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2400(Lcom/focus/launcher/SettingsActivity;Ljava/lang/String;)V
    .locals 0

    .line 41
    invoke-direct {p0, p1}, Lcom/focus/launcher/SettingsActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2500(Lcom/focus/launcher/SettingsActivity;Ljava/lang/String;)V
    .locals 0

    .line 41
    invoke-direct {p0, p1}, Lcom/focus/launcher/SettingsActivity;->showProtectionError(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2600(Lcom/focus/launcher/SettingsActivity;)V
    .locals 0

    .line 41
    invoke-direct {p0}, Lcom/focus/launcher/SettingsActivity;->openUsageAccessSettings()V

    return-void
.end method

.method static synthetic access$2700(Lcom/focus/launcher/SettingsActivity;Landroid/widget/TextView;)V
    .locals 0

    .line 41
    invoke-direct {p0, p1}, Lcom/focus/launcher/SettingsActivity;->updateWellbeingText(Landroid/widget/TextView;)V

    return-void
.end method

.method static synthetic access$300(Lcom/focus/launcher/SettingsActivity;)V
    .locals 0

    .line 41
    invoke-direct {p0}, Lcom/focus/launcher/SettingsActivity;->pickFontWeight()V

    return-void
.end method

.method static synthetic access$400(Lcom/focus/launcher/SettingsActivity;)V
    .locals 0

    .line 41
    invoke-direct {p0}, Lcom/focus/launcher/SettingsActivity;->pickAccent()V

    return-void
.end method

.method static synthetic access$500(Lcom/focus/launcher/SettingsActivity;)V
    .locals 0

    .line 41
    invoke-direct {p0}, Lcom/focus/launcher/SettingsActivity;->pickClockSize()V

    return-void
.end method

.method static synthetic access$600(Lcom/focus/launcher/SettingsActivity;)V
    .locals 0

    .line 41
    invoke-direct {p0}, Lcom/focus/launcher/SettingsActivity;->pickAlign()V

    return-void
.end method

.method static synthetic access$700(Lcom/focus/launcher/SettingsActivity;)V
    .locals 0

    .line 41
    invoke-direct {p0}, Lcom/focus/launcher/SettingsActivity;->cityPicker()V

    return-void
.end method

.method static synthetic access$800(Lcom/focus/launcher/SettingsActivity;)V
    .locals 0

    .line 41
    invoke-direct {p0}, Lcom/focus/launcher/SettingsActivity;->updateNow()V

    return-void
.end method

.method static synthetic access$900(Lcom/focus/launcher/SettingsActivity;)V
    .locals 0

    .line 41
    invoke-direct {p0}, Lcom/focus/launcher/SettingsActivity;->enableDoubleTapLock()V

    return-void
.end method

.method private addActionRow(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 4

    .line 371
    invoke-virtual {p0}, Lcom/focus/launcher/SettingsActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    iget-object v1, p0, Lcom/focus/launcher/SettingsActivity;->container:Landroid/widget/LinearLayout;

    const v2, 0x7f050016

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v1, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    .line 372
    const v1, 0x7f0d006f

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 373
    invoke-static {p0}, Lcom/focus/launcher/Ui;->appTypeface(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 374
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 375
    const p1, 0x7f0d0070

    invoke-virtual {v0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 376
    invoke-static {p0}, Lcom/focus/launcher/Ui;->regular(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 377
    if-eqz p2, :cond_0

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 378
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 379
    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 381
    :cond_0
    new-instance p1, Lcom/focus/launcher/SettingsActivity$38;

    invoke-direct {p1, p0, p3}, Lcom/focus/launcher/SettingsActivity$38;-><init>(Lcom/focus/launcher/SettingsActivity;Ljava/lang/Runnable;)V

    invoke-virtual {v0, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 387
    iget-object p1, p0, Lcom/focus/launcher/SettingsActivity;->container:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 388
    return-void
.end method

.method private addSection(Ljava/lang/String;)V
    .locals 3

    .line 359
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 360
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 361
    const/4 p1, 0x2

    const/high16 v1, 0x41300000    # 11.0f

    invoke-virtual {v0, p1, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 362
    const p1, 0x3e99999a    # 0.3f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 363
    invoke-static {p0}, Lcom/focus/launcher/Ui;->accent(Landroid/content/Context;)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 364
    invoke-static {p0}, Lcom/focus/launcher/Ui;->medium(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 365
    const/high16 p1, 0x41e00000    # 28.0f

    invoke-static {p0, p1}, Lcom/focus/launcher/Ui;->dp(Landroid/content/Context;F)I

    move-result p1

    .line 366
    const/high16 v1, 0x41d00000    # 26.0f

    invoke-static {p0, v1}, Lcom/focus/launcher/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {p0, v2}, Lcom/focus/launcher/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v0, p1, v1, p1, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 367
    iget-object p1, p0, Lcom/focus/launcher/SettingsActivity;->container:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 368
    return-void
.end method

.method private addSwitchRow(Ljava/lang/String;Ljava/lang/String;ZLcom/focus/launcher/SettingsActivity$ValueSetter;)V
    .locals 4

    .line 391
    invoke-virtual {p0}, Lcom/focus/launcher/SettingsActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    iget-object v1, p0, Lcom/focus/launcher/SettingsActivity;->container:Landroid/widget/LinearLayout;

    const v2, 0x7f050017

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v1, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    .line 392
    const v1, 0x7f0d006f

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 393
    invoke-static {p0}, Lcom/focus/launcher/Ui;->appTypeface(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 394
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 395
    const p1, 0x7f0d0070

    invoke-virtual {v0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 396
    invoke-static {p0}, Lcom/focus/launcher/Ui;->regular(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 397
    if-eqz p2, :cond_0

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 398
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 399
    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 401
    :cond_0
    const p1, 0x7f0d0071

    invoke-virtual {v0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Switch;

    .line 402
    invoke-virtual {p1, p3}, Landroid/widget/Switch;->setChecked(Z)V

    .line 403
    invoke-static {p0}, Lcom/focus/launcher/Ui;->regular(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/Switch;->setTypeface(Landroid/graphics/Typeface;)V

    .line 404
    invoke-virtual {p1}, Landroid/widget/Switch;->getThumbDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-static {p0}, Lcom/focus/launcher/Ui;->accent(Landroid/content/Context;)I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 405
    invoke-virtual {p1}, Landroid/widget/Switch;->getTrackDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    const p3, 0x33ffffff

    invoke-virtual {p2, p3}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 406
    new-instance p2, Lcom/focus/launcher/SettingsActivity$39;

    invoke-direct {p2, p0, p4}, Lcom/focus/launcher/SettingsActivity$39;-><init>(Lcom/focus/launcher/SettingsActivity;Lcom/focus/launcher/SettingsActivity$ValueSetter;)V

    invoke-virtual {p1, p2}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 412
    new-instance p2, Lcom/focus/launcher/SettingsActivity$40;

    invoke-direct {p2, p0, p1}, Lcom/focus/launcher/SettingsActivity$40;-><init>(Lcom/focus/launcher/SettingsActivity;Landroid/widget/Switch;)V

    invoke-virtual {v0, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 418
    iget-object p1, p0, Lcom/focus/launcher/SettingsActivity;->container:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 419
    return-void
.end method

.method private applyLanguage(Ljava/lang/String;)V
    .locals 1

    .line 435
    invoke-static {p0}, Lcom/focus/launcher/LocaleHelper;->code(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 436
    return-void

    .line 438
    :cond_0
    invoke-static {p0, p1}, Lcom/focus/launcher/Prefs;->setLanguage(Landroid/content/Context;Ljava/lang/String;)V

    .line 439
    invoke-static {p0}, Lcom/focus/launcher/LocaleHelper;->applySystemLocale(Landroid/app/Activity;)V

    .line 440
    invoke-virtual {p0}, Lcom/focus/launcher/SettingsActivity;->recreate()V

    .line 441
    return-void
.end method

.method private build()V
    .locals 6

    .line 96
    iget-object v0, p0, Lcom/focus/launcher/SettingsActivity;->container:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 98
    const v0, 0x7f09004c

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/focus/launcher/SettingsActivity;->addSection(Ljava/lang/String;)V

    .line 99
    const v0, 0x7f09004d

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0}, Lcom/focus/launcher/LocaleHelper;->displayName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/focus/launcher/SettingsActivity$3;

    invoke-direct {v2, p0}, Lcom/focus/launcher/SettingsActivity$3;-><init>(Lcom/focus/launcher/SettingsActivity;)V

    invoke-direct {p0, v0, v1, v2}, Lcom/focus/launcher/SettingsActivity;->addActionRow(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 106
    const v0, 0x7f090051

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/focus/launcher/SettingsActivity;->addSection(Ljava/lang/String;)V

    .line 107
    const v0, 0x7f090052

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0}, Lcom/focus/launcher/Ui;->textSizeName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/focus/launcher/SettingsActivity$4;

    invoke-direct {v2, p0}, Lcom/focus/launcher/SettingsActivity$4;-><init>(Lcom/focus/launcher/SettingsActivity;)V

    invoke-direct {p0, v0, v1, v2}, Lcom/focus/launcher/SettingsActivity;->addActionRow(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 113
    const v0, 0x7f090053

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0}, Lcom/focus/launcher/Ui;->fontWeightName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/focus/launcher/SettingsActivity$5;

    invoke-direct {v2, p0}, Lcom/focus/launcher/SettingsActivity$5;-><init>(Lcom/focus/launcher/SettingsActivity;)V

    invoke-direct {p0, v0, v1, v2}, Lcom/focus/launcher/SettingsActivity;->addActionRow(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 119
    const v0, 0x7f090054

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0}, Lcom/focus/launcher/Ui;->accentName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/focus/launcher/SettingsActivity$6;

    invoke-direct {v2, p0}, Lcom/focus/launcher/SettingsActivity$6;-><init>(Lcom/focus/launcher/SettingsActivity;)V

    invoke-direct {p0, v0, v1, v2}, Lcom/focus/launcher/SettingsActivity;->addActionRow(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 125
    const v0, 0x7f090055

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0}, Lcom/focus/launcher/Ui;->clockSizeName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/focus/launcher/SettingsActivity$7;

    invoke-direct {v2, p0}, Lcom/focus/launcher/SettingsActivity$7;-><init>(Lcom/focus/launcher/SettingsActivity;)V

    invoke-direct {p0, v0, v1, v2}, Lcom/focus/launcher/SettingsActivity;->addActionRow(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 131
    const v0, 0x7f090056

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0}, Lcom/focus/launcher/Ui;->alignName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/focus/launcher/SettingsActivity$8;

    invoke-direct {v2, p0}, Lcom/focus/launcher/SettingsActivity$8;-><init>(Lcom/focus/launcher/SettingsActivity;)V

    invoke-direct {p0, v0, v1, v2}, Lcom/focus/launcher/SettingsActivity;->addActionRow(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 137
    const v0, 0x7f090057

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const v1, 0x7f090058

    invoke-virtual {p0, v1}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0}, Lcom/focus/launcher/Prefs;->showHeader(Landroid/content/Context;)Z

    move-result v2

    new-instance v3, Lcom/focus/launcher/SettingsActivity$9;

    invoke-direct {v3, p0}, Lcom/focus/launcher/SettingsActivity$9;-><init>(Lcom/focus/launcher/SettingsActivity;)V

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/focus/launcher/SettingsActivity;->addSwitchRow(Ljava/lang/String;Ljava/lang/String;ZLcom/focus/launcher/SettingsActivity$ValueSetter;)V

    .line 143
    const v0, 0x7f090059

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const v1, 0x7f09005a

    invoke-virtual {p0, v1}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0}, Lcom/focus/launcher/Prefs;->sectionLetters(Landroid/content/Context;)Z

    move-result v2

    new-instance v3, Lcom/focus/launcher/SettingsActivity$10;

    invoke-direct {v3, p0}, Lcom/focus/launcher/SettingsActivity$10;-><init>(Lcom/focus/launcher/SettingsActivity;)V

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/focus/launcher/SettingsActivity;->addSwitchRow(Ljava/lang/String;Ljava/lang/String;ZLcom/focus/launcher/SettingsActivity$ValueSetter;)V

    .line 149
    const v0, 0x7f09005b

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const v1, 0x7f09005c

    invoke-virtual {p0, v1}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0}, Lcom/focus/launcher/Prefs;->animations(Landroid/content/Context;)Z

    move-result v2

    new-instance v3, Lcom/focus/launcher/SettingsActivity$11;

    invoke-direct {v3, p0}, Lcom/focus/launcher/SettingsActivity$11;-><init>(Lcom/focus/launcher/SettingsActivity;)V

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/focus/launcher/SettingsActivity;->addSwitchRow(Ljava/lang/String;Ljava/lang/String;ZLcom/focus/launcher/SettingsActivity$ValueSetter;)V

    .line 155
    const v0, 0x7f09005d

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const v1, 0x7f09005e

    invoke-virtual {p0, v1}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0}, Lcom/focus/launcher/Prefs;->haptics(Landroid/content/Context;)Z

    move-result v2

    new-instance v3, Lcom/focus/launcher/SettingsActivity$12;

    invoke-direct {v3, p0}, Lcom/focus/launcher/SettingsActivity$12;-><init>(Lcom/focus/launcher/SettingsActivity;)V

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/focus/launcher/SettingsActivity;->addSwitchRow(Ljava/lang/String;Ljava/lang/String;ZLcom/focus/launcher/SettingsActivity$ValueSetter;)V

    .line 162
    const v0, 0x7f0900a8

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/focus/launcher/SettingsActivity;->addSection(Ljava/lang/String;)V

    .line 163
    const v0, 0x7f0900a9

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const v1, 0x7f0900aa

    invoke-virtual {p0, v1}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 164
    invoke-static {p0}, Lcom/focus/launcher/Prefs;->weatherEnabled(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-static {p0}, Lcom/focus/launcher/Prefs;->weatherPlace(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    new-instance v3, Lcom/focus/launcher/SettingsActivity$13;

    invoke-direct {v3, p0}, Lcom/focus/launcher/SettingsActivity$13;-><init>(Lcom/focus/launcher/SettingsActivity;)V

    .line 163
    invoke-direct {p0, v0, v1, v2, v3}, Lcom/focus/launcher/SettingsActivity;->addSwitchRow(Ljava/lang/String;Ljava/lang/String;ZLcom/focus/launcher/SettingsActivity$ValueSetter;)V

    .line 176
    const v0, 0x7f0900ab

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0}, Lcom/focus/launcher/SettingsActivity;->citySummary()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/focus/launcher/SettingsActivity$14;

    invoke-direct {v2, p0}, Lcom/focus/launcher/SettingsActivity$14;-><init>(Lcom/focus/launcher/SettingsActivity;)V

    invoke-direct {p0, v0, v1, v2}, Lcom/focus/launcher/SettingsActivity;->addActionRow(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 182
    const v0, 0x7f0900ac

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0}, Lcom/focus/launcher/SettingsActivity;->weatherStatusSummary()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/focus/launcher/SettingsActivity$15;

    invoke-direct {v2, p0}, Lcom/focus/launcher/SettingsActivity$15;-><init>(Lcom/focus/launcher/SettingsActivity;)V

    invoke-direct {p0, v0, v1, v2}, Lcom/focus/launcher/SettingsActivity;->addActionRow(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 189
    const v0, 0x7f09005f

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/focus/launcher/SettingsActivity;->addSection(Ljava/lang/String;)V

    .line 190
    const v0, 0x7f090060

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const v1, 0x7f090061

    invoke-virtual {p0, v1}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0}, Lcom/focus/launcher/Prefs;->searchTasks(Landroid/content/Context;)Z

    move-result v2

    new-instance v3, Lcom/focus/launcher/SettingsActivity$16;

    invoke-direct {v3, p0}, Lcom/focus/launcher/SettingsActivity$16;-><init>(Lcom/focus/launcher/SettingsActivity;)V

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/focus/launcher/SettingsActivity;->addSwitchRow(Ljava/lang/String;Ljava/lang/String;ZLcom/focus/launcher/SettingsActivity$ValueSetter;)V

    .line 197
    const v0, 0x7f090062

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/focus/launcher/SettingsActivity;->addSection(Ljava/lang/String;)V

    .line 198
    const v0, 0x7f090063

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const v1, 0x7f090064

    invoke-virtual {p0, v1}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0}, Lcom/focus/launcher/Prefs;->hideStatusBar(Landroid/content/Context;)Z

    move-result v2

    new-instance v3, Lcom/focus/launcher/SettingsActivity$17;

    invoke-direct {v3, p0}, Lcom/focus/launcher/SettingsActivity$17;-><init>(Lcom/focus/launcher/SettingsActivity;)V

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/focus/launcher/SettingsActivity;->addSwitchRow(Ljava/lang/String;Ljava/lang/String;ZLcom/focus/launcher/SettingsActivity$ValueSetter;)V

    .line 204
    const v0, 0x7f090065

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const v1, 0x7f090066

    invoke-virtual {p0, v1}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0}, Lcom/focus/launcher/Prefs;->hideNavBar(Landroid/content/Context;)Z

    move-result v2

    new-instance v3, Lcom/focus/launcher/SettingsActivity$18;

    invoke-direct {v3, p0}, Lcom/focus/launcher/SettingsActivity$18;-><init>(Lcom/focus/launcher/SettingsActivity;)V

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/focus/launcher/SettingsActivity;->addSwitchRow(Ljava/lang/String;Ljava/lang/String;ZLcom/focus/launcher/SettingsActivity$ValueSetter;)V

    .line 210
    const v0, 0x7f090067

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const v1, 0x7f090068

    invoke-virtual {p0, v1}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0}, Lcom/focus/launcher/Prefs;->doubleTapLock(Landroid/content/Context;)Z

    move-result v2

    new-instance v3, Lcom/focus/launcher/SettingsActivity$19;

    invoke-direct {v3, p0}, Lcom/focus/launcher/SettingsActivity$19;-><init>(Lcom/focus/launcher/SettingsActivity;)V

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/focus/launcher/SettingsActivity;->addSwitchRow(Ljava/lang/String;Ljava/lang/String;ZLcom/focus/launcher/SettingsActivity$ValueSetter;)V

    .line 221
    const v0, 0x7f09006a

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/focus/launcher/SettingsActivity;->addSection(Ljava/lang/String;)V

    .line 222
    const v0, 0x7f09006b

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0}, Lcom/focus/launcher/Prefs;->pinned(Landroid/content/Context;)Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const v2, 0x7f09006e

    invoke-virtual {p0, v2, v1}, Lcom/focus/launcher/SettingsActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Lcom/focus/launcher/SettingsActivity$20;

    invoke-direct {v3, p0}, Lcom/focus/launcher/SettingsActivity$20;-><init>(Lcom/focus/launcher/SettingsActivity;)V

    invoke-direct {p0, v0, v1, v3}, Lcom/focus/launcher/SettingsActivity;->addActionRow(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 228
    const v0, 0x7f09006c

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0}, Lcom/focus/launcher/Prefs;->hidden(Landroid/content/Context;)Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0, v2, v1}, Lcom/focus/launcher/SettingsActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Lcom/focus/launcher/SettingsActivity$21;

    invoke-direct {v3, p0}, Lcom/focus/launcher/SettingsActivity$21;-><init>(Lcom/focus/launcher/SettingsActivity;)V

    invoke-direct {p0, v0, v1, v3}, Lcom/focus/launcher/SettingsActivity;->addActionRow(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 234
    const v0, 0x7f09006d

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0}, Lcom/focus/launcher/Prefs;->locked(Landroid/content/Context;)Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0, v2, v1}, Lcom/focus/launcher/SettingsActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/focus/launcher/SettingsActivity$22;

    invoke-direct {v2, p0}, Lcom/focus/launcher/SettingsActivity$22;-><init>(Lcom/focus/launcher/SettingsActivity;)V

    invoke-direct {p0, v0, v1, v2}, Lcom/focus/launcher/SettingsActivity;->addActionRow(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 241
    const v0, 0x7f09006f

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/focus/launcher/SettingsActivity;->addSection(Ljava/lang/String;)V

    .line 242
    const v0, 0x7f090070

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0}, Lcom/focus/launcher/PinManager;->hasPin(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_1

    const v1, 0x7f090071

    goto :goto_1

    :cond_1
    const v1, 0x7f090072

    :goto_1
    invoke-virtual {p0, v1}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/focus/launcher/SettingsActivity$23;

    invoke-direct {v2, p0}, Lcom/focus/launcher/SettingsActivity$23;-><init>(Lcom/focus/launcher/SettingsActivity;)V

    invoke-direct {p0, v0, v1, v2}, Lcom/focus/launcher/SettingsActivity;->addActionRow(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 248
    const v0, 0x7f0900c5

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/focus/launcher/SettingsActivity;->addSection(Ljava/lang/String;)V

    .line 249
    const v0, 0x7f0900c6

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0}, Lcom/focus/launcher/SettingsActivity;->shizukuStatus()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/focus/launcher/SettingsActivity$24;

    invoke-direct {v2, p0}, Lcom/focus/launcher/SettingsActivity$24;-><init>(Lcom/focus/launcher/SettingsActivity;)V

    invoke-direct {p0, v0, v1, v2}, Lcom/focus/launcher/SettingsActivity;->addActionRow(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 255
    const v0, 0x7f0900cd

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const v1, 0x7f0900ce

    invoke-virtual {p0, v1}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/focus/launcher/SettingsActivity$25;

    invoke-direct {v2, p0}, Lcom/focus/launcher/SettingsActivity$25;-><init>(Lcom/focus/launcher/SettingsActivity;)V

    invoke-direct {p0, v0, v1, v2}, Lcom/focus/launcher/SettingsActivity;->addActionRow(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 261
    const v0, 0x7f0900d3

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const v1, 0x7f0900d4

    invoke-virtual {p0, v1}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0}, Lcom/focus/launcher/Prefs;->appLockEnabled(Landroid/content/Context;)Z

    move-result v2

    new-instance v3, Lcom/focus/launcher/SettingsActivity$26;

    invoke-direct {v3, p0}, Lcom/focus/launcher/SettingsActivity$26;-><init>(Lcom/focus/launcher/SettingsActivity;)V

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/focus/launcher/SettingsActivity;->addSwitchRow(Ljava/lang/String;Ljava/lang/String;ZLcom/focus/launcher/SettingsActivity$ValueSetter;)V

    .line 267
    const v0, 0x7f0900db

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 268
    invoke-static {p0}, Lcom/focus/launcher/Prefs;->settingsProtection(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_2

    const v1, 0x7f0900dd

    goto :goto_2

    :cond_2
    const v1, 0x7f0900de

    :goto_2
    invoke-virtual {p0, v1}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 269
    invoke-static {p0}, Lcom/focus/launcher/Prefs;->settingsProtection(Landroid/content/Context;)Z

    move-result v2

    new-instance v3, Lcom/focus/launcher/SettingsActivity$27;

    invoke-direct {v3, p0}, Lcom/focus/launcher/SettingsActivity$27;-><init>(Lcom/focus/launcher/SettingsActivity;)V

    .line 267
    invoke-direct {p0, v0, v1, v2, v3}, Lcom/focus/launcher/SettingsActivity;->addSwitchRow(Ljava/lang/String;Ljava/lang/String;ZLcom/focus/launcher/SettingsActivity$ValueSetter;)V

    .line 275
    const v0, 0x7f0900df

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const v1, 0x7f0900e0

    invoke-virtual {p0, v1}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/focus/launcher/SettingsActivity$28;

    invoke-direct {v2, p0}, Lcom/focus/launcher/SettingsActivity$28;-><init>(Lcom/focus/launcher/SettingsActivity;)V

    invoke-direct {p0, v0, v1, v2}, Lcom/focus/launcher/SettingsActivity;->addActionRow(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 281
    const v0, 0x7f0900e1

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const v1, 0x7f0900e2

    invoke-virtual {p0, v1}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/focus/launcher/SettingsActivity$29;

    invoke-direct {v2, p0}, Lcom/focus/launcher/SettingsActivity$29;-><init>(Lcom/focus/launcher/SettingsActivity;)V

    invoke-direct {p0, v0, v1, v2}, Lcom/focus/launcher/SettingsActivity;->addActionRow(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 288
    const v0, 0x7f090076

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/focus/launcher/SettingsActivity;->addSection(Ljava/lang/String;)V

    .line 289
    invoke-static {p0}, Lcom/focus/launcher/Wellbeing;->hasPermission(Landroid/content/Context;)Z

    move-result v0

    .line 290
    if-eqz v0, :cond_3

    invoke-static {p0}, Lcom/focus/launcher/Wellbeing;->load(Landroid/content/Context;)Lcom/focus/launcher/Wellbeing$Snapshot;

    move-result-object v1

    goto :goto_3

    :cond_3
    const/4 v1, 0x0

    .line 292
    :goto_3
    if-nez v0, :cond_4

    .line 293
    nop

    .line 294
    invoke-static {p0}, Lcom/focus/launcher/Wellbeing;->permissionStatusName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 293
    const v2, 0x7f090078

    invoke-virtual {p0, v2, v1}, Lcom/focus/launcher/SettingsActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    goto :goto_4

    .line 295
    :cond_4
    if-nez v1, :cond_5

    .line 296
    const v1, 0x7f090079

    invoke-virtual {p0, v1}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_4

    .line 298
    :cond_5
    invoke-static {p0, v1}, Lcom/focus/launcher/Wellbeing;->summary(Landroid/content/Context;Lcom/focus/launcher/Wellbeing$Snapshot;)Ljava/lang/String;

    move-result-object v1

    .line 300
    :goto_4
    const v2, 0x7f090077

    invoke-virtual {p0, v2}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/focus/launcher/SettingsActivity$30;

    invoke-direct {v3, p0}, Lcom/focus/launcher/SettingsActivity$30;-><init>(Lcom/focus/launcher/SettingsActivity;)V

    invoke-direct {p0, v2, v1, v3}, Lcom/focus/launcher/SettingsActivity;->addActionRow(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 306
    const v1, 0x7f09007a

    invoke-virtual {p0, v1}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const v2, 0x7f09007b

    invoke-virtual {p0, v2}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {p0}, Lcom/focus/launcher/Prefs;->showScreenTime(Landroid/content/Context;)Z

    move-result v3

    new-instance v4, Lcom/focus/launcher/SettingsActivity$31;

    invoke-direct {v4, p0}, Lcom/focus/launcher/SettingsActivity$31;-><init>(Lcom/focus/launcher/SettingsActivity;)V

    invoke-direct {p0, v1, v2, v3, v4}, Lcom/focus/launcher/SettingsActivity;->addSwitchRow(Ljava/lang/String;Ljava/lang/String;ZLcom/focus/launcher/SettingsActivity$ValueSetter;)V

    .line 312
    const v1, 0x7f09007c

    invoke-virtual {p0, v1}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    if-eqz v0, :cond_6

    const v0, 0x7f09007d

    goto :goto_5

    :cond_6
    const v0, 0x7f09007e

    :goto_5
    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Lcom/focus/launcher/SettingsActivity$32;

    invoke-direct {v2, p0}, Lcom/focus/launcher/SettingsActivity$32;-><init>(Lcom/focus/launcher/SettingsActivity;)V

    invoke-direct {p0, v1, v0, v2}, Lcom/focus/launcher/SettingsActivity;->addActionRow(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 319
    const v0, 0x7f090080

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/focus/launcher/SettingsActivity;->addSection(Ljava/lang/String;)V

    .line 320
    invoke-static {}, Lcom/focus/launcher/ToolsRegistry;->available()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/focus/launcher/Tool;

    .line 321
    invoke-interface {v1, p0}, Lcom/focus/launcher/Tool;->title(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    const v3, 0x7f09007f

    invoke-virtual {p0, v3}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1}, Lcom/focus/launcher/Tool;->id()Ljava/lang/String;

    move-result-object v4

    invoke-static {p0, v4}, Lcom/focus/launcher/ToolsStore;->isEnabled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v4

    new-instance v5, Lcom/focus/launcher/SettingsActivity$33;

    invoke-direct {v5, p0, v1}, Lcom/focus/launcher/SettingsActivity$33;-><init>(Lcom/focus/launcher/SettingsActivity;Lcom/focus/launcher/Tool;)V

    invoke-direct {p0, v2, v3, v4, v5}, Lcom/focus/launcher/SettingsActivity;->addSwitchRow(Ljava/lang/String;Ljava/lang/String;ZLcom/focus/launcher/SettingsActivity$ValueSetter;)V

    .line 327
    goto :goto_6

    .line 329
    :cond_7
    const v0, 0x7f090081

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/focus/launcher/SettingsActivity;->addSection(Ljava/lang/String;)V

    .line 330
    const v0, 0x7f090082

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0}, Lcom/focus/launcher/SettingsActivity;->isDefaultLauncher()Z

    move-result v1

    if-eqz v1, :cond_8

    const v1, 0x7f090083

    goto :goto_7

    :cond_8
    const v1, 0x7f090084

    :goto_7
    invoke-virtual {p0, v1}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/focus/launcher/SettingsActivity$34;

    invoke-direct {v2, p0}, Lcom/focus/launcher/SettingsActivity$34;-><init>(Lcom/focus/launcher/SettingsActivity;)V

    invoke-direct {p0, v0, v1, v2}, Lcom/focus/launcher/SettingsActivity;->addActionRow(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 336
    const v0, 0x7f090087

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const v1, 0x7f090088

    invoke-virtual {p0, v1}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/focus/launcher/SettingsActivity$35;

    invoke-direct {v2, p0}, Lcom/focus/launcher/SettingsActivity$35;-><init>(Lcom/focus/launcher/SettingsActivity;)V

    invoke-direct {p0, v0, v1, v2}, Lcom/focus/launcher/SettingsActivity;->addActionRow(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 342
    const v0, 0x7f090089

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const v1, 0x7f09008a

    invoke-virtual {p0, v1}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/focus/launcher/SettingsActivity$36;

    invoke-direct {v2, p0}, Lcom/focus/launcher/SettingsActivity$36;-><init>(Lcom/focus/launcher/SettingsActivity;)V

    invoke-direct {p0, v0, v1, v2}, Lcom/focus/launcher/SettingsActivity;->addActionRow(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 348
    invoke-static {p0}, Lcom/focus/launcher/Prefs;->lastError(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_9

    .line 349
    const v0, 0x7f09008b

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const v1, 0x7f09008c

    invoke-virtual {p0, v1}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/focus/launcher/SettingsActivity$37;

    invoke-direct {v2, p0}, Lcom/focus/launcher/SettingsActivity$37;-><init>(Lcom/focus/launcher/SettingsActivity;)V

    invoke-direct {p0, v0, v1, v2}, Lcom/focus/launcher/SettingsActivity;->addActionRow(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 356
    :cond_9
    return-void
.end method

.method private cityPicker()V
    .locals 8

    .line 504
    new-instance v5, Landroid/app/Dialog;

    const v0, 0x7f0c0002

    invoke-direct {v5, p0, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 505
    const v0, 0x7f050009

    invoke-virtual {v5, v0}, Landroid/app/Dialog;->setContentView(I)V

    .line 506
    invoke-virtual {v5}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 507
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 508
    new-instance v2, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v2, v1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v2}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 510
    :cond_0
    const v0, 0x7f0d002d

    invoke-virtual {v5, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Landroid/widget/EditText;

    .line 511
    const v0, 0x7f0d002e

    invoke-virtual {v5, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Landroid/widget/TextView;

    .line 512
    const v0, 0x7f0d002f

    invoke-virtual {v5, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Landroid/widget/LinearLayout;

    .line 513
    const v0, 0x7f0d0031

    invoke-virtual {v5, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Landroid/widget/TextView;

    .line 514
    const v0, 0x7f0d0030

    invoke-virtual {v5, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Landroid/widget/TextView;

    .line 515
    invoke-static {p0}, Lcom/focus/launcher/Ui;->regular(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;)V

    .line 516
    invoke-static {p0}, Lcom/focus/launcher/Ui;->regular(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 517
    invoke-static {p0}, Lcom/focus/launcher/Ui;->appTypeface(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 518
    invoke-static {p0}, Lcom/focus/launcher/Ui;->appTypeface(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 519
    invoke-static {p0}, Lcom/focus/launcher/Ui;->accent(Landroid/content/Context;)I

    move-result v0

    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 520
    invoke-static {p0}, Lcom/focus/launcher/Prefs;->weatherPlace(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    const/16 v1, 0x8

    :cond_1
    invoke-virtual {v7, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 521
    invoke-static {p0}, Lcom/focus/launcher/Prefs;->weatherPlace(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 522
    if-eqz v0, :cond_2

    .line 523
    invoke-virtual {v2, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 524
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {v2, v0}, Landroid/widget/EditText;->setSelection(I)V

    .line 526
    :cond_2
    new-instance v0, Lcom/focus/launcher/SettingsActivity$42;

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/focus/launcher/SettingsActivity$42;-><init>(Lcom/focus/launcher/SettingsActivity;Landroid/widget/EditText;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/app/Dialog;)V

    .line 607
    new-instance v1, Lcom/focus/launcher/SettingsActivity$43;

    invoke-direct {v1, p0, v0}, Lcom/focus/launcher/SettingsActivity$43;-><init>(Lcom/focus/launcher/SettingsActivity;Ljava/lang/Runnable;)V

    invoke-virtual {v6, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 613
    new-instance v1, Lcom/focus/launcher/SettingsActivity$44;

    invoke-direct {v1, p0, v0}, Lcom/focus/launcher/SettingsActivity$44;-><init>(Lcom/focus/launcher/SettingsActivity;Ljava/lang/Runnable;)V

    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 623
    new-instance v0, Lcom/focus/launcher/SettingsActivity$45;

    invoke-direct {v0, p0, v5}, Lcom/focus/launcher/SettingsActivity$45;-><init>(Lcom/focus/launcher/SettingsActivity;Landroid/app/Dialog;)V

    invoke-virtual {v7, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 632
    invoke-virtual {v5}, Landroid/app/Dialog;->show()V

    .line 633
    invoke-virtual {v5}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 634
    if-eqz v0, :cond_3

    .line 635
    invoke-virtual {p0}, Lcom/focus/launcher/SettingsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    .line 636
    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v1, v1

    const v3, 0x3f666666    # 0.9f

    mul-float/2addr v1, v3

    float-to-int v1, v1

    const/4 v3, -0x2

    invoke-virtual {v0, v1, v3}, Landroid/view/Window;->setLayout(II)V

    .line 637
    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    .line 638
    const v3, 0x3f19999a    # 0.6f

    iput v3, v1, Landroid/view/WindowManager$LayoutParams;->dimAmount:F

    .line 639
    invoke-virtual {v0, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 640
    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 641
    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 643
    :cond_3
    invoke-virtual {v2}, Landroid/widget/EditText;->requestFocus()Z

    .line 644
    return-void
.end method

.method private citySummary()Ljava/lang/String;
    .locals 4

    .line 444
    invoke-static {p0}, Lcom/focus/launcher/Prefs;->weatherPlace(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 445
    if-nez v0, :cond_0

    .line 446
    const v0, 0x7f0900ad

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 448
    :cond_0
    invoke-static {p0}, Lcom/focus/launcher/Prefs;->weatherRegion(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 449
    invoke-static {p0}, Lcom/focus/launcher/Prefs;->weatherCountry(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    .line 450
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 451
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 452
    const-string v0, ", "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 454
    :cond_1
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    .line 455
    const-string v0, " \u00b7 "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 457
    :cond_2
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private copyEmergencyCommand()V
    .locals 3

    .line 937
    const-string v0, "clipboard"

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    .line 938
    if-nez v0, :cond_0

    .line 939
    const v0, 0x7f090020

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/focus/launcher/SettingsActivity;->toast(Ljava/lang/String;)V

    .line 940
    return-void

    .line 942
    :cond_0
    const/high16 v1, 0x7f090000

    invoke-virtual {p0, v1}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const v2, 0x7f0900ed

    invoke-virtual {p0, v2}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 943
    const v0, 0x7f0900e3

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/focus/launcher/SettingsActivity;->toast(Ljava/lang/String;)V

    .line 944
    return-void
.end method

.method private disableDoubleTapLock()V
    .locals 3

    .line 991
    const-string v0, "device_policy"

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/admin/DevicePolicyManager;

    .line 992
    new-instance v1, Landroid/content/ComponentName;

    const-class v2, Lcom/focus/launcher/FocusDeviceAdminReceiver;

    invoke-direct {v1, p0, v2}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 993
    if-eqz v0, :cond_0

    invoke-virtual {v0, v1}, Landroid/app/admin/DevicePolicyManager;->isAdminActive(Landroid/content/ComponentName;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 995
    :try_start_0
    invoke-virtual {v0, v1}, Landroid/app/admin/DevicePolicyManager;->removeActiveAdmin(Landroid/content/ComponentName;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 997
    goto :goto_0

    .line 996
    :catch_0
    move-exception v0

    .line 999
    :cond_0
    :goto_0
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/focus/launcher/Prefs;->setDoubleTapLock(Landroid/content/Context;Z)V

    .line 1000
    return-void
.end method

.method private enableDoubleTapLock()V
    .locals 4

    .line 967
    const-string v0, "device_policy"

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/admin/DevicePolicyManager;

    .line 968
    new-instance v1, Landroid/content/ComponentName;

    const-class v2, Lcom/focus/launcher/FocusDeviceAdminReceiver;

    invoke-direct {v1, p0, v2}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 969
    const v2, 0x7f090021

    if-nez v0, :cond_0

    .line 970
    invoke-virtual {p0, v2}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/focus/launcher/SettingsActivity;->toast(Ljava/lang/String;)V

    .line 971
    invoke-direct {p0}, Lcom/focus/launcher/SettingsActivity;->build()V

    .line 972
    return-void

    .line 974
    :cond_0
    const/4 v3, 0x1

    invoke-static {p0, v3}, Lcom/focus/launcher/Prefs;->setDoubleTapLock(Landroid/content/Context;Z)V

    .line 975
    invoke-virtual {v0, v1}, Landroid/app/admin/DevicePolicyManager;->isAdminActive(Landroid/content/ComponentName;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 976
    return-void

    .line 978
    :cond_1
    new-instance v0, Landroid/content/Intent;

    const-string v3, "android.app.action.ADD_DEVICE_ADMIN"

    invoke-direct {v0, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 979
    const-string v3, "android.app.extra.DEVICE_ADMIN"

    invoke-virtual {v0, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 980
    const v1, 0x7f090069

    invoke-virtual {p0, v1}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v3, "android.app.extra.ADD_EXPLANATION"

    invoke-virtual {v0, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 982
    :try_start_0
    invoke-static {p0, v0}, Lcom/focus/launcher/SystemLock;->openSettings(Landroid/app/Activity;Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 987
    goto :goto_0

    .line 983
    :catch_0
    move-exception v0

    .line 984
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/focus/launcher/Prefs;->setDoubleTapLock(Landroid/content/Context;Z)V

    .line 985
    invoke-virtual {p0, v2}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/focus/launcher/SettingsActivity;->toast(Ljava/lang/String;)V

    .line 986
    invoke-direct {p0}, Lcom/focus/launcher/SettingsActivity;->build()V

    .line 988
    :goto_0
    return-void
.end method

.method private isDefaultLauncher()Z
    .locals 3

    .line 1104
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.MAIN"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "android.intent.category.HOME"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 1105
    invoke-virtual {p0}, Lcom/focus/launcher/SettingsActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const/high16 v2, 0x10000

    invoke-virtual {v1, v0, v2}, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;

    move-result-object v0

    .line 1106
    if-eqz v0, :cond_0

    iget-object v1, v0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Lcom/focus/launcher/SettingsActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    iget-object v0, v0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v0, v0, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private openBatterySettings()V
    .locals 3

    .line 1129
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.REQUEST_IGNORE_BATTERY_OPTIMIZATIONS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1130
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "package:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/focus/launcher/SettingsActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 1131
    invoke-static {p0, v0}, Lcom/focus/launcher/SystemLock;->openSettings(Landroid/app/Activity;Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1138
    goto :goto_0

    .line 1132
    :catch_0
    move-exception v0

    .line 1134
    :try_start_1
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.IGNORE_BATTERY_OPTIMIZATION_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-static {p0, v0}, Lcom/focus/launcher/SystemLock;->openSettings(Landroid/app/Activity;Landroid/content/Intent;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 1137
    goto :goto_0

    .line 1135
    :catch_1
    move-exception v0

    .line 1136
    const v0, 0x7f090021

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/focus/launcher/SettingsActivity;->toast(Ljava/lang/String;)V

    .line 1139
    :goto_0
    return-void
.end method

.method private openShizukuApp()V
    .locals 2

    .line 800
    :try_start_0
    invoke-virtual {p0}, Lcom/focus/launcher/SettingsActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v1, "moe.shizuku.privileged.api"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 801
    if-eqz v0, :cond_0

    .line 802
    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 803
    return-void

    .line 806
    :cond_0
    goto :goto_0

    .line 805
    :catch_0
    move-exception v0

    .line 807
    :goto_0
    const v0, 0x7f090020

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/focus/launcher/SettingsActivity;->toast(Ljava/lang/String;)V

    .line 808
    return-void
.end method

.method private openSystemSettings()V
    .locals 2

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-static {p0, v0}, Lcom/focus/launcher/SystemLock;->openSettings(Landroid/app/Activity;Landroid/content/Intent;)V

    return-void
.end method

.method private openUsageAccessSettings()V
    .locals 4

    .line 1091
    const-string v0, "android.settings.USAGE_ACCESS_SETTINGS"

    :try_start_0
    new-instance v1, Landroid/content/Intent;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "package:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p0}, Lcom/focus/launcher/SettingsActivity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-static {p0, v1}, Lcom/focus/launcher/SystemLock;->openSettings(Landroid/app/Activity;Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1092
    return-void

    .line 1093
    :catch_0
    move-exception v1

    .line 1096
    :try_start_1
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-static {p0, v1}, Lcom/focus/launcher/SystemLock;->openSettings(Landroid/app/Activity;Landroid/content/Intent;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 1097
    return-void

    .line 1098
    :catch_1
    move-exception v0

    .line 1100
    const v0, 0x7f09009b

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/focus/launcher/SettingsActivity;->toast(Ljava/lang/String;)V

    .line 1101
    return-void
.end method

.method private pickAccent()V
    .locals 4

    .line 716
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 717
    const v1, 0x7f090054

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 718
    const v1, 0x7f0b0001

    invoke-static {p0, v1}, Lcom/focus/launcher/Ui;->names(Landroid/content/Context;I)[Ljava/lang/String;

    move-result-object v1

    invoke-static {p0}, Lcom/focus/launcher/Prefs;->accentIndex(Landroid/content/Context;)I

    move-result v2

    new-instance v3, Lcom/focus/launcher/SettingsActivity$49;

    invoke-direct {v3, p0}, Lcom/focus/launcher/SettingsActivity$49;-><init>(Lcom/focus/launcher/SettingsActivity;)V

    invoke-virtual {v0, v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 726
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 727
    return-void
.end method

.method private pickAlign()V
    .locals 4

    .line 744
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 745
    const v1, 0x7f090056

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 746
    const v1, 0x7f0b0005

    invoke-static {p0, v1}, Lcom/focus/launcher/Ui;->names(Landroid/content/Context;I)[Ljava/lang/String;

    move-result-object v1

    invoke-static {p0}, Lcom/focus/launcher/Prefs;->alignLevel(Landroid/content/Context;)I

    move-result v2

    new-instance v3, Lcom/focus/launcher/SettingsActivity$51;

    invoke-direct {v3, p0}, Lcom/focus/launcher/SettingsActivity$51;-><init>(Lcom/focus/launcher/SettingsActivity;)V

    invoke-virtual {v0, v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 754
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 755
    return-void
.end method

.method private pickClockSize()V
    .locals 4

    .line 730
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 731
    const v1, 0x7f090055

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 732
    const v1, 0x7f0b0003

    invoke-static {p0, v1}, Lcom/focus/launcher/Ui;->names(Landroid/content/Context;I)[Ljava/lang/String;

    move-result-object v1

    invoke-static {p0}, Lcom/focus/launcher/Prefs;->clockSizeLevel(Landroid/content/Context;)I

    move-result v2

    new-instance v3, Lcom/focus/launcher/SettingsActivity$50;

    invoke-direct {v3, p0}, Lcom/focus/launcher/SettingsActivity$50;-><init>(Lcom/focus/launcher/SettingsActivity;)V

    invoke-virtual {v0, v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 740
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 741
    return-void
.end method

.method private pickFontWeight()V
    .locals 4

    .line 702
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 703
    const v1, 0x7f090053

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 704
    const v1, 0x7f0b0004

    invoke-static {p0, v1}, Lcom/focus/launcher/Ui;->names(Landroid/content/Context;I)[Ljava/lang/String;

    move-result-object v1

    invoke-static {p0}, Lcom/focus/launcher/Prefs;->fontWeightLevel(Landroid/content/Context;)I

    move-result v2

    new-instance v3, Lcom/focus/launcher/SettingsActivity$48;

    invoke-direct {v3, p0}, Lcom/focus/launcher/SettingsActivity$48;-><init>(Lcom/focus/launcher/SettingsActivity;)V

    invoke-virtual {v0, v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 712
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 713
    return-void
.end method

.method private pickLanguage()V
    .locals 4

    .line 422
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 423
    const v1, 0x7f09004e

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 424
    const/high16 v1, 0x7f0b0000

    invoke-static {p0, v1}, Lcom/focus/launcher/Ui;->names(Landroid/content/Context;I)[Ljava/lang/String;

    move-result-object v1

    invoke-static {p0}, Lcom/focus/launcher/LocaleHelper;->index(Landroid/content/Context;)I

    move-result v2

    new-instance v3, Lcom/focus/launcher/SettingsActivity$41;

    invoke-direct {v3, p0}, Lcom/focus/launcher/SettingsActivity$41;-><init>(Lcom/focus/launcher/SettingsActivity;)V

    invoke-virtual {v0, v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 431
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 432
    return-void
.end method

.method private pickTextSize()V
    .locals 4

    .line 688
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 689
    const v1, 0x7f090052

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 690
    const v1, 0x7f0b0002

    invoke-static {p0, v1}, Lcom/focus/launcher/Ui;->names(Landroid/content/Context;I)[Ljava/lang/String;

    move-result-object v1

    invoke-static {p0}, Lcom/focus/launcher/Prefs;->textSizeLevel(Landroid/content/Context;)I

    move-result v2

    new-instance v3, Lcom/focus/launcher/SettingsActivity$47;

    invoke-direct {v3, p0}, Lcom/focus/launcher/SettingsActivity$47;-><init>(Lcom/focus/launcher/SettingsActivity;)V

    invoke-virtual {v0, v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 698
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 699
    return-void
.end method

.method private pinOptions()V
    .locals 3

    .line 947
    invoke-static {p0}, Lcom/focus/launcher/PinManager;->hasPin(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 948
    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/focus/launcher/PinActivity;->createIntent(Landroid/content/Context;ILjava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->startActivity(Landroid/content/Intent;)V

    .line 949
    return-void

    .line 951
    :cond_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 952
    const v1, 0x7f090075

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 953
    const v1, 0x7f0900f2

    invoke-virtual {p0, v1}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const v2, 0x7f0900f4

    invoke-virtual {p0, v2}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/focus/launcher/SettingsActivity$56;

    invoke-direct {v2, p0}, Lcom/focus/launcher/SettingsActivity$56;-><init>(Lcom/focus/launcher/SettingsActivity;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 963
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 964
    return-void
.end method

.method private relativeTime(J)Ljava/lang/String;
    .locals 3

    .line 487
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sub-long/2addr v0, p1

    .line 488
    const-wide/32 p1, 0xea60

    cmp-long v2, v0, p1

    if-gez v2, :cond_0

    .line 489
    const p1, 0x7f0900c2

    invoke-virtual {p0, p1}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 491
    :cond_0
    div-long/2addr v0, p1

    .line 492
    const-wide/16 p1, 0x3c

    cmp-long v2, v0, p1

    if-gez v2, :cond_1

    .line 493
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const p2, 0x7f0900c3

    invoke-virtual {p0, p2, p1}, Lcom/focus/launcher/SettingsActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 495
    :cond_1
    div-long/2addr v0, p1

    .line 496
    const-wide/16 p1, 0x18

    cmp-long v2, v0, p1

    if-gez v2, :cond_2

    .line 497
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const p2, 0x7f0900c4

    invoke-virtual {p0, p2, p1}, Lcom/focus/launcher/SettingsActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 499
    :cond_2
    div-long/2addr v0, p1

    .line 500
    invoke-virtual {p0}, Lcom/focus/launcher/SettingsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    long-to-int p2, v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const v1, 0x7f0a0003

    invoke-virtual {p1, v1, p2, v0}, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private requestHomeRole()V
    .locals 3

    .line 1110
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-lt v0, v1, :cond_1

    .line 1111
    const-class v0, Landroid/app/role/RoleManager;

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/role/RoleManager;

    .line 1112
    const-string v1, "android.app.role.HOME"

    if-eqz v0, :cond_0

    invoke-virtual {v0, v1}, Landroid/app/role/RoleManager;->isRoleHeld(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1113
    const v0, 0x7f090085

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/focus/launcher/SettingsActivity;->toast(Ljava/lang/String;)V

    .line 1114
    return-void

    .line 1116
    :cond_0
    if-eqz v0, :cond_1

    invoke-virtual {v0, v1}, Landroid/app/role/RoleManager;->isRoleAvailable(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 1118
    :try_start_0
    invoke-virtual {v0, v1}, Landroid/app/role/RoleManager;->createRequestRoleIntent(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1119
    return-void

    .line 1120
    :catch_0
    move-exception v0

    .line 1124
    :cond_1
    const v0, 0x7f090086

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/focus/launcher/SettingsActivity;->toast(Ljava/lang/String;)V

    .line 1125
    return-void
.end method

.method disableAppLock()V
    .locals 1

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/focus/launcher/Prefs;->setAppLockEnabled(Landroid/content/Context;Z)V

    invoke-static {p0}, Lcom/focus/launcher/AppLockService;->stop(Landroid/content/Context;)V

    const v0, 0x7f0900e6

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/focus/launcher/SettingsActivity;->toast(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/focus/launcher/SettingsActivity;->build()V

    return-void
.end method

.method private setAppLock(Z)V
    .locals 3

    if-nez p1, :cond_enable

    invoke-static {p0}, Lcom/focus/launcher/Prefs;->appLockEnabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_noop

    invoke-static {p0}, Lcom/focus/launcher/PinManager;->hasPassword(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_force_off

    invoke-direct {p0}, Lcom/focus/launcher/SettingsActivity;->build()V

    const v0, 0x7f0900d3

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    new-instance v2, Lcom/focus/launcher/SettingsActivity$63;

    invoke-direct {v2, p0}, Lcom/focus/launcher/SettingsActivity$63;-><init>(Lcom/focus/launcher/SettingsActivity;)V

    invoke-static {p0, v0, v1, v2}, Lcom/focus/launcher/PinDialog;->show(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void

    :cond_force_off
    invoke-virtual {p0}, Lcom/focus/launcher/SettingsActivity;->disableAppLock()V

    return-void

    :cond_noop
    invoke-direct {p0}, Lcom/focus/launcher/SettingsActivity;->build()V

    return-void

    :cond_enable
    invoke-static {p0}, Lcom/focus/launcher/PinManager;->hasPassword(Landroid/content/Context;)Z

    move-result p1

    const/4 v0, 0x1

    if-eqz p1, :cond_need_password

    goto :cond_1

    :cond_need_password
    const p1, 0x7f0900d5

    invoke-virtual {p0, p1}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/focus/launcher/SettingsActivity;->toast(Ljava/lang/String;)V

    invoke-static {p0}, Lcom/focus/launcher/PinManager;->hasPin(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_create

    const/4 p1, 0x2

    goto :goto_pin

    :cond_create
    const/4 p1, 0x1

    :goto_pin
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcom/focus/launcher/PinActivity;->createIntent(Landroid/content/Context;ILjava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/focus/launcher/SettingsActivity;->startActivity(Landroid/content/Intent;)V

    invoke-direct {p0}, Lcom/focus/launcher/SettingsActivity;->build()V

    return-void

    :cond_1
    invoke-static {p0}, Lcom/focus/launcher/Wellbeing;->hasPermission(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 847
    const p1, 0x7f0900d6

    invoke-virtual {p0, p1}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/focus/launcher/SettingsActivity;->toast(Ljava/lang/String;)V

    .line 848
    invoke-direct {p0}, Lcom/focus/launcher/SettingsActivity;->showWellbeing()V

    .line 849
    invoke-direct {p0}, Lcom/focus/launcher/SettingsActivity;->build()V

    .line 850
    return-void

    .line 852
    :cond_2
    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_3

    invoke-static {p0}, Lcom/focus/launcher/ShizukuShell;->hasPermission(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_3

    .line 853
    const p1, 0x7f0900d7

    invoke-virtual {p0, p1}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/focus/launcher/SettingsActivity;->toast(Ljava/lang/String;)V

    .line 855
    :try_start_0
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.settings.action.MANAGE_OVERLAY_PERMISSION"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "package:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 856
    invoke-virtual {p0}, Lcom/focus/launcher/SettingsActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 855
    invoke-static {p0, p1}, Lcom/focus/launcher/SystemLock;->openSettings(Landroid/app/Activity;Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 859
    goto :goto_0

    .line 857
    :catch_0
    move-exception p1

    .line 858
    const p1, 0x7f090020

    invoke-virtual {p0, p1}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/focus/launcher/SettingsActivity;->toast(Ljava/lang/String;)V

    .line 860
    :goto_0
    invoke-direct {p0}, Lcom/focus/launcher/SettingsActivity;->build()V

    .line 861
    return-void

    .line 863
    :cond_3
    invoke-static {p0, v0}, Lcom/focus/launcher/Prefs;->setAppLockEnabled(Landroid/content/Context;Z)V

    .line 864
    invoke-static {p0}, Lcom/focus/launcher/AppLockService;->start(Landroid/content/Context;)V

    .line 865
    const p1, 0x7f0900e5

    invoke-virtual {p0, p1}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/focus/launcher/SettingsActivity;->toast(Ljava/lang/String;)V

    .line 866
    invoke-direct {p0}, Lcom/focus/launcher/SettingsActivity;->build()V

    .line 867
    return-void
.end method

.method applySettingsLock(Z)V
    .locals 2

    invoke-direct {p0}, Lcom/focus/launcher/SettingsActivity;->build()V

    new-instance v0, Lcom/focus/launcher/SettingsActivity$53;

    invoke-direct {v0, p0, p1}, Lcom/focus/launcher/SettingsActivity$53;-><init>(Lcom/focus/launcher/SettingsActivity;Z)V

    invoke-static {p0, p1, v0}, Lcom/focus/launcher/SystemLock;->setProtection(Landroid/content/Context;ZLcom/focus/launcher/ShizukuShell$Callback;)V

    return-void
.end method

.method private setSettingsLock(Z)V
    .locals 3

    if-nez p1, :cond_enable

    invoke-static {p0}, Lcom/focus/launcher/Prefs;->settingsProtection(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_noop

    invoke-static {p0}, Lcom/focus/launcher/PinManager;->hasPassword(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_force_off

    invoke-direct {p0}, Lcom/focus/launcher/SettingsActivity;->build()V

    const v0, 0x7f0900db

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    new-instance v2, Lcom/focus/launcher/SettingsActivity$62;

    invoke-direct {v2, p0}, Lcom/focus/launcher/SettingsActivity$62;-><init>(Lcom/focus/launcher/SettingsActivity;)V

    invoke-static {p0, v0, v1, v2}, Lcom/focus/launcher/PinDialog;->show(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void

    :cond_force_off
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->applySettingsLock(Z)V

    return-void

    :cond_noop
    invoke-direct {p0}, Lcom/focus/launcher/SettingsActivity;->build()V

    return-void

    :cond_enable
    invoke-static {p0}, Lcom/focus/launcher/PinManager;->hasPassword(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_need_password

    invoke-static {p0}, Lcom/focus/launcher/Wellbeing;->hasPermission(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_need_usage

    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_need_overlay

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->applySettingsLock(Z)V

    return-void

    :cond_need_password
    const v0, 0x7f0900d5

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/focus/launcher/SettingsActivity;->toast(Ljava/lang/String;)V

    invoke-static {p0}, Lcom/focus/launcher/PinManager;->hasPin(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_create

    const/4 v0, 0x2

    goto :goto_pin

    :cond_create
    const/4 v0, 0x1

    :goto_pin
    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/focus/launcher/PinActivity;->createIntent(Landroid/content/Context;ILjava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->startActivity(Landroid/content/Intent;)V

    invoke-direct {p0}, Lcom/focus/launcher/SettingsActivity;->build()V

    return-void

    :cond_need_usage
    const v0, 0x7f0900d6

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/focus/launcher/SettingsActivity;->toast(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/focus/launcher/SettingsActivity;->showWellbeing()V

    invoke-direct {p0}, Lcom/focus/launcher/SettingsActivity;->build()V

    return-void

    :cond_need_overlay
    const v0, 0x7f0900d7

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/focus/launcher/SettingsActivity;->toast(Ljava/lang/String;)V

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.action.MANAGE_OVERLAY_PERMISSION"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-static {p0, v0}, Lcom/focus/launcher/SystemLock;->openSettings(Landroid/app/Activity;Landroid/content/Intent;)V

    invoke-direct {p0}, Lcom/focus/launcher/SettingsActivity;->build()V

    return-void
.end method

.method private shizukuAction()V
    .locals 3

    .line 773
    invoke-static {p0}, Lcom/focus/launcher/ShizukuShell;->state(Landroid/content/Context;)I

    move-result v0

    .line 774
    if-nez v0, :cond_0

    .line 776
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    const-string v2, "https://shizuku.rikka.app/download/"

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 779
    goto :goto_0

    .line 777
    :catch_0
    move-exception v0

    .line 778
    const v0, 0x7f090020

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/focus/launcher/SettingsActivity;->toast(Ljava/lang/String;)V

    .line 780
    :goto_0
    return-void

    .line 782
    :cond_0
    const/4 v1, 0x1

    if-eq v0, v1, :cond_4

    const/4 v1, 0x4

    if-ne v0, v1, :cond_1

    goto :goto_1

    .line 786
    :cond_1
    const/4 v1, 0x2

    if-ne v0, v1, :cond_3

    .line 787
    invoke-static {}, Lcom/focus/launcher/ShizukuShell;->shouldShowRationale()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 788
    const v0, 0x7f0900cc

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/focus/launcher/SettingsActivity;->toast(Ljava/lang/String;)V

    .line 789
    invoke-direct {p0}, Lcom/focus/launcher/SettingsActivity;->openShizukuApp()V

    .line 790
    return-void

    .line 792
    :cond_2
    const/16 v0, 0xfa1

    invoke-static {v0}, Lcom/focus/launcher/ShizukuShell;->requestPermission(I)V

    .line 793
    return-void

    .line 795
    :cond_3
    invoke-static {}, Lcom/focus/launcher/ShizukuShell;->version()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const v1, 0x7f0900ca

    invoke-virtual {p0, v1, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/focus/launcher/SettingsActivity;->toast(Ljava/lang/String;)V

    .line 796
    return-void

    .line 783
    :cond_4
    :goto_1
    invoke-direct {p0}, Lcom/focus/launcher/SettingsActivity;->openShizukuApp()V

    .line 784
    return-void
.end method

.method private shizukuStatus()Ljava/lang/String;
    .locals 2

    .line 758
    invoke-static {p0}, Lcom/focus/launcher/ShizukuShell;->state(Landroid/content/Context;)I

    move-result v0

    packed-switch v0, :pswitch_data_0

    .line 768
    :pswitch_0
    invoke-static {}, Lcom/focus/launcher/ShizukuShell;->version()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const v1, 0x7f0900ca

    invoke-virtual {p0, v1, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 766
    :pswitch_1
    const v0, 0x7f0900cb

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 764
    :pswitch_2
    const v0, 0x7f0900c9

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 762
    :pswitch_3
    const v0, 0x7f0900c8

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 760
    :pswitch_4
    const v0, 0x7f0900c7

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method private showAbout()V
    .locals 5

    .line 1142
    nop

    .line 1144
    :try_start_0
    invoke-virtual {p0}, Lcom/focus/launcher/SettingsActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/focus/launcher/SettingsActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1146
    goto :goto_0

    .line 1145
    :catch_0
    move-exception v0

    const-string v0, "1.0"

    .line 1147
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 1148
    const v2, 0x7f09008e

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v2, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1149
    sget-object v0, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v0, v3}, [Ljava/lang/Object;

    move-result-object v0

    const v3, 0x7f09008f

    invoke-virtual {p0, v3, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "\n\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1150
    invoke-static {p0}, Lcom/focus/launcher/AppRepository;->load(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const v4, 0x7f090090

    invoke-virtual {p0, v4, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1151
    invoke-static {p0}, Lcom/focus/launcher/Prefs;->pinned(Landroid/content/Context;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const v4, 0x7f090091

    invoke-virtual {p0, v4, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1152
    invoke-static {p0}, Lcom/focus/launcher/Prefs;->hidden(Landroid/content/Context;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const v4, 0x7f090092

    invoke-virtual {p0, v4, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1153
    invoke-static {p0}, Lcom/focus/launcher/Prefs;->locked(Landroid/content/Context;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const v2, 0x7f090093

    invoke-virtual {p0, v2, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1154
    const v0, 0x7f090094

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1155
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1156
    const v2, 0x7f090089

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1157
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1158
    const v1, 0x7f09001f

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1159
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 1160
    return-void
.end method

.method private showLastError()V
    .locals 3

    .line 1163
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1164
    const v1, 0x7f09008b

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1165
    invoke-static {p0}, Lcom/focus/launcher/Prefs;->lastError(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1166
    const v1, 0x7f09001f

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/focus/launcher/SettingsActivity$61;

    invoke-direct {v1, p0}, Lcom/focus/launcher/SettingsActivity$61;-><init>(Lcom/focus/launcher/SettingsActivity;)V

    .line 1167
    const v2, 0x7f09008d

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setNeutralButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1174
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 1175
    return-void
.end method

.method private showProtectionError(Ljava/lang/String;)V
    .locals 4

    .line 918
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    move-object v0, p1

    goto :goto_1

    :cond_1
    :goto_0
    const v0, 0x7f0900d1

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 919
    :goto_1
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 920
    const v2, 0x7f0900cf

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 921
    const v3, 0x7f0900d0

    invoke-virtual {p0, v3}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\n\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 922
    const v1, 0x7f09001f

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/focus/launcher/SettingsActivity$55;

    invoke-direct {v1, p0, p1}, Lcom/focus/launcher/SettingsActivity$55;-><init>(Lcom/focus/launcher/SettingsActivity;Ljava/lang/String;)V

    .line 923
    const p1, 0x7f09009d

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setNeutralButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 933
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 934
    return-void
.end method

.method private showWellbeing()V
    .locals 7

    .line 1003
    new-instance v0, Landroid/app/Dialog;

    const v1, 0x7f0c0002

    invoke-direct {v0, p0, v1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 1004
    const v1, 0x7f050010

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setContentView(I)V

    .line 1005
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    .line 1006
    if-eqz v1, :cond_0

    .line 1007
    new-instance v2, Landroid/graphics/drawable/ColorDrawable;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v1, v2}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1009
    :cond_0
    const v1, 0x7f0d004b

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 1010
    invoke-static {p0}, Lcom/focus/launcher/Ui;->regular(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1011
    invoke-direct {p0, v1}, Lcom/focus/launcher/SettingsActivity;->updateWellbeingText(Landroid/widget/TextView;)V

    .line 1013
    const v2, 0x7f0d004c

    invoke-virtual {v0, v2}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 1014
    const v3, 0x7f0d004d

    invoke-virtual {v0, v3}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 1015
    const v4, 0x7f0d004e

    invoke-virtual {v0, v4}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    .line 1016
    const v5, 0x7f0d004f

    invoke-virtual {v0, v5}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    .line 1017
    invoke-static {p0}, Lcom/focus/launcher/Ui;->appTypeface(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v6

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1018
    invoke-static {p0}, Lcom/focus/launcher/Ui;->appTypeface(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1019
    invoke-static {p0}, Lcom/focus/launcher/Ui;->appTypeface(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1020
    invoke-static {p0}, Lcom/focus/launcher/Ui;->appTypeface(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1021
    invoke-static {p0}, Lcom/focus/launcher/Ui;->accent(Landroid/content/Context;)I

    move-result v6

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1022
    invoke-static {p0}, Lcom/focus/launcher/Ui;->accent(Landroid/content/Context;)I

    move-result v6

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1023
    invoke-static {p0}, Lcom/focus/launcher/Ui;->accent(Landroid/content/Context;)I

    move-result v6

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1025
    new-instance v6, Lcom/focus/launcher/SettingsActivity$57;

    invoke-direct {v6, p0}, Lcom/focus/launcher/SettingsActivity$57;-><init>(Lcom/focus/launcher/SettingsActivity;)V

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1031
    new-instance v2, Lcom/focus/launcher/SettingsActivity$58;

    invoke-direct {v2, p0}, Lcom/focus/launcher/SettingsActivity$58;-><init>(Lcom/focus/launcher/SettingsActivity;)V

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1043
    new-instance v2, Lcom/focus/launcher/SettingsActivity$59;

    invoke-direct {v2, p0, v1}, Lcom/focus/launcher/SettingsActivity$59;-><init>(Lcom/focus/launcher/SettingsActivity;Landroid/widget/TextView;)V

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1050
    new-instance v1, Lcom/focus/launcher/SettingsActivity$60;

    invoke-direct {v1, p0, v0}, Lcom/focus/launcher/SettingsActivity$60;-><init>(Lcom/focus/launcher/SettingsActivity;Landroid/app/Dialog;)V

    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1057
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    .line 1058
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 1059
    if-eqz v0, :cond_1

    .line 1060
    invoke-virtual {p0}, Lcom/focus/launcher/SettingsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    .line 1061
    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v1, v1

    const v2, 0x3f666666    # 0.9f

    mul-float/2addr v1, v2

    float-to-int v1, v1

    const/4 v2, -0x2

    invoke-virtual {v0, v1, v2}, Landroid/view/Window;->setLayout(II)V

    .line 1062
    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    .line 1063
    const v2, 0x3f19999a    # 0.6f

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->dimAmount:F

    .line 1064
    invoke-virtual {v0, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 1065
    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 1067
    :cond_1
    return-void
.end method

.method private testShizuku()V
    .locals 2

    .line 811
    invoke-static {p0}, Lcom/focus/launcher/ShizukuShell;->state(Landroid/content/Context;)I

    move-result v0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    .line 812
    const v0, 0x7f0900e4

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/focus/launcher/SettingsActivity;->toast(Ljava/lang/String;)V

    .line 813
    invoke-direct {p0}, Lcom/focus/launcher/SettingsActivity;->shizukuAction()V

    .line 814
    return-void

    .line 816
    :cond_0
    new-instance v0, Lcom/focus/launcher/SettingsActivity$52;

    invoke-direct {v0, p0}, Lcom/focus/launcher/SettingsActivity$52;-><init>(Lcom/focus/launcher/SettingsActivity;)V

    const-string v1, "id; /system/bin/pm list packages com.android.settings"

    invoke-static {v0, v1}, Lcom/focus/launcher/ShizukuShell;->run(Lcom/focus/launcher/ShizukuShell$Callback;Ljava/lang/String;)V

    .line 830
    return-void
.end method

.method private toast(Ljava/lang/String;)V
    .locals 1

    .line 1178
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1179
    return-void
.end method

.method private updateNow()V
    .locals 4

    .line 647
    invoke-static {p0}, Lcom/focus/launcher/Prefs;->weatherPlace(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    .line 648
    invoke-direct {p0}, Lcom/focus/launcher/SettingsActivity;->cityPicker()V

    .line 649
    return-void

    .line 651
    :cond_0
    invoke-static {p0}, Lcom/focus/launcher/Prefs;->weatherLat(Landroid/content/Context;)F

    move-result v0

    .line 652
    invoke-static {p0}, Lcom/focus/launcher/Prefs;->weatherLon(Landroid/content/Context;)F

    move-result v1

    .line 653
    const v2, 0x7f0900b1

    invoke-virtual {p0, v2}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/focus/launcher/SettingsActivity;->toast(Ljava/lang/String;)V

    .line 654
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/focus/launcher/SettingsActivity$46;

    invoke-direct {v3, p0, v0, v1}, Lcom/focus/launcher/SettingsActivity$46;-><init>(Lcom/focus/launcher/SettingsActivity;FF)V

    invoke-direct {v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 684
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    .line 685
    return-void
.end method

.method private updateWellbeingText(Landroid/widget/TextView;)V
    .locals 4

    .line 1070
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1071
    invoke-static {p0}, Lcom/focus/launcher/Wellbeing;->hasPermission(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 1072
    nop

    .line 1073
    invoke-static {p0}, Lcom/focus/launcher/Wellbeing;->isDeclared(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_0

    const v1, 0x7f090098

    goto :goto_0

    :cond_0
    const v1, 0x7f090099

    :goto_0
    invoke-virtual {p0, v1}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 1074
    invoke-static {p0}, Lcom/focus/launcher/Wellbeing;->permissionStatusName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    .line 1072
    const v2, 0x7f090095

    invoke-virtual {p0, v2, v1}, Lcom/focus/launcher/SettingsActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 1076
    :cond_1
    invoke-static {p0}, Lcom/focus/launcher/Wellbeing;->load(Landroid/content/Context;)Lcom/focus/launcher/Wellbeing$Snapshot;

    move-result-object v1

    .line 1077
    if-nez v1, :cond_2

    .line 1078
    const v1, 0x7f090097

    invoke-virtual {p0, v1}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 1080
    :cond_2
    iget-wide v2, v1, Lcom/focus/launcher/Wellbeing$Snapshot;->screenMs:J

    .line 1081
    invoke-static {p0, v2, v3}, Lcom/focus/launcher/Wellbeing;->formatDuration(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v2

    iget v1, v1, Lcom/focus/launcher/Wellbeing$Snapshot;->unlocks:I

    .line 1082
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 1083
    invoke-static {p0}, Lcom/focus/launcher/Wellbeing;->permissionStatusName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    filled-new-array {v2, v1, v3}, [Ljava/lang/Object;

    move-result-object v1

    .line 1080
    const v2, 0x7f090096

    invoke-virtual {p0, v2, v1}, Lcom/focus/launcher/SettingsActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1086
    :goto_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1087
    return-void
.end method

.method private weatherStatusSummary()Ljava/lang/String;
    .locals 9

    .line 461
    invoke-static {p0}, Lcom/focus/launcher/Prefs;->weatherPlace(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    .line 462
    const v0, 0x7f0900ae

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 464
    :cond_0
    invoke-static {p0}, Lcom/focus/launcher/Prefs;->weatherError(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 465
    invoke-static {p0}, Lcom/focus/launcher/Prefs;->weatherTemp(Landroid/content/Context;)F

    move-result v1

    .line 466
    invoke-static {v1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 467
    if-nez v0, :cond_1

    const v0, 0x7f0900af

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    const v1, 0x7f0900b0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v1, v0}, Lcom/focus/launcher/SettingsActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0

    .line 469
    :cond_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 470
    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "\u00b0"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 471
    invoke-static {p0}, Lcom/focus/launcher/Prefs;->weatherMin(Landroid/content/Context;)F

    move-result v1

    .line 472
    invoke-static {p0}, Lcom/focus/launcher/Prefs;->weatherMax(Landroid/content/Context;)F

    move-result v4

    .line 473
    invoke-static {v1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v5

    const-string v6, " \u00b7 "

    if-nez v5, :cond_3

    invoke-static {v4}, Ljava/lang/Float;->isNaN(F)Z

    move-result v5

    if-nez v5, :cond_3

    .line 474
    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, "/"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 476
    :cond_3
    invoke-static {p0}, Lcom/focus/launcher/Prefs;->weatherAt(Landroid/content/Context;)J

    move-result-wide v3

    .line 477
    const-wide/16 v7, 0x0

    cmp-long v1, v3, v7

    if-lez v1, :cond_4

    .line 478
    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-direct {p0, v3, v4}, Lcom/focus/launcher/SettingsActivity;->relativeTime(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 480
    :cond_4
    if-eqz v0, :cond_5

    .line 481
    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 483
    :cond_5
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 0

    .line 47
    invoke-static {p1}, Lcom/focus/launcher/LocaleHelper;->wrap(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/app/Activity;->attachBaseContext(Landroid/content/Context;)V

    .line 48
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 52
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 53
    const p1, 0x7f050004

    invoke-virtual {p0, p1}, Lcom/focus/launcher/SettingsActivity;->setContentView(I)V

    .line 54
    const p1, 0x7f0d0016

    invoke-virtual {p0, p1}, Lcom/focus/launcher/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/focus/launcher/SettingsActivity;->container:Landroid/widget/LinearLayout;

    .line 55
    const p1, 0x7f0d000b

    invoke-virtual {p0, p1}, Lcom/focus/launcher/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/focus/launcher/SettingsActivity$1;

    invoke-direct {v0, p0}, Lcom/focus/launcher/SettingsActivity$1;-><init>(Lcom/focus/launcher/SettingsActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 61
    return-void
.end method

.method protected onPause()V
    .locals 1

    .line 77
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 78
    iget-object v0, p0, Lcom/focus/launcher/SettingsActivity;->shizukuPermissionListener:Lrikka/shizuku/Shizuku$OnRequestPermissionResultListener;

    invoke-static {v0}, Lcom/focus/launcher/ShizukuShell;->removePermissionListener(Lrikka/shizuku/Shizuku$OnRequestPermissionResultListener;)V

    .line 79
    return-void
.end method

.method protected onResume()V
    .locals 3

    .line 65
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 66
    const-string v0, "device_policy"

    invoke-virtual {p0, v0}, Lcom/focus/launcher/SettingsActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/admin/DevicePolicyManager;

    .line 67
    new-instance v1, Landroid/content/ComponentName;

    const-class v2, Lcom/focus/launcher/FocusDeviceAdminReceiver;

    invoke-direct {v1, p0, v2}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 68
    invoke-static {p0}, Lcom/focus/launcher/Prefs;->doubleTapLock(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_1

    if-eqz v0, :cond_0

    invoke-virtual {v0, v1}, Landroid/app/admin/DevicePolicyManager;->isAdminActive(Landroid/content/ComponentName;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 69
    :cond_0
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/focus/launcher/Prefs;->setDoubleTapLock(Landroid/content/Context;Z)V

    .line 71
    :cond_1
    iget-object v0, p0, Lcom/focus/launcher/SettingsActivity;->shizukuPermissionListener:Lrikka/shizuku/Shizuku$OnRequestPermissionResultListener;

    invoke-static {v0}, Lcom/focus/launcher/ShizukuShell;->addPermissionListener(Lrikka/shizuku/Shizuku$OnRequestPermissionResultListener;)V

    .line 72
    invoke-direct {p0}, Lcom/focus/launcher/SettingsActivity;->build()V

    .line 73
    return-void
.end method
