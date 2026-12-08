package com.google.android.patch.cameralooks;

import android.app.Activity;
import android.app.KeyguardManager;
import android.content.ClipData;
import android.content.ContentResolver;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.pm.ActivityInfo;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.content.res.AssetFileDescriptor;
import android.database.Cursor;
import android.net.Uri;
import android.preference.PreferenceManager;
import android.text.TextUtils;
import android.view.View;
import android.widget.Toast;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;

/**
 * Resolves Google Photos (stock, patched, or cloned) and optional user-selected gallery apps
 * without signature restrictions, preserving native Pixel Camera review transitions and
 * in-flight processing handoff for Google Photos while cleanly launching third-party galleries.
 */
public final class TomtePhotoViewerHelper {
    public static final String PREF_KEY = "pref_gallery_package_key";
    public static final String LEGACY_VIEWER_KEY = "pref_camera_photo_viewer";
    public static final String STOCK_PHOTOS_PKG = "com.google.android.apps.photos";
    public static final String VALUE_AUTO = "";
    public static final String VALUE_SYSTEM_DEFAULT = "default";
    private static final String VALUE_SYSTEM_DEFAULT_ALT = "__system_default__";

    private static final String ACTION_REVIEW = "android.provider.action.REVIEW";
    private static final String ACTION_REVIEW_SECURE = "android.provider.action.REVIEW_SECURE";
    private static final String ACTION_MARS_REVIEW = "com.google.android.apps.photos.mars.api.ACTION_REVIEW";
    private static final String ACTION_MARS_REVIEW_SECURE = "com.google.android.apps.photos.mars.api.ACTION_REVIEW_SECURE";
    private static final String EXTRA_PROCESSING_URI = "processing_uri_intent_extra";

    private static final String LABEL_AUTO = "Google Photos (auto)";
    private static final String LABEL_SYSTEM_DEFAULT = "System default";

    private TomtePhotoViewerHelper() {}

    private static Intent createImageProbe() {
        Intent intent = new Intent(Intent.ACTION_VIEW);
        intent.setDataAndType(Uri.parse("content://media/external/images/media/0"), "image/jpeg");
        return intent;
    }

    public static boolean isPackageEnabled(PackageManager pm, String pkg) {
        if (pm == null || TextUtils.isEmpty(pkg)) {
            return false;
        }
        try {
            ApplicationInfo info = pm.getApplicationInfo(pkg, 0);
            return info != null && info.enabled;
        } catch (Throwable ignored) {
            return false;
        }
    }

    private static boolean isCameraOrSystemPackage(Context ctx, String pkg) {
        if (TextUtils.isEmpty(pkg)) {
            return true;
        }
        if ("android".equals(pkg)) {
            return true;
        }
        if (pkg.startsWith("com.google.android.GoogleCamera")) {
            return true;
        }
        if (ctx != null && pkg.equals(ctx.getPackageName())) {
            return true;
        }
        return false;
    }

    private static boolean canResolveAction(PackageManager pm, String pkg, String action, String mimeType) {
        if (pm == null || TextUtils.isEmpty(pkg) || TextUtils.isEmpty(action)) {
            return false;
        }
        try {
            Intent intent = new Intent(action);
            intent.setPackage(pkg);
            if (mimeType != null) {
                intent.setType(mimeType);
            }
            return intent.resolveActivity(pm) != null;
        } catch (Throwable ignored) {
            return false;
        }
    }

    private static boolean canResolveImageView(PackageManager pm, String pkg) {
        if (pm == null || TextUtils.isEmpty(pkg)) {
            return false;
        }
        try {
            Intent probe = createImageProbe();
            probe.setPackage(pkg);
            return probe.resolveActivity(pm) != null;
        } catch (Throwable ignored) {
            return false;
        }
    }

