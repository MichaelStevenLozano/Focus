.class final Lcom/focus/launcher/FocusWidgetHost;
.super Landroid/appwidget/AppWidgetHost;
.source "FocusWidgetHost.java"


# direct methods
.method constructor <init>(Landroid/content/Context;I)V
    .registers 3

    .line 10
    invoke-direct {p0, p1, p2}, Landroid/appwidget/AppWidgetHost;-><init>(Landroid/content/Context;I)V

    .line 11
    return-void
.end method


# virtual methods
.method protected onProviderChanged(ILandroid/appwidget/AppWidgetProviderInfo;)V
    .registers 3

    .line 15
    invoke-super {p0, p1, p2}, Landroid/appwidget/AppWidgetHost;->onProviderChanged(ILandroid/appwidget/AppWidgetProviderInfo;)V

    .line 16
    invoke-static {}, Lcom/focus/launcher/WidgetsTool;->onHostChanged()V

    .line 17
    return-void
.end method

.method protected onProvidersChanged()V
    .registers 1

    .line 21
    invoke-super {p0}, Landroid/appwidget/AppWidgetHost;->onProvidersChanged()V

    .line 22
    invoke-static {}, Lcom/focus/launcher/WidgetsTool;->onHostChanged()V

    .line 23
    return-void
.end method
