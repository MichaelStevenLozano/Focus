package com.focus.launcher;
import android.content.Context;
import java.util.Locale;
final class LocaleHelper {
    static Locale locale(Context context) { return Locale.getDefault(); }
    static Context wrap(Context context) { return context; }
}
