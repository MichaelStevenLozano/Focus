package com.focus.launcher;

import android.app.Activity;
import android.app.Dialog;
import android.appwidget.AppWidgetHostView;
import android.appwidget.AppWidgetManager;
import android.appwidget.AppWidgetProviderInfo;
import android.content.Context;
import android.content.Intent;
import android.content.res.ColorStateList;
import android.graphics.Outline;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.os.Build;
import android.os.Bundle;
import android.text.TextUtils;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewOutlineProvider;
import android.view.ViewParent;
import android.view.Window;
import android.view.WindowManager;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.SeekBar;
import android.widget.TextView;
import android.widget.Toast;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/* Hosts real Android app widgets directly in the right-hand Tools panel, without a frame. */
public final class WidgetsTool implements Tool {
    private static final int HOST_ID = 0x466F6375; // "Focu"
    private static final int FULL_WIDTH = 6;
    private static final int ROW_HEIGHT_DP = 82;
    private static final int MIN_WIDTH_DP = 120;
    private static final int MIN_HEIGHT_DP = 60;
    private static final int MAX_HEIGHT_DP = 900;
    private static final int MAX_CORNER_DP = 48;
    private static final int DEFAULT_CORNER_DP = 20;
    private static final int WIDGET_GAP_DP = 8;
    private static final int[] WIDTH_VALUES = {6, 4, 3, 2};
    private static final String[] WIDTH_KEYS = {
            "widgets_width_full", "widgets_width_twothirds", "widgets_width_half", "widgets_width_third"
    };

    private static FocusWidgetHost sharedHost;
    private static WeakReference<WidgetsTool> activeTool = new WeakReference<WidgetsTool>(null);

    private Activity activity;
    private AppWidgetManager widgetManager;
    private LinearLayout root;
    private LinearLayout widgetList;
    private TextView emptyView;
    private Runnable onChanged;
    private boolean refreshing;
    private boolean refreshPending;
    private boolean pageShown;
    private int lastRootWidthPx;
    private String lastLayoutKey = "";
    private final LinkedHashMap<Integer, WidgetEntry> entries = new LinkedHashMap<>();

    private static final class WidgetEntry {
        WidgetLongPressLayout wrapper;
        AppWidgetHostView hostView;
        AppWidgetProviderInfo info;
        String label;
        int widthPx;
        int appliedWidthPx;
        int appliedHeightPx;
        int appliedRadiusDp = -1;
        boolean unavailable;
    }

    private interface ProgressCallback {
        void onProgress(int progress, boolean fromUser);
    }

    static synchronized FocusWidgetHost host(Context context) {
        if (sharedHost == null) {
            sharedHost = new FocusWidgetHost(context.getApplicationContext(), HOST_ID);
            sharedHost.startListening();
        }
        return sharedHost;
    }

    static int allocateId(Context context) {
        return host(context).allocateAppWidgetId();
    }

    static void deleteId(Context context, int id) {
        if (id > 0) {
            try {
                host(context).deleteAppWidgetId(id);
            } catch (Throwable ignored) {
            }
        }
    }

    static void onHostChanged() {
        final WidgetsTool tool = activeTool.get();
        if (tool == null || tool.activity == null) {
            return;
        }
        tool.activity.runOnUiThread(() -> {
            if (tool.activity != null) {
                tool.refresh();
            }
        });
    }

    static String text(Context context, String name) {
        if (context == null) {
            return name;
        }
        int id = context.getResources().getIdentifier(name, "string", context.getPackageName());
        return id != 0 ? context.getString(id) : name;
    }

    static String quantity(Context context, String name, int value) {
        if (context == null) {
            return String.valueOf(value);
        }
        int id = context.getResources().getIdentifier(name, "plurals", context.getPackageName());
        if (id == 0) {
            return String.valueOf(value);
        }
        try {
            return context.getResources().getQuantityString(id, value, Integer.valueOf(value));
        } catch (Throwable t) {
            return String.valueOf(value);
        }
    }

    static int rawToDp(Context context, int value) {
        if (value <= 0) {
            return 0;
        }
        if (Build.VERSION.SDK_INT >= 37) {
            float density = context.getResources().getDisplayMetrics().density;
            if (density > 0.0f) {
                return Math.max(1, Math.round(value / density));
            }
        }
        return value;
    }

    @Override
    public String id() {
        return "widgets";
    }

    @Override
    public String title(Context context) {
        return text(context, "widgets_title");
    }

    @Override
    public String description(Context context) {
        return text(context, "widgets_description");
    }

    @Override
    public String badge(Context context) {
        int count = WidgetsStore.ids(context).size();
        return count <= 0 ? null : quantity(context, "widgets_count", count);
    }

    @Override
    public boolean hasSettings() {
        return false;
    }

