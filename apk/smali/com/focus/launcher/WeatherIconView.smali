.class public Lcom/focus/launcher/WeatherIconView;
.super Landroid/view/View;
.source "WeatherIconView.java"


# static fields
.field private static final CLEAR:I = 0x0

.field private static final CLOUD:I = 0x2

.field private static final FOG:I = 0x3

.field private static final PARTLY:I = 0x1

.field private static final RAIN:I = 0x4

.field private static final SNOW:I = 0x5

.field private static final STORM:I = 0x6


# instance fields
.field private code:I

.field private day:Z

.field private final paint:Landroid/graphics/Paint;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 25
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 20
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/focus/launcher/WeatherIconView;->paint:Landroid/graphics/Paint;

    .line 21
    const/4 p1, -0x1

    iput p1, p0, Lcom/focus/launcher/WeatherIconView;->code:I

    .line 22
    iput-boolean v0, p0, Lcom/focus/launcher/WeatherIconView;->day:Z

    .line 26
    invoke-direct {p0}, Lcom/focus/launcher/WeatherIconView;->init()V

    .line 27
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 30
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 20
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/focus/launcher/WeatherIconView;->paint:Landroid/graphics/Paint;

    .line 21
    const/4 p1, -0x1

    iput p1, p0, Lcom/focus/launcher/WeatherIconView;->code:I

    .line 22
    iput-boolean p2, p0, Lcom/focus/launcher/WeatherIconView;->day:Z

    .line 31
    invoke-direct {p0}, Lcom/focus/launcher/WeatherIconView;->init()V

    .line 32
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 35
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 20
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/focus/launcher/WeatherIconView;->paint:Landroid/graphics/Paint;

    .line 21
    const/4 p1, -0x1

    iput p1, p0, Lcom/focus/launcher/WeatherIconView;->code:I

    .line 22
    iput-boolean p2, p0, Lcom/focus/launcher/WeatherIconView;->day:Z

    .line 36
    invoke-direct {p0}, Lcom/focus/launcher/WeatherIconView;->init()V

    .line 37
    return-void
.end method

