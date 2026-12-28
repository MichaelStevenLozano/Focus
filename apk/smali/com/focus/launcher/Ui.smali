.class public final Lcom/focus/launcher/Ui;
.super Ljava/lang/Object;
.source "Ui.java"


# static fields
.field public static final ACCENTS:[I

.field public static final CLOCK_SIZES:[I

.field public static final TEXT_SIZES:[I

.field private static final TYPEFACES:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/graphics/Typeface;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 10
    const/4 v0, 0x6

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/focus/launcher/Ui;->ACCENTS:[I

    .line 13
    const/16 v0, 0x18

    const/16 v1, 0x1c

    const/16 v2, 0x14

    filled-new-array {v2, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/focus/launcher/Ui;->TEXT_SIZES:[I

    .line 14
    const/16 v0, 0x2c

    const/16 v1, 0x36

    const/16 v2, 0x24

    filled-new-array {v2, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/focus/launcher/Ui;->CLOCK_SIZES:[I

    .line 16
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    sput-object v0, Lcom/focus/launcher/Ui;->TYPEFACES:Landroid/util/SparseArray;

    return-void

    :array_0
    .array-data 4
        -0x57374c
        -0x604124
        -0x264671
        -0xd0d0e
        -0x394723
        -0x1c5865
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    return-void
.end method

.method public static accent(Landroid/content/Context;)I
    .locals 1

    .line 22
    invoke-static {p0}, Lcom/focus/launcher/Prefs;->accentIndex(Landroid/content/Context;)I

    move-result p0

    .line 23
    if-ltz p0, :cond_0

    sget-object v0, Lcom/focus/launcher/Ui;->ACCENTS:[I

    array-length v0, v0

    if-lt p0, v0, :cond_1

    .line 24
    :cond_0
    const/4 p0, 0x0

    .line 26
    :cond_1
    sget-object v0, Lcom/focus/launcher/Ui;->ACCENTS:[I

    aget p0, v0, p0

    return p0
.end method

.method public static accentName(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 30
    const v0, 0x7f0b0001

    invoke-static {p0}, Lcom/focus/launcher/Prefs;->accentIndex(Landroid/content/Context;)I

    move-result v1

    invoke-static {p0, v0, v1}, Lcom/focus/launcher/Ui;->name(Landroid/content/Context;II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static alignGravity(Landroid/content/Context;)I
    .locals 1

    .line 78
    invoke-static {p0}, Lcom/focus/launcher/Prefs;->alignLevel(Landroid/content/Context;)I

    move-result p0

    .line 79
    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    .line 80
    return v0

    .line 82
    :cond_0
    const/4 v0, 0x2

    if-ne p0, v0, :cond_1

    .line 83
    const/4 p0, 0x5

    return p0

    .line 85
    :cond_1
    const/4 p0, 0x3

    return p0
.end method

.method public static alignName(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 74
    const v0, 0x7f0b0005

    invoke-static {p0}, Lcom/focus/launcher/Prefs;->alignLevel(Landroid/content/Context;)I

    move-result v1

    invoke-static {p0, v0, v1}, Lcom/focus/launcher/Ui;->name(Landroid/content/Context;II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


.method public static appTypeface(Landroid/content/Context;)Landroid/graphics/Typeface;
    .locals 1

    .line 122
    invoke-static {p0}, Lcom/focus/launcher/Prefs;->fontWeightLevel(Landroid/content/Context;)I

    move-result v0

    invoke-static {p0, v0}, Lcom/focus/launcher/Ui;->typeface(Landroid/content/Context;I)Landroid/graphics/Typeface;

    move-result-object p0

    return-object p0
.end method

.method public static clockSizeName(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 66
    const v0, 0x7f0b0003

    invoke-static {p0}, Lcom/focus/launcher/Prefs;->clockSizeLevel(Landroid/content/Context;)I

    move-result v1

    invoke-static {p0, v0, v1}, Lcom/focus/launcher/Ui;->name(Landroid/content/Context;II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static clockSizeSp(Landroid/content/Context;)I
    .locals 1

    .line 58
    invoke-static {p0}, Lcom/focus/launcher/Prefs;->clockSizeLevel(Landroid/content/Context;)I

    move-result p0

    .line 59
    if-ltz p0, :cond_0

    sget-object v0, Lcom/focus/launcher/Ui;->CLOCK_SIZES:[I

    array-length v0, v0

    if-lt p0, v0, :cond_1

    .line 60
    :cond_0
    const/4 p0, 0x1

    .line 62
    :cond_1
    sget-object v0, Lcom/focus/launcher/Ui;->CLOCK_SIZES:[I

    aget p0, v0, p0

    return p0
.end method

.method public static dp(Landroid/content/Context;F)I
    .locals 1

    .line 134
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    const/4 v0, 0x1

    invoke-static {v0, p1, p0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method public static fontWeightName(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 70
    const v0, 0x7f0b0004

    invoke-static {p0}, Lcom/focus/launcher/Prefs;->fontWeightLevel(Landroid/content/Context;)I

    move-result v1

    invoke-static {p0, v0, v1}, Lcom/focus/launcher/Ui;->name(Landroid/content/Context;II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static medium(Landroid/content/Context;)Landroid/graphics/Typeface;
    .locals 1

    .line 130
    const/4 v0, 0x3

    invoke-static {p0, v0}, Lcom/focus/launcher/Ui;->typeface(Landroid/content/Context;I)Landroid/graphics/Typeface;

    move-result-object p0

    return-object p0
.end method

.method private static name(Landroid/content/Context;II)Ljava/lang/String;
    .locals 0

    .line 38
    invoke-static {p0, p1}, Lcom/focus/launcher/Ui;->names(Landroid/content/Context;I)[Ljava/lang/String;

    move-result-object p0

    .line 39
    if-ltz p2, :cond_0

    array-length p1, p0

    if-lt p2, p1, :cond_1

    .line 40
    :cond_0
    const/4 p2, 0x0

    .line 42
    :cond_1
    aget-object p0, p0, p2

    return-object p0
.end method

.method public static names(Landroid/content/Context;I)[Ljava/lang/String;
    .locals 0

    .line 34
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static regular(Landroid/content/Context;)Landroid/graphics/Typeface;
    .locals 1

    .line 126
    const/4 v0, 0x2

    invoke-static {p0, v0}, Lcom/focus/launcher/Ui;->typeface(Landroid/content/Context;I)Landroid/graphics/Typeface;

    move-result-object p0

    return-object p0
.end method

.method public static textSizeName(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 54
    const v0, 0x7f0b0002

    invoke-static {p0}, Lcom/focus/launcher/Prefs;->textSizeLevel(Landroid/content/Context;)I

    move-result v1

    invoke-static {p0, v0, v1}, Lcom/focus/launcher/Ui;->name(Landroid/content/Context;II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static textSizeSp(Landroid/content/Context;)I
    .locals 1

    .line 46
    invoke-static {p0}, Lcom/focus/launcher/Prefs;->textSizeLevel(Landroid/content/Context;)I

    move-result p0

    .line 47
    if-ltz p0, :cond_0

    sget-object v0, Lcom/focus/launcher/Ui;->TEXT_SIZES:[I

    array-length v0, v0

    if-lt p0, v0, :cond_1

    .line 48
    :cond_0
    const/4 p0, 0x1

    .line 50
    :cond_1
    sget-object v0, Lcom/focus/launcher/Ui;->TEXT_SIZES:[I

    aget p0, v0, p0

    return p0
.end method

.method public static typeface(Landroid/content/Context;I)Landroid/graphics/Typeface;
    .locals 1

    .line 89
    sget-object v0, Lcom/focus/launcher/Ui;->TYPEFACES:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Typeface;

    .line 90
    if-eqz v0, :cond_0

    .line 91
    return-object v0

    .line 94
    :cond_0
    packed-switch p1, :pswitch_data_0

    .line 108
    :pswitch_0
    const v0, 0x7f040001

    goto :goto_0

    .line 105
    :pswitch_1
    nop

    .line 106
    const/high16 v0, 0x7f040000

    goto :goto_0

    .line 102
    :pswitch_2
    nop

    .line 103
    const v0, 0x7f040002

    goto :goto_0

    .line 99
    :pswitch_3
    nop

    .line 100
    const v0, 0x7f040003

    goto :goto_0

    .line 96
    :pswitch_4
    nop

    .line 97
    const v0, 0x7f040004

    .line 113
    :goto_0
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getFont(I)Landroid/graphics/Typeface;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 116
    goto :goto_1

    .line 114
    :catch_0
    move-exception p0

    .line 115
    const-string p0, "sans-serif-light"

    const/4 v0, 0x0

    invoke-static {p0, v0}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p0

    .line 117
    :goto_1
    sget-object v0, Lcom/focus/launcher/Ui;->TYPEFACES:Landroid/util/SparseArray;

    invoke-virtual {v0, p1, p0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 118
    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_0
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method
