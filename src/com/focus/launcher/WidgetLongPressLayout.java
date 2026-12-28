package com.focus.launcher;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Path;
import android.graphics.RectF;
import android.view.HapticFeedbackConstants;
import android.view.MotionEvent;
import android.view.ViewConfiguration;
import android.widget.FrameLayout;

/* Wraps a widget: opens the widget menu on a stationary long-press and clips rounded corners. */
public final class WidgetLongPressLayout extends FrameLayout {
    public interface Listener {
        void onWidgetLongPress();
    }

    private static final long LONG_PRESS_MS = 480L;

    private final Listener listener;
    private final int touchSlop;
    private final Path clipPath = new Path();
    private final RectF clipRect = new RectF();
    private final Runnable longPressRunnable = this::fireLongPress;
    private float downX;
    private float downY;
    private boolean pressing;
    private boolean longPressed;
    private float cornerRadiusPx;
    private int clipWidth = -1;
    private int clipHeight = -1;
    private float clipRadius = -1.0f;

    public WidgetLongPressLayout(Context context, Listener listener) {
        super(context);
        this.listener = listener;
        this.touchSlop = ViewConfiguration.get(context).getScaledTouchSlop();
    }

    private void cancelTimer() {
        pressing = false;
        removeCallbacks(longPressRunnable);
    }

    private void fireLongPress() {
        if (!pressing) {
            return;
        }
        longPressed = true;
        performHapticFeedback(HapticFeedbackConstants.LONG_PRESS);
        MotionEvent cancel = MotionEvent.obtain(0L, 0L, MotionEvent.ACTION_CANCEL, 0.0f, 0.0f, 0);
        try {
            super.dispatchTouchEvent(cancel);
        } catch (Throwable ignored) {
        } finally {
            cancel.recycle();
        }
        if (listener != null) {
            listener.onWidgetLongPress();
        }
    }

    @Override
    public boolean dispatchTouchEvent(MotionEvent ev) {
        int action = ev.getActionMasked();
        if (action == MotionEvent.ACTION_DOWN) {
            pressing = true;
            longPressed = false;
            downX = ev.getX();
            downY = ev.getY();
            removeCallbacks(longPressRunnable);
            postDelayed(longPressRunnable, LONG_PRESS_MS);
        } else if (action == MotionEvent.ACTION_MOVE) {
            if (pressing && !longPressed) {
                float dx = ev.getX() - downX;
                float dy = ev.getY() - downY;
                if (dx * dx + dy * dy > touchSlop * touchSlop) {
                    cancelTimer();
                }
            }
        } else if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL) {
            if (!longPressed) {
                cancelTimer();
            }
        }

        if (longPressed) {
            if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL) {
                pressing = false;
                longPressed = false;
                removeCallbacks(longPressRunnable);
            }
            return true;
        }
        return super.dispatchTouchEvent(ev);
    }

    public void setCornerRadius(float radiusPx) {
        float value = Math.max(0.0f, radiusPx);
        if (cornerRadiusPx != value) {
            cornerRadiusPx = value;
            invalidate();
        }
    }

    @Override
    protected void dispatchDraw(Canvas canvas) {
        int width = getWidth();
        int height = getHeight();
        if (cornerRadiusPx > 0.5f && width > 0 && height > 0) {
            float radius = Math.min(cornerRadiusPx, Math.min(width, height) / 2.0f);
            if (width != clipWidth || height != clipHeight || radius != clipRadius) {
                clipWidth = width;
                clipHeight = height;
                clipRadius = radius;
                clipPath.reset();
                clipRect.set(0.0f, 0.0f, width, height);
                clipPath.addRoundRect(clipRect, radius, radius, Path.Direction.CW);
            }
            int save = canvas.save();
            canvas.clipPath(clipPath);
            super.dispatchDraw(canvas);
            canvas.restoreToCount(save);
        } else {
            super.dispatchDraw(canvas);
        }
    }

    @Override
    protected void onDetachedFromWindow() {
        cancelTimer();
        longPressed = false;
        super.onDetachedFromWindow();
    }
}
