.class final Lcom/focus/launcher/LocaleHelper;
.super Ljava/lang/Object;
.source "LocaleHelper.java"


# static fields
.field static final CODES:[Ljava/lang/String;

.field private static final NAME_RES:[I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 14
    const-string v0, "es"

    const-string v1, "en"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/focus/launcher/LocaleHelper;->CODES:[Ljava/lang/String;

    .line 15
    const v0, 0x7f09004f

    const v1, 0x7f090050

    filled-new-array {v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/focus/launcher/LocaleHelper;->NAME_RES:[I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    return-void
.end method

.method static applySystemLocale(Landroid/app/Activity;)V
    .locals 7

    .line 55
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-ge v0, v1, :cond_0

    .line 56
    return-void

    .line 59
    :cond_0
    :try_start_0
    const-string v0, "locale"

    invoke-virtual {p0, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 60
    if-nez v0, :cond_1

    .line 61
    return-void

    .line 63
    :cond_1
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "setApplicationLocales"

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Class;

    const-class v5, Landroid/os/LocaleList;

    const/4 v6, 0x0

    aput-object v5, v4, v6

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 64
    new-instance v2, Landroid/os/LocaleList;

    new-array v3, v3, [Ljava/util/Locale;

    invoke-static {p0}, Lcom/focus/launcher/LocaleHelper;->locale(Landroid/content/Context;)Ljava/util/Locale;

    move-result-object p0

    aput-object p0, v3, v6

    invoke-direct {v2, v3}, Landroid/os/LocaleList;-><init>([Ljava/util/Locale;)V

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v1, v0, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 66
    goto :goto_0

    .line 65
    :catchall_0
    move-exception p0

    .line 67
    :goto_0
    return-void
.end method

.method static code(Landroid/content/Context;)Ljava/lang/String;
    .locals 6

    .line 21
    invoke-static {p0}, Lcom/focus/launcher/Prefs;->language(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 22
    sget-object v0, Lcom/focus/launcher/LocaleHelper;->CODES:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    .line 23
    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 24
    return-object v4

    .line 22
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 27
    :cond_1
    sget-object p0, Lcom/focus/launcher/LocaleHelper;->CODES:[Ljava/lang/String;

    aget-object p0, p0, v2

    return-object p0
.end method

.method static displayName(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 45
    sget-object v0, Lcom/focus/launcher/LocaleHelper;->NAME_RES:[I

    invoke-static {p0}, Lcom/focus/launcher/LocaleHelper;->index(Landroid/content/Context;)I

    move-result v1

    aget v0, v0, v1

    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static index(Landroid/content/Context;)I
    .locals 3

    .line 31
    invoke-static {p0}, Lcom/focus/launcher/LocaleHelper;->code(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 32
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    sget-object v2, Lcom/focus/launcher/LocaleHelper;->CODES:[Ljava/lang/String;

    array-length v2, v2

    if-ge v1, v2, :cond_1

    .line 33
    sget-object v2, Lcom/focus/launcher/LocaleHelper;->CODES:[Ljava/lang/String;

    aget-object v2, v2, v1

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 34
    return v1

    .line 32
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 37
    :cond_1
    return v0
.end method

.method static locale(Landroid/content/Context;)Ljava/util/Locale;
    .locals 1

    .line 41
    new-instance v0, Ljava/util/Locale;

    invoke-static {p0}, Lcom/focus/launcher/LocaleHelper;->code(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method static wrap(Landroid/content/Context;)Landroid/content/Context;
    .locals 2

    .line 49
    new-instance v0, Landroid/content/res/Configuration;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/content/res/Configuration;-><init>(Landroid/content/res/Configuration;)V

    .line 50
    invoke-static {p0}, Lcom/focus/launcher/LocaleHelper;->locale(Landroid/content/Context;)Ljava/util/Locale;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/res/Configuration;->setLocale(Ljava/util/Locale;)V

    .line 51
    invoke-virtual {p0, v0}, Landroid/content/Context;->createConfigurationContext(Landroid/content/res/Configuration;)Landroid/content/Context;

    move-result-object p0

    return-object p0
.end method
