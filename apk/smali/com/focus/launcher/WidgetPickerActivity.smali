.class public Lcom/focus/launcher/WidgetPickerActivity;
.super Landroid/app/Activity;
.source "WidgetPickerActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/focus/launcher/WidgetPickerActivity$WidgetAdapter;,
        Lcom/focus/launcher/WidgetPickerActivity$WidgetItem;
    }
.end annotation


# static fields
.field private static final DIACRITICS:Ljava/util/regex/Pattern;

.field private static final REQUEST_BIND:I = 0x1005

.field private static final REQUEST_CONFIGURE:I = 0x1006

.field private static final SORT:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Lcom/focus/launcher/WidgetPickerActivity$WidgetItem;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private adapter:Lcom/focus/launcher/WidgetPickerActivity$WidgetAdapter;

.field private final all:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/focus/launcher/WidgetPickerActivity$WidgetItem;",
            ">;"
        }
    .end annotation
.end field

.field private countView:Landroid/widget/TextView;

.field private list:Landroid/widget/ListView;

.field private pendingId:I

.field private pendingInfo:Landroid/appwidget/AppWidgetProviderInfo;

.field private picking:Z

.field private search:Landroid/widget/EditText;

.field private final shown:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/focus/launcher/WidgetPickerActivity$WidgetItem;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 40
    const-string v0, "\\p{InCombiningDiacriticalMarks}+"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/focus/launcher/WidgetPickerActivity;->DIACRITICS:Ljava/util/regex/Pattern;

    .line 41
    new-instance v0, Lcom/focus/launcher/WidgetPickerActivity$1;

    invoke-direct {v0}, Lcom/focus/launcher/WidgetPickerActivity$1;-><init>()V

    sput-object v0, Lcom/focus/launcher/WidgetPickerActivity;->SORT:Ljava/util/Comparator;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 37
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 60
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/focus/launcher/WidgetPickerActivity;->all:Ljava/util/ArrayList;

    .line 61
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/focus/launcher/WidgetPickerActivity;->shown:Ljava/util/ArrayList;

    .line 63
    const/4 v0, -0x1

    iput v0, p0, Lcom/focus/launcher/WidgetPickerActivity;->pendingId:I

    return-void
.end method

.method static synthetic access$000(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    .line 37
    invoke-static {p0}, Lcom/focus/launcher/WidgetPickerActivity;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Lcom/focus/launcher/WidgetPickerActivity;)V
    .registers 1

    .line 37
    invoke-direct {p0}, Lcom/focus/launcher/WidgetPickerActivity;->filter()V

    return-void
.end method

.method static synthetic access$300(Lcom/focus/launcher/WidgetPickerActivity;)Ljava/util/ArrayList;
    .registers 1

    .line 37
    iget-object p0, p0, Lcom/focus/launcher/WidgetPickerActivity;->shown:Ljava/util/ArrayList;

    return-object p0
.end method

