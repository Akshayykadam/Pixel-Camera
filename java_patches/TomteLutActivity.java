package com.google.android.patch.cameralooks;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.Color;
import android.graphics.Typeface;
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
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.SeekBar;
import android.widget.TextView;
import android.widget.Toast;

import java.util.List;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/**
 * In-app manager for importing, previewing, tuning intensity, renaming,
 * applying, and removing user .cube 3D LUTs via Android SAF.
 */
public final class TomteLutActivity extends Activity {

    private static final int REQ_PICK_CUBE = 4107;
    private static final int BG_COLOR = 0xFF111318;
    private static final int CARD_COLOR = 0xFF1D2026;
    private static final int ACCENT_COLOR = 0xFFA8C7FA;
    private static final int ACCENT_TEXT = 0xFF062E6F;
    private static final int TEXT_PRIMARY = 0xFFE3E2E6;
    private static final int TEXT_SECONDARY = 0xFFC4C6D0;
    private static final int DANGER_COLOR = 0xFFFFB4AB;

    private final ExecutorService mExecutor = Executors.newSingleThreadExecutor();
    private LinearLayout mListContainer;
    private TextView mStatusLabel;
    private Button mImportButton;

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
        rowBg.setColor(0xFF1F2229);
        rowBg.setCornerRadius(Math.round(16 * d));
        row.setBackground(rowBg);
        LinearLayout.LayoutParams rlp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        rlp.topMargin = Math.round(8 * d);
        row.setLayoutParams(rlp);

