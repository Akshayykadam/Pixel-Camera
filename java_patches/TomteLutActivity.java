package com.google.android.patch.cameralooks;

import android.animation.ValueAnimator;
import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.res.Configuration;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.text.InputType;
import android.text.TextUtils;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.HapticFeedbackConstants;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.view.Window;
import android.view.animation.DecelerateInterpolator;
import android.widget.EditText;
import android.widget.ImageButton;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.atomic.AtomicInteger;

/**
 * Settings UI for managing user-added Camera Looks.
 * Mirrors CameraGm3SettingsActivity Expressive palette, Google Sans typography,
 * non-technical copy, direct import, and per-row Rename (Edit) + Delete actions.
 */
public final class TomteLutActivity extends Activity {

    private static final int REQ_PICK_CUBE = 4107;

    private final ExecutorService mExecutor = Executors.newSingleThreadExecutor();
    private ScrollView mScrollView;
    private LinearLayout mListContainer;
    private TextView mStatusLabel;
    private TextView mSortPill;
    private View mAddButton;
    private boolean mDraggingRow;

    private int mSurfaceColor;
    private int mCardColor;
    private int mSurfaceHighColor;
    private int mPrimaryColor;
    private int mOnPrimaryColor;
    private int mPrimaryContainerColor;
    private int mOnPrimaryContainerColor;
    private int mSecondaryContainerColor;
    private int mInverseSurfaceColor;
    private int mInverseOnSurfaceColor;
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
        mOnPrimaryColor = resolveAppColor(
                this,
                "settingslib_materialColorOnPrimary",
                dark ? "system_on_primary_dark" : "system_on_primary_light",
                dark ? 0xFF381E72 : 0xFFFFFFFF);
        mSecondaryContainerColor = resolveAppColor(
                this,
                "settingslib_materialColorSecondaryContainer",
                dark ? "system_secondary_container_dark" : "system_secondary_container_light",
                dark ? 0xFF4A4458 : 0xFFE8DEF8);
        mInverseSurfaceColor = resolveAppColor(
                this,
                "settingslib_materialColorInverseSurface",
                dark ? "system_inverse_surface_dark" : "system_inverse_surface_light",
                dark ? 0xFFE6E0E9 : 0xFF322F35);
        mInverseOnSurfaceColor = resolveAppColor(
                this,
                "settingslib_materialColorInverseOnSurface",
                dark ? "system_inverse_on_surface_dark" : "system_inverse_on_surface_light",
                dark ? 0xFF322F35 : 0xFFF5EFF7);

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

        mScrollView = new ScrollView(this);
        mScrollView.setFillViewport(true);
        LinearLayout scrollBody = new LinearLayout(this);
        scrollBody.setOrientation(LinearLayout.VERTICAL);
        scrollBody.setPadding(dp(16), dp(8), dp(16), dp(28));
        scrollBody.setClipChildren(false);
        scrollBody.setClipToPadding(false);

        LinearLayout statusRow = new LinearLayout(this);
        statusRow.setOrientation(LinearLayout.HORIZONTAL);
        statusRow.setGravity(Gravity.CENTER_VERTICAL);
        statusRow.setPadding(dp(12), dp(4), dp(4), dp(12));

        mStatusLabel = new TextView(this);
        applyTextStyle(mStatusLabel, "TextAppearance.SettingsLib.BodyMedium", 14, mFontTitleMedium, mPrimaryColor);
        statusRow.addView(mStatusLabel, new LinearLayout.LayoutParams(
                0, ViewGroup.LayoutParams.WRAP_CONTENT, 1.0f));