.method private bolt(Landroid/graphics/Canvas;FFF)V
    .locals 3

    .line 156
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    .line 157
    const v1, 0x3df5c28f    # 0.12f

    mul-float/2addr v1, p4

    add-float/2addr v1, p2

    const v2, 0x3f147ae1    # 0.58f

    mul-float/2addr v2, p4

    sub-float v2, p3, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 158
    const v1, 0x3e75c28f    # 0.24f

    mul-float/2addr v1, p4

    sub-float v1, p2, v1

    const v2, 0x3d75c28f    # 0.06f

    mul-float/2addr v2, p4

    add-float/2addr v2, p3

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 159
    const v1, 0x3ca3d70a    # 0.02f

    mul-float/2addr v1, p4

    add-float/2addr v1, p2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 160
    const v1, 0x3e0f5c29    # 0.14f

    mul-float/2addr v1, p4

    sub-float/2addr p2, v1

    const v1, 0x3f23d70a    # 0.64f

    mul-float/2addr p4, v1

    add-float/2addr p3, p4

    invoke-virtual {v0, p2, p3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 161
    iget-object p2, p0, Lcom/focus/launcher/WeatherIconView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, p2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 162
    return-void
.end method

.method private cloud(Landroid/graphics/Canvas;FFF)V
    .locals 15

    .line 130
    nop

    .line 131
    const v0, 0x3f1eb852    # 0.62f

    mul-float v1, p4, v0

    .line 132
    const/high16 v2, 0x40000000    # 2.0f

    div-float v2, p4, v2

    sub-float v3, p2, v2

    .line 133
    add-float v2, p2, v2

    .line 134
    const v4, 0x3eb851ec    # 0.36f

    mul-float/2addr v4, v1

    add-float v7, p3, v4

    .line 135
    new-instance v5, Landroid/graphics/Path;

    invoke-direct {v5}, Landroid/graphics/Path;-><init>()V

    .line 136
    const v4, 0x3df5c28f    # 0.12f

    mul-float v4, v4, p4

    add-float/2addr v4, v3

    invoke-virtual {v5, v4, v7}, Landroid/graphics/Path;->moveTo(FF)V

    .line 137
    const v4, 0x3d23d70a    # 0.04f

    mul-float v4, v4, p4

    sub-float v6, v3, v4

    const v4, 0x3ca3d70a    # 0.02f

    mul-float v4, v4, p4

    sub-float v8, v3, v4

    const v4, 0x3f3d70a4    # 0.74f

    mul-float/2addr v4, v1

    sub-float v9, v7, v4

    const v4, 0x3e851eb8    # 0.26f

    mul-float v4, v4, p4

    add-float v10, v3, v4

    const v4, 0x3f28f5c3    # 0.66f

    mul-float/2addr v4, v1

    sub-float v11, v7, v4

    invoke-virtual/range {v5 .. v11}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 138
    const v4, 0x3e99999a    # 0.3f

    mul-float v4, v4, p4

    add-float v9, v3, v4

    const v3, 0x3f87ae14    # 1.06f

    mul-float/2addr v3, v1

    sub-float v10, v7, v3

    const v3, 0x3e6147ae    # 0.22f

    mul-float v3, v3, p4

    sub-float v11, v2, v3

    const v3, 0x3f947ae1    # 1.16f

    mul-float/2addr v3, v1

    sub-float v12, v7, v3

    const v3, 0x3e3851ec    # 0.18f

    mul-float v3, v3, p4

    sub-float v13, v2, v3

    mul-float/2addr v0, v1

    sub-float v14, v7, v0

    move-object v8, v5

    invoke-virtual/range {v8 .. v14}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 139
    const v0, 0x3d4ccccd    # 0.05f

    mul-float v0, v0, p4

    add-float v6, v2, v0

    const v0, 0x3f2e147b    # 0.68f

    mul-float/2addr v1, v0

    sub-float v0, v7, v1

    const v1, 0x3e0f5c29    # 0.14f

    mul-float v1, v1, p4

    sub-float v10, v2, v1

    move v8, v6

    move v11, v7

    move v9, v7

    move v7, v0

    invoke-virtual/range {v5 .. v11}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 140
    invoke-virtual {v5}, Landroid/graphics/Path;->close()V

    .line 141
    iget-object v0, p0, Lcom/focus/launcher/WeatherIconView;->paint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual {v1, v5, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 142
    return-void
.end method

.method private dot(Landroid/graphics/Canvas;FFF)V
    .locals 3

    .line 149
    iget-object v0, p0, Lcom/focus/launcher/WeatherIconView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getStyle()Landroid/graphics/Paint$Style;

    move-result-object v0

    .line 150
    iget-object v1, p0, Lcom/focus/launcher/WeatherIconView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 151
    const v1, 0x3f666666    # 0.9f

    mul-float/2addr p4, v1

    iget-object v1, p0, Lcom/focus/launcher/WeatherIconView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p4, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 152
    iget-object p1, p0, Lcom/focus/launcher/WeatherIconView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 153
    return-void
.end method

.method private drop(Landroid/graphics/Canvas;FFF)V
    .locals 7

    .line 145
    const v0, 0x3f8ccccd    # 1.1f

    mul-float/2addr v0, p4

    sub-float v4, p2, v0

    const v0, 0x40466666    # 3.1f

    mul-float/2addr p4, v0

    add-float v5, p3, p4

    iget-object v6, p0, Lcom/focus/launcher/WeatherIconView;->paint:Landroid/graphics/Paint;

    move-object v1, p1

    move v2, p2

    move v3, p3

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 146
    return-void
.end method

.method private static group(I)I
    .locals 4

    .line 169
    if-nez p0, :cond_0

    .line 170
    const/4 p0, 0x0

    return p0

    .line 172
    :cond_0
    const/4 v0, 0x1

    if-eq p0, v0, :cond_d

    const/4 v1, 0x2

    if-ne p0, v1, :cond_1

    goto :goto_3

    .line 175
    :cond_1
    const/4 v0, 0x3

    if-ne p0, v0, :cond_2

    .line 176
    return v1

    .line 178
    :cond_2
    const/16 v2, 0x2d

    if-eq p0, v2, :cond_c

    const/16 v2, 0x30

    if-ne p0, v2, :cond_3

    goto :goto_2

    .line 181
    :cond_3
    const/16 v0, 0x33

    const/4 v2, 0x4

    if-lt p0, v0, :cond_4

    const/16 v0, 0x39

    if-gt p0, v0, :cond_4

    .line 182
    return v2

    .line 184
    :cond_4
    const/16 v0, 0x3d

    if-lt p0, v0, :cond_5

    const/16 v0, 0x43

    if-gt p0, v0, :cond_5

    .line 185
    return v2

    .line 187
    :cond_5
    const/16 v0, 0x47

    const/4 v3, 0x5

    if-lt p0, v0, :cond_6

    const/16 v0, 0x4d

    if-gt p0, v0, :cond_6

    .line 188
    return v3

    .line 190
    :cond_6
    const/16 v0, 0x50

    if-eq p0, v0, :cond_b

    const/16 v0, 0x51

    if-eq p0, v0, :cond_b

    const/16 v0, 0x52

    if-ne p0, v0, :cond_7

    goto :goto_1

    .line 193
    :cond_7
    const/16 v0, 0x55

    if-eq p0, v0, :cond_a

    const/16 v0, 0x56

    if-ne p0, v0, :cond_8

    goto :goto_0

    .line 196
    :cond_8
    const/16 v0, 0x5f

    if-lt p0, v0, :cond_9

    .line 197
    const/4 p0, 0x6

    return p0

    .line 199
    :cond_9
    return v1

    .line 194
    :cond_a
    :goto_0
    return v3

    .line 191
    :cond_b
    :goto_1
    return v2

    .line 179
    :cond_c
    :goto_2
    return v0

    .line 173
    :cond_d
    :goto_3
    return v0
.end method

.method private init()V
    .locals 2

    .line 40
    iget-object v0, p0, Lcom/focus/launcher/WeatherIconView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 41
    iget-object v0, p0, Lcom/focus/launcher/WeatherIconView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 42
    iget-object v0, p0, Lcom/focus/launcher/WeatherIconView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 43
    iget-object v0, p0, Lcom/focus/launcher/WeatherIconView;->paint:Landroid/graphics/Paint;

    const v1, -0xd0d0e

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 44
    return-void
.end method

.method private line(Landroid/graphics/Canvas;FFFF)V
    .locals 6

    .line 165
    iget-object v5, p0, Lcom/focus/launcher/WeatherIconView;->paint:Landroid/graphics/Paint;

    move-object v0, p1

    move v1, p2

    move v2, p3

    move v3, p4

    move v4, p5

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 166
    return-void
.end method

.method private moon(Landroid/graphics/Canvas;FFF)V
    .locals 3

    .line 120
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    .line 121
    sget-object v1, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, p2, p3, p4, v1}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 122
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    .line 123
    const v2, 0x3f1eb852    # 0.62f

    mul-float/2addr v2, p4

    add-float/2addr p2, v2

    const v2, 0x3eae147b    # 0.34f

    mul-float/2addr v2, p4

    sub-float/2addr p3, v2

    const v2, 0x3f70a3d7    # 0.94f

    mul-float/2addr p4, v2

    sget-object v2, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v1, p2, p3, p4, v2}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 124
    new-instance p2, Landroid/graphics/Path;

    invoke-direct {p2}, Landroid/graphics/Path;-><init>()V

    .line 125
    sget-object p3, Landroid/graphics/Path$Op;->DIFFERENCE:Landroid/graphics/Path$Op;

    invoke-virtual {p2, v0, v1, p3}, Landroid/graphics/Path;->op(Landroid/graphics/Path;Landroid/graphics/Path;Landroid/graphics/Path$Op;)Z

    .line 126
    iget-object p3, p0, Lcom/focus/launcher/WeatherIconView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 127
    return-void
