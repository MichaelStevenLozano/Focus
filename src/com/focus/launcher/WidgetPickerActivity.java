package com.focus.launcher;

import android.app.Activity;
import android.appwidget.AppWidgetManager;
import android.appwidget.AppWidgetProviderInfo;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageManager;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.os.Bundle;
import android.text.Editable;
import android.text.TextUtils;
import android.text.TextWatcher;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseAdapter;
import android.widget.EditText;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ListView;
import android.widget.TextView;
import android.widget.Toast;
import java.text.Normalizer;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;
import java.util.Locale;
import java.util.regex.Pattern;

/* Full-screen picker listing app and system widgets, styled like Focus. */
public class WidgetPickerActivity extends Activity {
    private static final int REQUEST_BIND = 4101;
    private static final int REQUEST_CONFIGURE = 4102;
    private static final Pattern DIACRITICS = Pattern.compile("\\p{InCombiningDiacriticalMarks}+");
    private static final Comparator<WidgetItem> SORT = new Comparator<WidgetItem>() {
        @Override
        public int compare(WidgetItem a, WidgetItem b) {
            int c = a.appLabel.compareToIgnoreCase(b.appLabel);
            if (c != 0) {
                return c;
            }
            c = a.widgetLabel.compareToIgnoreCase(b.widgetLabel);
            if (c != 0) {
                return c;
            }
            return a.packageName.compareToIgnoreCase(b.packageName);
        }
    };

    private ListView list;
    private EditText search;
    private TextView countView;
    private WidgetAdapter adapter;
    private final ArrayList<WidgetItem> all = new ArrayList<>();
    private final ArrayList<WidgetItem> shown = new ArrayList<>();
    private boolean picking;
    private int pendingId = -1;
    private AppWidgetProviderInfo pendingInfo;

    private static final class WidgetItem {
        final AppWidgetProviderInfo info;
        final String packageName;
        final String appLabel;
        final String widgetLabel;
        final Drawable icon;
        final int cellsWidth;
        final int cellsHeight;
        final String searchKey;

        WidgetItem(AppWidgetProviderInfo info, String packageName, String appLabel, String widgetLabel, Drawable icon, int cellsWidth, int cellsHeight) {
            this.info = info;
            this.packageName = packageName;
            this.appLabel = appLabel;
            this.widgetLabel = widgetLabel;
            this.icon = icon;
            this.cellsWidth = cellsWidth;
            this.cellsHeight = cellsHeight;
            this.searchKey = normalize(appLabel + " " + widgetLabel + " " + packageName);
        }
    }

    @Override
    protected void attachBaseContext(Context context) {
        super.attachBaseContext(LocaleHelper.wrap(context));
    }

