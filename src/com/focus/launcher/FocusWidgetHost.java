package com.focus.launcher;

import android.appwidget.AppWidgetHost;
import android.appwidget.AppWidgetProviderInfo;
import android.content.Context;

/* AppWidgetHost subclass that lets WidgetsTool react to provider changes. */
final class FocusWidgetHost extends AppWidgetHost {
    FocusWidgetHost(Context context, int hostId) {
        super(context, hostId);
    }

    @Override
    protected void onProviderChanged(int appWidgetId, AppWidgetProviderInfo info) {
        super.onProviderChanged(appWidgetId, info);
        WidgetsTool.onHostChanged();
    }

    @Override
    protected void onProvidersChanged() {
        super.onProvidersChanged();
        WidgetsTool.onHostChanged();
    }
}
