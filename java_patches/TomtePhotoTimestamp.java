package com.google.android.patch.cameralooks;

import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Typeface;
import android.os.Build;
import android.text.InputFilter;
import android.text.InputType;
import android.text.TextUtils;
import android.text.format.DateFormat;
import android.widget.EditText;
import android.widget.FrameLayout;

import java.nio.ByteBuffer;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;

public final class TomtePhotoTimestamp {
    private static final String ENABLED = "pref_camera_timestamp_enabled_key";
    private static final String MODEL = "pref_camera_timestamp_model_key";
    private static final String DATE = "pref_camera_timestamp_date_key";
    private static final String TIME = "pref_camera_timestamp_time_key";
    private static final String LOOK = "pref_camera_timestamp_look_key";
    private static final String DATE_FORMAT = "pref_camera_timestamp_date_format_key";
    private static final String SIGNATURE = "pref_camera_timestamp_signature_key";
    private static final char SEPARATOR = '\u0001';

    private TomtePhotoTimestamp() {}

    public static String caption(Context context, long captureMicros) {
        return caption(context, captureMicros, null);
    }

    public static String caption(Context context, long captureMicros, String lookName) {
        if (context == null) return null;
        String preferenceName = context.getPackageName() + "_preferences";
        SharedPreferences preferences = context.getSharedPreferences(preferenceName, Context.MODE_PRIVATE);
        if (!preferences.contains(ENABLED)) {
            preferences = context.getSharedPreferences(preferenceName + "_camera", Context.MODE_PRIVATE);
        }
        if (!preferences.getBoolean(ENABLED, false)) return null;

        String model = preferences.getBoolean(MODEL, true) && !TextUtils.isEmpty(Build.MODEL) ? Build.MODEL : "";
        String date = "";
        String time = "";
        if (captureMicros > 0) {
            Date captured = new Date(captureMicros / 1000);
            Locale locale = context.getResources().getConfiguration().getLocales().get(0);
            if (locale == null) locale = Locale.getDefault();
            if (preferences.getBoolean(DATE, true)) {
                String dateFormat = preferences.getString(DATE_FORMAT, "auto");
                String pattern;
                if ("dmy_slash".equals(dateFormat)) {
                    pattern = "dd/MM/yy";
                } else if ("mdy_slash".equals(dateFormat)) {
                    pattern = "MM/dd/yy";
                } else if ("ymd_dash".equals(dateFormat)) {
                    pattern = "yyyy-MM-dd";
                } else if ("d_mmm_y".equals(dateFormat)) {
                    pattern = "d MMM yyyy";
                } else {
                    pattern = DateFormat.getBestDateTimePattern(locale, "yMMMMd");
                }
                date = new SimpleDateFormat(pattern, locale).format(captured);
            }
            if (preferences.getBoolean(TIME, false)) {
                time = new SimpleDateFormat("HH:mm", locale).format(captured);
            }
        }
        String details = date.isEmpty() || time.isEmpty() ? date + time : date + " at " + time;
        if (preferences.getBoolean(LOOK, false) && !TextUtils.isEmpty(lookName)) {
            details = details.isEmpty() ? lookName : details + "  |  " + lookName;
        }
        String signature = preferences.getString(SIGNATURE, "");
        if (signature != null) {
            signature = signature.trim();
        }
        if (!TextUtils.isEmpty(signature)) {
            details = details.isEmpty() ? signature : details + "  |  " + signature;
        }
        if (model.isEmpty() && details.isEmpty()) return null;
        return model + SEPARATOR + details;
    }

    public static String getSignatureSummary(Context context) {
        if (context == null) return "Optional name or signature at the end";
        SharedPreferences prefs = context.getSharedPreferences(
                context.getPackageName() + "_preferences", Context.MODE_PRIVATE);
        String sig = prefs.getString(SIGNATURE, "");
        if (sig != null) sig = sig.trim();
        return TextUtils.isEmpty(sig) ? "Optional name or signature at the end" : sig;
    }

    public static void showSignatureDialog(final Context context, final Runnable onSaved) {
        if (context == null) return;
        final SharedPreferences prefs = context.getSharedPreferences(
                context.getPackageName() + "_preferences", Context.MODE_PRIVATE);
        String current = prefs.getString(SIGNATURE, "");
        if (current != null) current = current.trim();

        final EditText input = new EditText(context);
        input.setSingleLine(true);
        input.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_FLAG_CAP_WORDS);
        input.setHint("e.g. Shot by Akshay");
        input.setFilters(new InputFilter[]{new InputFilter.LengthFilter(40)});
        if (!TextUtils.isEmpty(current)) {
            input.setText(current);
            input.setSelection(current.length());
        }

        int padH = Math.round(24 * context.getResources().getDisplayMetrics().density);
        int padV = Math.round(8 * context.getResources().getDisplayMetrics().density);
        FrameLayout container = new FrameLayout(context);
        container.setPadding(padH, padV, padH, 0);
        container.addView(input);