    /**
     * Returns true if the given package is stock Google Photos, patched Google Photos
     * (same package name with custom signature), or a cloned/renamed Google Photos build.
     */
    public static boolean isGooglePhotosPackage(PackageManager pm, String pkg) {
        if (!isPackageEnabled(pm, pkg)) {
            return false;
        }
        if (STOCK_PHOTOS_PKG.equals(pkg)) {
            return true;
        }
        if (canResolveAction(pm, pkg, ACTION_MARS_REVIEW, "image/*")
                || canResolveAction(pm, pkg, ACTION_MARS_REVIEW, null)
                || canResolveAction(pm, pkg, ACTION_MARS_REVIEW_SECURE, "image/*")
                || canResolveAction(pm, pkg, ACTION_MARS_REVIEW_SECURE, null)) {
            return true;
        }
        String lower = pkg.toLowerCase(Locale.ROOT);
        if (lower.contains("photos")
                && (canResolveAction(pm, pkg, ACTION_REVIEW, "image/*")
                || canResolveAction(pm, pkg, ACTION_REVIEW_SECURE, "image/*"))) {
            return true;
        }
        return false;
    }

    private static String firstPackageForIntent(Context ctx, PackageManager pm, Intent intent, int flags, boolean requirePhotosName) {
        try {
            List<ResolveInfo> list = pm.queryIntentActivities(intent, flags);
            if (list == null) {
                return null;
            }
            for (ResolveInfo ri : list) {
                if (ri == null || ri.activityInfo == null) {
                    continue;
                }
                ActivityInfo ai = ri.activityInfo;
                if (!ai.exported || TextUtils.isEmpty(ai.packageName)) {
                    continue;
                }
                String pkg = ai.packageName;
                if (isCameraOrSystemPackage(ctx, pkg) || !isPackageEnabled(pm, pkg)) {
                    continue;
                }
                if (requirePhotosName && !pkg.toLowerCase(Locale.ROOT).contains("photos")) {
                    continue;
                }
                return pkg;
            }
        } catch (Throwable ignored) {
        }
        return null;
    }

    /**
     * Finds stock, patched, or cloned Google Photos without checking APK signatures.
     */
    public static String findGooglePhotosPackage(Context ctx) {
        if (ctx == null) {
            return null;
        }
        PackageManager pm = ctx.getPackageManager();
        if (pm == null) {
            return null;
        }

        // 1. Prefer com.google.android.apps.photos if installed and enabled (stock OR patched).
        if (isPackageEnabled(pm, STOCK_PHOTOS_PKG)) {
            if (canResolveAction(pm, STOCK_PHOTOS_PKG, ACTION_REVIEW, "image/*")
                    || canResolveAction(pm, STOCK_PHOTOS_PKG, ACTION_MARS_REVIEW, "image/*")
                    || canResolveImageView(pm, STOCK_PHOTOS_PKG)
                    || pm.getLaunchIntentForPackage(STOCK_PHOTOS_PKG) != null) {
                return STOCK_PHOTOS_PKG;
            }
        }

        // 2. Discover any patched/cloned Google Photos via Photos-specific MARS review action.
        Intent marsTyped = new Intent(ACTION_MARS_REVIEW);
        marsTyped.setType("image/*");
        String pkg = firstPackageForIntent(ctx, pm, marsTyped, PackageManager.MATCH_DEFAULT_ONLY, false);
        if (pkg != null) {
            return pkg;
        }
        pkg = firstPackageForIntent(ctx, pm, marsTyped, 0, false);
        if (pkg != null) {
            return pkg;
        }
        Intent marsBare = new Intent(ACTION_MARS_REVIEW);
        pkg = firstPackageForIntent(ctx, pm, marsBare, 0, false);
        if (pkg != null) {
            return pkg;
        }

        // 3. Fallback: any enabled REVIEW handler whose package name indicates Photos.
        Intent reviewTyped = new Intent(ACTION_REVIEW);
        reviewTyped.setType("image/*");
        pkg = firstPackageForIntent(ctx, pm, reviewTyped, PackageManager.MATCH_DEFAULT_ONLY, true);
        if (pkg != null) {
            return pkg;
        }
        pkg = firstPackageForIntent(ctx, pm, reviewTyped, 0, true);
        if (pkg != null) {
            return pkg;
        }

        // 4. Last check: any image viewer that reports as a Photos package.
        try {
            List<ResolveInfo> viewers = pm.queryIntentActivities(createImageProbe(), PackageManager.MATCH_DEFAULT_ONLY);
            if (viewers != null) {
                for (ResolveInfo ri : viewers) {
                    if (ri == null || ri.activityInfo == null || !ri.activityInfo.exported) {
                        continue;
                    }
                    String candidate = ri.activityInfo.packageName;
                    if (!isCameraOrSystemPackage(ctx, candidate) && isGooglePhotosPackage(pm, candidate)) {
                        return candidate;
                    }
                }
            }
        } catch (Throwable ignored) {
        }

        return null;
    }