    @Override
    public View createContent(Activity activity, LayoutInflater inflater, ViewGroup parent, Runnable onChanged) {
        this.activity = activity;
        this.onChanged = onChanged;
        widgetManager = AppWidgetManager.getInstance(activity);
        activeTool = new WeakReference<WidgetsTool>(this);
        host(activity);

        root = new LinearLayout(activity);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setLayoutParams(new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        widgetList = new LinearLayout(activity);
        widgetList.setOrientation(LinearLayout.VERTICAL);
        root.addView(widgetList, fullWidth());

        emptyView = new TextView(activity);
        emptyView.setText(text(activity, "widgets_empty"));
        emptyView.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13.0f);
        emptyView.setTextColor(color(R.color.text_hint));
        emptyView.setTypeface(Ui.regular(activity));
        emptyView.setGravity(Gravity.CENTER);
        emptyView.setLineSpacing(0.0f, 1.15f);
        emptyView.setPadding(dp(8), dp(16), dp(8), dp(6));
        root.addView(emptyView, fullWidth());

        TextView addButton = new TextView(activity);
        addButton.setText("+  " + text(activity, "widgets_add"));
        addButton.setTextSize(TypedValue.COMPLEX_UNIT_SP, 14.0f);
        addButton.setTextColor(Ui.accent(activity));
        addButton.setTypeface(Ui.medium(activity));
        addButton.setGravity(Gravity.CENTER);
        addButton.setPadding(dp(12), dp(12), dp(12), dp(14));
        addButton.setBackgroundResource(R.drawable.row_ripple);
        addButton.setClickable(true);
        addButton.setFocusable(false);
        addButton.setOnClickListener(v -> openPicker());
        root.addView(addButton, fullWidth());

        root.addOnLayoutChangeListener((v, left, top, right, bottom, oldLeft, oldTop, oldRight, oldBottom) -> {
            int width = right - left;
            if (width > 0 && width != lastRootWidthPx) {
                lastRootWidthPx = width;
                root.post(this::syncLayout);
            }
        });

        refresh();
        root.post(this::syncLayout);
        return root;
    }

    private void openPicker() {
        if (activity == null) {
            return;
        }
        try {
            activity.startActivity(new Intent(activity, WidgetPickerActivity.class));
        } catch (Throwable t) {
            Toast.makeText(activity, text(activity, "widgets_bind_denied"), Toast.LENGTH_SHORT).show();
        }
    }

    @Override
    public void refresh() {
        if (root == null || activity == null) {
            return;
        }
        if (refreshing) {
            refreshPending = true;
            return;
        }
        refreshing = true;
        try {
            if (widgetManager == null) {
                widgetManager = AppWidgetManager.getInstance(activity);
            }
            List<Integer> ids = WidgetsStore.ids(activity);

            Iterator<Map.Entry<Integer, WidgetEntry>> iterator = entries.entrySet().iterator();
            while (iterator.hasNext()) {
                Map.Entry<Integer, WidgetEntry> item = iterator.next();
                if (!ids.contains(item.getKey())) {
                    removeFromParent(item.getValue().wrapper);
                    iterator.remove();
                }
            }

            for (int id : ids) {
                AppWidgetProviderInfo info = null;
                try {
                    info = widgetManager.getAppWidgetInfo(id);
                } catch (Throwable ignored) {
                }
                boolean unavailable = info == null;
                WidgetEntry entry = entries.get(id);
                if (entry != null && entry.unavailable != unavailable) {
                    removeFromParent(entry.wrapper);
                    entries.remove(id);
                    entry = null;
                }
                if (entry == null) {
                    entry = createEntry(id, info);
                    entries.put(id, entry);
                } else if (info != null) {
                    entry.info = info;
                    String newLabel = labelFor(info);
                    if (newLabel != null) {
                        entry.label = newLabel;
                    }
                }
            }

            syncLayout();
            emptyView.setVisibility(ids.isEmpty() ? View.VISIBLE : View.GONE);

            if (pageShown && !ids.isEmpty() && !WidgetsStore.hintShown(activity)) {
                Toast.makeText(activity, text(activity, "widgets_longpress_hint"), Toast.LENGTH_LONG).show();
                WidgetsStore.setHintShown(activity);
            }
        } catch (Throwable ignored) {
        } finally {
            refreshing = false;
        }
        if (refreshPending) {
            refreshPending = false;
            refresh();
        }
    }

    private String labelFor(AppWidgetProviderInfo info) {
        if (info == null) {
            return text(activity, "widgets_unavailable");
        }
        String label = null;
        try {
            label = info.loadLabel(activity.getPackageManager());
        } catch (Throwable ignored) {
        }
        if (TextUtils.isEmpty(label)) {
            label = info.provider != null ? info.provider.getPackageName() : text(activity, "widgets_title");
        }
        return label;
    }

    private int getAvailableWidthPx() {
        int widthPx = root != null ? root.getWidth() : 0;
        if (widthPx <= 0 && widgetList != null) {
            widthPx = widgetList.getWidth();
        }
        if (widthPx <= 0) {
            widthPx = activity.getResources().getDisplayMetrics().widthPixels - dp(36);
        }
        return Math.max(1, widthPx);
    }

    private boolean isAttachedToWidgetList(View view) {
        if (view == null) {
            return false;
        }
        for (ViewParent parent = view.getParent(); parent != null; parent = parent.getParent()) {
            if (parent == widgetList) {
                return true;
            }
        }
        return false;
    }