        TextView label = new TextView(ctx);
        label.setText("3D LUTs (.cube)");
        label.setTextColor(TEXT_PRIMARY);
        label.setTextSize(14);
        label.setTypeface(Typeface.DEFAULT_BOLD);
        row.addView(label, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1.0f));

        int count = TomteLutManager.getIdsSnapshot().length;
        TextView pill = new TextView(ctx);
        pill.setText(count > 0 ? (count + " · Manage") : "Import");
        pill.setTextColor(ACCENT_TEXT);
        pill.setTextSize(12);
        pill.setTypeface(Typeface.DEFAULT_BOLD);
        pill.setPadding(Math.round(14 * d), Math.round(6 * d), Math.round(14 * d), Math.round(6 * d));
        GradientDrawable pillBg = new GradientDrawable();
        pillBg.setColor(ACCENT_COLOR);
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

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        requestWindowFeature(Window.FEATURE_NO_TITLE);
        TomteInitHelper.ensureNativeLoaded();
        TomteLutManager.ensureInitialized(this);

        Window w = getWindow();
        if (w != null) {
            w.setStatusBarColor(BG_COLOR);
            w.setNavigationBarColor(BG_COLOR);
        }

        LinearLayout root = new LinearLayout(this);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setBackgroundColor(BG_COLOR);
        root.setFitsSystemWindows(true);
        int pad = dp(16);

        // Header bar
        LinearLayout header = new LinearLayout(this);
        header.setOrientation(LinearLayout.HORIZONTAL);
        header.setGravity(Gravity.CENTER_VERTICAL);
        header.setPadding(pad, dp(14), pad, dp(10));

        Button backBtn = makePillButton("Back", 0xFF282B33, TEXT_PRIMARY);
        backBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                finish();
            }
        });
        header.addView(backBtn);

        TextView title = new TextView(this);
        title.setText("3D LUTs (.cube)");
        title.setTextColor(TEXT_PRIMARY);
        title.setTextSize(20);
        title.setTypeface(Typeface.DEFAULT_BOLD);
        LinearLayout.LayoutParams titleLp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1.0f);
        titleLp.leftMargin = dp(14);
        header.addView(title, titleLp);

        mImportButton = makePillButton("+ Import", ACCENT_COLOR, ACCENT_TEXT);
        mImportButton.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                openCubePicker();
            }
        });
        header.addView(mImportButton);
        root.addView(header);

        mStatusLabel = new TextView(this);
        mStatusLabel.setTextColor(TEXT_SECONDARY);
        mStatusLabel.setTextSize(13);
        mStatusLabel.setPadding(pad, 0, pad, dp(8));
        root.addView(mStatusLabel);

        ScrollView scroll = new ScrollView(this);
        scroll.setFillViewport(true);
        mListContainer = new LinearLayout(this);
        mListContainer.setOrientation(LinearLayout.VERTICAL);
        mListContainer.setPadding(pad, dp(4), pad, dp(24));
        scroll.addView(mListContainer);
        root.addView(scroll, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, 0, 1.0f));

        setContentView(root);
        refreshUi();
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
        mStatusLabel.setText("Importing 3D LUT & rendering Looks previews...");
        mExecutor.execute(new Runnable() {
            @Override
            public void run() {
                try {
                    final TomteLutManager.LutEntry entry = TomteLutManager.importCubeUri(TomteLutActivity.this, uri);
                    runOnUiThread(new Runnable() {
                        @Override
                        public void run() {
                            mImportButton.setEnabled(true);
                            Toast.makeText(TomteLutActivity.this,
                                    "Imported \"" + entry.name + "\" (" + entry.size + "³)",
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
                            new AlertDialog.Builder(TomteLutActivity.this)
                                    .setTitle("Could not import LUT")
                                    .setMessage(t.getMessage() != null ? t.getMessage() : t.toString())
                                    .setPositiveButton("OK", null)
                                    .show();
                        }
                    });
                }
            }
        });
    }

    private void refreshUi() {
        mListContainer.removeAllViews();
        List<TomteLutManager.LutEntry> entries = TomteLutManager.getEntriesSnapshot();
        int activeId = TomteInitHelper.getSelectedLookId();

        mStatusLabel.setText(entries.isEmpty()
                ? "No custom LUTs imported yet."
                : entries.size() + " of " + TomteLutManager.MAX_SLOTS
                + " slots used · Active in viewfinder, Looks previews & captured photos.");

        if (entries.isEmpty()) {
            TextView empty = new TextView(this);
            empty.setText("Tap + Import to select a .cube 3D LUT file (up to 65×65×65).\n\n"
                    + "Imported LUTs appear in the Camera Looks carousel, Looks Previews gallery, "
                    + "live viewfinder preview, and captured photos.");
            empty.setTextColor(TEXT_SECONDARY);
            empty.setTextSize(14);
            empty.setPadding(dp(18), dp(20), dp(18), dp(20));
            empty.setBackground(makeRoundedBg(CARD_COLOR, dp(16)));
            mListContainer.addView(empty);
            return;
        }

        for (TomteLutManager.LutEntry entry : entries) {
            mListContainer.addView(buildEntryCard(entry, entry.id == activeId));
        }
    }

    private View buildEntryCard(final TomteLutManager.LutEntry entry, boolean isActive) {
        LinearLayout card = new LinearLayout(this);
        card.setOrientation(LinearLayout.VERTICAL);
        card.setBackground(makeRoundedBg(isActive ? 0xFF252D3D : CARD_COLOR, dp(16)));
        int pad = dp(14);
        card.setPadding(pad, pad, pad, pad);
        LinearLayout.LayoutParams cardLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        cardLp.bottomMargin = dp(12);
        card.setLayoutParams(cardLp);

        LinearLayout topRow = new LinearLayout(this);
        topRow.setOrientation(LinearLayout.HORIZONTAL);
        topRow.setGravity(Gravity.CENTER_VERTICAL);

        final ImageView thumb = new ImageView(this);
        thumb.setScaleType(ImageView.ScaleType.CENTER_CROP);
        thumb.setBackground(makeRoundedBg(entry.accentRgb, dp(10)));
        thumb.setClipToOutline(true);
        LinearLayout.LayoutParams thumbLp = new LinearLayout.LayoutParams(dp(54), dp(72));
        thumbLp.rightMargin = dp(12);
        topRow.addView(thumb, thumbLp);
        loadThumbnailAsync(thumb, entry);

        LinearLayout metaCol = new LinearLayout(this);
        metaCol.setOrientation(LinearLayout.VERTICAL);
        LinearLayout.LayoutParams metaLp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1.0f);

        TextView nameTv = new TextView(this);
        nameTv.setText(entry.name + (isActive ? "  (Active)" : ""));
        nameTv.setTextColor(isActive ? ACCENT_COLOR : TEXT_PRIMARY);
        nameTv.setTextSize(16);
        nameTv.setTypeface(Typeface.DEFAULT_BOLD);
        nameTv.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                promptRename(entry);
            }
        });
        metaCol.addView(nameTv);

        TextView subTv = new TextView(this);
        subTv.setText(entry.size + "×" + entry.size + "×" + entry.size
                + " 3D LUT · Tap name to rename");
        subTv.setTextColor(TEXT_SECONDARY);
        subTv.setTextSize(12);
        metaCol.addView(subTv);
        topRow.addView(metaCol, metaLp);
        card.addView(topRow);

        // Intensity slider row
        LinearLayout sliderRow = new LinearLayout(this);
        sliderRow.setOrientation(LinearLayout.HORIZONTAL);
        sliderRow.setGravity(Gravity.CENTER_VERTICAL);
        LinearLayout.LayoutParams sLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        sLp.topMargin = dp(10);

        final TextView pctTv = new TextView(this);
        pctTv.setText("Strength " + Math.round(entry.intensity * 100.0f) + "%");
        pctTv.setTextColor(TEXT_SECONDARY);
        pctTv.setTextSize(12);
        pctTv.setMinWidth(dp(86));
        sliderRow.addView(pctTv);

        SeekBar seek = new SeekBar(this);
        seek.setMax(100);
        seek.setProgress(Math.round(entry.intensity * 100.0f));
        seek.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() {
            @Override
            public void onProgressChanged(SeekBar bar, int progress, boolean fromUser) {
                pctTv.setText("Strength " + progress + "%");
                if (fromUser) {
                    TomteLutManager.updateIntensity(TomteLutActivity.this, entry.id, progress / 100.0f, false);
                }
            }

            @Override
            public void onStartTrackingTouch(SeekBar bar) {}

            @Override
            public void onStopTrackingTouch(final SeekBar bar) {
                final float val = bar.getProgress() / 100.0f;
                mExecutor.execute(new Runnable() {
                    @Override
                    public void run() {
                        TomteLutManager.updateIntensity(TomteLutActivity.this, entry.id, val, true);
                        loadThumbnailAsync(thumb, entry);
                    }
                });
            }
        });
        sliderRow.addView(seek, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1.0f));
        card.addView(sliderRow, sLp);

        // Action row
        LinearLayout actions = new LinearLayout(this);
        actions.setOrientation(LinearLayout.HORIZONTAL);
        actions.setGravity(Gravity.END);
        LinearLayout.LayoutParams actLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        actLp.topMargin = dp(10);

        Button renameBtn = makePillButton("Rename", 0xFF2B2E36, TEXT_PRIMARY);
        renameBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                promptRename(entry);
            }
        });
        actions.addView(renameBtn);

        Button deleteBtn = makePillButton("Delete", 0xFF3A2426, DANGER_COLOR);
        LinearLayout.LayoutParams delLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        delLp.leftMargin = dp(8);
        deleteBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                confirmDelete(entry);
            }
        });
        actions.addView(deleteBtn, delLp);

        Button useBtn = makePillButton(isActive ? "Active" : "Use LUT", ACCENT_COLOR, ACCENT_TEXT);
        LinearLayout.LayoutParams useLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        useLp.leftMargin = dp(8);
        useBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                TomteInitHelper.selectUserLut(TomteLutActivity.this, entry.id);
                Toast.makeText(TomteLutActivity.this,
                        "Selected LUT \"" + entry.name + "\"", Toast.LENGTH_SHORT).show();
                refreshUi();
            }
        });
        actions.addView(useBtn, useLp);

        card.addView(actions, actLp);
        return card;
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

    private void promptRename(final TomteLutManager.LutEntry entry) {
        final EditText input = new EditText(this);
        input.setInputType(InputType.TYPE_CLASS_TEXT);
        input.setText(entry.name);
        input.setSelection(entry.name.length());
        new AlertDialog.Builder(this)
                .setTitle("Rename LUT")
                .setView(input)
                .setPositiveButton("Save", new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        TomteLutManager.renameEntry(TomteLutActivity.this, entry.id, input.getText().toString());
                        refreshUi();
                    }
                })
                .setNegativeButton("Cancel", null)
                .show();
    }

    private void confirmDelete(final TomteLutManager.LutEntry entry) {
        new AlertDialog.Builder(this)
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

    private Button makePillButton(String text, int bg, int fg) {
        Button b = new Button(this);
        b.setText(text);
        b.setAllCaps(false);
        b.setTextColor(fg);
        b.setTextSize(13);
        b.setTypeface(Typeface.DEFAULT_BOLD);
        b.setBackground(makeRoundedBg(bg, dp(20)));
        b.setPadding(dp(14), dp(6), dp(14), dp(6));
        b.setMinHeight(dp(34));
        b.setMinimumHeight(dp(34));
        return b;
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
