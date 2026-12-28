package com.focus.launcher;

import android.content.Context;
import android.content.SharedPreferences;
import java.util.ArrayList;
import java.util.List;
import org.json.JSONArray;

/* Persists widget order, sizes, corner radius and tool state. */
final class WidgetsStore {
    private static final String FILE = "focus_widgets";
    private static final String IDS = "ids";
    private static final String TOOL_ENABLED = "tool_enabled";
    private static final String HINT_SHOWN = "hint_shown";
    private static final String WIDTH_FRAC = "wf_";
    private static final String WIDTH_CUSTOM = "wd_";
    private static final String HEIGHT = "h_";
    private static final String CORNER = "c_";
    private static final int FULL_WIDTH = 6;

    private WidgetsStore() {
    }

    private static SharedPreferences prefs(Context context) {
        return context.getSharedPreferences(FILE, Context.MODE_PRIVATE);
    }

    static List<Integer> ids(Context context) {
        List<Integer> result = new ArrayList<>();
        String raw = prefs(context).getString(IDS, null);
        if (raw == null) {
            return result;
        }
        try {
            JSONArray array = new JSONArray(raw);
            for (int i = 0; i < array.length(); i++) {
                int id = array.optInt(i, -1);
                if (id > 0 && !result.contains(id)) {
                    result.add(id);
                }
            }
        } catch (Throwable ignored) {
        }
        return result;
    }

    private static void saveIds(Context context, List<Integer> ids) {
        JSONArray array = new JSONArray();
        for (int id : ids) {
            array.put(id);
        }
        prefs(context).edit().putString(IDS, array.toString()).apply();
    }

    static void add(Context context, int id) {
        if (id <= 0) {
            return;
        }
        List<Integer> ids = ids(context);
        if (!ids.contains(id)) {
            ids.add(id);
            saveIds(context, ids);
        }
    }

    static void remove(Context context, int id) {
        List<Integer> ids = ids(context);
        if (ids.remove(Integer.valueOf(id))) {
            saveIds(context, ids);
        }
        prefs(context).edit()
                .remove(WIDTH_FRAC + id)
                .remove(WIDTH_CUSTOM + id)
                .remove(HEIGHT + id)
                .remove(CORNER + id)
                .apply();
    }

    static void move(Context context, int id, int delta) {
        List<Integer> ids = ids(context);
        int index = ids.indexOf(id);
        int target = index + delta;
        if (index < 0 || target < 0 || target >= ids.size()) {
            return;
        }
        ids.remove(index);
        ids.add(target, id);
        saveIds(context, ids);
    }

    /* Width preset as a fraction of 6: 6 = full, 4 = 2/3, 3 = half, 2 = 1/3. */
    static int widthNum(Context context, int id) {
        int value = prefs(context).getInt(WIDTH_FRAC + id, FULL_WIDTH);
        return value <= 0 || value >= FULL_WIDTH ? FULL_WIDTH : Math.max(2, value);
    }

    /* Exact width in dp; 0 means use the width preset. */
    static int customWidthDp(Context context, int id) {
        return prefs(context).getInt(WIDTH_CUSTOM + id, 0);
    }

    private static void putWidthNum(SharedPreferences.Editor editor, int id, int num) {
        editor.remove(WIDTH_CUSTOM + id);
        if (num <= 0 || num >= FULL_WIDTH) {
            editor.remove(WIDTH_FRAC + id);
        } else {
            editor.putInt(WIDTH_FRAC + id, Math.max(2, Math.min(5, num)));
        }
    }

    static void setWidthNum(Context context, int id, int num) {
        SharedPreferences.Editor editor = prefs(context).edit();
        putWidthNum(editor, id, num);
        editor.apply();
    }

    static int height(Context context, int id) {
        return prefs(context).getInt(HEIGHT + id, 0);
    }

    static int cornerRadius(Context context, int id) {
        return prefs(context).getInt(CORNER + id, 0);
    }

    static void setCornerRadius(Context context, int id, int radiusDp) {
        SharedPreferences.Editor editor = prefs(context).edit();
        if (radiusDp > 0) {
            editor.putInt(CORNER + id, radiusDp);
        } else {
            editor.remove(CORNER + id);
        }
        editor.apply();
    }

    static void setWidgetStyle(Context context, int id, int widthNum, int customWidthDp, int heightDp, int radiusDp) {
        SharedPreferences.Editor editor = prefs(context).edit();
        if (customWidthDp > 0) {
            editor.remove(WIDTH_FRAC + id);
            editor.putInt(WIDTH_CUSTOM + id, customWidthDp);
        } else {
            putWidthNum(editor, id, widthNum);
        }
        if (heightDp > 0) {
            editor.putInt(HEIGHT + id, heightDp);
        } else {
            editor.remove(HEIGHT + id);
        }
        if (radiusDp > 0) {
            editor.putInt(CORNER + id, radiusDp);
        } else {
            editor.remove(CORNER + id);
        }
        editor.apply();
    }

    static boolean toolEnabled(Context context) {
        return prefs(context).getBoolean(TOOL_ENABLED, true);
    }

    static void setToolEnabled(Context context, boolean enabled) {
        prefs(context).edit().putBoolean(TOOL_ENABLED, enabled).apply();
    }

    static boolean hintShown(Context context) {
        return prefs(context).getBoolean(HINT_SHOWN, false);
    }

    static void setHintShown(Context context) {
        prefs(context).edit().putBoolean(HINT_SHOWN, true).apply();
    }
}