    private String buildLayoutKey(List<Integer> ids, int availablePx) {
        StringBuilder builder = new StringBuilder().append(availablePx);
        for (int id : ids) {
            builder.append('|').append(id)
                    .append(':').append(WidgetsStore.widthNum(activity, id))
                    .append(':').append(WidgetsStore.customWidthDp(activity, id));
        }
        return builder.toString();
    }

    private void syncLayout() {
        if (root == null || activity == null) {
            return;
        }
        int availablePx = getAvailableWidthPx();
        List<Integer> ids = WidgetsStore.ids(activity);
        String key = buildLayoutKey(ids, availablePx);
        boolean rebuild = !key.equals(lastLayoutKey);
        if (!rebuild) {
            for (int id : ids) {
                WidgetEntry entry = entries.get(id);
                if (entry == null || !isAttachedToWidgetList(entry.wrapper)) {
                    rebuild = true;
                    break;
                }
            }
            if (!rebuild && widgetList.getChildCount() == 0 && !ids.isEmpty()) {
                rebuild = true;
            }
        }
        if (rebuild) {
            layoutRows(ids, availablePx);
            lastLayoutKey = key;
        } else {
            for (int id : ids) {
                WidgetEntry entry = entries.get(id);
                if (entry != null) {
                    applyEntrySize(entry, id, entry.info);
                }
            }
        }
    }

    private int fractionFor(int id) {
        return WidgetsStore.customWidthDp(activity, id) > 0 ? FULL_WIDTH : WidgetsStore.widthNum(activity, id);
    }

    private void layoutRows(List<Integer> ids, int availablePx) {
        widgetList.removeAllViews();
        int gapPx = dp(WIDGET_GAP_DP);
        int index = 0;
        while (index < ids.size()) {
            ArrayList<Integer> rowIds = new ArrayList<>();
            int used = 0;
            while (index < ids.size()) {
                int id = ids.get(index);
                int fraction = fractionFor(id);
                if (!rowIds.isEmpty() && used + fraction > FULL_WIDTH) {
                    break;
                }
                rowIds.add(id);
                used += fraction;
                index++;
            }

            LinearLayout rowView = new LinearLayout(activity);
            rowView.setOrientation(LinearLayout.HORIZONTAL);
            rowView.setGravity(Gravity.TOP);
            int count = rowIds.size();
            int remaining = availablePx - gapPx * (count - 1);
            for (int i = 0; i < count; i++) {
                int id = rowIds.get(i);
                WidgetEntry entry = entries.get(id);
                if (entry == null) {
                    continue;
                }
                int customDp = WidgetsStore.customWidthDp(activity, id);
                int widthPx;
                if (customDp > 0) {
                    widthPx = Math.max(dp(MIN_WIDTH_DP), Math.min(dp(customDp), availablePx));
                } else {
                    int base = count == 1 ? availablePx : remaining;
                    widthPx = Math.round(base * (WidgetsStore.widthNum(activity, id) / 6.0f));
                }
                widthPx = Math.max(1, widthPx);
                entry.widthPx = widthPx;
                removeFromParent(entry.wrapper);
                LinearLayout.LayoutParams wrapperParams = new LinearLayout.LayoutParams(
                        widthPx, ViewGroup.LayoutParams.WRAP_CONTENT);
                if (i < count - 1) {
                    wrapperParams.rightMargin = gapPx;
                }
                entry.wrapper.setLayoutParams(wrapperParams);
                rowView.addView(entry.wrapper);
            }
            LinearLayout.LayoutParams rowParams = fullWidth();
            rowParams.bottomMargin = gapPx;
            widgetList.addView(rowView, rowParams);
        }

        for (int id : ids) {
            WidgetEntry entry = entries.get(id);
            if (entry != null) {
                applyEntrySize(entry, id, entry.info);
            }
        }
    }

    private WidgetEntry createEntry(final int id, AppWidgetProviderInfo info) {
        final WidgetEntry entry = new WidgetEntry();
        entry.label = labelFor(info);
        entry.info = info;
        entry.wrapper = new WidgetLongPressLayout(activity, () -> showWidgetMenu(id));
        entry.wrapper.setClipChildren(false);

        if (info != null) {
            AppWidgetHostView hostView = null;
            try {
                hostView = host(activity).createView(activity, id, info);
            } catch (Throwable ignored) {
            }
            if (hostView != null) {
                FrameLayout.LayoutParams hostParams = new FrameLayout.LayoutParams(
                        ViewGroup.LayoutParams.MATCH_PARENT, dp(autoHeightDp(info)));
                hostView.setLayoutParams(hostParams);
                entry.wrapper.addView(hostView, hostParams);
                entry.hostView = hostView;
                entry.unavailable = false;
                return entry;
            }
        }

        TextView message = new TextView(activity);
        message.setText(text(activity, "widgets_unavailable"));
        message.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13.0f);
        message.setTextColor(color(R.color.text_hint));
        message.setTypeface(Ui.regular(activity));
        message.setGravity(Gravity.CENTER);
        message.setPadding(dp(8), dp(20), dp(8), dp(20));
        entry.wrapper.addView(message, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        entry.unavailable = true;
        return entry;
    }

