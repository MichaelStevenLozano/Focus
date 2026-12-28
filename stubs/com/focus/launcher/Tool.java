package com.focus.launcher;
import android.app.Activity;
import android.content.Context;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
public interface Tool {
    String badge(Context context);
    View createContent(Activity activity, LayoutInflater layoutInflater, ViewGroup viewGroup, Runnable runnable);
    String description(Context context);
    boolean hasSettings();
    String id();
    void onHidden();
    void onShown();
    void openSettings(Activity activity, Runnable runnable);
    void refresh();
    String title(Context context);
}