        mSortPill = buildSubheaderPill("Sort", new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                showSortDialog();
            }
        });
        LinearLayout.LayoutParams spLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        spLp.leftMargin = dp(8);
        statusRow.addView(mSortPill, spLp);

        scrollBody.addView(statusRow);

        mListContainer = new LinearLayout(this);
        mListContainer.setOrientation(LinearLayout.VERTICAL);
        mListContainer.setClipChildren(false);
        mListContainer.setClipToPadding(false);
        scrollBody.addView(mListContainer);

        mScrollView.addView(scrollBody);
        root.addView(mScrollView, new LinearLayout.LayoutParams(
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

    private TextView buildSubheaderPill(String label, View.OnClickListener listener) {
        TextView tv = new TextView(this);
        tv.setText(label);
        tv.setTextSize(TypedValue.COMPLEX_UNIT_SP, 12);
        tv.setTypeface(mFontTitleMedium);
        tv.setTextColor(mOnSurfaceColor);
        tv.setPadding(dp(14), dp(7), dp(14), dp(7));
        tv.setBackground(makeRoundedBg(mSecondaryContainerColor, dp(18)));
        tv.setClickable(true);
        tv.setFocusable(true);
        tv.setOnClickListener(listener);
        return tv;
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
        if (mDraggingRow) return;
        mListContainer.removeAllViews();
        List<TomteLutManager.LutEntry> entries = TomteLutManager.getEntriesSnapshot();

        mStatusLabel.setText(entries.isEmpty()
                ? "Saved looks"
                : "Saved looks · " + entries.size() + " of " + TomteLutManager.MAX_SLOTS);
        mSortPill.setVisibility(entries.size() >= 2 ? View.VISIBLE : View.GONE);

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
        boolean showHandles = count >= 2;
        for (int i = 0; i < count; i++) {
            mListContainer.addView(buildSettingsRow(entries.get(i), i == 0, i == count - 1, showHandles));
        }
    }

    private View buildSettingsRow(final TomteLutManager.LutEntry entry, boolean isFirst, boolean isLast, boolean showDragHandle) {
        final LinearLayout row = new LinearLayout(this);
        row.setTag(Integer.valueOf(entry.id));
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setPadding(showDragHandle ? dp(6) : dp(16), dp(14), dp(14), dp(14));
        applyRowCardStyle(row, isFirst, isLast, false);

        LinearLayout.LayoutParams rlp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        if (!isLast) rlp.bottomMargin = dp(2);
        row.setLayoutParams(rlp);

        if (showDragHandle) {
            final DragHandleView handle = new DragHandleView(this);
            handle.setContentDescription("Drag to reorder " + entry.name);
            LinearLayout.LayoutParams hLp = new LinearLayout.LayoutParams(dp(34), dp(44));
            hLp.rightMargin = dp(4);
            row.addView(handle, hLp);
            attachDragHandle(handle, row);
        }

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
        subTv.setText(buildEntrySummary(entry));
        applyTextStyle(subTv, "TextAppearance.SettingsLib.PreferenceSummary", 14, mFontBody, mOnSurfaceVariantColor);
        LinearLayout.LayoutParams stLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        stLp.topMargin = dp(2);
        textCol.addView(subTv, stLp);
        row.addView(textCol, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1.0f));

        row.setClickable(true);
        row.setFocusable(true);
        row.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                if (!mDraggingRow) showPresetPolishDialog(entry);
            }
        });

        View delBtn = buildCircleIconButton(
                "gs_delete_vd_theme_24", "✕",
                "Remove " + entry.name, mOnSurfaceVariantColor, dp(40),
                new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        if (!mDraggingRow) confirmDelete(entry);
                    }
                });
        LinearLayout.LayoutParams delLp = new LinearLayout.LayoutParams(dp(40), dp(40));
        delLp.leftMargin = dp(10);
        row.addView(delBtn, delLp);

        return row;
    }

    private void applyRowCardStyle(View row, boolean isFirst, boolean isLast, boolean active) {
        float outer = dp(24);
        float inner = dp(4);
        float topR = isFirst ? outer : inner;
        float botR = isLast ? outer : inner;
        GradientDrawable bg = new GradientDrawable();
        bg.setColor(active ? mSurfaceHighColor : mCardColor);
        bg.setCornerRadii(new float[]{topR, topR, topR, topR, botR, botR, botR, botR});
        row.setBackground(bg);
    }

    private void refreshCardGroupRadii(View activeRow) {
        int count = mListContainer.getChildCount();
        for (int i = 0; i < count; i++) {
            View child = mListContainer.getChildAt(i);
            boolean isFirst = (i == 0);
            boolean isLast = (i == count - 1);
            applyRowCardStyle(child, isFirst, isLast, child == activeRow);
            LinearLayout.LayoutParams lp = (LinearLayout.LayoutParams) child.getLayoutParams();
            int targetMargin = isLast ? 0 : dp(2);
            if (lp != null && lp.bottomMargin != targetMargin) {
                lp.bottomMargin = targetMargin;
                child.setLayoutParams(lp);
            }
        }
    }

    private final class DragHandleView extends View {
        private final Paint mPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private boolean mPressed;

        DragHandleView(Context ctx) {
            super(ctx);
            setClickable(true);
        }

        void setGrabbed(boolean grabbed) {
            mPressed = grabbed;
            invalidate();
        }

        @Override
        protected void onDraw(Canvas canvas) {
            super.onDraw(canvas);
            float d = getResources().getDisplayMetrics().density;
            float cx = getWidth() * 0.5f;
            float cy = getHeight() * 0.5f;
            float dx = 2.8f * d;
            float dy = 4.8f * d;
            float r = 1.65f * d;
            mPaint.setColor(mPressed ? mPrimaryColor : mOnSurfaceVariantColor);
            mPaint.setAlpha(mPressed ? 255 : 175);
            for (int row = -1; row <= 1; row++) {
                float y = cy + row * dy;
                canvas.drawCircle(cx - dx, y, r, mPaint);
                canvas.drawCircle(cx + dx, y, r, mPaint);
            }
        }
    }

    private void attachDragHandle(final DragHandleView handle, final View row) {
        handle.setOnTouchListener(new View.OnTouchListener() {
            private boolean active;
            private float grabOffsetFromTop;
            private float lastRawY;
            private Runnable autoScrollTask;

            private void stopAutoScroll() {
                if (autoScrollTask != null) {
                    mScrollView.removeCallbacks(autoScrollTask);
                    autoScrollTask = null;
                }
            }

            private void performDragHaptic(boolean isStart) {
                int code = (Build.VERSION.SDK_INT >= 34)
                        ? (isStart ? 25 : 27)
                        : (isStart ? HapticFeedbackConstants.LONG_PRESS : HapticFeedbackConstants.CLOCK_TICK);
                if (!handle.performHapticFeedback(code) && Build.VERSION.SDK_INT >= 34) {
                    handle.performHapticFeedback(HapticFeedbackConstants.CLOCK_TICK);
                }
            }

            private float clampDesiredTop(float desiredTop) {
                int count = mListContainer.getChildCount();
                if (count == 0) return desiredTop;
                int[] loc = new int[2];
                View first = mListContainer.getChildAt(0);
                View last = mListContainer.getChildAt(count - 1);
                first.getLocationOnScreen(loc);
                float minTop = (loc[1] - first.getTranslationY()) - dp(8);
                last.getLocationOnScreen(loc);
                float maxTop = (loc[1] - last.getTranslationY()) + last.getHeight() - row.getHeight() + dp(8);
                return Math.max(minTop, Math.min(maxTop, desiredTop));
            }

            private float computeCenterY(View child, int[] loc) {
                child.getLocationOnScreen(loc);
                return (loc[1] - child.getTranslationY()) + child.getHeight() * 0.5f;
            }

            private void updateDrag(float rawY) {
                lastRawY = rawY;
                float desiredTop = clampDesiredTop(rawY - grabOffsetFromTop);
                int[] loc = new int[2];
                row.getLocationOnScreen(loc);
                float layoutTop = loc[1] - row.getTranslationY();
                row.setTranslationY(desiredTop - layoutTop);

                float draggedCenter = desiredTop + row.getHeight() * 0.5f;
                int idx = mListContainer.indexOfChild(row);
                int count = mListContainer.getChildCount();
                if (idx < 0 || count < 2) return;

                int targetIdx = idx;
                for (int k = idx - 1; k >= 0; k--) {
                    if (draggedCenter < computeCenterY(mListContainer.getChildAt(k), loc)) {
                        targetIdx = k;
                    } else {
                        break;
                    }
                }
                if (targetIdx == idx) {
                    for (int k = idx + 1; k < count; k++) {
                        if (draggedCenter > computeCenterY(mListContainer.getChildAt(k), loc)) {
                            targetIdx = k;
                        } else {
                            break;
                        }
                    }
                }
                if (targetIdx == idx) return;

                final List<View> displacedViews = new ArrayList<>();
                final List<Float> displacedOldTops = new ArrayList<>();
                if (targetIdx < idx) {
                    for (int s = idx - 1; s >= targetIdx; s--) {
                        View displaced = mListContainer.getChildAt(s);
                        displaced.getLocationOnScreen(loc);
                        displacedViews.add(displaced);
                        displacedOldTops.add(Float.valueOf(loc[1]));
                    }
                    // Move displaced siblings around `row` instead of removing `row`,
                    // so `handle` stays attached and continues receiving touch events.
                    for (int s = idx - 1; s >= targetIdx; s--) {
                        View displaced = mListContainer.getChildAt(s);
                        mListContainer.removeViewAt(s);
                        mListContainer.addView(displaced, s + 1);
                    }
                } else {
                    for (int s = idx + 1; s <= targetIdx; s++) {
                        View displaced = mListContainer.getChildAt(s);
                        displaced.getLocationOnScreen(loc);
                        displacedViews.add(displaced);
                        displacedOldTops.add(Float.valueOf(loc[1]));
                    }
                    for (int s = idx + 1; s <= targetIdx; s++) {
                        View displaced = mListContainer.getChildAt(s);
                        mListContainer.removeViewAt(s);
                        mListContainer.addView(displaced, s - 1);
                    }
                }

                refreshCardGroupRadii(row);
                performDragHaptic(false);

                final ViewTreeObserver vto = mListContainer.getViewTreeObserver();
                vto.addOnPreDrawListener(new ViewTreeObserver.OnPreDrawListener() {
                    @Override
                    public boolean onPreDraw() {
                        if (vto.isAlive()) vto.removeOnPreDrawListener(this);
                        int[] pLoc = new int[2];
                        float freshDesiredTop = clampDesiredTop(lastRawY - grabOffsetFromTop);
                        row.getLocationOnScreen(pLoc);
                        float rLayoutTop = pLoc[1] - row.getTranslationY();
                        row.setTranslationY(freshDesiredTop - rLayoutTop);

                        for (int i = 0; i < displacedViews.size(); i++) {
                            View displaced = displacedViews.get(i);
                            displaced.getLocationOnScreen(pLoc);
                            float dLayoutTop = pLoc[1] - displaced.getTranslationY();
                            displaced.animate().cancel();
                            displaced.setTranslationY(displacedOldTops.get(i).floatValue() - dLayoutTop);
                            displaced.animate().translationY(0f).setDuration(140L)
                                    .setInterpolator(new DecelerateInterpolator()).start();
                        }
                        return true;
                    }
                });
            }

            private void finishDrag() {
                if (!active) return;
                active = false;
                mDraggingRow = false;
                stopAutoScroll();
                handle.setGrabbed(false);
                if (mScrollView != null) mScrollView.requestDisallowInterceptTouchEvent(false);

                row.animate().translationY(0f).scaleX(1f).scaleY(1f).translationZ(0f)
                        .setDuration(150L).setInterpolator(new DecelerateInterpolator()).start();
                refreshCardGroupRadii(null);
                performDragHaptic(false);

                int count = mListContainer.getChildCount();
                final int[] orderedIds = new int[count];
                for (int i = 0; i < count; i++) {
                    Object tag = mListContainer.getChildAt(i).getTag();
                    orderedIds[i] = (tag instanceof Integer) ? ((Integer) tag).intValue() : -1;
                }
                mExecutor.execute(() -> {
                    try {
                        TomteLutManager.reorderEntries(TomteLutActivity.this, orderedIds);
                    } catch (final IOException ex) {
                        runOnUiThread(() -> {
                            if (!isFinishing() && !isDestroyed()) {
                                showErrorDialog("Couldn't reorder looks", ex);
                                refreshUi();
                            }
                        });
                    }
                });
            }

            @Override
            public boolean onTouch(View v, MotionEvent ev) {
                switch (ev.getActionMasked()) {
                    case MotionEvent.ACTION_DOWN: {
                        if (mDraggingRow || mListContainer.getChildCount() < 2) return false;
                        active = true;
                        mDraggingRow = true;
                        if (handle.getParent() != null) {
                            handle.getParent().requestDisallowInterceptTouchEvent(true);
                        }
                        if (mScrollView != null) mScrollView.requestDisallowInterceptTouchEvent(true);
                        row.animate().cancel();
                        int[] loc = new int[2];
                        row.getLocationOnScreen(loc);
                        grabOffsetFromTop = ev.getRawY() - (loc[1] - row.getTranslationY());
                        lastRawY = ev.getRawY();
                        handle.setGrabbed(true);
                        refreshCardGroupRadii(row);
                        row.setTranslationZ(dp(8));
                        row.animate().scaleX(1.02f).scaleY(1.02f).setDuration(110L)
                                .setInterpolator(new DecelerateInterpolator()).start();
                        performDragHaptic(true);

                        autoScrollTask = new Runnable() {
                            @Override
                            public void run() {
                                if (!active || mScrollView == null) return;
                                int[] sLoc = new int[2];
                                mScrollView.getLocationOnScreen(sLoc);
                                int edge = dp(56);
                                int step = 0;
                                if (lastRawY < sLoc[1] + edge) {
                                    step = -dp(8);
                                } else if (lastRawY > sLoc[1] + mScrollView.getHeight() - edge) {
                                    step = dp(8);
                                }
                                if (step != 0) {
                                    int before = mScrollView.getScrollY();
                                    mScrollView.scrollBy(0, step);
                                    if (mScrollView.getScrollY() != before) {
                                        updateDrag(lastRawY);
                                    }
                                }
                                mScrollView.postOnAnimation(this);
                            }
                        };
                        if (mScrollView != null) mScrollView.postOnAnimation(autoScrollTask);
                        return true;
                    }
                    case MotionEvent.ACTION_MOVE:
                        if (!active) return false;
                        if (mScrollView != null) mScrollView.requestDisallowInterceptTouchEvent(true);
                        updateDrag(ev.getRawY());
                        return true;
                    case MotionEvent.ACTION_UP:
                    case MotionEvent.ACTION_CANCEL:
                        finishDrag();
                        return true;
                }
                return false;
            }
        });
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

    private static String buildEntrySummary(TomteLutManager.LutEntry e) {
        List<String> parts = new ArrayList<>();
        int pct = Math.round(e.intensity * 100.0f);
        if (pct != 100) parts.add("Strength " + pct + "%");
        if (e.halation > 0.01f) parts.add("Warm glow");
        if (e.fade > 0.01f) parts.add("Soft fade");
        if (e.vignette > 0.01f) parts.add("Edge shading");
        boolean hasSliders = Math.abs(e.contrast) > 0.01f || Math.abs(e.shadows) > 0.01f
                || Math.abs(e.highlights) > 0.01f || Math.abs(e.vibrance) > 0.01f
                || Math.abs(e.tint) > 0.01f || Math.abs(e.warmth) > 0.01f
                || Math.abs(e.sharpness - 1.0f) > 0.02f || e.grain > 0.01f;
        if (hasSliders) parts.add("Saved tweaks");
        if (parts.isEmpty()) return "Tap to adjust look · Ready in Camera";
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < parts.size(); i++) {
            if (i > 0) sb.append(" · ");
            sb.append(parts.get(i));
        }
        return sb.toString();
    }

    private void showPresetPolishDialog(final TomteLutManager.LutEntry entry) {
        ScrollView scroll = new ScrollView(this);
        scroll.setClipChildren(false);
        scroll.setClipToPadding(false);
        LinearLayout root = new LinearLayout(this);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setClipChildren(false);
        root.setClipToPadding(false);
        root.setPadding(dp(20), dp(12), dp(20), dp(8));
        scroll.addView(root);

        final ImageView previewView = new ImageView(this);
        previewView.setScaleType(ImageView.ScaleType.CENTER_CROP);
        previewView.setBackground(makeRoundedBg(entry.accentRgb, dp(18)));
        previewView.setClipToOutline(true);
        LinearLayout.LayoutParams pvLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, dp(220));
        pvLp.bottomMargin = dp(16);
        root.addView(previewView, pvLp);

        final float[] vals = new float[]{
                entry.intensity, entry.halation, entry.fade, entry.vignette
        };
        final AtomicInteger renderSeq = new AtomicInteger(0);
        final boolean[] dismissed = new boolean[]{false};

        final Runnable schedulePreview = new Runnable() {
            @Override
            public void run() {
                final int seq = renderSeq.incrementAndGet();
                final float cInt = vals[0], cHalo = vals[1], cFade = vals[2], cVig = vals[3];
                mExecutor.execute(() -> {
                    if (renderSeq.get() != seq || dismissed[0]) return;
                    final Bitmap bm = TomteLutManager.renderSamplePreviewBitmap(
                            TomteLutActivity.this, entry.id, cInt, cHalo, cFade, cVig);
                    if (bm == null) return;
                    runOnUiThread(() -> {
                        if (!dismissed[0] && renderSeq.get() == seq
                                && !isFinishing() && !isDestroyed()) {
                            previewView.setImageBitmap(bm);
                        } else {
                            bm.recycle();
                        }
                    });
                });
            }
        };

        final M3SliderView[] bars = new M3SliderView[4];
        final TextView[] valLabels = new TextView[4];
        String[] titles = new String[]{
                "Strength", "Warm glow", "Soft fade", "Edge shading"
        };
        String[] hints = new String[]{
                "How strong this color style looks",
                "Soft golden glow around bright lights",
                "Gently softens dark shadows like film",
                "Lightly darkens corners to frame your shot"
        };
        final int[] steps = new int[]{10, 20, 20, 20};
        boolean[] showAllStops = new boolean[]{true, false, false, false};

        for (int idx = 0; idx < 4; idx++) {
            final int i = idx;
            final int maxStep = steps[i];
            LinearLayout hdr = new LinearLayout(this);
            hdr.setOrientation(LinearLayout.HORIZONTAL);
            hdr.setGravity(Gravity.CENTER_VERTICAL);
            TextView lbl = new TextView(this);
            lbl.setText(titles[i]);
            applyTextStyle(lbl, "TextAppearance.SettingsLib.PreferenceTitle", 15, mFontTitleMedium, mOnSurfaceColor);
            hdr.addView(lbl, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1.0f));

            final TextView valTv = new TextView(this);
            valTv.setText(Math.round(vals[i] * 100.0f) + "%");
            applyTextStyle(valTv, "TextAppearance.SettingsLib.PreferenceSummary", 14, mFontTitleMedium, mPrimaryColor);
            hdr.addView(valTv);
            valLabels[i] = valTv;

            LinearLayout.LayoutParams hlp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            hlp.topMargin = idx == 0 ? 0 : dp(8);
            root.addView(hdr, hlp);

            TextView hintTv = new TextView(this);
            hintTv.setText(hints[i]);
            applyTextStyle(hintTv, "TextAppearance.SettingsLib.PreferenceSummary", 12, mFontBody, mOnSurfaceVariantColor);
            LinearLayout.LayoutParams hntLp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            hntLp.topMargin = dp(1);
            root.addView(hintTv, hntLp);

            M3SliderView sb = new M3SliderView(this, maxStep, showAllStops[i]);
            sb.setStepProgress(Math.max(0, Math.min(maxStep, Math.round(vals[i] * maxStep))));
            sb.setOnValueChangeListener(new M3SliderView.OnValueChangeListener() {
                @Override
                public void onValueChanged(int progress, boolean fromUser) {
                    vals[i] = progress / (float) maxStep;
                    valTv.setText(Math.round(vals[i] * 100.0f) + "%");
                    if (fromUser) schedulePreview.run();
                }

                @Override
                public void onStopTracking() {
                    schedulePreview.run();
                }
            });
            bars[i] = sb;
            LinearLayout.LayoutParams slp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            root.addView(sb, slp);
        }

        List<String> savedSliders = new ArrayList<>();
        if (Math.abs(entry.contrast) > 0.01f) savedSliders.add("Contrast " + Math.round(entry.contrast * 100) + "%");
        if (Math.abs(entry.shadows) > 0.01f) savedSliders.add("Shadows " + Math.round(entry.shadows * 100) + "%");
        if (Math.abs(entry.highlights) > 0.01f) savedSliders.add("Highlights " + Math.round(entry.highlights * 100) + "%");
        if (Math.abs(entry.vibrance) > 0.01f) savedSliders.add("Color pop " + Math.round(entry.vibrance * 100) + "%");
        if (Math.abs(entry.warmth) > 0.01f) savedSliders.add("Warmth " + Math.round(entry.warmth * 100) + "%");
        if (Math.abs(entry.tint) > 0.01f) savedSliders.add("Tint " + Math.round(entry.tint * 100) + "%");
        if (entry.grain > 0.01f) savedSliders.add("Grain " + Math.round(entry.grain * 100) + "%");
        if (!savedSliders.isEmpty()) {
            TextView note = new TextView(this);
            StringBuilder sb = new StringBuilder("Saved Camera tweaks: ");
            for (int k = 0; k < savedSliders.size(); k++) {
                if (k > 0) sb.append(", ");
                sb.append(savedSliders.get(k));
            }
            note.setText(sb.toString());
            applyTextStyle(note, "TextAppearance.SettingsLib.PreferenceSummary", 12, mFontBody, mOnSurfaceVariantColor);
            LinearLayout.LayoutParams nlp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            nlp.topMargin = dp(8);
            root.addView(note, nlp);
        }

        schedulePreview.run();

        LinearLayout titleBar = new LinearLayout(this);
        titleBar.setOrientation(LinearLayout.HORIZONTAL);
        titleBar.setGravity(Gravity.CENTER_VERTICAL);
        titleBar.setPadding(dp(24), dp(18), dp(16), dp(4));

        final TextView dialogTitleTv = new TextView(this);
        dialogTitleTv.setText(entry.name);
        dialogTitleTv.setMaxLines(2);
        dialogTitleTv.setEllipsize(TextUtils.TruncateAt.END);
        applyTextStyle(dialogTitleTv, "TextAppearance.SettingsLib.HeadlineSmall", 22, mFontHeadline, mOnSurfaceColor);
        titleBar.addView(dialogTitleTv, new LinearLayout.LayoutParams(
                0, ViewGroup.LayoutParams.WRAP_CONTENT, 1.0f));

        View renameBtn = buildCircleIconButton(
                "gs_edit_fill1rond100_vd_theme_24", "✎",
                "Rename " + entry.name, mOnSurfaceVariantColor, dp(40),
                new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        promptRename(entry, new Runnable() {
                            @Override
                            public void run() {
                                if (!dismissed[0] && !isFinishing() && !isDestroyed()) {
                                    dialogTitleTv.setText(entry.name);
                                }
                            }
                        });
                    }
                });
        LinearLayout.LayoutParams rBtnLp = new LinearLayout.LayoutParams(dp(40), dp(40));
        rBtnLp.leftMargin = dp(12);
        titleBar.addView(renameBtn, rBtnLp);

        final AlertDialog dialog = new AlertDialog.Builder(this, dialogTheme())
                .setCustomTitle(titleBar)
                .setView(scroll)
                .setPositiveButton("Save", new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface d, int which) {
                        dismissed[0] = true;
                        runLookEdit("Couldn't save changes",
                                () -> TomteLutManager.updatePresetPolish(
                                        TomteLutActivity.this, entry.id,
                                        vals[0], vals[1], vals[2], vals[3]),
                                null);
                    }
                })
                .setNeutralButton("Reset", null)
                .setNegativeButton("Cancel", new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface d, int which) {
                        dismissed[0] = true;
                    }
                })
                .create();
        dialog.setOnDismissListener(new DialogInterface.OnDismissListener() {
            @Override
            public void onDismiss(DialogInterface d) {
                dismissed[0] = true;
            }
        });
        dialog.show();
        Window win = dialog.getWindow();
        if (win != null) {
            int maxW = Math.round(getResources().getDisplayMetrics().widthPixels * 0.94f);
            win.setLayout(maxW, ViewGroup.LayoutParams.WRAP_CONTENT);
        }
        dialog.getButton(AlertDialog.BUTTON_NEUTRAL).setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                vals[0] = 1.0f; vals[1] = 0.0f; vals[2] = 0.0f; vals[3] = 0.0f;
                for (int i = 0; i < 4; i++) {
                    bars[i].setStepProgress(i == 0 ? steps[0] : 0);
                    valLabels[i].setText(Math.round(vals[i] * 100.0f) + "%");
                }
                schedulePreview.run();
            }
        });
    }

    /**
     * Material 3 Expressive slider matching m3.material.io/components/sliders/guidelines:
     * - 16dp pill track with 8dp outer / 2dp inner corner radii
     * - 4dp -> 2dp x 44dp vertical handle separated by 6dp track gaps
     * - 4dp step/end stop indicators and animated inverse-surface value label pill
     */
    private final class M3SliderView extends View {
        interface OnValueChangeListener {
            void onValueChanged(int progress, boolean fromUser);
            void onStopTracking();
        }

        private final int mMaxStep;
        private final boolean mShowAllStops;
        private int mStep;
        private float mVisualFraction;
        private boolean mDragging;
        private float mPressAnim;
        private ValueAnimator mPressAnimator;
        private OnValueChangeListener mListener;

        private final Paint mPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint mTextPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Path mTrackPath = new Path();
        private final RectF mRect = new RectF();

        private final float mTrackH;
        private final float mHandleH;
        private final float mHandleIdleW;
        private final float mHandleDragW;
        private final float mGap;
        private final float mOuterR;
        private final float mInnerR;
        private final float mStopR;
        private final float mEndInset;

        M3SliderView(Context ctx, int maxStep, boolean showAllStops) {
            super(ctx);
            setHapticFeedbackEnabled(true);
            float d = ctx.getResources().getDisplayMetrics().density;
            mMaxStep = Math.max(1, maxStep);
            mShowAllStops = showAllStops;
            mTrackH = 16f * d;
            mHandleH = 44f * d;
            mHandleIdleW = 4f * d;
            mHandleDragW = 2f * d;
            mGap = 6f * d;
            mOuterR = 8f * d;
            mInnerR = 2f * d;
            mStopR = 2f * d;
            mEndInset = 8f * d;

            mTextPaint.setTextSize(TypedValue.applyDimension(
                    TypedValue.COMPLEX_UNIT_SP, 12f, ctx.getResources().getDisplayMetrics()));
            mTextPaint.setTypeface(mFontTitleMedium != null ? mFontTitleMedium : Typeface.DEFAULT_BOLD);
            mTextPaint.setTextAlign(Paint.Align.CENTER);
        }

        void setOnValueChangeListener(OnValueChangeListener l) {
            mListener = l;
        }

        void setStepProgress(int step) {
            int clamped = Math.max(0, Math.min(mMaxStep, step));
            mStep = clamped;
            mVisualFraction = clamped / (float) mMaxStep;
            invalidate();
        }

        @Override
        protected void onMeasure(int widthMeasureSpec, int heightMeasureSpec) {
            int w = MeasureSpec.getSize(widthMeasureSpec);
            int h = dp(48);
            setMeasuredDimension(w, resolveSize(h, heightMeasureSpec));
        }

        private void animatePress(boolean pressed) {
            if (mPressAnimator != null) mPressAnimator.cancel();
            mPressAnimator = ValueAnimator.ofFloat(mPressAnim, pressed ? 1f : 0f);
            mPressAnimator.setDuration(pressed ? 110L : 160L);
            mPressAnimator.setInterpolator(new DecelerateInterpolator());
            mPressAnimator.addUpdateListener(anim -> {
                mPressAnim = (Float) anim.getAnimatedValue();
                invalidate();
            });
            mPressAnimator.start();
        }

        private void performStepHaptic(boolean isBoundary) {
            int code = (Build.VERSION.SDK_INT >= 34)
                    ? (isBoundary ? 26 : 27)
                    : HapticFeedbackConstants.CLOCK_TICK;
            if (!performHapticFeedback(code) && Build.VERSION.SDK_INT >= 34) {
                performHapticFeedback(HapticFeedbackConstants.CLOCK_TICK);
            }
        }

        @Override
        public boolean onTouchEvent(MotionEvent ev) {
            float left = getPaddingLeft() + mEndInset;
            float right = getWidth() - getPaddingRight() - mEndInset;
            float usable = Math.max(1f, right - left);
            float frac = Math.max(0f, Math.min(1f, (ev.getX() - left) / usable));
            int snapped = Math.max(0, Math.min(mMaxStep, Math.round(frac * mMaxStep)));

            switch (ev.getActionMasked()) {
                case MotionEvent.ACTION_DOWN:
                    if (getParent() != null) getParent().requestDisallowInterceptTouchEvent(true);
                    mDragging = true;
                    animatePress(true);
                    mVisualFraction = snapped / (float) mMaxStep;
                    if (snapped != mStep) {
                        mStep = snapped;
                        performStepHaptic(snapped == 0 || snapped == mMaxStep);
                        if (mListener != null) mListener.onValueChanged(mStep, true);
                    } else {
                        performStepHaptic(true);
                    }
                    invalidate();
                    return true;
                case MotionEvent.ACTION_MOVE:
                    mVisualFraction = snapped / (float) mMaxStep;
                    if (snapped != mStep) {
                        mStep = snapped;
                        performStepHaptic(snapped == 0 || snapped == mMaxStep);
                        if (mListener != null) mListener.onValueChanged(mStep, true);
                    }
                    invalidate();
                    return true;
                case MotionEvent.ACTION_UP:
                case MotionEvent.ACTION_CANCEL:
                    if (getParent() != null) getParent().requestDisallowInterceptTouchEvent(false);
                    mDragging = false;
                    animatePress(false);
                    mVisualFraction = mStep / (float) mMaxStep;
                    if (mListener != null) mListener.onStopTracking();
                    invalidate();
                    return true;
            }
            return super.onTouchEvent(ev);
        }

        private void drawTrackSegment(Canvas canvas, float l, float t, float r, float b,
                                      float rLeft, float rRight, int color) {
            if (r - l <= 1.5f) return;
            mTrackPath.reset();
            mRect.set(l, t, r, b);
            float[] radii = new float[]{
                    rLeft, rLeft, rRight, rRight,
                    rRight, rRight, rLeft, rLeft
            };
            mTrackPath.addRoundRect(mRect, radii, Path.Direction.CW);
            mPaint.setColor(color);
            canvas.drawPath(mTrackPath, mPaint);
        }

        @Override
        protected void onDraw(Canvas canvas) {
            super.onDraw(canvas);
            float w = getWidth();
            float cy = getHeight() * 0.5f;
            float trackL = getPaddingLeft() + mEndInset;
            float trackR = w - getPaddingRight() - mEndInset;
            if (trackR <= trackL + 4f) return;

            float trackT = cy - mTrackH * 0.5f;
            float trackB = cy + mTrackH * 0.5f;

            float handleW = mHandleIdleW + (mHandleDragW - mHandleIdleW) * mPressAnim;
            float halfHW = handleW * 0.5f;
            float handleCx = trackL + (trackR - trackL) * mVisualFraction;

            float activeR = handleCx - halfHW - mGap;
            float inactiveL = handleCx + halfHW + mGap;

            drawTrackSegment(canvas, trackL, trackT, Math.min(activeR, trackR), trackB,
                    mOuterR, mInnerR, mPrimaryColor);
            drawTrackSegment(canvas, Math.max(inactiveL, trackL), trackT, trackR, trackB,
                    mInnerR, mOuterR, mSecondaryContainerColor);

            float d = getResources().getDisplayMetrics().density;
            float innerPad = 6f * d;
            float span = trackR - trackL;
            if (mShowAllStops) {
                for (int i = 0; i <= mMaxStep; i++) {
                    float sx = (i == 0) ? (trackL + mOuterR)
                            : (i == mMaxStep) ? (trackR - mOuterR)
                            : (trackL + span * (i / (float) mMaxStep));
                    if (Math.abs(sx - handleCx) < halfHW + mGap + mStopR) continue;
                    boolean onActive = sx < handleCx;
                    mPaint.setColor(onActive ? mOnPrimaryColor : mOnSurfaceVariantColor);
                    mPaint.setAlpha(onActive ? 215 : 170);
                    canvas.drawCircle(sx, cy, mStopR, mPaint);
                }
                mPaint.setAlpha(255);
            } else {
                float endStopX = trackR - innerPad;
                if (handleCx + halfHW + mGap + mStopR < endStopX) {
                    mPaint.setColor(mOnSurfaceVariantColor);
                    mPaint.setAlpha(180);
                    canvas.drawCircle(endStopX, cy, mStopR, mPaint);
                    mPaint.setAlpha(255);
                }
            }

            float handleT = cy - mHandleH * 0.5f;
            float handleB = cy + mHandleH * 0.5f;
            mRect.set(handleCx - halfHW, handleT, handleCx + halfHW, handleB);
            mPaint.setColor(mPrimaryColor);
            canvas.drawRoundRect(mRect, halfHW, halfHW, mPaint);

            if (mDragging || mPressAnim > 0.02f) {
                String label = Math.round(mVisualFraction * 100f) + "%";
                float padX = 12f * d;
                float pillH = 26f * d;
                float textW = mTextPaint.measureText(label);
                float pillW = Math.max(40f * d, textW + padX * 2f);
                float pillB = handleT - 6f * d;
                float pillT = pillB - pillH;
                float pillL = Math.max(0f, Math.min(w - pillW, handleCx - pillW * 0.5f));
                mRect.set(pillL, pillT, pillL + pillW, pillB);

                int alpha = Math.round(255f * (mDragging ? 1f : mPressAnim));
                mPaint.setColor(mInverseSurfaceColor);
                mPaint.setAlpha(alpha);
                canvas.drawRoundRect(mRect, pillH * 0.5f, pillH * 0.5f, mPaint);
                mPaint.setAlpha(255);

                mTextPaint.setColor(mInverseOnSurfaceColor);
                mTextPaint.setAlpha(alpha);
                Paint.FontMetrics fm = mTextPaint.getFontMetrics();
                float textY = pillT + pillH * 0.5f - (fm.ascent + fm.descent) * 0.5f;
                canvas.drawText(label, mRect.centerX(), textY, mTextPaint);
                mTextPaint.setAlpha(255);
            }
        }
    }

    private void showSortDialog() {
        final String[] labels = new String[]{
                "Name (A to Z)",
                "Name (Z to A)",
                "Newest added",
                "Oldest added",
                "Edited looks first"
        };
        final int[] modes = new int[]{
                TomteLutManager.SORT_NAME_ASC,
                TomteLutManager.SORT_NAME_DESC,
                TomteLutManager.SORT_NEWEST,
                TomteLutManager.SORT_OLDEST,
                TomteLutManager.SORT_CUSTOMIZED
        };
        new AlertDialog.Builder(this, dialogTheme())
                .setTitle("Sort custom looks")
                .setItems(labels, new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        if (which < 0 || which >= modes.length) return;
                        final int mode = modes[which];
                        runLookEdit("Couldn't sort looks",
                                () -> TomteLutManager.sortEntries(TomteLutActivity.this, mode),
                                null);
                    }
                })
                .setNegativeButton("Cancel", null)
                .show();
    }

    private void promptRename(final TomteLutManager.LutEntry entry, final Runnable onRenamed) {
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
                        final String name = input.getText().toString();
                        runLookEdit("Couldn't rename look",
                                () -> TomteLutManager.renameEntry(TomteLutActivity.this, entry.id, name),
                                new Runnable() {
                                    @Override
                                    public void run() {
                                        String trimmed = name.trim();
                                        if (!trimmed.isEmpty()) {
                                            if (trimmed.length() > 28) trimmed = trimmed.substring(0, 28);
                                            entry.name = trimmed;
                                        }
                                        if (onRenamed != null) onRenamed.run();
                                    }
                                });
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
