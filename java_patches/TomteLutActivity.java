package com.google.android.patch.cameralooks;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.res.Configuration;
import android.graphics.Bitmap;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.os.Bundle;
import android.text.InputType;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.widget.Button;
import android.widget.EditText;
import android.widget.ImageButton;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import java.util.List;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/**
 * Settings UI for managing user-imported .cube 3D LUTs.
 * Matches CameraGm3SettingsActivity Material 3 Expressive styling with
 * minimal rows (only Delete per LUT) and editable naming at import time.
 */
public final class TomteLutActivity extends Activity {

    private static final int REQ_PICK_CUBE = 4107;

    private final ExecutorService mExecutor = Executors.newSingleThreadExecutor();
    private LinearLayout mListContainer;
    private TextView mStatusLabel;
    private Button mImportButton;

    private int mSurfaceColor;
    private int mCardColor;
    private int mSurfaceHighColor;
    private int mPrimaryColor;
    private int mPrimaryContainerColor;
    private int mOnPrimaryContainerColor;
    private int mOnSurfaceColor;
    private int mOnSurfaceVariantColor;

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
        label.setText("3D LUTs (.cube)");
        label.setTextColor(resolveSysColor(ctx, "system_on_surface_dark", 0xFFE3E2E6));
        label.setTextSize(14);
        row.addView(label, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1.0f));

        int count = TomteLutManager.getIdsSnapshot().length;
        TextView pill = new TextView(ctx);
        pill.setText(count > 0 ? (count + " · Manage") : "Import");
        pill.setTextColor(resolveSysColor(ctx, "system_on_primary_container_dark", 0xFF062E6F));
        pill.setTextSize(12);
        pill.setTypeface(Typeface.DEFAULT_BOLD);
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

    private static int resolveAppColor(Context ctx, String appResName, String sysFallbackName, int fallback) {
        try {
            int id = ctx.getResources().getIdentifier(appResName, "color", ctx.getPackageName());
            if (id != 0) return ctx.getColor(id);
        } catch (Throwable ignored) {}
        try {
            int id = ctx.getResources().getIdentifier(sysFallbackName, "color", "android");
            if (id != 0) return ctx.getColor(id);
        } catch (Throwable ignored) {}
        return fallback;
    }

    private static int resolveSysColor(Context ctx, String name, int fallback) {
        try {
            int id = ctx.getResources().getIdentifier(name, "color", "android");
            if (id != 0) return ctx.getColor(id);
        } catch (Throwable ignored) {}
        return fallback;
    }

    private void initThemePalette() {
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
    }

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        requestWindowFeature(Window.FEATURE_NO_TITLE);
        TomteInitHelper.ensureNativeLoaded();
        TomteLutManager.ensureInitialized(this);
        initThemePalette();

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

        // Top bar matching CameraSettingsActivity
        LinearLayout header = new LinearLayout(this);
        header.setOrientation(LinearLayout.HORIZONTAL);
        header.setGravity(Gravity.CENTER_VERTICAL);
        header.setPadding(dp(16), dp(14), dp(16), dp(10));

        header.addView(buildCircleBackButton());

        TextView title = new TextView(this);
        title.setText("Custom 3D LUTs");
        title.setTextColor(mOnSurfaceColor);
        title.setTextSize(22);
        LinearLayout.LayoutParams titleLp = new LinearLayout.LayoutParams(
                0, ViewGroup.LayoutParams.WRAP_CONTENT, 1.0f);
        titleLp.leftMargin = dp(16);
        header.addView(title, titleLp);

        mImportButton = new Button(this);
        mImportButton.setText("+ Import");
        mImportButton.setAllCaps(false);
        mImportButton.setTextColor(mOnPrimaryContainerColor);
        mImportButton.setTextSize(13);
        mImportButton.setTypeface(Typeface.DEFAULT_BOLD);
        mImportButton.setBackground(makeRoundedBg(mPrimaryContainerColor, dp(20)));
        mImportButton.setPadding(dp(16), dp(6), dp(16), dp(6));
        mImportButton.setMinHeight(dp(38));
        mImportButton.setMinimumHeight(dp(38));
        mImportButton.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                openCubePicker();
            }
        });
        header.addView(mImportButton);
        root.addView(header);

        ScrollView scroll = new ScrollView(this);
        scroll.setFillViewport(true);
        LinearLayout scrollBody = new LinearLayout(this);
        scrollBody.setOrientation(LinearLayout.VERTICAL);
        scrollBody.setPadding(dp(16), dp(10), dp(16), dp(24));

        mStatusLabel = new TextView(this);
        mStatusLabel.setTextColor(mPrimaryColor);
        mStatusLabel.setTextSize(14);
        mStatusLabel.setTypeface(Typeface.DEFAULT_BOLD);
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

    private View buildCircleBackButton() {
        int backId = getResources().getIdentifier("gs_arrow_back_vd_theme_24", "drawable", getPackageName());
        if (backId != 0) {
            ImageButton ib = new ImageButton(this);
            Drawable d = getDrawable(backId);
            if (d != null) {
                d = d.mutate();
                d.setTint(mOnSurfaceColor);
                ib.setImageDrawable(d);
            }
            ib.setScaleType(ImageView.ScaleType.CENTER_INSIDE);
            ib.setPadding(dp(9), dp(9), dp(9), dp(9));
            ib.setBackground(makeRoundedBg(mSurfaceHighColor, dp(22)));
            ib.setContentDescription("Back");
            ib.setLayoutParams(new LinearLayout.LayoutParams(dp(42), dp(42)));
            ib.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    finish();
                }
            });
            return ib;
        }
        Button b = new Button(this);
        b.setText("←");
        b.setTextColor(mOnSurfaceColor);
        b.setTextSize(18);
        b.setBackground(makeRoundedBg(mSurfaceHighColor, dp(22)));
        b.setPadding(0, 0, 0, 0);
        b.setLayoutParams(new LinearLayout.LayoutParams(dp(42), dp(42)));
        b.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                finish();
            }
        });
        return b;
    }

    @Override
    protected void onDestroy() {
        super.onDestroy();
        mExecutor.shutdownNow();
    }

    private void openCubePicker() {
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

        mImportButton.setEnabled(false);
        mStatusLabel.setText("Reading .cube 3D LUT...");
        mExecutor.execute(new Runnable() {
            @Override
            public void run() {
                try {
                    final TomteLutManager.ParsedCube parsed =
                            TomteLutManager.parseCubeUri(TomteLutActivity.this, uri);
                    runOnUiThread(new Runnable() {
                        @Override
                        public void run() {
                            mImportButton.setEnabled(true);
                            refreshUi();
                            promptNameAndCommit(parsed);
                        }
                    });
                } catch (final Throwable t) {
                    runOnUiThread(new Runnable() {
                        @Override
                        public void run() {
                            mImportButton.setEnabled(true);
                            refreshUi();
                            showErrorDialog(t);
                        }
                    });
                }
            }
        });
    }

    private void promptNameAndCommit(final TomteLutManager.ParsedCube parsed) {
        final String suggested = (parsed.title != null && !parsed.title.isEmpty())
                ? parsed.title : "Custom LUT";
        LinearLayout box = new LinearLayout(this);
        box.setOrientation(LinearLayout.VERTICAL);
        box.setPadding(dp(24), dp(8), dp(24), dp(4));

        final EditText input = new EditText(this);
        input.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_FLAG_CAP_WORDS);
        input.setText(suggested);
        input.setSelectAllOnFocus(true);
        input.setSelection(0, suggested.length());
        box.addView(input);

        new AlertDialog.Builder(this, dialogTheme())
                .setTitle("Name this LUT")
                .setMessage("This name will be shown in Camera Looks and Looks previews.")
                .setView(box)
                .setPositiveButton("Add", new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        final String chosen = input.getText().toString();
                        commitParsedAsync(parsed, chosen);
                    }
                })
                .setNegativeButton("Cancel", null)
                .show();
    }

    private void commitParsedAsync(final TomteLutManager.ParsedCube parsed, final String chosenName) {
        mImportButton.setEnabled(false);
        mStatusLabel.setText("Rendering Looks previews...");
        mExecutor.execute(new Runnable() {
            @Override
            public void run() {
                try {
                    final TomteLutManager.LutEntry entry =
                            TomteLutManager.commitParsedCube(TomteLutActivity.this, parsed, chosenName);
                    runOnUiThread(new Runnable() {
                        @Override
                        public void run() {
                            mImportButton.setEnabled(true);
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
                            mImportButton.setEnabled(true);
                            refreshUi();
                            showErrorDialog(t);
                        }
                    });
                }
            }
        });
    }

    private void showErrorDialog(Throwable t) {
        new AlertDialog.Builder(this, dialogTheme())
                .setTitle("Could not import LUT")
                .setMessage(t.getMessage() != null ? t.getMessage() : t.toString())
                .setPositiveButton("OK", null)
                .show();
    }

    private void refreshUi() {
        mListContainer.removeAllViews();
        List<TomteLutManager.LutEntry> entries = TomteLutManager.getEntriesSnapshot();

        mStatusLabel.setText(entries.isEmpty()
                ? "Imported LUTs"
                : "Imported LUTs · " + entries.size() + " of " + TomteLutManager.MAX_SLOTS);

        if (entries.isEmpty()) {
            TextView empty = new TextView(this);
            empty.setText("No .cube 3D LUTs imported yet.\n\n"
                    + "Tap + Import to add a .cube file. Imported LUTs appear in Camera Looks "
                    + "without overriding your current look.");
            empty.setTextColor(mOnSurfaceVariantColor);
            empty.setTextSize(14);
            empty.setPadding(dp(20), dp(20), dp(20), dp(20));
            empty.setBackground(makeRoundedBg(mCardColor, dp(24)));
            mListContainer.addView(empty);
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
        row.setPadding(dp(16), dp(14), dp(12), dp(14));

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
        thumb.setBackground(makeRoundedBg(entry.accentRgb, dp(12)));
        thumb.setClipToOutline(true);
        LinearLayout.LayoutParams thumbLp = new LinearLayout.LayoutParams(dp(46), dp(46));
        thumbLp.rightMargin = dp(16);
        row.addView(thumb, thumbLp);
        loadThumbnailAsync(thumb, entry);

        LinearLayout textCol = new LinearLayout(this);
        textCol.setOrientation(LinearLayout.VERTICAL);
        TextView titleTv = new TextView(this);
        titleTv.setText(entry.name);
        titleTv.setTextColor(mOnSurfaceColor);
        titleTv.setTextSize(17);
        textCol.addView(titleTv);

        TextView subTv = new TextView(this);
        subTv.setText(entry.size + "×" + entry.size + "×" + entry.size + " · .cube LUT");
        subTv.setTextColor(mOnSurfaceVariantColor);
        subTv.setTextSize(13);
        textCol.addView(subTv);
        row.addView(textCol, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1.0f));

        row.addView(buildDeleteButton(entry));
        return row;
    }

    private View buildDeleteButton(final TomteLutManager.LutEntry entry) {
        int delId = getResources().getIdentifier("gs_delete_vd_theme_24", "drawable", getPackageName());
        if (delId != 0) {
            ImageButton delBtn = new ImageButton(this);
            Drawable d = getDrawable(delId);
            if (d != null) {
                d = d.mutate();
                d.setTint(mOnSurfaceVariantColor);
                delBtn.setImageDrawable(d);
            }
            delBtn.setScaleType(ImageView.ScaleType.CENTER_INSIDE);
            delBtn.setPadding(dp(10), dp(10), dp(10), dp(10));
            delBtn.setBackground(makeRoundedBg(mSurfaceHighColor, dp(20)));
            delBtn.setContentDescription("Delete " + entry.name);
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(dp(42), dp(42));
            lp.leftMargin = dp(8);
            delBtn.setLayoutParams(lp);
            delBtn.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    confirmDelete(entry);
                }
            });
            return delBtn;
        }
        Button delBtn = new Button(this);
        delBtn.setText("Delete");
        delBtn.setAllCaps(false);
        delBtn.setTextColor(mOnSurfaceColor);
        delBtn.setTextSize(13);
        delBtn.setBackground(makeRoundedBg(mSurfaceHighColor, dp(20)));
        delBtn.setPadding(dp(14), dp(6), dp(14), dp(6));
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, dp(38));
        lp.leftMargin = dp(8);
        delBtn.setLayoutParams(lp);
        delBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                confirmDelete(entry);
            }
        });
        return delBtn;
    }

    private void loadThumbnailAsync(final ImageView target, final TomteLutManager.LutEntry entry) {
        mExecutor.execute(new Runnable() {
            @Override
            public void run() {
                final Bitmap bm = TomteLutManager.loadSampleThumbnail(TomteLutActivity.this, entry);
                if (bm != null) {
                    runOnUiThread(new Runnable() {
                        @Override
                        public void run() {
                            target.setImageBitmap(bm);
                        }
                    });
                }
            }
        });
    }

    private void confirmDelete(final TomteLutManager.LutEntry entry) {
        new AlertDialog.Builder(this, dialogTheme())
                .setTitle("Delete \"" + entry.name + "\"?")
                .setPositiveButton("Delete", new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        TomteInitHelper.onUserLutDeleted(TomteLutActivity.this, entry.id);
                        TomteLutManager.deleteEntry(TomteLutActivity.this, entry.id);
                        refreshUi();
                    }
                })
                .setNegativeButton("Cancel", null)
                .show();
    }

    private int dialogTheme() {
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
