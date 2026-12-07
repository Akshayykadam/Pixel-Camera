package com.google.android.patch.cameralooks;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.res.Configuration;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.os.Bundle;
import android.text.InputType;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.widget.EditText;
import android.widget.ImageButton;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import java.io.IOException;
import java.util.List;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/**
 * Settings UI for managing user-added Camera Looks.
 * Mirrors CameraGm3SettingsActivity Expressive palette, Google Sans typography,
 * non-technical copy, direct import, and per-row Rename (Edit) + Delete actions.
 */
public final class TomteLutActivity extends Activity {

    private static final int REQ_PICK_CUBE = 4107;

    private final ExecutorService mExecutor = Executors.newSingleThreadExecutor();
    private LinearLayout mListContainer;
    private TextView mStatusLabel;
    private View mAddButton;

    private int mSurfaceColor;
    private int mCardColor;
    private int mSurfaceHighColor;
    private int mPrimaryColor;
    private int mPrimaryContainerColor;
    private int mOnPrimaryContainerColor;
    private int mOnSurfaceColor;
    private int mOnSurfaceVariantColor;

    private Typeface mFontHeadline;
    private Typeface mFontTitleMedium;
    private Typeface mFontBody;

    public static void launch(Context ctx) {
        if (ctx == null) return;
        Intent intent = new Intent(ctx, TomteLutActivity.class);
        if (!(ctx instanceof Activity)) {
            intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
        }
        ctx.startActivity(intent);
    }

    public static View buildQuickPanelRow(final Context ctx) {
        float d = ctx.getResources().getDisplayMetrics().density;
        int hPad = Math.round(16 * d);
        int vPad = Math.round(10 * d);
        LinearLayout row = new LinearLayout(ctx);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setPadding(hPad, vPad, hPad, vPad);
        row.setMinimumHeight(Math.round(52 * d));
        GradientDrawable rowBg = new GradientDrawable();
        rowBg.setColor(resolveSysColor(ctx, "system_surface_container_dark", 0xFF1F2229));
        rowBg.setCornerRadius(Math.round(16 * d));
        row.setBackground(rowBg);
        LinearLayout.LayoutParams rlp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        rlp.topMargin = Math.round(8 * d);
        row.setLayoutParams(rlp);

        TextView label = new TextView(ctx);
        label.setText("Custom looks");
        label.setTextColor(resolveSysColor(ctx, "system_on_surface_dark", 0xFFE3E2E6));
        label.setTextSize(TypedValue.COMPLEX_UNIT_SP, 14);
        Typeface med = resolveAppFont(ctx, "google_sans_text_medium", Typeface.DEFAULT);
        label.setTypeface(med);
        row.addView(label, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1.0f));

        int count = TomteLutManager.getIdsSnapshot().length;
        TextView pill = new TextView(ctx);
        pill.setText(count > 0 ? (count + " · Manage") : "Add look");
        pill.setTextColor(resolveSysColor(ctx, "system_on_primary_container_dark", 0xFF062E6F));
        pill.setTextSize(TypedValue.COMPLEX_UNIT_SP, 12);
        pill.setTypeface(med);
        pill.setPadding(Math.round(14 * d), Math.round(6 * d), Math.round(14 * d), Math.round(6 * d));
        GradientDrawable pillBg = new GradientDrawable();
        pillBg.setColor(resolveSysColor(ctx, "system_primary_container_dark", 0xFFA8C7FA));
        pillBg.setCornerRadius(Math.round(18 * d));
        pill.setBackground(pillBg);
        row.addView(pill);