    @Override
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.activity_picker);
        list = (ListView) findViewById(R.id.picker_list);
        search = (EditText) findViewById(R.id.picker_search);
        countView = (TextView) findViewById(R.id.picker_count);

        TextView title = (TextView) findViewById(R.id.picker_title);
        title.setText(WidgetsTool.text(this, "widget_picker_title"));
        search.setHint(WidgetsTool.text(this, "widget_picker_search"));
        search.setTypeface(Ui.regular(this));
        countView.setTypeface(Ui.regular(this));

        if (bundle != null) {
            pendingId = bundle.getInt("pending_id", -1);
            pendingInfo = bundle.getParcelable("pending_info");
            picking = pendingId > 0;
        }

        findViewById(R.id.back).setOnClickListener(v -> finish());

        adapter = new WidgetAdapter();
        list.setAdapter(adapter);
        list.setSelector(new ColorDrawable(0));
        list.setOnItemClickListener((parent, view, position, id) -> {
            if (position >= 0 && position < shown.size()) {
                view.performHapticFeedback(3);
                pick(shown.get(position));
            }
        });

        search.addTextChangedListener(new TextWatcher() {
            @Override
            public void beforeTextChanged(CharSequence s, int start, int count, int after) {
            }

            @Override
            public void onTextChanged(CharSequence s, int start, int before, int count) {
                filter();
            }

            @Override
            public void afterTextChanged(Editable s) {
            }
        });

        loadWidgets();
    }

    private void loadWidgets() {
        final Context appContext = getApplicationContext();
        new Thread(() -> {
            final ArrayList<WidgetItem> loaded = loadWidgetItems(appContext);
            runOnUiThread(() -> {
                if (isFinishing() || isDestroyed()) {
                    return;
                }
                all.clear();
                all.addAll(loaded);
                filter();
                if (all.isEmpty()) {
                    Toast.makeText(WidgetPickerActivity.this, WidgetsTool.text(WidgetPickerActivity.this, "widgets_none_available"), Toast.LENGTH_SHORT).show();
                }
            });
        }).start();
    }

    private static ArrayList<WidgetItem> loadWidgetItems(Context context) {
        ArrayList<WidgetItem> result = new ArrayList<>();
        try {
            AppWidgetManager manager = AppWidgetManager.getInstance(context);
            PackageManager pm = context.getPackageManager();
            List<AppWidgetProviderInfo> providers = manager.getInstalledProviders();
            if (providers == null) {
                return result;
            }
            for (AppWidgetProviderInfo info : providers) {
                if (info == null || info.provider == null) {
                    continue;
                }
                if ((info.widgetCategory & AppWidgetProviderInfo.WIDGET_CATEGORY_HOME_SCREEN) == 0) {
                    continue;
                }
                if (Build.VERSION.SDK_INT >= 28 && (info.widgetFeatures & AppWidgetProviderInfo.WIDGET_FEATURE_HIDE_FROM_PICKER) != 0) {
                    continue;
                }
                String pkg = info.provider.getPackageName();
                String appLabel = pkg;
                Drawable icon = null;
                try {
                    ApplicationInfo appInfo = pm.getApplicationInfo(pkg, 0);
                    CharSequence label = pm.getApplicationLabel(appInfo);
                    if (label != null && label.length() > 0) {
                        appLabel = label.toString();
                    }
                    icon = pm.getApplicationIcon(appInfo);
                } catch (Throwable ignored) {
                }
                String widgetLabel = null;
                try {
                    widgetLabel = info.loadLabel(pm);
                } catch (Throwable ignored) {
                }
                if (TextUtils.isEmpty(widgetLabel)) {
                    widgetLabel = appLabel;
                }
                result.add(new WidgetItem(info, pkg, appLabel, widgetLabel, icon,
                        widthCells(context, info), heightCells(context, info)));
            }
            Collections.sort(result, SORT);
        } catch (Throwable ignored) {
        }
        return result;
    }

    private static int cellsFor(int sizeDp) {
        if (sizeDp <= 0) {
            return 1;
        }
        return Math.max(1, Math.round((sizeDp + 30.0f) / 70.0f));
    }

    private static int widthCells(Context context, AppWidgetProviderInfo info) {
        if (Build.VERSION.SDK_INT >= 31 && info.targetCellWidth > 0 && info.targetCellWidth <= 12) {
            return info.targetCellWidth;
        }
        int size = WidgetsTool.rawToDp(context, info.minWidth > 0 ? info.minWidth : info.minResizeWidth);
        return cellsFor(size);
    }

    private static int heightCells(Context context, AppWidgetProviderInfo info) {
        if (Build.VERSION.SDK_INT >= 31 && info.targetCellHeight > 0 && info.targetCellHeight <= 12) {
            return info.targetCellHeight;
        }
        int size = WidgetsTool.rawToDp(context, info.minHeight > 0 ? info.minHeight : info.minResizeHeight);
        return cellsFor(size);
    }

    private static String normalize(String s) {
        if (s == null) {
            return "";
        }
        try {
            String n = Normalizer.normalize(s, Normalizer.Form.NFD);
            n = DIACRITICS.matcher(n).replaceAll("");
            return n.toLowerCase(Locale.ROOT);
        } catch (Throwable t) {
            return s.toLowerCase(Locale.ROOT);
        }
    }

    private void filter() {
        String query = search.getText() == null ? "" : normalize(search.getText().toString().trim());
        shown.clear();
        for (WidgetItem item : all) {
            if (query.isEmpty() || item.searchKey.contains(query)) {
                shown.add(item);
            }
        }
        if (adapter != null) {
            adapter.notifyDataSetChanged();
        }
        updateCount();
    }

    private void updateCount() {
        if (countView == null) {
            return;
        }
        countView.setText(all.isEmpty() ? "" : WidgetsTool.quantity(this, "widgets_count", shown.size()));
    }

    private void pick(WidgetItem item) {
        if (picking || item == null) {
            return;
        }
        int id;
        try {
            id = WidgetsTool.allocateId(this);
        } catch (Throwable t) {
            Toast.makeText(this, WidgetsTool.text(this, "widgets_bind_denied"), Toast.LENGTH_SHORT).show();
            return;
        }
        pendingId = id;
        pendingInfo = item.info;
        picking = true;

        AppWidgetManager manager = AppWidgetManager.getInstance(this);
        boolean allowed = false;
        try {
            allowed = manager.bindAppWidgetIdIfAllowed(id, item.info.provider);
        } catch (Throwable ignored) {
        }
        if (allowed) {
            afterBind(id, item.info);
            return;
        }

        Intent intent = new Intent(AppWidgetManager.ACTION_APPWIDGET_BIND);
        intent.putExtra(AppWidgetManager.EXTRA_APPWIDGET_ID, id);
        intent.putExtra(AppWidgetManager.EXTRA_APPWIDGET_PROVIDER, item.info.provider);
        try {
            startActivityForResult(intent, REQUEST_BIND);
        } catch (Throwable t) {
            discardPending();
            Toast.makeText(this, WidgetsTool.text(this, "widgets_bind_denied"), Toast.LENGTH_SHORT).show();
        }
    }

    private void afterBind(int id, AppWidgetProviderInfo info) {
        if (info == null) {
            info = pendingInfo;
        }
        if (info == null) {
            discardPending();
            Toast.makeText(this, WidgetsTool.text(this, "widgets_bind_denied"), Toast.LENGTH_SHORT).show();
            return;
        }
        try {
            AppWidgetProviderInfo current = AppWidgetManager.getInstance(this).getAppWidgetInfo(id);
            if (current != null) {
                info = current;
            }
        } catch (Throwable ignored) {
        }
        if (info.configure != null) {
            Intent intent = new Intent(AppWidgetManager.ACTION_APPWIDGET_CONFIGURE);
            intent.setComponent(info.configure);
            intent.putExtra(AppWidgetManager.EXTRA_APPWIDGET_ID, id);
            try {
                startActivityForResult(intent, REQUEST_CONFIGURE);
                return;
            } catch (Throwable t) {
                finishAdd();
                return;
            }
        }
        finishAdd();
    }

    @Override
    protected void onActivityResult(int requestCode, int resultCode, Intent data) {
        super.onActivityResult(requestCode, resultCode, data);
        if (requestCode == REQUEST_BIND) {
            if (resultCode == RESULT_OK && pendingId > 0) {
                boolean bound = false;
                try {
                    AppWidgetManager manager = AppWidgetManager.getInstance(this);
                    bound = manager.getAppWidgetInfo(pendingId) != null;
                    if (!bound && pendingInfo != null) {
                        bound = manager.bindAppWidgetIdIfAllowed(pendingId, pendingInfo.provider);
                    }
                } catch (Throwable ignored) {
                }
                if (bound) {
                    afterBind(pendingId, pendingInfo);
                } else {
                    discardPending();
                    Toast.makeText(this, WidgetsTool.text(this, "widgets_bind_denied"), Toast.LENGTH_SHORT).show();
                }
            } else {
                discardPending();
            }
        } else if (requestCode == REQUEST_CONFIGURE) {
            if (resultCode == RESULT_OK && pendingId > 0) {
                finishAdd();
            } else {
                discardPending();
            }
        }
    }

    private void finishAdd() {
        int id = pendingId;
        clearPending();
        if (id > 0) {
            WidgetsStore.add(this, id);
            setResult(RESULT_OK);
            finish();
        }
    }

    private void discardPending() {
        int id = pendingId;
        clearPending();
        if (id > 0) {
            WidgetsTool.deleteId(this, id);
        }
    }

    private void clearPending() {
        pendingId = -1;
        pendingInfo = null;
        picking = false;
    }

    @Override
    protected void onSaveInstanceState(Bundle outState) {
        super.onSaveInstanceState(outState);
        outState.putInt("pending_id", pendingId);
        if (pendingInfo != null) {
            outState.putParcelable("pending_info", pendingInfo);
        }
    }

    @Override
    protected void onDestroy() {
        super.onDestroy();
        if (isFinishing() && pendingId > 0) {
            discardPending();
        }
    }

    private final class WidgetAdapter extends BaseAdapter {
        @Override
        public int getCount() {
            return shown.size();
        }

        @Override
        public Object getItem(int position) {
            return shown.get(position);
        }

        @Override
        public long getItemId(int position) {
            return position;
        }

        @Override
        public View getView(int position, View convertView, ViewGroup parent) {
            View row = convertView;
            if (row == null) {
                row = buildRow();
            }
            WidgetItem item = shown.get(position);
            LinearLayout header = (LinearLayout) ((ViewGroup) row).getChildAt(0);
            boolean first = position == 0 || !item.packageName.equals(shown.get(position - 1).packageName);
            header.setVisibility(first ? View.VISIBLE : View.GONE);
            if (first) {
                ImageView icon = (ImageView) header.getChildAt(0);
                if (item.icon != null) {
                    icon.setVisibility(View.VISIBLE);
                    icon.setImageDrawable(item.icon);
                } else {
                    icon.setVisibility(View.GONE);
                }
                TextView appName = (TextView) header.getChildAt(1);
                appName.setText(item.appLabel.toUpperCase(LocaleHelper.locale(WidgetPickerActivity.this)));
            }
            LinearLayout line = (LinearLayout) ((ViewGroup) row).getChildAt(1);
            TextView widgetName = (TextView) line.getChildAt(0);
            widgetName.setText(item.widgetLabel);
            TextView sizeChip = (TextView) line.getChildAt(1);
            sizeChip.setText(item.cellsWidth + " \u00d7 " + item.cellsHeight);
            return row;
        }

        private View buildRow() {
            LinearLayout row = new LinearLayout(WidgetPickerActivity.this);
            row.setOrientation(LinearLayout.VERTICAL);
            row.setBackgroundResource(R.drawable.row_ripple);
            row.setPadding(Ui.dp(WidgetPickerActivity.this, 28.0f), Ui.dp(WidgetPickerActivity.this, 12.0f),
                    Ui.dp(WidgetPickerActivity.this, 20.0f), Ui.dp(WidgetPickerActivity.this, 12.0f));

            LinearLayout header = new LinearLayout(WidgetPickerActivity.this);
            header.setOrientation(LinearLayout.HORIZONTAL);
            header.setGravity(Gravity.CENTER_VERTICAL);
            header.setPadding(0, 0, 0, Ui.dp(WidgetPickerActivity.this, 8.0f));

            ImageView icon = new ImageView(WidgetPickerActivity.this);
            icon.setScaleType(ImageView.ScaleType.FIT_CENTER);
            LinearLayout.LayoutParams iconParams = new LinearLayout.LayoutParams(
                    Ui.dp(WidgetPickerActivity.this, 18.0f), Ui.dp(WidgetPickerActivity.this, 18.0f));
            iconParams.rightMargin = Ui.dp(WidgetPickerActivity.this, 7.0f);
            header.addView(icon, iconParams);

            TextView appName = new TextView(WidgetPickerActivity.this);
            appName.setTextSize(TypedValue.COMPLEX_UNIT_SP, 11.0f);
            appName.setTextColor(WidgetPickerActivity.this.getColor(R.color.text_secondary));
            appName.setTypeface(Ui.medium(WidgetPickerActivity.this));
            appName.setLetterSpacing(0.1f);
            appName.setSingleLine(true);
            appName.setEllipsize(TextUtils.TruncateAt.END);
            header.addView(appName, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1.0f));
            row.addView(header, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

            LinearLayout line = new LinearLayout(WidgetPickerActivity.this);
            line.setOrientation(LinearLayout.HORIZONTAL);
            line.setGravity(Gravity.CENTER_VERTICAL);
            line.setPadding(Ui.dp(WidgetPickerActivity.this, 25.0f), 0, 0, 0);

            TextView widgetName = new TextView(WidgetPickerActivity.this);
            widgetName.setTextSize(TypedValue.COMPLEX_UNIT_SP, 16.0f);
            widgetName.setTextColor(WidgetPickerActivity.this.getColor(R.color.text_primary));
            widgetName.setTypeface(Ui.typeface(WidgetPickerActivity.this, 1));
            widgetName.setMaxLines(2);
            widgetName.setEllipsize(TextUtils.TruncateAt.END);
            line.addView(widgetName, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1.0f));

            TextView sizeChip = new TextView(WidgetPickerActivity.this);
            sizeChip.setTextSize(TypedValue.COMPLEX_UNIT_SP, 10.5f);
            sizeChip.setTextColor(WidgetPickerActivity.this.getColor(R.color.text_secondary));
            sizeChip.setTypeface(Ui.regular(WidgetPickerActivity.this));
            sizeChip.setBackgroundResource(R.drawable.bg_chip);
            sizeChip.setPadding(Ui.dp(WidgetPickerActivity.this, 8.0f), Ui.dp(WidgetPickerActivity.this, 3.0f),
                    Ui.dp(WidgetPickerActivity.this, 8.0f), Ui.dp(WidgetPickerActivity.this, 3.0f));
            sizeChip.setSingleLine(true);
            LinearLayout.LayoutParams chipParams = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            chipParams.leftMargin = Ui.dp(WidgetPickerActivity.this, 10.0f);
            line.addView(sizeChip, chipParams);
            row.addView(line, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            return row;
        }
    }
}