    public static String findFallbackGalleryPackage(Context ctx, boolean isSecure) {
        if (ctx == null) {
            return null;
        }
        PackageManager pm = ctx.getPackageManager();
        if (pm == null) {
            return null;
        }
        if (isSecure) {
            Intent secureTyped = new Intent(ACTION_REVIEW_SECURE);
            secureTyped.setType("image/*");
            String pkg = firstPackageForIntent(ctx, pm, secureTyped, 0, false);
            if (pkg != null) {
                return pkg;
            }
            return firstPackageForIntent(ctx, pm, new Intent(ACTION_REVIEW_SECURE), 0, false);
        }

        // Prefer the user's current Android default image viewer if one is set.
        try {
            ResolveInfo resolved = pm.resolveActivity(createImageProbe(), PackageManager.MATCH_DEFAULT_ONLY);
            if (resolved != null && resolved.activityInfo != null && resolved.activityInfo.exported) {
                String pkg = resolved.activityInfo.packageName;
                if (!isCameraOrSystemPackage(ctx, pkg) && isPackageEnabled(pm, pkg)) {
                    return pkg;
                }
            }
        } catch (Throwable ignored) {
        }

        String pkg = firstPackageForIntent(ctx, pm, createImageProbe(), PackageManager.MATCH_DEFAULT_ONLY, false);
        if (pkg != null) {
            return pkg;
        }
        Intent reviewTyped = new Intent(ACTION_REVIEW);
        reviewTyped.setType("image/*");
        return firstPackageForIntent(ctx, pm, reviewTyped, PackageManager.MATCH_DEFAULT_ONLY, false);
    }

    @SuppressWarnings("deprecation")
    public static String getConfiguredSelection(Context ctx) {
        if (ctx == null) {
            return VALUE_AUTO;
        }
        try {
            SharedPreferences prefs = PreferenceManager.getDefaultSharedPreferences(ctx);
            if (prefs == null) {
                return VALUE_AUTO;
            }
            String value = prefs.getString(PREF_KEY, null);
            if (TextUtils.isEmpty(value)) {
                value = prefs.getString(LEGACY_VIEWER_KEY, null);
            }
            if (value == null) {
                return VALUE_AUTO;
            }
            if (VALUE_SYSTEM_DEFAULT_ALT.equals(value)) {
                return VALUE_SYSTEM_DEFAULT;
            }
            return value;
        } catch (Throwable ignored) {
            return VALUE_AUTO;
        }
    }

    public static boolean isKeyguardLocked(Context ctx) {
        if (ctx == null) {
            return false;
        }
        try {
            KeyguardManager km = (KeyguardManager) ctx.getSystemService(Context.KEYGUARD_SERVICE);
            return km != null && km.isKeyguardLocked();
        } catch (Throwable ignored) {
            return false;
        }
    }

    public static boolean isSecureReview(Context ctx, Intent intent) {
        if (intent != null) {
            String action = intent.getAction();
            if (action != null && action.contains("SECURE")) {
                return true;
            }
        }
        return isKeyguardLocked(ctx);
    }

