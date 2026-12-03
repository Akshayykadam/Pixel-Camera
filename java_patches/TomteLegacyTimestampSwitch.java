package com.google.android.patch.cameralooks;

import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import android.preference.Preference;
import android.preference.PreferenceGroup;
import android.preference.SwitchPreference;
import android.util.AttributeSet;

@SuppressWarnings("deprecation")
public final class TomteLegacyTimestampSwitch extends SwitchPreference implements Runnable {
    private static final String[] DETAIL_KEYS = {
        "pref_camera_timestamp_model_key",
        "pref_camera_timestamp_date_key",
        "pref_camera_timestamp_time_key",
    };

    private final Handler handler = new Handler(Looper.getMainLooper());
    private final Preference[] details = new Preference[DETAIL_KEYS.length];

    public TomteLegacyTimestampSwitch(Context context, AttributeSet attrs) {
        super(context, attrs);
    }

    @Override
    protected void onAttachedToActivity() {
        super.onAttachedToActivity();
        refresh();
    }

    @Override
    protected void onPrepareForRemoval() {
        handler.removeCallbacks(this);
        super.onPrepareForRemoval();
    }

    @Override
    public void setChecked(boolean checked) {
        super.setChecked(checked);
        if (handler != null && getParent() != null) refresh();
    }

    private void refresh() {
        handler.removeCallbacks(this);
        handler.post(this);
    }

    @Override
    public void run() {
        PreferenceGroup group = getParent();
        if (group == null) return;
        for (int i = 0; i < DETAIL_KEYS.length; i++) {
            Preference visible = group.findPreference(DETAIL_KEYS[i]);
            if (visible != null) details[i] = visible;
            if (isChecked() && visible == null && details[i] != null) {
                group.addPreference(details[i]);
            } else if (!isChecked() && visible != null) {
                group.removePreference(visible);
            }
        }
    }
}
