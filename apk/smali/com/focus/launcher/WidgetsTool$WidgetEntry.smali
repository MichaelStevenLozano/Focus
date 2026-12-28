.class final Lcom/focus/launcher/WidgetsTool$WidgetEntry;
.super Ljava/lang/Object;
.source "WidgetsTool.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/focus/launcher/WidgetsTool;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "WidgetEntry"
.end annotation


# instance fields
.field appliedHeightPx:I

.field appliedRadiusDp:I

.field appliedWidthPx:I

.field hostView:Landroid/appwidget/AppWidgetHostView;

.field info:Landroid/appwidget/AppWidgetProviderInfo;

.field label:Ljava/lang/String;

.field unavailable:Z

.field widthPx:I

.field wrapper:Lcom/focus/launcher/WidgetLongPressLayout;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 78
    const/4 v0, -0x1

    iput v0, p0, Lcom/focus/launcher/WidgetsTool$WidgetEntry;->appliedRadiusDp:I

    return-void
.end method

.method synthetic constructor <init>(Lcom/focus/launcher/WidgetsTool$1;)V
    .registers 2

    .line 70
    invoke-direct {p0}, Lcom/focus/launcher/WidgetsTool$WidgetEntry;-><init>()V

    return-void
.end method