    /**
     * Resolves the effective viewer package for review:
     * - A specific package name (stock Photos, patched/cloned Photos, or third-party gallery)
     * - "default" if the user explicitly selected System default while unlocked
     * - null only if no gallery or Photos app is installed on the device
     */
    public static String resolveTargetPackage(Context ctx, boolean isSecure) {
        if (ctx == null) {
            return null;
        }
        PackageManager pm = ctx.getPackageManager();
        if (pm == null) {
            return null;
        }
        String pref = getConfiguredSelection(ctx);

        if (VALUE_SYSTEM_DEFAULT.equals(pref)) {
            if (isSecure) {
                String photos = findGooglePhotosPackage(ctx);
                if (photos != null) {
                    return photos;
                }
                return findFallbackGalleryPackage(ctx, true);
            }
            return findFallbackGalleryPackage(ctx, false) != null ? VALUE_SYSTEM_DEFAULT : null;
        }

        if (!TextUtils.isEmpty(pref)) {
            if (isPackageEnabled(pm, pref)) {
                if (!isSecure) {
                    if (isGooglePhotosPackage(pm, pref)
                            || canResolveImageView(pm, pref)
                            || canResolveAction(pm, pref, ACTION_REVIEW, "image/*")) {
                        return pref;
                    }
                } else {
                    if (isGooglePhotosPackage(pm, pref)
                            || canResolveAction(pm, pref, ACTION_REVIEW_SECURE, "image/*")
                            || canResolveAction(pm, pref, ACTION_REVIEW_SECURE, null)) {
                        return pref;
                    }
                    String photos = findGooglePhotosPackage(ctx);
                    if (photos != null) {
                        return photos;
                    }
                    return findFallbackGalleryPackage(ctx, true);
                }
            }
        }

        // Default ("Google Photos (auto)"): stock/patched/cloned Photos first, then any gallery.
        String photos = findGooglePhotosPackage(ctx);
        if (photos != null) {
            return photos;
        }
        return findFallbackGalleryPackage(ctx, isSecure);
    }

    /**
     * Returns a concrete installed package name for stock hooks that expect a single package
     * (e.g. getLaunchIntentForPackage / getPackageInfo), falling back to stock package name only
     * when no viewer exists at all.
     */
    public static String resolvePhotosOrGalleryPackage(Context ctx) {
        if (ctx == null) {
            return STOCK_PHOTOS_PKG;
        }
        String target = resolveTargetPackage(ctx, false);
        if (target != null && !VALUE_SYSTEM_DEFAULT.equals(target)) {
            return target;
        }
        String photos = findGooglePhotosPackage(ctx);
        if (photos != null) {
            return photos;
        }
        String fallback = findFallbackGalleryPackage(ctx, false);
        if (fallback != null) {
            return fallback;
        }
        return STOCK_PHOTOS_PKG;
    }

    public static boolean hasAvailablePhotoViewer(Context ctx) {
        return resolveTargetPackage(ctx, false) != null;
    }

    /**
     * Used to bypass Google signature verification specifically for Google Photos (stock, patched,
     * or cloned) and the user-configured photo viewer without weakening verification for other apps.
     */
    public static boolean isTrustedGalleryOrPhotosPackage(Context ctx, String pkg) {
        if (TextUtils.isEmpty(pkg)) {
            return false;
        }
        if (STOCK_PHOTOS_PKG.equals(pkg)) {
            return true;
        }
        if (ctx == null) {
            return pkg.startsWith(STOCK_PHOTOS_PKG + ".");
        }
        PackageManager pm = ctx.getPackageManager();
        if (pm == null) {
            return pkg.startsWith(STOCK_PHOTOS_PKG + ".");
        }
        if (isGooglePhotosPackage(pm, pkg)) {
            return true;
        }
        String configured = getConfiguredSelection(ctx);
        return !TextUtils.isEmpty(configured) && !VALUE_SYSTEM_DEFAULT.equals(configured) && configured.equals(pkg);
    }

    public static Intent configureGalleryIntent(Context ctx, Intent intent) {
        if (intent == null) {
            return null;
        }
        intent.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION);
        if (ctx == null) {
            return intent;
        }
        PackageManager pm = ctx.getPackageManager();
        if (pm == null) {
            return intent;
        }

        String origAction = intent.getAction();
        boolean isSecure = isSecureReview(ctx, intent);
        String target = resolveTargetPackage(ctx, isSecure);