        new AlertDialog.Builder(context)
                .setTitle("Custom signature")
                .setView(container)
                .setPositiveButton("Save", new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        String value = input.getText() != null ? input.getText().toString().trim() : "";
                        SharedPreferences.Editor editor = prefs.edit();
                        if (TextUtils.isEmpty(value)) {
                            editor.remove(SIGNATURE);
                        } else {
                            editor.putString(SIGNATURE, value);
                        }
                        editor.apply();
                        if (onSaved != null) onSaved.run();
                    }
                })
                .setNeutralButton("Clear", new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        prefs.edit().remove(SIGNATURE).apply();
                        if (onSaved != null) onSaved.run();
                    }
                })
                .setNegativeButton("Cancel", null)
                .show();
    }

    public static void draw(long pixels, int width, int height, int channels, int stride,
                            long chroma, int chromaStride, int orientation, String caption) {
        if (pixels == 0 || Math.min(width, height) < 64 || caption == null) return;
        int separator = caption.indexOf(SEPARATOR);
        if (separator < 0) return;
        String model = caption.substring(0, separator);
        String details = caption.substring(separator + 1);
        if (!model.isEmpty() && !details.isEmpty()) details = "  |  " + details;

        int shortSide = Math.min(width, height);
        int inset = Math.round(shortSide * 0.035f);
        int displayWidth = orientation >= 5 ? height : width;
        int availableWidth = displayWidth - 2 * inset;
        if (availableWidth <= 4) return;

        Paint modelPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        modelPaint.setColor(0xffffffff);
        modelPaint.setTextSize(shortSide * 0.026f);
        modelPaint.setTypeface(Typeface.create(Typeface.DEFAULT, 700, false));
        Paint detailPaint = new Paint(modelPaint);
        detailPaint.setTypeface(Typeface.create(Typeface.DEFAULT, 300, false));

        float logoSize = modelPaint.getTextSize();
        float modelWidth = modelPaint.measureText(model);
        float detailsWidth = detailPaint.measureText(details);
        float measured = 1.45f * logoSize + modelWidth + detailsWidth;
        if (measured > availableWidth - 2) {
            float scale = (availableWidth - 2) / measured;
            modelPaint.setTextSize(modelPaint.getTextSize() * scale);
            detailPaint.setTextSize(modelPaint.getTextSize());
            logoSize = modelPaint.getTextSize();
            modelWidth = modelPaint.measureText(model);
            detailsWidth = detailPaint.measureText(details);
            measured = 1.45f * logoSize + modelWidth + detailsWidth;
        }

        Paint.FontMetrics modelMetrics = modelPaint.getFontMetrics();
        Paint.FontMetrics detailMetrics = detailPaint.getFontMetrics();
        float ascent = Math.min(modelMetrics.ascent, detailMetrics.ascent);
        float descent = Math.max(modelMetrics.descent, detailMetrics.descent);
        int maskWidth = Math.min(availableWidth, (int) Math.ceil(measured) + 2);
        int maskHeight = (int) Math.ceil(descent - ascent) + 2;
        Bitmap mask = Bitmap.createBitmap(maskWidth, maskHeight, Bitmap.Config.ALPHA_8);
        try {
            Canvas canvas = new Canvas(mask);
            canvas.save();
            canvas.translate(1, (maskHeight - logoSize) / 2);
            canvas.scale(logoSize / 24, logoSize / 24);
            canvas.drawPath(googleMark(), modelPaint);
            canvas.restore();

            float textStart = 1 + 1.45f * logoSize;
            if (!model.isEmpty()) canvas.drawText(model, textStart, 1 - ascent, modelPaint);
            if (!details.isEmpty()) canvas.drawText(details, textStart + modelWidth, 1 - ascent, detailPaint);

            ByteBuffer bytes = ByteBuffer.allocate(mask.getByteCount());
            mask.copyPixelsToBuffer(bytes);
            blend(pixels, width, height, channels, stride, chroma, chromaStride, orientation,
                    inset, bytes.array(), maskWidth, maskHeight, mask.getRowBytes());
        } finally {
            mask.recycle();
        }
    }

    private static Path googleMark() {
        Path path = new Path();
        path.moveTo(22.6f, 12.2f);
        path.cubicTo(22.6f, 11.5f, 22.5f, 10.8f, 22.4f, 10.2f);
        path.lineTo(12, 10.2f);
        path.lineTo(12, 14.4f);
        path.lineTo(18, 14.4f);
        path.cubicTo(17.5f, 17.3f, 15.1f, 19, 12, 19);
        path.cubicTo(8.2f, 19, 5.1f, 15.9f, 5.1f, 12);
        path.cubicTo(5.1f, 8.1f, 8.2f, 5, 12, 5);
        path.cubicTo(13.8f, 5, 15.3f, 5.7f, 16.5f, 6.8f);
        path.lineTo(19.6f, 3.7f);
        path.cubicTo(17.6f, 1.9f, 15, 1, 12, 1);
        path.cubicTo(5.9f, 1, 1, 5.9f, 1, 12);
        path.cubicTo(1, 18.1f, 5.9f, 23, 12, 23);
        path.cubicTo(18.5f, 23, 22.6f, 18.5f, 22.6f, 12.2f);
        path.close();
        return path;
    }

    private static native void blend(long pixels, int width, int height, int channels, int stride,
                                     long chroma, int chromaStride, int orientation, int inset,
                                     byte[] mask, int maskWidth, int maskHeight, int maskStride);
}