    private int autoHeightDp(AppWidgetProviderInfo info) {
        if (info == null) {
            return ROW_HEIGHT_DP * 2;
        }
        int rows = 0;
        if (Build.VERSION.SDK_INT >= 31 && info.targetCellHeight > 0 && info.targetCellHeight <= 10) {
            rows = info.targetCellHeight;
        }
        if (rows <= 0) {
            rows = rowsFromHeightDp(rawToDp(activity, info.minHeight));
        }
        if (rows <= 0) {
            rows = rowsFromHeightDp(rawToDp(activity, info.minResizeHeight));
        }
        if (rows <= 0) {
            rows = 2;
        }
        rows = Math.max(1, Math.min(rows, 10));
        int heightDp = rows * ROW_HEIGHT_DP;
        int minHeightDp = rawToDp(activity, info.minHeight > 0 ? info.minHeight : info.minResizeHeight);
        if (minHeightDp > 0) {
            heightDp = Math.max(heightDp, minHeightDp + 16);
        }
        return Math.max(MIN_HEIGHT_DP, Math.min(heightDp, MAX_HEIGHT_DP));
    }

    private static int rowsFromHeightDp(int minHeightDp) {
        if (minHeightDp <= 0) {
            return 0;
        }
        return Math.max(1, Math.round((minHeightDp + 30.0f) / 70.0f));
    }

    private void applyEntrySize(WidgetEntry entry, int id, AppWidgetProviderInfo info) {
        if (activity == null || entry == null || entry.hostView == null) {
            return;
        }
        int autoH = autoHeightDp(info != null ? info : entry.info);
        int customH = WidgetsStore.height(activity, id);
        int heightDp = Math.max(MIN_HEIGHT_DP, Math.min(customH > 0 ? customH : autoH, MAX_HEIGHT_DP));
        int heightPx = dp(heightDp);

        ViewGroup.LayoutParams params = entry.hostView.getLayoutParams();
        if (!(params instanceof FrameLayout.LayoutParams)) {
            params = new FrameLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, heightPx);
            entry.hostView.setLayoutParams(params);
        } else if (params.width != ViewGroup.LayoutParams.MATCH_PARENT || params.height != heightPx) {
            params.width = ViewGroup.LayoutParams.MATCH_PARENT;
            params.height = heightPx;
            entry.hostView.setLayoutParams(params);
        }

        int widthPx = entry.widthPx;
        if (widthPx <= 0) {
            int availablePx = getAvailableWidthPx();
            int customDp = WidgetsStore.customWidthDp(activity, id);
            if (customDp > 0) {
                widthPx = Math.max(dp(MIN_WIDTH_DP), Math.min(dp(customDp), availablePx));
            } else {
                widthPx = Math.round(availablePx * (WidgetsStore.widthNum(activity, id) / 6.0f));
            }
            widthPx = Math.max(1, widthPx);
            entry.widthPx = widthPx;
        }

        float density = activity.getResources().getDisplayMetrics().density;
        if (density <= 0.0f) {
            density = 1.0f;
        }
        int widthDp = Math.max(1, Math.round(widthPx / density));
        int heightDpOption = Math.max(1, Math.round(heightPx / density));
        if (entry.appliedWidthPx != widthPx || entry.appliedHeightPx != heightPx) {
            entry.appliedWidthPx = widthPx;
            entry.appliedHeightPx = heightPx;
            applyWidgetOptions(entry.hostView, id, widthDp, heightDpOption);
            entry.hostView.requestLayout();
        }