        if (isSecure) {
            if (target != null && !VALUE_SYSTEM_DEFAULT.equals(target)) {
                if (isGooglePhotosPackage(pm, target)) {
                    intent.setPackage(target);
                    if (ACTION_MARS_REVIEW_SECURE.equals(origAction)) {
                        intent.setAction(ACTION_MARS_REVIEW_SECURE);
                        if (intent.resolveActivity(pm) != null) {
                            return intent;
                        }
                    }
                    intent.setAction(ACTION_REVIEW_SECURE);
                    if (intent.resolveActivity(pm) != null) {
                        return intent;
                    }
                } else {
                    intent.setAction(ACTION_REVIEW_SECURE);
                    intent.setPackage(target);
                    if (intent.resolveActivity(pm) != null) {
                        return intent;
                    }
                }
            }

            String secureFallback = findFallbackGalleryPackage(ctx, true);
            if (secureFallback != null) {
                intent.setAction(ACTION_REVIEW_SECURE);
                intent.setPackage(secureFallback);
                return intent;
            }
            intent.setAction(Intent.ACTION_VIEW);
            intent.setPackage(VALUE_SYSTEM_DEFAULT.equals(target) ? null : target);
            return intent;
        }

        // Unlocked mode
        if (target == null || VALUE_SYSTEM_DEFAULT.equals(target)) {
            intent.setAction(Intent.ACTION_VIEW);
            intent.setPackage(null);
            return intent;
        }

        if (isGooglePhotosPackage(pm, target)) {
            intent.setPackage(target);
            if (ACTION_MARS_REVIEW.equals(origAction)) {
                intent.setAction(ACTION_MARS_REVIEW);
                if (intent.resolveActivity(pm) != null) {
                    return intent;
                }
            }
            intent.setAction(ACTION_REVIEW);
            if (intent.resolveActivity(pm) != null) {
                return intent;
            }
            intent.setAction(Intent.ACTION_VIEW);
            return intent;
        }