        row.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                launch(ctx);
            }
        });
        return row;
    }

    private static Typeface resolveAppFont(Context ctx, String fontName, Typeface fallback) {
        try {
            int id = ctx.getResources().getIdentifier(fontName, "font", ctx.getPackageName());
            if (id != 0) {
                Typeface tf = ctx.getResources().getFont(id);
                if (tf != null) return tf;
            }
        } catch (Throwable ignored) {}
        return fallback;
    }

    private static int resolveAppColor(Context ctx, String appResName, String sysFallbackName, int fallback) {
        try {
            int id = ctx.getResources().getIdentifier(appResName, "color", ctx.getPackageName());
            if (id != 0) return ctx.getColor(id);
        } catch (Throwable ignored) {}
        return resolveSysColor(ctx, sysFallbackName, fallback);
    }

    private static int resolveSysColor(Context ctx, String name, int fallback) {
        try {
            int id = ctx.getResources().getIdentifier(name, "color", "android");
            if (id != 0) return ctx.getColor(id);
        } catch (Throwable ignored) {}
        return fallback;
    }

    private void initThemeTokens() {
        boolean dark = (getResources().getConfiguration().uiMode
                & Configuration.UI_MODE_NIGHT_MASK) == Configuration.UI_MODE_NIGHT_YES;
        mSurfaceColor = resolveAppColor(
                this,
                "settingslib_materialColorSurfaceContainer",
                dark ? "system_surface_container_dark" : "system_surface_container_light",
                dark ? 0xFF211F26 : 0xFFF3EDF7);
        mCardColor = resolveAppColor(
                this,
                "settingslib_materialColorSurfaceBright",
                dark ? "system_surface_bright_dark" : "system_surface_bright_light",
                dark ? 0xFF3B383E : 0xFFFFFFFF);
        mSurfaceHighColor = resolveAppColor(
                this,
                "settingslib_materialColorSurfaceContainerHighest",
                dark ? "system_surface_container_highest_dark" : "system_surface_container_highest_light",
                dark ? 0xFF36343B : 0xFFE6E0E9);
        mPrimaryColor = resolveAppColor(
                this,
                "settingslib_materialColorPrimary",
                dark ? "system_primary_dark" : "system_primary_light",
                dark ? 0xFFD0BCFF : 0xFF6750A4);
        mPrimaryContainerColor = resolveAppColor(
                this,
                "settingslib_materialColorPrimaryContainer",
                dark ? "system_primary_container_dark" : "system_primary_container_light",
                dark ? 0xFF4F378B : 0xFFEADDFF);
        mOnPrimaryContainerColor = resolveAppColor(
                this,
                "settingslib_materialColorOnPrimaryContainer",
                dark ? "system_on_primary_container_dark" : "system_on_primary_container_light",
                dark ? 0xFFEADDFF : 0xFF21005D);
        mOnSurfaceColor = resolveAppColor(
                this,
                "settingslib_materialColorOnSurface",
                dark ? "system_on_surface_dark" : "system_on_surface_light",
                dark ? 0xFFE6E0E9 : 0xFF1D1B20);
        mOnSurfaceVariantColor = resolveAppColor(
                this,
                "settingslib_materialColorOnSurfaceVariant",
                dark ? "system_on_surface_variant_dark" : "system_on_surface_variant_light",
                dark ? 0xFFCAC4D0 : 0xFF49454F);

        mFontHeadline = resolveAppFont(this, "google_sans", Typeface.DEFAULT);
        mFontTitleMedium = resolveAppFont(this, "google_sans_text_medium", Typeface.DEFAULT);
        mFontBody = resolveAppFont(this, "google_sans_text", Typeface.DEFAULT);
    }

    private void applyTextStyle(TextView tv, String styleResName, float sp, Typeface tf, int color) {
        try {
            int sid = getResources().getIdentifier(styleResName, "style", getPackageName());
            if (sid != 0) tv.setTextAppearance(sid);
        } catch (Throwable ignored) {}
        tv.setTextSize(TypedValue.COMPLEX_UNIT_SP, sp);
        tv.setTypeface(tf);
        tv.setTextColor(color);
    }

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        requestWindowFeature(Window.FEATURE_NO_TITLE);
        TomteInitHelper.ensureNativeLoaded();
        TomteLutManager.ensureInitialized(this);
        initThemeTokens();

        Window w = getWindow();
        if (w != null) {
            w.setStatusBarColor(mSurfaceColor);
            w.setNavigationBarColor(mSurfaceColor);
            boolean dark = (getResources().getConfiguration().uiMode
                    & Configuration.UI_MODE_NIGHT_MASK) == Configuration.UI_MODE_NIGHT_YES;
            if (!dark) {
                w.getDecorView().setSystemUiVisibility(
                        View.SYSTEM_UI_FLAG_LIGHT_STATUS_BAR | View.SYSTEM_UI_FLAG_LIGHT_NAVIGATION_BAR);
            }
        }

        LinearLayout root = new LinearLayout(this);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setBackgroundColor(mSurfaceColor);
        root.setFitsSystemWindows(true);

        // Top app bar matching CameraGm3SettingsActivity (64dp bar, 40dp back button, 22sp title)
        LinearLayout header = new LinearLayout(this);
        header.setOrientation(LinearLayout.HORIZONTAL);
        header.setGravity(Gravity.CENTER_VERTICAL);
        header.setMinimumHeight(dp(64));
        header.setPadding(dp(20), dp(12), dp(20), dp(12));

        header.addView(buildCircleIconButton(
                "gs_arrow_back_vd_theme_24", "←",
                "Back", mOnSurfaceColor, dp(40),
                new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        finish();
                    }
                }));

        TextView title = new TextView(this);
        title.setText("Custom looks");
        applyTextStyle(title, "TextAppearance.SettingsLib.TitleLarge.Emphasized", 22, mFontHeadline, mOnSurfaceColor);
        LinearLayout.LayoutParams titleLp = new LinearLayout.LayoutParams(
                0, ViewGroup.LayoutParams.WRAP_CONTENT, 1.0f);
        titleLp.leftMargin = dp(16);
        header.addView(title, titleLp);

        mAddButton = buildAddLookButton();
        header.addView(mAddButton);
        root.addView(header);

        ScrollView scroll = new ScrollView(this);
        scroll.setFillViewport(true);
        LinearLayout scrollBody = new LinearLayout(this);
        scrollBody.setOrientation(LinearLayout.VERTICAL);
        scrollBody.setPadding(dp(16), dp(8), dp(16), dp(28));

        mStatusLabel = new TextView(this);
        applyTextStyle(mStatusLabel, "TextAppearance.SettingsLib.BodyMedium", 14, mFontTitleMedium, mPrimaryColor);
        mStatusLabel.setPadding(dp(12), dp(4), dp(12), dp(12));
        scrollBody.addView(mStatusLabel);

        mListContainer = new LinearLayout(this);
        mListContainer.setOrientation(LinearLayout.VERTICAL);
        scrollBody.addView(mListContainer);

        scroll.addView(scrollBody);
        root.addView(scroll, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, 0, 1.0f));

        setContentView(root);
        refreshUi();
    }

    private View buildAddLookButton() {
        LinearLayout pill = new LinearLayout(this);
        pill.setOrientation(LinearLayout.HORIZONTAL);
        pill.setGravity(Gravity.CENTER);
        pill.setBackground(makeRoundedBg(mPrimaryContainerColor, dp(20)));
        pill.setPadding(dp(14), dp(8), dp(16), dp(8));
        pill.setMinimumHeight(dp(40));
        pill.setClickable(true);
        pill.setFocusable(true);

        int addId = getResources().getIdentifier("gs_add_vd_theme_24", "drawable", getPackageName());
        if (addId != 0) {
            Drawable d = getDrawable(addId);
            if (d != null) {
                ImageView iv = new ImageView(this);
                d = d.mutate();
                d.setTint(mOnPrimaryContainerColor);
                iv.setImageDrawable(d);
                LinearLayout.LayoutParams ilp = new LinearLayout.LayoutParams(dp(18), dp(18));
                ilp.rightMargin = dp(6);
                pill.addView(iv, ilp);
            }
        }

        TextView tv = new TextView(this);
        tv.setText("Add look");
        tv.setTextSize(TypedValue.COMPLEX_UNIT_SP, 14);
        tv.setTypeface(mFontTitleMedium);
        tv.setTextColor(mOnPrimaryContainerColor);
        pill.addView(tv);

        pill.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                openLookPicker();
            }
        });
        return pill;
    }

    private View buildCircleIconButton(
            String drawableName, String fallbackGlyph, String contentDesc,
            int tintColor, int sizePx, View.OnClickListener listener) {
        int resId = getResources().getIdentifier(drawableName, "drawable", getPackageName());
        if (resId != 0) {
            ImageButton ib = new ImageButton(this);
            Drawable d = getDrawable(resId);
            if (d != null) {
                d = d.mutate();
                d.setTint(tintColor);
                ib.setImageDrawable(d);
            }
            ib.setScaleType(ImageView.ScaleType.CENTER_INSIDE);
            ib.setPadding(dp(9), dp(9), dp(9), dp(9));
            ib.setBackground(makeRoundedBg(mSurfaceHighColor, sizePx / 2));
            ib.setContentDescription(contentDesc);
            ib.setLayoutParams(new LinearLayout.LayoutParams(sizePx, sizePx));
            ib.setOnClickListener(listener);
            return ib;
        }
        TextView tv = new TextView(this);
        tv.setText(fallbackGlyph);
        tv.setTextColor(tintColor);
        tv.setTextSize(TypedValue.COMPLEX_UNIT_SP, 16);
        tv.setGravity(Gravity.CENTER);
        tv.setBackground(makeRoundedBg(mSurfaceHighColor, sizePx / 2));
        tv.setContentDescription(contentDesc);
        tv.setClickable(true);
        tv.setFocusable(true);
        tv.setLayoutParams(new LinearLayout.LayoutParams(sizePx, sizePx));
        tv.setOnClickListener(listener);
        return tv;
    }

    @Override
    protected void onDestroy() {
        super.onDestroy();
        mExecutor.shutdown();
    }

    private void openLookPicker() {
        Intent intent = new Intent(Intent.ACTION_OPEN_DOCUMENT);
        intent.addCategory(Intent.CATEGORY_OPENABLE);
        intent.setType("*/*");
        startActivityForResult(intent, REQ_PICK_CUBE);
    }

    @Override
    protected void onActivityResult(int requestCode, int resultCode, Intent data) {
        super.onActivityResult(requestCode, resultCode, data);
        if (requestCode != REQ_PICK_CUBE || resultCode != RESULT_OK || data == null) return;
        final Uri uri = data.getData();
        if (uri == null) return;

        mAddButton.setEnabled(false);
        mStatusLabel.setText("Adding look...");
        mExecutor.execute(new Runnable() {
            @Override
            public void run() {
                try {
                    final TomteLutManager.LutEntry entry =
                            TomteLutManager.importCubeUri(TomteLutActivity.this, uri);
                    runOnUiThread(new Runnable() {
                        @Override
                        public void run() {
                            if (isFinishing() || isDestroyed()) return;
                            mAddButton.setEnabled(true);
                            Toast.makeText(TomteLutActivity.this,
                                    "Added \"" + entry.name + "\" to Looks",
                                    Toast.LENGTH_SHORT).show();
                            refreshUi();
                        }
                    });
                } catch (final Throwable t) {
                    runOnUiThread(new Runnable() {
                        @Override
                        public void run() {
                            if (isFinishing() || isDestroyed()) return;
                            mAddButton.setEnabled(true);
                            refreshUi();
                            showErrorDialog("Couldn't add look", t);
                        }
                    });
                }
            }
        });
    }

    private void showErrorDialog(String title, Throwable t) {
        new AlertDialog.Builder(this, dialogTheme())
                .setTitle(title)
                .setMessage(t.getMessage() != null ? t.getMessage() : t.toString())
                .setPositiveButton("OK", null)
                .show();
    }

    private void refreshUi() {
        mListContainer.removeAllViews();
        List<TomteLutManager.LutEntry> entries = TomteLutManager.getEntriesSnapshot();

        mStatusLabel.setText(entries.isEmpty()
                ? "Saved looks"
                : "Saved looks · " + entries.size() + " of " + TomteLutManager.MAX_SLOTS);

        if (entries.isEmpty()) {
            LinearLayout card = new LinearLayout(this);
            card.setOrientation(LinearLayout.VERTICAL);
            card.setBackground(makeRoundedBg(mCardColor, dp(24)));
            card.setPadding(dp(20), dp(18), dp(20), dp(18));

            TextView head = new TextView(this);
            head.setText("No custom looks added yet");
            applyTextStyle(head, "TextAppearance.SettingsLib.PreferenceTitle", 16, mFontTitleMedium, mOnSurfaceColor);
            card.addView(head);

            TextView sub = new TextView(this);
            sub.setText("Tap Add look above to add a color preset. Added looks appear when you scroll Camera Looks without changing your active look.");
            applyTextStyle(sub, "TextAppearance.SettingsLib.PreferenceSummary", 14, mFontBody, mOnSurfaceVariantColor);
            sub.setLineSpacing(dp(2), 1.0f);
            LinearLayout.LayoutParams slp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            slp.topMargin = dp(4);
            card.addView(sub, slp);

            mListContainer.addView(card);
            return;
        }

        int count = entries.size();
        for (int i = 0; i < count; i++) {
            mListContainer.addView(buildSettingsRow(entries.get(i), i == 0, i == count - 1));
        }
    }

    private View buildSettingsRow(final TomteLutManager.LutEntry entry, boolean isFirst, boolean isLast) {
        LinearLayout row = new LinearLayout(this);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setPadding(dp(16), dp(14), dp(14), dp(14));

        float outer = dp(24);
        float inner = dp(4);
        float topR = isFirst ? outer : inner;
        float botR = isLast ? outer : inner;
        GradientDrawable bg = new GradientDrawable();
        bg.setColor(mCardColor);
        bg.setCornerRadii(new float[]{topR, topR, topR, topR, botR, botR, botR, botR});
        row.setBackground(bg);

        LinearLayout.LayoutParams rlp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        if (!isLast) rlp.bottomMargin = dp(2);
        row.setLayoutParams(rlp);

        final ImageView thumb = new ImageView(this);
        thumb.setScaleType(ImageView.ScaleType.CENTER_CROP);
        thumb.setBackground(makeRoundedBg(entry.accentRgb, dp(14)));
        thumb.setClipToOutline(true);
        LinearLayout.LayoutParams thumbLp = new LinearLayout.LayoutParams(dp(44), dp(44));
        thumbLp.rightMargin = dp(16);
        row.addView(thumb, thumbLp);
        loadThumbnailAsync(thumb, entry);

        LinearLayout textCol = new LinearLayout(this);
        textCol.setOrientation(LinearLayout.VERTICAL);
        TextView titleTv = new TextView(this);
        titleTv.setText(entry.name);
        applyTextStyle(titleTv, "TextAppearance.SettingsLib.PreferenceTitle", 16, mFontTitleMedium, mOnSurfaceColor);
        textCol.addView(titleTv);

        TextView subTv = new TextView(this);
        subTv.setText("Available in Camera Looks & photos");
        applyTextStyle(subTv, "TextAppearance.SettingsLib.PreferenceSummary", 14, mFontBody, mOnSurfaceVariantColor);
        LinearLayout.LayoutParams stLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        stLp.topMargin = dp(2);
        textCol.addView(subTv, stLp);
        row.addView(textCol, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1.0f));

        View editBtn = buildCircleIconButton(
                "gs_edit_fill1rond100_vd_theme_24", "✎",
                "Rename " + entry.name, mOnSurfaceVariantColor, dp(40),
                new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        promptRename(entry);
                    }
                });
        LinearLayout.LayoutParams editLp = new LinearLayout.LayoutParams(dp(40), dp(40));
        editLp.leftMargin = dp(10);
        editLp.rightMargin = dp(8);
        row.addView(editBtn, editLp);

        View delBtn = buildCircleIconButton(
                "gs_delete_vd_theme_24", "✕",
                "Remove " + entry.name, mOnSurfaceVariantColor, dp(40),
                new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        confirmDelete(entry);
                    }
                });
        row.addView(delBtn);

        return row;
    }

    private void loadThumbnailAsync(final ImageView target, final TomteLutManager.LutEntry entry) {
        TomteLutManager.requestSampleThumbnail(this, entry, bitmap -> {
            if (bitmap == null) return;
            runOnUiThread(() -> {
                if (!isFinishing() && !isDestroyed() && target.isAttachedToWindow()) {
                    target.setImageBitmap(bitmap);
                } else {
                    bitmap.recycle();
                }
            });
        });
    }

    private interface LookEdit {
        void save() throws IOException;
    }

    private void runLookEdit(String errorTitle, LookEdit edit, Runnable onSaved) {
        mExecutor.execute(() -> {
            try {
                edit.save();
                runOnUiThread(() -> {
                    if (onSaved != null) onSaved.run();
                    if (!isFinishing() && !isDestroyed()) refreshUi();
                });
            } catch (IOException ex) {
                runOnUiThread(() -> {
                    if (!isFinishing() && !isDestroyed()) showErrorDialog(errorTitle, ex);
                });
            }
        });
    }

    private void promptRename(final TomteLutManager.LutEntry entry) {
        LinearLayout box = new LinearLayout(this);
        box.setOrientation(LinearLayout.VERTICAL);
        box.setPadding(dp(24), dp(8), dp(24), dp(4));

        final EditText input = new EditText(this);
        input.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_FLAG_CAP_WORDS);
        input.setText(entry.name);
        input.setTextColor(mOnSurfaceColor);
        input.setTypeface(mFontBody);
        input.setTextSize(TypedValue.COMPLEX_UNIT_SP, 16);
        input.setSelection(0, entry.name.length());
        box.addView(input);

        new AlertDialog.Builder(this, dialogTheme())
                .setTitle("Rename look")
                .setMessage("This name is shown in Camera Looks.")
                .setView(box)
                .setPositiveButton("Save", new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        String name = input.getText().toString();
                        runLookEdit("Couldn't rename look",
                                () -> TomteLutManager.renameEntry(TomteLutActivity.this, entry.id, name),
                                null);
                    }
                })
                .setNegativeButton("Cancel", null)
                .show();
    }

    private void confirmDelete(final TomteLutManager.LutEntry entry) {
        new AlertDialog.Builder(this, dialogTheme())
                .setTitle("Remove \"" + entry.name + "\"?")
                .setMessage("This look will be removed from Camera Looks.")
                .setPositiveButton("Remove", new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        runLookEdit("Couldn't remove look",
                                () -> TomteLutManager.deleteEntry(TomteLutActivity.this, entry.id),
                                () -> TomteInitHelper.onUserLutDeleted(TomteLutActivity.this, entry.id));
                    }
                })
                .setNegativeButton("Cancel", null)
                .show();
    }

    private int dialogTheme() {
        try {
            int id = getResources().getIdentifier(
                    "Theme.DeviceDefault.AlertDialog.SettingsLib.Expressive", "style", getPackageName());
            if (id != 0) return id;
        } catch (Throwable ignored) {}
        boolean dark = (getResources().getConfiguration().uiMode
                & Configuration.UI_MODE_NIGHT_MASK) == Configuration.UI_MODE_NIGHT_YES;
        return dark ? android.R.style.Theme_DeviceDefault_Dialog_Alert
                : android.R.style.Theme_DeviceDefault_Light_Dialog_Alert;
    }

    private GradientDrawable makeRoundedBg(int color, int radiusPx) {
        GradientDrawable d = new GradientDrawable();
        d.setColor(color);
        d.setCornerRadius(radiusPx);
        return d;
    }

    private int dp(int v) {
        return Math.round(v * getResources().getDisplayMetrics().density);
    }
}