.method private afterBind(ILandroid/appwidget/AppWidgetProviderInfo;)V
    .registers 5

    .line 304
    if-nez p2, :cond_4

    .line 305
    iget-object p2, p0, Lcom/focus/launcher/WidgetPickerActivity;->pendingInfo:Landroid/appwidget/AppWidgetProviderInfo;

    .line 307
    :cond_4
    if-nez p2, :cond_18

    .line 308
    invoke-direct {p0}, Lcom/focus/launcher/WidgetPickerActivity;->discardPending()V

    .line 309
    const-string p1, "widgets_bind_denied"

    invoke-static {p0, p1}, Lcom/focus/launcher/WidgetsTool;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 310
    return-void

    .line 313
    :cond_18
    :try_start_18
    invoke-static {p0}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/appwidget/AppWidgetManager;->getAppWidgetInfo(I)Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v0
    :try_end_20
    .catchall {:try_start_18 .. :try_end_20} :catchall_24

    .line 314
    if-eqz v0, :cond_23

    .line 315
    move-object p2, v0

    .line 318
    :cond_23
    goto :goto_25

    .line 317
    :catchall_24
    move-exception v0

    .line 319
    :goto_25
    iget-object v0, p2, Landroid/appwidget/AppWidgetProviderInfo;->configure:Landroid/content/ComponentName;

    if-eqz v0, :cond_45

    .line 320
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.appwidget.action.APPWIDGET_CONFIGURE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 321
    iget-object p2, p2, Landroid/appwidget/AppWidgetProviderInfo;->configure:Landroid/content/ComponentName;

    invoke-virtual {v0, p2}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 322
    const-string p2, "appWidgetId"

    invoke-virtual {v0, p2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 324
    const/16 p1, 0x1006

    :try_start_3c
    invoke-virtual {p0, v0, p1}, Lcom/focus/launcher/WidgetPickerActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_3f
    .catchall {:try_start_3c .. :try_end_3f} :catchall_40

    .line 325
    return-void

    .line 326
    :catchall_40
    move-exception p1

    .line 327
    invoke-direct {p0}, Lcom/focus/launcher/WidgetPickerActivity;->finishAdd()V

    .line 328
    return-void

    .line 331
    :cond_45
    invoke-direct {p0}, Lcom/focus/launcher/WidgetPickerActivity;->finishAdd()V

    .line 332
    return-void
.end method

.method private static cellsFor(I)I
    .registers 3

    .line 210
    const/4 v0, 0x1

    if-gtz p0, :cond_4

    .line 211
    return v0

    .line 213
    :cond_4
    int-to-float p0, p0

    const/high16 v1, 0x41f00000    # 30.0f

    add-float/2addr p0, v1

    const/high16 v1, 0x428c0000    # 70.0f

    div-float/2addr p0, v1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method private clearPending()V
    .registers 2

    .line 385
    const/4 v0, -0x1

    iput v0, p0, Lcom/focus/launcher/WidgetPickerActivity;->pendingId:I

    .line 386
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/focus/launcher/WidgetPickerActivity;->pendingInfo:Landroid/appwidget/AppWidgetProviderInfo;

    .line 387
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/focus/launcher/WidgetPickerActivity;->picking:Z

    .line 388
    return-void
.end method

.method private discardPending()V
    .registers 2

    .line 377
    iget v0, p0, Lcom/focus/launcher/WidgetPickerActivity;->pendingId:I

    .line 378
    invoke-direct {p0}, Lcom/focus/launcher/WidgetPickerActivity;->clearPending()V

    .line 379
    if-lez v0, :cond_a

    .line 380
    invoke-static {p0, v0}, Lcom/focus/launcher/WidgetsTool;->deleteId(Landroid/content/Context;I)V

    .line 382
    :cond_a
    return-void
.end method

.method private filter()V
    .registers 5

    .line 246
    iget-object v0, p0, Lcom/focus/launcher/WidgetPickerActivity;->search:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    if-nez v0, :cond_b

    const-string v0, ""

    goto :goto_1d

    :cond_b
    iget-object v0, p0, Lcom/focus/launcher/WidgetPickerActivity;->search:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/focus/launcher/WidgetPickerActivity;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 247
    :goto_1d
    iget-object v1, p0, Lcom/focus/launcher/WidgetPickerActivity;->shown:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 248
    iget-object v1, p0, Lcom/focus/launcher/WidgetPickerActivity;->all:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_28
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_48

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/focus/launcher/WidgetPickerActivity$WidgetItem;

    .line 249
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_42

    iget-object v3, v2, Lcom/focus/launcher/WidgetPickerActivity$WidgetItem;->searchKey:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_47

    .line 250
    :cond_42
    iget-object v3, p0, Lcom/focus/launcher/WidgetPickerActivity;->shown:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 252
    :cond_47
    goto :goto_28

    .line 253
    :cond_48
    iget-object v0, p0, Lcom/focus/launcher/WidgetPickerActivity;->adapter:Lcom/focus/launcher/WidgetPickerActivity$WidgetAdapter;

    if-eqz v0, :cond_51

    .line 254
    iget-object v0, p0, Lcom/focus/launcher/WidgetPickerActivity;->adapter:Lcom/focus/launcher/WidgetPickerActivity$WidgetAdapter;

    invoke-virtual {v0}, Lcom/focus/launcher/WidgetPickerActivity$WidgetAdapter;->notifyDataSetChanged()V

    .line 256
    :cond_51
    invoke-direct {p0}, Lcom/focus/launcher/WidgetPickerActivity;->updateCount()V

    .line 257
    return-void
.end method

.method private finishAdd()V
    .registers 2

    .line 367
    iget v0, p0, Lcom/focus/launcher/WidgetPickerActivity;->pendingId:I

    .line 368
    invoke-direct {p0}, Lcom/focus/launcher/WidgetPickerActivity;->clearPending()V

    .line 369
    if-lez v0, :cond_11

    .line 370
    invoke-static {p0, v0}, Lcom/focus/launcher/WidgetsStore;->add(Landroid/content/Context;I)V

    .line 371
    const/4 v0, -0x1

    invoke-virtual {p0, v0}, Lcom/focus/launcher/WidgetPickerActivity;->setResult(I)V

    .line 372
    invoke-virtual {p0}, Lcom/focus/launcher/WidgetPickerActivity;->finish()V

    .line 374
    :cond_11
    return-void
.end method

.method private static heightCells(Landroid/content/Context;Landroid/appwidget/AppWidgetProviderInfo;)I
    .registers 4

    .line 225
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt v0, v1, :cond_13

    iget v0, p1, Landroid/appwidget/AppWidgetProviderInfo;->targetCellHeight:I

    if-lez v0, :cond_13

    iget v0, p1, Landroid/appwidget/AppWidgetProviderInfo;->targetCellHeight:I

    const/16 v1, 0xc

    if-gt v0, v1, :cond_13

    .line 226
    iget p0, p1, Landroid/appwidget/AppWidgetProviderInfo;->targetCellHeight:I

    return p0

    .line 228
    :cond_13
    iget v0, p1, Landroid/appwidget/AppWidgetProviderInfo;->minHeight:I

    if-lez v0, :cond_1a

    iget p1, p1, Landroid/appwidget/AppWidgetProviderInfo;->minHeight:I

    goto :goto_1c

    :cond_1a
    iget p1, p1, Landroid/appwidget/AppWidgetProviderInfo;->minResizeHeight:I

    :goto_1c
    invoke-static {p0, p1}, Lcom/focus/launcher/WidgetsTool;->rawToDp(Landroid/content/Context;I)I

    move-result p0

    .line 229
    invoke-static {p0}, Lcom/focus/launcher/WidgetPickerActivity;->cellsFor(I)I

    move-result p0

    return p0
.end method

.method private static loadWidgetItems(Landroid/content/Context;)Ljava/util/ArrayList;
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/ArrayList<",
            "Lcom/focus/launcher/WidgetPickerActivity$WidgetItem;",
            ">;"
        }
    .end annotation

    .line 162
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 164
    :try_start_5
    invoke-static {p0}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v0

    .line 165
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    .line 166
    invoke-virtual {v0}, Landroid/appwidget/AppWidgetManager;->getInstalledProviders()Ljava/util/List;

    move-result-object v0

    .line 167
    if-nez v0, :cond_14

    .line 168
    return-object v1

    .line 170
    :cond_14
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_18
    :goto_18
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_8c

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Landroid/appwidget/AppWidgetProviderInfo;

    .line 171
    if-eqz v5, :cond_18

    iget-object v0, v5, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    if-nez v0, :cond_2c

    .line 172
    goto :goto_18

    .line 174
    :cond_2c
    iget v0, v5, Landroid/appwidget/AppWidgetProviderInfo;->widgetCategory:I

    and-int/lit8 v0, v0, 0x1

    if-nez v0, :cond_33

    .line 175
    goto :goto_18

    .line 177
    :cond_33
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1c

    if-lt v0, v4, :cond_40

    iget v0, v5, Landroid/appwidget/AppWidgetProviderInfo;->widgetFeatures:I

    and-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_40

    .line 178
    goto :goto_18

    .line 180
    :cond_40
    iget-object v0, v5, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {v0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v6
    :try_end_46
    .catchall {:try_start_5 .. :try_end_46} :catchall_92

    .line 181
    nop

    .line 182
    nop

    .line 184
    const/4 v0, 0x0

    const/4 v4, 0x0

    :try_start_4a
    invoke-virtual {v2, v6, v0}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    .line 185
    invoke-virtual {v2, v0}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object v7

    .line 186
    if-eqz v7, :cond_5f

    invoke-interface {v7}, Ljava/lang/CharSequence;->length()I

    move-result v8

    if-lez v8, :cond_5f

    .line 187
    invoke-interface {v7}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v7
    :try_end_5e
    .catchall {:try_start_4a .. :try_end_5e} :catchall_68

    goto :goto_60

    .line 189
    :cond_5f
    move-object v7, v6

    :goto_60
    :try_start_60
    invoke-virtual {v2, v0}, Landroid/content/pm/PackageManager;->getApplicationIcon(Landroid/content/pm/ApplicationInfo;)Landroid/graphics/drawable/Drawable;

    move-result-object v0
    :try_end_64
    .catchall {:try_start_60 .. :try_end_64} :catchall_66

    .line 191
    move-object v9, v0

    goto :goto_6b

    .line 190
    :catchall_66
    move-exception v0

    goto :goto_6a

    :catchall_68
    move-exception v0

    move-object v7, v6

    :goto_6a
    move-object v9, v4

    .line 192
    :goto_6b
    nop

    .line 194
    :try_start_6c
    invoke-virtual {v5, v2}, Landroid/appwidget/AppWidgetProviderInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/String;

    move-result-object v4
    :try_end_70
    .catchall {:try_start_6c .. :try_end_70} :catchall_71

    .line 196
    goto :goto_72

    .line 195
    :catchall_71
    move-exception v0

    .line 197
    :goto_72
    :try_start_72
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_7a

    .line 198
    move-object v8, v7

    goto :goto_7b

    .line 197
    :cond_7a
    move-object v8, v4

    .line 200
    :goto_7b
    new-instance v4, Lcom/focus/launcher/WidgetPickerActivity$WidgetItem;

    .line 201
    invoke-static {p0, v5}, Lcom/focus/launcher/WidgetPickerActivity;->widthCells(Landroid/content/Context;Landroid/appwidget/AppWidgetProviderInfo;)I

    move-result v10

    invoke-static {p0, v5}, Lcom/focus/launcher/WidgetPickerActivity;->heightCells(Landroid/content/Context;Landroid/appwidget/AppWidgetProviderInfo;)I

    move-result v11

    invoke-direct/range {v4 .. v11}, Lcom/focus/launcher/WidgetPickerActivity$WidgetItem;-><init>(Landroid/appwidget/AppWidgetProviderInfo;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/drawable/Drawable;II)V

    .line 200
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 202
    goto :goto_18

    .line 203
    :cond_8c
    sget-object p0, Lcom/focus/launcher/WidgetPickerActivity;->SORT:Ljava/util/Comparator;

    invoke-static {v1, p0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V
    :try_end_91
    .catchall {:try_start_72 .. :try_end_91} :catchall_92

    .line 205
    goto :goto_93

    .line 204
    :catchall_92
    move-exception v0

    .line 206
    :goto_93
    return-object v1
.end method

.method private loadWidgets()V
    .registers 4

    .line 144
    invoke-virtual {p0}, Lcom/focus/launcher/WidgetPickerActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 145
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/focus/launcher/WidgetPickerActivity$5;

    invoke-direct {v2, p0, v0}, Lcom/focus/launcher/WidgetPickerActivity$5;-><init>(Lcom/focus/launcher/WidgetPickerActivity;Landroid/content/Context;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 158
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 159
    return-void
.end method

.method private static normalize(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 233
    const-string v0, ""

    if-nez p0, :cond_5

    .line 234
    return-object v0

    .line 237
    :cond_5
    :try_start_5
    sget-object v1, Ljava/text/Normalizer$Form;->NFD:Ljava/text/Normalizer$Form;

    invoke-static {p0, v1}, Ljava/text/Normalizer;->normalize(Ljava/lang/CharSequence;Ljava/text/Normalizer$Form;)Ljava/lang/String;

    move-result-object v1

    .line 238
    sget-object v2, Lcom/focus/launcher/WidgetPickerActivity;->DIACRITICS:Ljava/util/regex/Pattern;

    invoke-virtual {v2, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 239
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0
    :try_end_1b
    .catchall {:try_start_5 .. :try_end_1b} :catchall_1c

    return-object p0

    .line 240
    :catchall_1c
    move-exception v0

    .line 241
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private pick(Lcom/focus/launcher/WidgetPickerActivity$WidgetItem;)V
    .registers 7

    .line 267
    const-string v0, "widgets_bind_denied"

    iget-boolean v1, p0, Lcom/focus/launcher/WidgetPickerActivity;->picking:Z

    if-nez v1, :cond_68

    if-nez p1, :cond_9

    goto :goto_68

    .line 272
    :cond_9
    const/4 v1, 0x0

    :try_start_a
    invoke-static {p0}, Lcom/focus/launcher/WidgetsTool;->allocateId(Landroid/content/Context;)I

    move-result v2
    :try_end_e
    .catchall {:try_start_a .. :try_end_e} :catchall_5b

    .line 276
    nop

    .line 277
    iput v2, p0, Lcom/focus/launcher/WidgetPickerActivity;->pendingId:I

    .line 278
    iget-object v3, p1, Lcom/focus/launcher/WidgetPickerActivity$WidgetItem;->info:Landroid/appwidget/AppWidgetProviderInfo;

    iput-object v3, p0, Lcom/focus/launcher/WidgetPickerActivity;->pendingInfo:Landroid/appwidget/AppWidgetProviderInfo;

    .line 279
    const/4 v3, 0x1

    iput-boolean v3, p0, Lcom/focus/launcher/WidgetPickerActivity;->picking:Z

    .line 281
    invoke-static {p0}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v3

    .line 282
    nop

    .line 284
    :try_start_1d
    iget-object v4, p1, Lcom/focus/launcher/WidgetPickerActivity$WidgetItem;->info:Landroid/appwidget/AppWidgetProviderInfo;

    iget-object v4, v4, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {v3, v2, v4}, Landroid/appwidget/AppWidgetManager;->bindAppWidgetIdIfAllowed(ILandroid/content/ComponentName;)Z

    move-result v3
    :try_end_25
    .catchall {:try_start_1d .. :try_end_25} :catchall_26

    .line 286
    goto :goto_28

    .line 285
    :catchall_26
    move-exception v3

    move v3, v1

    .line 287
    :goto_28
    if-eqz v3, :cond_30

    .line 288
    iget-object p1, p1, Lcom/focus/launcher/WidgetPickerActivity$WidgetItem;->info:Landroid/appwidget/AppWidgetProviderInfo;

    invoke-direct {p0, v2, p1}, Lcom/focus/launcher/WidgetPickerActivity;->afterBind(ILandroid/appwidget/AppWidgetProviderInfo;)V

    .line 289
    return-void

    .line 292
    :cond_30
    new-instance v3, Landroid/content/Intent;

    const-string v4, "android.appwidget.action.APPWIDGET_BIND"

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 293
    const-string v4, "appWidgetId"

    invoke-virtual {v3, v4, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 294
    iget-object p1, p1, Lcom/focus/launcher/WidgetPickerActivity$WidgetItem;->info:Landroid/appwidget/AppWidgetProviderInfo;

    iget-object p1, p1, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    const-string v2, "appWidgetProvider"

    invoke-virtual {v3, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 296
    const/16 p1, 0x1005

    :try_start_47
    invoke-virtual {p0, v3, p1}, Lcom/focus/launcher/WidgetPickerActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_4a
    .catchall {:try_start_47 .. :try_end_4a} :catchall_4b

    .line 300
    goto :goto_5a

    .line 297
    :catchall_4b
    move-exception p1

    .line 298
    invoke-direct {p0}, Lcom/focus/launcher/WidgetPickerActivity;->discardPending()V

    .line 299
    invoke-static {p0, v0}, Lcom/focus/launcher/WidgetsTool;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 301
    :goto_5a
    return-void

    .line 273
    :catchall_5b
    move-exception p1

    .line 274
    invoke-static {p0, v0}, Lcom/focus/launcher/WidgetsTool;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 275
    return-void

    .line 268
    :cond_68
    :goto_68
    return-void
.end method

.method private updateCount()V
    .registers 4

    .line 260
    iget-object v0, p0, Lcom/focus/launcher/WidgetPickerActivity;->countView:Landroid/widget/TextView;

    if-nez v0, :cond_5

    .line 261
    return-void

    .line 263
    :cond_5
    iget-object v0, p0, Lcom/focus/launcher/WidgetPickerActivity;->countView:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/focus/launcher/WidgetPickerActivity;->all:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_12

    const-string v1, ""

    goto :goto_1e

    :cond_12
    iget-object v1, p0, Lcom/focus/launcher/WidgetPickerActivity;->shown:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const-string v2, "widgets_count"

    invoke-static {p0, v2, v1}, Lcom/focus/launcher/WidgetsTool;->quantity(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    :goto_1e
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 264
    return-void
.end method

.method private static widthCells(Landroid/content/Context;Landroid/appwidget/AppWidgetProviderInfo;)I
    .registers 4

    .line 217
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt v0, v1, :cond_13

    iget v0, p1, Landroid/appwidget/AppWidgetProviderInfo;->targetCellWidth:I

    if-lez v0, :cond_13

    iget v0, p1, Landroid/appwidget/AppWidgetProviderInfo;->targetCellWidth:I

    const/16 v1, 0xc

    if-gt v0, v1, :cond_13

    .line 218
    iget p0, p1, Landroid/appwidget/AppWidgetProviderInfo;->targetCellWidth:I

    return p0

    .line 220
    :cond_13
    iget v0, p1, Landroid/appwidget/AppWidgetProviderInfo;->minWidth:I

    if-lez v0, :cond_1a

    iget p1, p1, Landroid/appwidget/AppWidgetProviderInfo;->minWidth:I

    goto :goto_1c

    :cond_1a
    iget p1, p1, Landroid/appwidget/AppWidgetProviderInfo;->minResizeWidth:I

    :goto_1c
    invoke-static {p0, p1}, Lcom/focus/launcher/WidgetsTool;->rawToDp(Landroid/content/Context;I)I

    move-result p0

    .line 221
    invoke-static {p0}, Lcom/focus/launcher/WidgetPickerActivity;->cellsFor(I)I

    move-result p0

    return p0
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .registers 2

    .line 90
    invoke-static {p1}, Lcom/focus/launcher/LocaleHelper;->wrap(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/app/Activity;->attachBaseContext(Landroid/content/Context;)V

    .line 91
    return-void
.end method

.method synthetic lambda$loadWidgets$2$com-focus-launcher-WidgetPickerActivity(Ljava/util/ArrayList;)V
    .registers 3

    .line 148
    invoke-virtual {p0}, Lcom/focus/launcher/WidgetPickerActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_31

    invoke-virtual {p0}, Lcom/focus/launcher/WidgetPickerActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_31

    .line 151
    :cond_d
    iget-object v0, p0, Lcom/focus/launcher/WidgetPickerActivity;->all:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 152
    iget-object v0, p0, Lcom/focus/launcher/WidgetPickerActivity;->all:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 153
    invoke-direct {p0}, Lcom/focus/launcher/WidgetPickerActivity;->filter()V

    .line 154
    iget-object p1, p0, Lcom/focus/launcher/WidgetPickerActivity;->all:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_30

    .line 155
    const-string p1, "widgets_none_available"

    invoke-static {p0, p1}, Lcom/focus/launcher/WidgetsTool;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 157
    :cond_30
    return-void

    .line 149
    :cond_31
    :goto_31
    return-void
.end method

.method synthetic lambda$loadWidgets$3$com-focus-launcher-WidgetPickerActivity(Landroid/content/Context;)V
    .registers 3

    .line 146
    invoke-static {p1}, Lcom/focus/launcher/WidgetPickerActivity;->loadWidgetItems(Landroid/content/Context;)Ljava/util/ArrayList;

    move-result-object p1

    .line 147
    new-instance v0, Lcom/focus/launcher/WidgetPickerActivity$0;

    invoke-direct {v0, p0, p1}, Lcom/focus/launcher/WidgetPickerActivity$0;-><init>(Lcom/focus/launcher/WidgetPickerActivity;Ljava/util/ArrayList;)V

    invoke-virtual {p0, v0}, Lcom/focus/launcher/WidgetPickerActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 158
    return-void
.end method

.method synthetic lambda$onCreate$0$com-focus-launcher-WidgetPickerActivity(Landroid/view/View;)V
    .registers 2

    .line 113
    invoke-virtual {p0}, Lcom/focus/launcher/WidgetPickerActivity;->finish()V

    return-void
.end method

.method synthetic lambda$onCreate$1$com-focus-launcher-WidgetPickerActivity(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .registers 6

    .line 119
    if-ltz p3, :cond_19

    iget-object p1, p0, Lcom/focus/launcher/WidgetPickerActivity;->shown:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-ge p3, p1, :cond_19

    .line 120
    const/4 p1, 0x3

    invoke-virtual {p2, p1}, Landroid/view/View;->performHapticFeedback(I)Z

    .line 121
    iget-object p1, p0, Lcom/focus/launcher/WidgetPickerActivity;->shown:Ljava/util/ArrayList;

    invoke-virtual {p1, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/focus/launcher/WidgetPickerActivity$WidgetItem;

    invoke-direct {p0, p1}, Lcom/focus/launcher/WidgetPickerActivity;->pick(Lcom/focus/launcher/WidgetPickerActivity$WidgetItem;)V

    .line 123
    :cond_19
    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .registers 6

    .line 336
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    .line 337
    const/16 p3, 0x1005

    const/4 v0, -0x1

    if-ne p1, p3, :cond_54

    .line 338
    if-ne p2, v0, :cond_50

    iget p1, p0, Lcom/focus/launcher/WidgetPickerActivity;->pendingId:I

    if-lez p1, :cond_50

    .line 339
    nop

    .line 341
    const/4 p1, 0x0

    :try_start_10
    invoke-static {p0}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object p2

    .line 342
    iget p3, p0, Lcom/focus/launcher/WidgetPickerActivity;->pendingId:I

    invoke-virtual {p2, p3}, Landroid/appwidget/AppWidgetManager;->getAppWidgetInfo(I)Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object p3
    :try_end_1a
    .catchall {:try_start_10 .. :try_end_1a} :catchall_33

    if-eqz p3, :cond_1e

    const/4 p3, 0x1

    goto :goto_1f

    :cond_1e
    move p3, p1

    .line 343
    :goto_1f
    if-nez p3, :cond_32

    :try_start_21
    iget-object v0, p0, Lcom/focus/launcher/WidgetPickerActivity;->pendingInfo:Landroid/appwidget/AppWidgetProviderInfo;

    if-eqz v0, :cond_32

    .line 344
    iget v0, p0, Lcom/focus/launcher/WidgetPickerActivity;->pendingId:I

    iget-object v1, p0, Lcom/focus/launcher/WidgetPickerActivity;->pendingInfo:Landroid/appwidget/AppWidgetProviderInfo;

    iget-object v1, v1, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {p2, v0, v1}, Landroid/appwidget/AppWidgetManager;->bindAppWidgetIdIfAllowed(ILandroid/content/ComponentName;)Z

    move-result p3
    :try_end_2f
    .catchall {:try_start_21 .. :try_end_2f} :catchall_30

    goto :goto_32

    .line 346
    :catchall_30
    move-exception p2

    goto :goto_35

    .line 347
    :cond_32
    :goto_32
    goto :goto_35

    .line 346
    :catchall_33
    move-exception p2

    move p3, p1

    .line 348
    :goto_35
    if-eqz p3, :cond_3f

    .line 349
    iget p1, p0, Lcom/focus/launcher/WidgetPickerActivity;->pendingId:I

    iget-object p2, p0, Lcom/focus/launcher/WidgetPickerActivity;->pendingInfo:Landroid/appwidget/AppWidgetProviderInfo;

    invoke-direct {p0, p1, p2}, Lcom/focus/launcher/WidgetPickerActivity;->afterBind(ILandroid/appwidget/AppWidgetProviderInfo;)V

    goto :goto_4f

    .line 351
    :cond_3f
    invoke-direct {p0}, Lcom/focus/launcher/WidgetPickerActivity;->discardPending()V

    .line 352
    const-string p2, "widgets_bind_denied"

    invoke-static {p0, p2}, Lcom/focus/launcher/WidgetsTool;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2, p1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 354
    :goto_4f
    goto :goto_65

    .line 355
    :cond_50
    invoke-direct {p0}, Lcom/focus/launcher/WidgetPickerActivity;->discardPending()V

    goto :goto_65

    .line 357
    :cond_54
    const/16 p3, 0x1006

    if-ne p1, p3, :cond_65

    .line 358
    if-ne p2, v0, :cond_62

    iget p1, p0, Lcom/focus/launcher/WidgetPickerActivity;->pendingId:I

    if-lez p1, :cond_62

    .line 359
    invoke-direct {p0}, Lcom/focus/launcher/WidgetPickerActivity;->finishAdd()V

    goto :goto_65

    .line 361
    :cond_62
    invoke-direct {p0}, Lcom/focus/launcher/WidgetPickerActivity;->discardPending()V

    .line 364
    :cond_65
    :goto_65
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 5

    .line 95
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 96
    const v0, 0x7f050002

    invoke-virtual {p0, v0}, Lcom/focus/launcher/WidgetPickerActivity;->setContentView(I)V

    .line 97
    const v0, 0x7f0d000f

    invoke-virtual {p0, v0}, Lcom/focus/launcher/WidgetPickerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lcom/focus/launcher/WidgetPickerActivity;->list:Landroid/widget/ListView;

    .line 98
    const v0, 0x7f0d000e

    invoke-virtual {p0, v0}, Lcom/focus/launcher/WidgetPickerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/focus/launcher/WidgetPickerActivity;->search:Landroid/widget/EditText;

    .line 99
    const v0, 0x7f0d000d

    invoke-virtual {p0, v0}, Lcom/focus/launcher/WidgetPickerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/focus/launcher/WidgetPickerActivity;->countView:Landroid/widget/TextView;

    .line 101
    const v0, 0x7f0d000c

    invoke-virtual {p0, v0}, Lcom/focus/launcher/WidgetPickerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 102
    const-string v1, "widget_picker_title"

    invoke-static {p0, v1}, Lcom/focus/launcher/WidgetsTool;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 103
    iget-object v0, p0, Lcom/focus/launcher/WidgetPickerActivity;->search:Landroid/widget/EditText;

    const-string v1, "widget_picker_search"

    invoke-static {p0, v1}, Lcom/focus/launcher/WidgetsTool;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 104
    iget-object v0, p0, Lcom/focus/launcher/WidgetPickerActivity;->search:Landroid/widget/EditText;

    invoke-static {p0}, Lcom/focus/launcher/Ui;->regular(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;)V

    .line 105
    iget-object v0, p0, Lcom/focus/launcher/WidgetPickerActivity;->countView:Landroid/widget/TextView;

    invoke-static {p0}, Lcom/focus/launcher/Ui;->regular(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 107
    const/4 v0, 0x0

    if-eqz p1, :cond_78

    .line 108
    const-string v1, "pending_id"

    const/4 v2, -0x1

    invoke-virtual {p1, v1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/focus/launcher/WidgetPickerActivity;->pendingId:I

    .line 109
    const-string v1, "pending_info"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/appwidget/AppWidgetProviderInfo;

    iput-object p1, p0, Lcom/focus/launcher/WidgetPickerActivity;->pendingInfo:Landroid/appwidget/AppWidgetProviderInfo;

    .line 110
    iget p1, p0, Lcom/focus/launcher/WidgetPickerActivity;->pendingId:I

    if-lez p1, :cond_75

    const/4 p1, 0x1

    goto :goto_76

    :cond_75
    move p1, v0

    :goto_76
    iput-boolean p1, p0, Lcom/focus/launcher/WidgetPickerActivity;->picking:Z

    .line 113
    :cond_78
    const p1, 0x7f0d000b

    invoke-virtual {p0, p1}, Lcom/focus/launcher/WidgetPickerActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v1, Lcom/focus/launcher/WidgetPickerActivity$3;

    invoke-direct {v1, p0}, Lcom/focus/launcher/WidgetPickerActivity$3;-><init>(Lcom/focus/launcher/WidgetPickerActivity;)V

    invoke-virtual {p1, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 115
    new-instance p1, Lcom/focus/launcher/WidgetPickerActivity$WidgetAdapter;

    const/4 v1, 0x0

    invoke-direct {p1, p0, v1}, Lcom/focus/launcher/WidgetPickerActivity$WidgetAdapter;-><init>(Lcom/focus/launcher/WidgetPickerActivity;Lcom/focus/launcher/WidgetPickerActivity$1;)V

    iput-object p1, p0, Lcom/focus/launcher/WidgetPickerActivity;->adapter:Lcom/focus/launcher/WidgetPickerActivity$WidgetAdapter;

    .line 116
    iget-object p1, p0, Lcom/focus/launcher/WidgetPickerActivity;->list:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/focus/launcher/WidgetPickerActivity;->adapter:Lcom/focus/launcher/WidgetPickerActivity$WidgetAdapter;

    invoke-virtual {p1, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 117
    iget-object p1, p0, Lcom/focus/launcher/WidgetPickerActivity;->list:Landroid/widget/ListView;

    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v1, v0}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p1, v1}, Landroid/widget/ListView;->setSelector(Landroid/graphics/drawable/Drawable;)V

    .line 118
    iget-object p1, p0, Lcom/focus/launcher/WidgetPickerActivity;->list:Landroid/widget/ListView;

    new-instance v0, Lcom/focus/launcher/WidgetPickerActivity$4;

    invoke-direct {v0, p0}, Lcom/focus/launcher/WidgetPickerActivity$4;-><init>(Lcom/focus/launcher/WidgetPickerActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 125
    iget-object p1, p0, Lcom/focus/launcher/WidgetPickerActivity;->search:Landroid/widget/EditText;

    new-instance v0, Lcom/focus/launcher/WidgetPickerActivity$2;

    invoke-direct {v0, p0}, Lcom/focus/launcher/WidgetPickerActivity$2;-><init>(Lcom/focus/launcher/WidgetPickerActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 140
    invoke-direct {p0}, Lcom/focus/launcher/WidgetPickerActivity;->loadWidgets()V

    .line 141
    return-void
.end method

.method protected onDestroy()V
    .registers 2

    .line 401
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 402
    invoke-virtual {p0}, Lcom/focus/launcher/WidgetPickerActivity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_10

    iget v0, p0, Lcom/focus/launcher/WidgetPickerActivity;->pendingId:I

    if-lez v0, :cond_10

    .line 403
    invoke-direct {p0}, Lcom/focus/launcher/WidgetPickerActivity;->discardPending()V

    .line 405
    :cond_10
    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .registers 4

    .line 392
    invoke-super {p0, p1}, Landroid/app/Activity;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 393
    const-string v0, "pending_id"

    iget v1, p0, Lcom/focus/launcher/WidgetPickerActivity;->pendingId:I

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 394
    iget-object v0, p0, Lcom/focus/launcher/WidgetPickerActivity;->pendingInfo:Landroid/appwidget/AppWidgetProviderInfo;

    if-eqz v0, :cond_15

    .line 395
    const-string v0, "pending_info"

    iget-object v1, p0, Lcom/focus/launcher/WidgetPickerActivity;->pendingInfo:Landroid/appwidget/AppWidgetProviderInfo;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 397
    :cond_15
    return-void
.end method