.end method

.method private sun(Landroid/graphics/Canvas;FFFF)V
    .locals 10

    .line 108
    iget-object v0, p0, Lcom/focus/launcher/WeatherIconView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p4, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 109
    const v0, 0x3fd9999a    # 1.7f

    mul-float/2addr v0, p5

    add-float/2addr v0, p4

    .line 110
    const v1, 0x40666666    # 3.6f

    mul-float/2addr p5, v1

    add-float/2addr p4, p5

    .line 111
    const/4 p5, 0x0

    :goto_0
    const/16 v1, 0x8

    if-ge p5, v1, :cond_0

    .line 112
    const-wide v1, 0x400921fb54442d18L    # Math.PI

    int-to-double v3, p5

    mul-double/2addr v3, v1

    const-wide/high16 v1, 0x4010000000000000L    # 4.0

    div-double/2addr v3, v1

    .line 113
    invoke-static {v3, v4}, Ljava/lang/Math;->cos(D)D

    move-result-wide v1

    double-to-float v1, v1

    .line 114
    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    .line 115
    mul-float v3, v1, v0

    add-float v5, p2, v3

    mul-float v3, v2, v0

    add-float v6, p3, v3

    mul-float/2addr v1, p4

    add-float v7, p2, v1

    mul-float/2addr v2, p4

    add-float v8, p3, v2

    iget-object v9, p0, Lcom/focus/launcher/WeatherIconView;->paint:Landroid/graphics/Paint;

    move-object v4, p1

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 111
    add-int/lit8 p5, p5, 0x1

    goto :goto_0

    .line 117
    :cond_0
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 14

    .line 55
    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 56
    invoke-virtual {p0}, Lcom/focus/launcher/WeatherIconView;->getWidth()I

    move-result v0

    int-to-float v6, v0

    .line 57
    invoke-virtual {p0}, Lcom/focus/launcher/WeatherIconView;->getHeight()I

    move-result v0

    int-to-float v7, v0

    .line 58
    const/4 v0, 0x0

    cmpg-float v2, v6, v0

    if-lez v2, :cond_3

    cmpg-float v0, v7, v0

    if-gtz v0, :cond_0

    goto/16 :goto_2

    .line 61
    :cond_0
    invoke-static {v6, v7}, Ljava/lang/Math;->min(FF)F

    move-result v8

    .line 62
    const v0, 0x3dae147b    # 0.085f

    mul-float/2addr v0, v8

    const v2, 0x3f99999a    # 1.2f

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v5

    .line 63
    iget-object v0, p0, Lcom/focus/launcher/WeatherIconView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 64
    iget v0, p0, Lcom/focus/launcher/WeatherIconView;->code:I

    invoke-static {v0}, Lcom/focus/launcher/WeatherIconView;->group(I)I

    move-result v0

    const v9, 0x3f3851ec    # 0.72f

    const v2, 0x3eb851ec    # 0.36f

    const v3, 0x3ec28f5c    # 0.38f

    const v10, 0x3f28f5c3    # 0.66f

    const v4, 0x3eae147b    # 0.34f

    const v11, 0x3ecccccd    # 0.4f

    const v12, 0x3f51eb85    # 0.82f

    const/high16 v13, 0x3f000000    # 0.5f

    packed-switch v0, :pswitch_data_0

    .line 102
    :pswitch_0
    mul-float/2addr v6, v13

    mul-float/2addr v7, v13

    const v1, 0x3f5c28f6    # 0.86f

    mul-float/2addr v8, v1

    invoke-direct {p0, p1, v6, v7, v8}, Lcom/focus/launcher/WeatherIconView;->cloud(Landroid/graphics/Canvas;FFF)V

    goto/16 :goto_1

    .line 98
    :pswitch_1
    mul-float/2addr v6, v13

    mul-float/2addr v3, v7

    mul-float/2addr v12, v8

    invoke-direct {p0, p1, v6, v3, v12}, Lcom/focus/launcher/WeatherIconView;->cloud(Landroid/graphics/Canvas;FFF)V

    .line 99
    const v0, 0x3f333333    # 0.7f

    mul-float/2addr v7, v0

    mul-float/2addr v8, v4

    invoke-direct {p0, p1, v6, v7, v8}, Lcom/focus/launcher/WeatherIconView;->bolt(Landroid/graphics/Canvas;FFF)V

    .line 100
    goto/16 :goto_1

    .line 92
    :pswitch_2
    mul-float/2addr v13, v6

    mul-float/2addr v11, v7

    mul-float/2addr v8, v12

    invoke-direct {p0, p1, v13, v11, v8}, Lcom/focus/launcher/WeatherIconView;->cloud(Landroid/graphics/Canvas;FFF)V

    .line 93
    mul-float/2addr v4, v6

    const v0, 0x3f4ccccd    # 0.8f

    mul-float/2addr v7, v0

    invoke-direct {p0, p1, v4, v7, v5}, Lcom/focus/launcher/WeatherIconView;->dot(Landroid/graphics/Canvas;FFF)V

    .line 94
    invoke-direct {p0, p1, v13, v7, v5}, Lcom/focus/launcher/WeatherIconView;->dot(Landroid/graphics/Canvas;FFF)V

    .line 95
    mul-float/2addr v6, v10

    invoke-direct {p0, p1, v6, v7, v5}, Lcom/focus/launcher/WeatherIconView;->dot(Landroid/graphics/Canvas;FFF)V

    .line 96
    goto/16 :goto_1

    .line 86
    :pswitch_3
    mul-float/2addr v13, v6

    mul-float/2addr v11, v7

    mul-float/2addr v8, v12

    invoke-direct {p0, p1, v13, v11, v8}, Lcom/focus/launcher/WeatherIconView;->cloud(Landroid/graphics/Canvas;FFF)V

    .line 87
    mul-float/2addr v4, v6

    mul-float/2addr v7, v9

    invoke-direct {p0, p1, v4, v7, v5}, Lcom/focus/launcher/WeatherIconView;->drop(Landroid/graphics/Canvas;FFF)V

    .line 88
    invoke-direct {p0, p1, v13, v7, v5}, Lcom/focus/launcher/WeatherIconView;->drop(Landroid/graphics/Canvas;FFF)V

    .line 89
    mul-float/2addr v6, v10

    invoke-direct {p0, p1, v6, v7, v5}, Lcom/focus/launcher/WeatherIconView;->drop(Landroid/graphics/Canvas;FFF)V

    .line 90
    goto/16 :goto_1

    .line 81
    :pswitch_4
    mul-float/2addr v13, v6

    mul-float/2addr v11, v7

    const v0, 0x3f47ae14    # 0.78f

    mul-float/2addr v8, v0

    invoke-direct {p0, p1, v13, v11, v8}, Lcom/focus/launcher/WeatherIconView;->cloud(Landroid/graphics/Canvas;FFF)V

    .line 82
    const v0, 0x3e23d70a    # 0.16f

    mul-float v2, v6, v0

    mul-float v3, v7, v12

    const v0, 0x3f570a3d    # 0.84f

    mul-float v4, v6, v0

    move v5, v3

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/focus/launcher/WeatherIconView;->line(Landroid/graphics/Canvas;FFFF)V

    .line 83
    const v0, 0x3e8f5c29    # 0.28f

    mul-float v2, v6, v0

    const v0, 0x3f75c28f    # 0.96f

    mul-float v3, v7, v0

    mul-float v4, v6, v9

    move v5, v3

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/focus/launcher/WeatherIconView;->line(Landroid/graphics/Canvas;FFFF)V

    .line 84
    goto :goto_1

    .line 73
    :pswitch_5
    iget-boolean v1, p0, Lcom/focus/launcher/WeatherIconView;->day:Z

    if-eqz v1, :cond_1

    .line 74
    move v1, v2

    mul-float v2, v6, v1

    mul-float v3, v7, v1

    const v1, 0x3e4ccccd    # 0.2f

    mul-float v4, v8, v1

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/focus/launcher/WeatherIconView;->sun(Landroid/graphics/Canvas;FFFF)V

    goto :goto_0

    .line 76
    :cond_1
    mul-float v1, v6, v3

    mul-float/2addr v3, v7

    const v4, 0x3e851eb8    # 0.26f

    mul-float/2addr v4, v8

    invoke-direct {p0, p1, v1, v3, v4}, Lcom/focus/launcher/WeatherIconView;->moon(Landroid/graphics/Canvas;FFF)V

    .line 78
    :goto_0
    const v1, 0x3f0f5c29    # 0.56f

    mul-float/2addr v6, v1

    const v1, 0x3f1eb852    # 0.62f

    mul-float/2addr v7, v1

    mul-float/2addr v8, v10

    invoke-direct {p0, p1, v6, v7, v8}, Lcom/focus/launcher/WeatherIconView;->cloud(Landroid/graphics/Canvas;FFF)V

    .line 79
    goto :goto_1

    .line 66
    :pswitch_6
    move v1, v2

    iget-boolean v3, p0, Lcom/focus/launcher/WeatherIconView;->day:Z

    const/high16 v4, 0x40000000    # 2.0f

    if-eqz v3, :cond_2

    .line 67
    div-float/2addr v6, v4

    div-float v3, v7, v4

    const v1, 0x3e947ae1    # 0.29f

    mul-float v4, v8, v1

    move-object v0, p0

    move-object v1, p1

    move v2, v6

    invoke-direct/range {v0 .. v5}, Lcom/focus/launcher/WeatherIconView;->sun(Landroid/graphics/Canvas;FFFF)V

    goto :goto_1

    .line 69
    :cond_2
    div-float/2addr v6, v4

    div-float/2addr v7, v4

    mul-float/2addr v8, v1

    invoke-direct {p0, p1, v6, v7, v8}, Lcom/focus/launcher/WeatherIconView;->moon(Landroid/graphics/Canvas;FFF)V

    .line 71
    nop

    .line 105
    :goto_1
    return-void

    .line 59
    :cond_3
    :goto_2
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public setWeather(IZI)V
    .locals 0

    .line 47
    iput p1, p0, Lcom/focus/launcher/WeatherIconView;->code:I

    .line 48
    iput-boolean p2, p0, Lcom/focus/launcher/WeatherIconView;->day:Z

    .line 49
    iget-object p1, p0, Lcom/focus/launcher/WeatherIconView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setColor(I)V

    .line 50
    invoke-virtual {p0}, Lcom/focus/launcher/WeatherIconView;->invalidate()V

    .line 51
    return-void
.end method