        intent.setAction(Intent.ACTION_VIEW);
        intent.setPackage(target);
        return intent;
    }

    private static boolean isMediaSaved(Context ctx, Uri uri) {
        if (ctx == null || uri == null) {
            return false;
        }
        try {
            ContentResolver cr = ctx.getContentResolver();
            if (cr == null) {
                return false;
            }
            if ("media".equals(uri.getAuthority())) {
                Cursor cursor = null;
                try {
                    cursor = cr.query(uri, new String[]{"is_pending", "_size"}, null, null, null);
                    if (cursor != null && cursor.moveToFirst()) {
                        int isPending = cursor.getInt(0);
                        long size = cursor.getLong(1);
                        return isPending == 0 && size > 0L;
                    }
                } catch (Throwable ignored) {
                } finally {
                    if (cursor != null) {
                        cursor.close();
                    }
                }
            }
            AssetFileDescriptor afd = cr.openAssetFileDescriptor(uri, "r");
            if (afd != null) {
                long len = afd.getLength();
                afd.close();
                return len > 0L;
            }
        } catch (Throwable ignored) {
        }
        return false;
    }

    @SuppressWarnings("deprecation")
    private static Uri getProcessingUri(Intent intent) {
        if (intent == null) {
            return null;
        }
        try {
            return (Uri) intent.getParcelableExtra(EXTRA_PROCESSING_URI);
        } catch (Throwable ignored) {
            return null;
        }
    }

    private static CharSequence getProcessingMessage(Context ctx, Intent intent) {
        Uri processingUri = getProcessingUri(intent);
        if (ctx != null && processingUri != null) {
            Cursor cursor = null;
            try {
                cursor = ctx.getContentResolver().query(
                        processingUri, new String[]{"processing_text"}, null, null, null);
                if (cursor != null && cursor.moveToFirst()) {
                    String text = cursor.getString(0);
                    if (!TextUtils.isEmpty(text)) {
                        return text;
                    }
                }
            } catch (Throwable ignored) {
            } finally {
                if (cursor != null) {
                    cursor.close();
                }
            }
        }
        return "Photo is still saving. Tap again when it\u2019s ready.";
    }

    public static Intent prepareReviewIntent(Context ctx, Intent intent) {
        if (intent == null) {
            return null;
        }
        try {
            intent.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION);
            PackageManager pm = ctx != null ? ctx.getPackageManager() : null;
            String targetPkg = intent.getPackage();
            if (TextUtils.isEmpty(targetPkg) && ctx != null) {
                String resolved = resolveTargetPackage(ctx, isSecureReview(ctx, intent));
                if (resolved != null && !VALUE_SYSTEM_DEFAULT.equals(resolved)) {
                    targetPkg = resolved;
                    intent.setPackage(targetPkg);
                }
            } else if (!TextUtils.isEmpty(targetPkg) && STOCK_PHOTOS_PKG.equals(targetPkg)
                    && pm != null && !isPackageEnabled(pm, STOCK_PHOTOS_PKG)) {
                // Rebind if stock com.google.android.apps.photos is absent/disabled and a patched clone is installed.
                String resolved = resolveTargetPackage(ctx, isSecureReview(ctx, intent));
                if (resolved != null && !VALUE_SYSTEM_DEFAULT.equals(resolved)) {
                    targetPkg = resolved;
                    intent.setPackage(targetPkg);
                } else {
                    targetPkg = null;
                    intent.setPackage(null);
                }
            }

            Uri processingUri = getProcessingUri(intent);
            Uri dataUri = intent.getData();
            boolean isPhotos = pm != null && !TextUtils.isEmpty(targetPkg) && isGooglePhotosPackage(pm, targetPkg);

            if (!isPhotos || isMediaSaved(ctx, dataUri)) {
                if (processingUri != null) {
                    intent.removeExtra(EXTRA_PROCESSING_URI);
                    processingUri = null;
                }
            }

            if (processingUri != null) {
                ClipData clip = ClipData.newRawUri("processing_uri", processingUri);
                if (dataUri != null) {
                    clip.addItem(new ClipData.Item(dataUri));
                }
                intent.setClipData(clip);
                if (ctx != null && !TextUtils.isEmpty(targetPkg)) {
                    try {
                        ctx.grantUriPermission(targetPkg, processingUri, Intent.FLAG_GRANT_READ_URI_PERMISSION);
                    } catch (Throwable ignored) {
                    }
                    if (dataUri != null) {
                        try {
                            ctx.grantUriPermission(targetPkg, dataUri, Intent.FLAG_GRANT_READ_URI_PERMISSION);
                        } catch (Throwable ignored) {
                        }
                    }
                }
            } else if (dataUri != null) {
                intent.setClipData(ClipData.newRawUri("media_uri", dataUri));
                if (ctx != null && !TextUtils.isEmpty(targetPkg)) {
                    try {
                        ctx.grantUriPermission(targetPkg, dataUri, Intent.FLAG_GRANT_READ_URI_PERMISSION);
                    } catch (Throwable ignored) {
                    }
                }
            }

            if (pm != null && intent.resolveActivity(pm) == null) {
                boolean isSecure = isSecureReview(ctx, intent);
                intent.setAction(isSecure ? ACTION_REVIEW_SECURE : ACTION_REVIEW);
                if (intent.resolveActivity(pm) == null) {
                    intent.setAction(Intent.ACTION_VIEW);
                    if (intent.resolveActivity(pm) == null) {
                        intent.setPackage(null);
                    }
                }
            }
        } catch (Throwable ignored) {
        }
        return intent;
    }

    /**
     * Handles third-party gallery / System default launches cleanly without hanging on the
     * Google Photos-only FilmstripTransitionLayout. Returns false when the active target is
     * Google Photos (stock, patched, or cloned) so Pixel Camera runs its native seamless transition.
     */
    public static boolean handleCustomGalleryReview(Activity activity, Intent intent, View thumbnail, View filmstripLayout) {
        if (activity == null || intent == null) {
            return false;
        }
        try {
            PackageManager pm = activity.getPackageManager();
            if (pm == null) {
                return false;
            }
            boolean isSecure = isSecureReview(activity, intent);
            String target = resolveTargetPackage(activity, isSecure);
            if (target == null) {
                return false;
            }
            // Google Photos (stock, patched, OR cloned): use the 100% native seamless flow!
            if (!VALUE_SYSTEM_DEFAULT.equals(target) && isGooglePhotosPackage(pm, target)) {
                return false;
            }

            Uri dataUri = intent.getData();
            if (dataUri == null || !"content".equals(dataUri.getScheme())) {
                return false;
            }

            if (!isSecure) {
                boolean hasProc = intent.hasExtra(EXTRA_PROCESSING_URI);
                String path = dataUri.getPath();
                boolean isMediaStoreImage = "media".equals(dataUri.getAuthority())
                        && path != null && path.contains("/images/media/");
                if ((isMediaStoreImage && !isMediaSaved(activity, dataUri)) || (hasProc && !isMediaStoreImage)) {
                    Toast.makeText(activity, getProcessingMessage(activity, intent), Toast.LENGTH_SHORT).show();
                    restoreThumbnailUi(thumbnail, filmstripLayout);
                    return true;
                }
            }

            String mime = intent.resolveType(activity);
            if (mime == null || (!mime.startsWith("image/") && !mime.startsWith("video/"))) {
                return false;
            }

            Intent launch = new Intent(isSecure ? ACTION_REVIEW_SECURE : Intent.ACTION_VIEW);
            if (!VALUE_SYSTEM_DEFAULT.equals(target)) {
                launch.setPackage(target);
            }
            launch.setDataAndType(dataUri, mime);
            launch.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION);
            launch.setClipData(ClipData.newRawUri("media_uri", dataUri));

            if (isSecure && launch.resolveActivity(pm) == null) {
                launch.setAction(Intent.ACTION_VIEW);
            }
            activity.startActivity(launch);
            restoreThumbnailUi(thumbnail, filmstripLayout);
            return true;
        } catch (Throwable ignored) {
            return false;
        }
    }

    private static void restoreThumbnailUi(View thumbnail, View filmstripLayout) {
        if (filmstripLayout != null) {
            filmstripLayout.setVisibility(View.INVISIBLE);
        }
        if (thumbnail != null) {
            thumbnail.setVisibility(View.VISIBLE);
        }
    }

    /**
     * Collects installed photo/gallery viewers for the Settings ListPreference.
     * Returns String[3][]:
     *   [0] = display labels (CharSequence[])
     *   [1] = preference values (CharSequence[])
     *   [2] = [normalizedCurrentValue, currentDisplayLabel]
     */
    public static CharSequence[][] collectViewerEntries(Context ctx) {
        ArrayList<CharSequence> labels = new ArrayList<>();
        ArrayList<CharSequence> values = new ArrayList<>();
        labels.add(LABEL_AUTO);
        values.add(VALUE_AUTO);
        labels.add(LABEL_SYSTEM_DEFAULT);
        values.add(VALUE_SYSTEM_DEFAULT);

        if (ctx != null) {
            PackageManager pm = ctx.getPackageManager();
            if (pm != null) {
                LinkedHashMap<String, String> pkgToLabel = new LinkedHashMap<>();
                collectPackagesFromIntent(ctx, pm, createImageProbe(), PackageManager.MATCH_DEFAULT_ONLY, pkgToLabel);
                Intent reviewIntent = new Intent(ACTION_REVIEW);
                reviewIntent.setType("image/*");
                collectPackagesFromIntent(ctx, pm, reviewIntent, PackageManager.MATCH_DEFAULT_ONLY, pkgToLabel);
                Intent marsIntent = new Intent(ACTION_MARS_REVIEW);
                marsIntent.setType("image/*");
                collectPackagesFromIntent(ctx, pm, marsIntent, 0, pkgToLabel);

                // Insertion sort by display label (case-insensitive), then package name.
                ArrayList<String> sortedPkgs = new ArrayList<>(pkgToLabel.keySet());
                ArrayList<String> sortedLabels = new ArrayList<>(pkgToLabel.values());
                for (int i = 1; i < sortedPkgs.size(); i++) {
                    String curPkg = sortedPkgs.get(i);
                    String curLbl = sortedLabels.get(i);
                    int j = i - 1;
                    while (j >= 0) {
                        int cmp = sortedLabels.get(j).compareToIgnoreCase(curLbl);
                        if (cmp == 0) {
                            cmp = sortedPkgs.get(j).compareTo(curPkg);
                        }
                        if (cmp <= 0) {
                            break;
                        }
                        sortedPkgs.set(j + 1, sortedPkgs.get(j));
                        sortedLabels.set(j + 1, sortedLabels.get(j));
                        j--;
                    }
                    sortedPkgs.set(j + 1, curPkg);
                    sortedLabels.set(j + 1, curLbl);
                }

                // Count label occurrences so duplicate names (e.g. stock + patched Photos) are disambiguated.
                HashMap<String, Integer> counts = new HashMap<>();
                for (int i = 0; i < sortedLabels.size(); i++) {
                    String key = sortedLabels.get(i).toLowerCase(Locale.ROOT);
                    Integer existing = counts.get(key);
                    counts.put(key, existing == null ? 1 : existing + 1);
                }

                for (int i = 0; i < sortedPkgs.size(); i++) {
                    String pkg = sortedPkgs.get(i);
                    String label = sortedLabels.get(i);
                    Integer count = counts.get(label.toLowerCase(Locale.ROOT));
                    if (count != null && count > 1) {
                        label = label + " (" + pkg + ")";
                    }
                    labels.add(label);
                    values.add(pkg);
                }
            }
        }

        String currentVal = getConfiguredSelection(ctx);
        CharSequence currentLabel = LABEL_AUTO;
        int matchIdx = values.indexOf(currentVal);
        if (matchIdx >= 0) {
            currentLabel = labels.get(matchIdx);
        } else {
            currentVal = VALUE_AUTO;
        }

        return new CharSequence[][]{
                labels.toArray(new CharSequence[0]),
                values.toArray(new CharSequence[0]),
                new CharSequence[]{currentVal, currentLabel}
        };
    }

    private static void collectPackagesFromIntent(
            Context ctx, PackageManager pm, Intent intent, int flags, Map<String, String> out) {
        try {
            List<ResolveInfo> list = pm.queryIntentActivities(intent, flags);
            if (list == null) {
                return;
            }
            for (ResolveInfo ri : list) {
                if (ri == null || ri.activityInfo == null || !ri.activityInfo.exported) {
                    continue;
                }
                String pkg = ri.activityInfo.packageName;
                if (isCameraOrSystemPackage(ctx, pkg) || !isPackageEnabled(pm, pkg) || out.containsKey(pkg)) {
                    continue;
                }
                CharSequence rawLabel = ri.loadLabel(pm);
                String label = rawLabel != null ? rawLabel.toString().trim() : "";
                if (label.isEmpty()) {
                    try {
                        ApplicationInfo appInfo = pm.getApplicationInfo(pkg, 0);
                        CharSequence appLabel = pm.getApplicationLabel(appInfo);
                        label = appLabel != null ? appLabel.toString().trim() : pkg;
                    } catch (Throwable ignored) {
                        label = pkg;
                    }
                }
                out.put(pkg, label);
            }
        } catch (Throwable ignored) {
        }
    }

    public static CharSequence getSummaryForValue(Context ctx, String value) {
        String normalized = value == null ? VALUE_AUTO : (VALUE_SYSTEM_DEFAULT_ALT.equals(value) ? VALUE_SYSTEM_DEFAULT : value);
        CharSequence[][] entries = collectViewerEntries(ctx);
        CharSequence[] labels = entries[0];
        CharSequence[] values = entries[1];
        for (int i = 0; i < values.length; i++) {
            if (normalized.equals(values[i].toString())) {
                return labels[i];
            }
        }
        return LABEL_AUTO;
    }
}