        int radiusDp = Math.max(0, Math.min(WidgetsStore.cornerRadius(activity, id), MAX_CORNER_DP));
        if (entry.appliedRadiusDp != radiusDp) {
            entry.appliedRadiusDp = radiusDp;
            entry.wrapper.setCornerRadius(dp(radiusDp));
            applyCornerRadius(entry.hostView, radiusDp);
        }
    }

    private void applyCornerRadius(AppWidgetHostView hostView, int radiusDp) {
        if (hostView == null || activity == null) {
            return;
        }
        if (radiusDp <= 0) {
            try {
                hostView.setClipToOutline(false);
                hostView.setOutlineProvider(ViewOutlineProvider.BACKGROUND);
                hostView.invalidateOutline();
            } catch (Throwable ignored) {
            }
            return;
        }
        final float radiusPx = dp(radiusDp);
        try {
            hostView.setOutlineProvider(new ViewOutlineProvider() {
                @Override
                public void getOutline(View view, Outline outline) {
                    int width = view.getWidth();
                    int height = view.getHeight();
                    if (width <= 0 || height <= 0) {
                        return;
                    }
                    float r = Math.min(radiusPx, Math.min(width, height) / 2.0f);
                    outline.setRoundRect(0, 0, width, height, Math.max(1.0f, r));
                }
            });
            hostView.setClipToOutline(true);
            hostView.invalidateOutline();
        } catch (Throwable ignored) {
        }
    }

    private void applyWidgetOptions(AppWidgetHostView hostView, int id, int widthDp, int heightDp) {
        if (hostView == null || activity == null) {
            return;
        }
        Bundle options = new Bundle();
        options.putInt(AppWidgetManager.OPTION_APPWIDGET_MIN_WIDTH, widthDp);
        options.putInt(AppWidgetManager.OPTION_APPWIDGET_MAX_WIDTH, widthDp);
        options.putInt(AppWidgetManager.OPTION_APPWIDGET_MIN_HEIGHT, heightDp);
        options.putInt(AppWidgetManager.OPTION_APPWIDGET_MAX_HEIGHT, heightDp);
        options.putInt(AppWidgetManager.OPTION_APPWIDGET_HOST_CATEGORY, AppWidgetProviderInfo.WIDGET_CATEGORY_HOME_SCREEN);
        try {
            hostView.updateAppWidgetSize(options, widthDp, heightDp, widthDp, heightDp);
        } catch (Throwable t) {
            try {
                widgetManager.updateAppWidgetOptions(id, options);
            } catch (Throwable ignored) {
            }
        }
    }

    private void showWidgetMenu(final int id) {
        if (activity == null) {
            return;
        }
        final WidgetEntry entry = entries.get(id);
        if (entry == null) {
            return;
        }
        final String label = entry.label != null ? entry.label : text(activity, "widgets_title");
        final List<Integer> ids = WidgetsStore.ids(activity);
        int index = ids.indexOf(id);
        boolean canResize = entry.info != null && entry.hostView != null;
        boolean canMoveUp = index > 0;
        boolean canMoveDown = index >= 0 && index < ids.size() - 1;
        boolean isSide = WidgetsStore.customWidthDp(activity, id) > 0
                || WidgetsStore.widthNum(activity, id) < FULL_WIDTH;
        boolean canPair = !isSide && ids.size() > 1;
        final boolean hasCorners = WidgetsStore.cornerRadius(activity, id) > 0;
        int primary = color(R.color.text_primary);

        final Dialog dialog = new Dialog(activity, R.style.Theme_Focus_Dialog);
        LinearLayout sheet = new LinearLayout(activity);
        sheet.setOrientation(LinearLayout.VERTICAL);
        sheet.setBackgroundResource(R.drawable.bg_sheet);
        sheet.setPadding(0, dp(20), 0, dp(24));

        TextView title = new TextView(activity);
        title.setText(label);
        title.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13.0f);
        title.setTextColor(color(R.color.text_secondary));
        title.setTypeface(Ui.regular(activity));
        title.setLetterSpacing(0.04f);
        title.setSingleLine(true);
        title.setEllipsize(TextUtils.TruncateAt.END);
        title.setPadding(dp(28), dp(4), dp(28), dp(14));
        sheet.addView(title, fullWidth());

        if (canResize) {
            addSheetOption(sheet, text(activity, "widgets_menu_size"), primary, true, v -> {
                dialog.dismiss();
                showSizeDialog(id, label, entry.info);
            });
        }
        addSheetOption(sheet, text(activity, hasCorners ? "widgets_menu_unround" : "widgets_menu_round"),
                primary, canResize, v -> {
                    dialog.dismiss();
                    WidgetsStore.setCornerRadius(activity, id, hasCorners ? 0 : DEFAULT_CORNER_DP);
                    syncLayout();
                });
        addSheetOption(sheet, text(activity, "widgets_menu_up"), primary, canMoveUp, v -> {
            dialog.dismiss();
            WidgetsStore.move(activity, id, -1);
            refresh();
        });
        addSheetOption(sheet, text(activity, "widgets_menu_down"), primary, canMoveDown, v -> {
            dialog.dismiss();
            WidgetsStore.move(activity, id, 1);
            refresh();
        });
        if (isSide) {
            addSheetOption(sheet, text(activity, "widgets_menu_full"), primary, true, v -> {
                dialog.dismiss();
                WidgetsStore.setWidthNum(activity, id, FULL_WIDTH);
                refresh();
            });
        } else if (canPair) {
            addSheetOption(sheet, text(activity, "widgets_menu_side"), primary, true, v -> {
                dialog.dismiss();
                pairSideBySide(id, ids);
                refresh();
            });
        }
        addSheetOption(sheet, text(activity, "widgets_menu_remove"), 0xffe08585, true, v -> {
            dialog.dismiss();
            removeWidget(id);
        });

        dialog.setContentView(sheet);
        showDialog(dialog, ViewGroup.LayoutParams.MATCH_PARENT, Gravity.BOTTOM, 0.55f);
    }

    private void addSheetOption(LinearLayout sheet, String label, int color, boolean enabled, View.OnClickListener listener) {
        sheet.addView(sheetOption(label, color, enabled, listener), fullWidth());
    }

    private TextView sheetOption(String label, int color, boolean enabled, View.OnClickListener listener) {
        TextView view = new TextView(activity);
        view.setText(label);
        view.setTextSize(TypedValue.COMPLEX_UNIT_SP, 17.0f);
        view.setTextColor(color);
        view.setTypeface(Ui.typeface(activity, 1));
        view.setBackgroundResource(R.drawable.row_ripple);
        view.setPadding(dp(28), dp(15), dp(28), dp(15));
        if (enabled) {
            view.setClickable(true);
            view.setFocusable(false);
            view.setOnClickListener(listener);
        } else {
            view.setAlpha(0.35f);
            view.setClickable(false);
        }
        return view;
    }

    private void pairSideBySide(int id, List<Integer> ids) {
        int index = ids.indexOf(id);
        if (index < 0 || ids.size() < 2) {
            return;
        }
        int neighborId = index + 1 < ids.size() ? ids.get(index + 1) : ids.get(index - 1);
        WidgetsStore.setWidthNum(activity, id, 3);
        if (WidgetsStore.customWidthDp(activity, neighborId) > 0 || WidgetsStore.widthNum(activity, neighborId) > 3) {
            WidgetsStore.setWidthNum(activity, neighborId, 3);
        }
    }

    private void updateWidthChips(TextView[] chips, int selected) {
        for (int i = 0; i < chips.length; i++) {
            TextView chip = chips[i];
            if (chip == null) {
                continue;
            }
            boolean on = WIDTH_VALUES[i] == selected;
            chip.setBackgroundResource(on ? R.drawable.bg_pill : R.drawable.bg_chip);
            chip.setTextColor(on ? Ui.accent(activity) : color(R.color.text_secondary));
            chip.setTypeface(on ? Ui.medium(activity) : Ui.regular(activity));
        }
    }

    private void tintSeekBar(SeekBar seekBar) {
        ColorStateList accent = ColorStateList.valueOf(Ui.accent(activity));
        try {
            seekBar.setProgressTintList(accent);
            seekBar.setThumbTintList(accent);
            seekBar.setProgressBackgroundTintList(ColorStateList.valueOf(0xff2a2a2a));
        } catch (Throwable ignored) {
        }
    }

    private TextView dialogButton(String label, int color) {
        TextView view = new TextView(activity);
        view.setText(label);
        view.setTextSize(TypedValue.COMPLEX_UNIT_SP, 14.0f);
        view.setTextColor(color);
        view.setTypeface(Ui.regular(activity));
        view.setPadding(dp(10), dp(12), dp(10), dp(12));
        view.setBackgroundResource(R.drawable.row_ripple);
        view.setClickable(true);
        view.setFocusable(false);
        return view;
    }

    private TextView dialogText(String value, float sizeSp, int color, Typeface typeface) {
        TextView view = new TextView(activity);
        view.setText(value);
        view.setTextSize(TypedValue.COMPLEX_UNIT_SP, sizeSp);
        view.setTextColor(color);
        view.setTypeface(typeface);
        return view;
    }

    private LinearLayout sliderHeader(String label, TextView value) {
        LinearLayout header = new LinearLayout(activity);
        header.setOrientation(LinearLayout.HORIZONTAL);
        header.setGravity(Gravity.CENTER_VERTICAL);
        header.addView(dialogText(label, 14.0f, color(R.color.text_primary), Ui.regular(activity)),
                new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1.0f));
        header.addView(value, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        return header;
    }

    private int presetWidthDp(int availableDp, int widthNum) {
        if (widthNum >= FULL_WIDTH) {
            return availableDp;
        }
        return Math.max(1, Math.round(availableDp * (widthNum / 6.0f)));
    }

    private void showSizeDialog(final int id, final String label, final AppWidgetProviderInfo info) {
        if (activity == null || info == null) {
            return;
        }
        float density = activity.getResources().getDisplayMetrics().density;
        if (density <= 0.0f) {
            density = 1.0f;
        }
        final int availableDp = Math.max(1, Math.round(getAvailableWidthPx() / density));
        final int minW = Math.min(MIN_WIDTH_DP, availableDp);
        final int maxW = Math.max(minW, availableDp);
        final int autoH = autoHeightDp(info);
        final int maxCorner = MAX_CORNER_DP;

        int storedCustomW = WidgetsStore.customWidthDp(activity, id);
        if (storedCustomW >= availableDp) {
            storedCustomW = 0;
        }
        if (storedCustomW > 0 && storedCustomW < minW) {
            storedCustomW = minW;
        }
        int initialWidthNum = WidgetsStore.widthNum(activity, id);
        if (initialWidthNum != 6 && initialWidthNum != 4 && initialWidthNum != 3 && initialWidthNum != 2) {
            initialWidthNum = FULL_WIDTH;
        }
        final boolean[] usingPreset = {storedCustomW <= 0};
        final int[] selectedWidthNum = {initialWidthNum};
        int initialWidthDp = storedCustomW > 0 ? storedCustomW : presetWidthDp(availableDp, initialWidthNum);
        initialWidthDp = Math.max(minW, Math.min(initialWidthDp, maxW));

        int curH = WidgetsStore.height(activity, id);
        if (curH <= 0) {
            curH = autoH;
        }
        curH = Math.max(MIN_HEIGHT_DP, Math.min(curH, MAX_HEIGHT_DP));
        int curRadius = Math.max(0, Math.min(WidgetsStore.cornerRadius(activity, id), maxCorner));

        final Dialog dialog = new Dialog(activity, R.style.Theme_Focus_Dialog);
        LinearLayout panel = new LinearLayout(activity);
        panel.setOrientation(LinearLayout.VERTICAL);
        panel.setBackgroundResource(R.drawable.bg_dialog);
        panel.setPadding(dp(22), dp(20), dp(22), dp(10));

        panel.addView(dialogText(text(activity, "widgets_size_title"), 18.0f,
                color(R.color.text_primary), Ui.regular(activity)), fullWidth());

        TextView subtitle = dialogText(label.toUpperCase(LocaleHelper.locale(activity)), 11.0f,
                color(R.color.text_secondary), Ui.medium(activity));
        subtitle.setLetterSpacing(0.08f);
        subtitle.setSingleLine(true);
        subtitle.setEllipsize(TextUtils.TruncateAt.END);
        LinearLayout.LayoutParams subtitleParams = fullWidth();
        subtitleParams.topMargin = dp(4);
        panel.addView(subtitle, subtitleParams);

        TextView hint = dialogText(text(activity, "widgets_size_hint"), 12.0f,
                color(R.color.text_hint), Ui.regular(activity));
        hint.setLineSpacing(0.0f, 1.15f);
        LinearLayout.LayoutParams hintParams = fullWidth();
        hintParams.topMargin = dp(8);
        hintParams.bottomMargin = dp(10);
        panel.addView(hint, hintParams);

        final TextView widthValue = dialogText(initialWidthDp + " dp", 13.0f,
                color(R.color.text_secondary), Ui.regular(activity));
        panel.addView(sliderHeader(text(activity, "widgets_size_width"), widthValue), fullWidth());

        final SeekBar widthSeek = new SeekBar(activity);
        final TextView[] chips = new TextView[WIDTH_KEYS.length];
        LinearLayout widthRow = new LinearLayout(activity);
        widthRow.setOrientation(LinearLayout.HORIZONTAL);
        for (int i = 0; i < WIDTH_KEYS.length; i++) {
            final int value = WIDTH_VALUES[i];
            final TextView chip = dialogText(text(activity, WIDTH_KEYS[i]), 12.0f,
                    color(R.color.text_secondary), Ui.regular(activity));
            chip.setGravity(Gravity.CENTER);
            chip.setPadding(dp(4), dp(8), dp(4), dp(8));
            chip.setClickable(true);
            chip.setFocusable(false);
            chip.setClipToOutline(true);
            chip.setOnClickListener(v -> {
                selectedWidthNum[0] = value;
                usingPreset[0] = true;
                int presetDp = presetWidthDp(availableDp, value);
                widthValue.setText(presetDp + " dp");
                widthSeek.setProgress(Math.min(widthSeek.getMax(), Math.max(0, presetDp - minW)));
                updateWidthChips(chips, selectedWidthNum[0]);
            });
            LinearLayout.LayoutParams chipParams = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1.0f);
            if (i < WIDTH_KEYS.length - 1) {
                chipParams.rightMargin = dp(6);
            }
            widthRow.addView(chip, chipParams);
            chips[i] = chip;
        }
        updateWidthChips(chips, usingPreset[0] ? selectedWidthNum[0] : -1);
        LinearLayout.LayoutParams widthRowParams = fullWidth();
        widthRowParams.topMargin = dp(6);
        panel.addView(widthRow, widthRowParams);

        widthSeek.setMax(Math.max(1, maxW - minW));
        widthSeek.setProgress(Math.min(widthSeek.getMax(), Math.max(0, initialWidthDp - minW)));
        tintSeekBar(widthSeek);
        onSeek(widthSeek, (progress, fromUser) -> {
            int value = Math.min(maxW, minW + progress);
            widthValue.setText(value + " dp");
            if (fromUser) {
                usingPreset[0] = false;
                updateWidthChips(chips, -1);
            }
        });
        LinearLayout.LayoutParams widthSeekParams = fullWidth();
        widthSeekParams.bottomMargin = dp(2);
        panel.addView(widthSeek, widthSeekParams);

        final TextView heightValue = dialogText(curH + " dp", 13.0f,
                color(R.color.text_secondary), Ui.regular(activity));
        panel.addView(sliderHeader(text(activity, "widgets_size_height"), heightValue), fullWidth());
        final SeekBar heightSeek = new SeekBar(activity);
        heightSeek.setMax(Math.max(1, MAX_HEIGHT_DP - MIN_HEIGHT_DP));
        heightSeek.setProgress(Math.min(heightSeek.getMax(), Math.max(0, curH - MIN_HEIGHT_DP)));
        tintSeekBar(heightSeek);
        onSeek(heightSeek, (progress, fromUser) -> {
            int value = Math.min(MAX_HEIGHT_DP, MIN_HEIGHT_DP + progress);
            heightValue.setText(value + " dp");
        });
        panel.addView(heightSeek, fullWidth());

        final TextView cornerValue = dialogText(
                curRadius <= 0 ? text(activity, "widgets_corners_off") : curRadius + " dp",
                13.0f, color(R.color.text_secondary), Ui.regular(activity));
        panel.addView(sliderHeader(text(activity, "widgets_corners_label"), cornerValue), fullWidth());
        final SeekBar cornerSeek = new SeekBar(activity);
        cornerSeek.setMax(maxCorner);
        cornerSeek.setProgress(curRadius);
        tintSeekBar(cornerSeek);
        onSeek(cornerSeek, (progress, fromUser) -> cornerValue.setText(
                progress <= 0 ? text(activity, "widgets_corners_off") : progress + " dp"));
        LinearLayout.LayoutParams cornerSeekParams = fullWidth();
        cornerSeekParams.bottomMargin = dp(4);
        panel.addView(cornerSeek, cornerSeekParams);

        LinearLayout buttons = new LinearLayout(activity);
        buttons.setOrientation(LinearLayout.HORIZONTAL);
        buttons.setGravity(Gravity.CENTER_VERTICAL);
        LinearLayout.LayoutParams buttonsParams = fullWidth();
        buttonsParams.topMargin = dp(2);
        panel.addView(buttons, buttonsParams);

        TextView reset = dialogButton(text(activity, "widgets_size_reset"), color(R.color.text_secondary));
        reset.setOnClickListener(v -> {
            WidgetsStore.setWidgetStyle(activity, id, FULL_WIDTH, 0, 0, 0);
            syncLayout();
            dialog.dismiss();
        });
        buttons.addView(reset, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1.0f));

        TextView cancel = dialogButton(text(activity, "dialog_cancel"), color(R.color.text_secondary));
        cancel.setOnClickListener(v -> dialog.dismiss());
        buttons.addView(cancel, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        TextView apply = dialogButton(text(activity, "widgets_size_apply"), Ui.accent(activity));
        apply.setTypeface(Ui.medium(activity));
        apply.setOnClickListener(v -> {
            int height = Math.min(MAX_HEIGHT_DP, MIN_HEIGHT_DP + heightSeek.getProgress());
            if (height == autoH) {
                height = 0;
            }
            int radius = Math.max(0, Math.min(maxCorner, cornerSeek.getProgress()));
            int widthNum = FULL_WIDTH;
            int customWidthDp = 0;
            if (usingPreset[0]) {
                widthNum = selectedWidthNum[0];
            } else {
                int width = Math.min(maxW, minW + widthSeek.getProgress());
                if (width < maxW) {
                    customWidthDp = width;
                }
            }
            WidgetsStore.setWidgetStyle(activity, id, widthNum, customWidthDp, height, radius);
            syncLayout();
            dialog.dismiss();
        });
        buttons.addView(apply, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        dialog.setContentView(panel);
        showDialog(dialog, Math.round(activity.getResources().getDisplayMetrics().widthPixels * 0.9f), 0, 0.6f);
    }

    private void onSeek(SeekBar seekBar, final ProgressCallback callback) {
        seekBar.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() {
            @Override
            public void onProgressChanged(SeekBar bar, int progress, boolean fromUser) {
                callback.onProgress(progress, fromUser);
            }

            @Override
            public void onStartTrackingTouch(SeekBar bar) {
            }

            @Override
            public void onStopTrackingTouch(SeekBar bar) {
            }
        });
    }

    private void showDialog(Dialog dialog, int width, int gravity, float dim) {
        dialog.show();
        Window window = dialog.getWindow();
        if (window == null) {
            return;
        }
        window.setBackgroundDrawable(new ColorDrawable(0));
        window.setLayout(width, ViewGroup.LayoutParams.WRAP_CONTENT);
        if (gravity != 0) {
            window.setGravity(gravity);
        }
        WindowManager.LayoutParams attributes = window.getAttributes();
        attributes.dimAmount = dim;
        window.setAttributes(attributes);
        window.addFlags(WindowManager.LayoutParams.FLAG_DIM_BEHIND);
    }

    private void removeWidget(int id) {
        WidgetsStore.remove(activity, id);
        deleteId(activity, id);
        refresh();
        if (activity != null) {
            Toast.makeText(activity, text(activity, "widgets_removed"), Toast.LENGTH_SHORT).show();
        }
        if (onChanged != null) {
            onChanged.run();
        }
    }

    private static void removeFromParent(View view) {
        if (view != null && view.getParent() instanceof ViewGroup) {
            ((ViewGroup) view.getParent()).removeView(view);
        }
    }

    private int dp(float value) {
        return Ui.dp(activity, value);
    }

    private int color(int id) {
        return activity.getColor(id);
    }

    private static LinearLayout.LayoutParams fullWidth() {
        return new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
    }

    @Override
    public void onShown() {
        pageShown = true;
        refresh();
    }

    @Override
    public void onHidden() {
        pageShown = false;
    }

    @Override
    public void openSettings(Activity activity, Runnable runnable) {
    }
}
