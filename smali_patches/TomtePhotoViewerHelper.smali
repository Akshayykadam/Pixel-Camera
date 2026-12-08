.class public final Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;
.super Ljava/lang/Object;
.source "TomtePhotoViewerHelper.java"


# static fields
.field private static final ACTION_MARS_REVIEW:Ljava/lang/String; = "com.google.android.apps.photos.mars.api.ACTION_REVIEW"

.field private static final ACTION_MARS_REVIEW_SECURE:Ljava/lang/String; = "com.google.android.apps.photos.mars.api.ACTION_REVIEW_SECURE"

.field private static final ACTION_REVIEW:Ljava/lang/String; = "android.provider.action.REVIEW"

.field private static final ACTION_REVIEW_SECURE:Ljava/lang/String; = "android.provider.action.REVIEW_SECURE"

.field private static final EXTRA_PROCESSING_URI:Ljava/lang/String; = "processing_uri_intent_extra"

.field private static final LABEL_AUTO:Ljava/lang/String; = "Google Photos (auto)"

.field private static final LABEL_SYSTEM_DEFAULT:Ljava/lang/String; = "System default"

.field public static final LEGACY_VIEWER_KEY:Ljava/lang/String; = "pref_camera_photo_viewer"

.field public static final PREF_KEY:Ljava/lang/String; = "pref_gallery_package_key"

.field public static final STOCK_PHOTOS_PKG:Ljava/lang/String; = "com.google.android.apps.photos"

.field public static final VALUE_AUTO:Ljava/lang/String; = ""

.field public static final VALUE_SYSTEM_DEFAULT:Ljava/lang/String; = "default"

.field private static final VALUE_SYSTEM_DEFAULT_ALT:Ljava/lang/String; = "__system_default__"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static canResolveAction(Landroid/content/pm/PackageManager;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6

    .line 88
    const/4 v0, 0x0

    if-eqz p0, :cond_27

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_27

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_10

    goto :goto_27

    .line 92
    :cond_10
    :try_start_10
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 93
    invoke-virtual {v1, p1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 94
    if-eqz p3, :cond_1d

    .line 95
    invoke-virtual {v1, p3}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 97
    :cond_1d
    invoke-virtual {v1, p0}, Landroid/content/Intent;->resolveActivity(Landroid/content/pm/PackageManager;)Landroid/content/ComponentName;

    move-result-object p0
    :try_end_21
    .catchall {:try_start_10 .. :try_end_21} :catchall_25

    if-eqz p0, :cond_24

    const/4 v0, 0x1

    :cond_24
    return v0

    .line 98
    :catchall_25
    move-exception p0

    .line 99
    return v0

    .line 89
    :cond_27
    :goto_27
    return v0
.end method

.method private static canResolveImageView(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z
    .registers 4

    .line 104
    const/4 v0, 0x0

    if-eqz p0, :cond_1b

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_a

    goto :goto_1b

    .line 108
    :cond_a
    :try_start_a
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->createImageProbe()Landroid/content/Intent;

    move-result-object v1

    .line 109
    invoke-virtual {v1, p1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 110
    invoke-virtual {v1, p0}, Landroid/content/Intent;->resolveActivity(Landroid/content/pm/PackageManager;)Landroid/content/ComponentName;

    move-result-object p0
    :try_end_15
    .catchall {:try_start_a .. :try_end_15} :catchall_19

    if-eqz p0, :cond_18

    const/4 v0, 0x1

    :cond_18
    return v0

    .line 111
    :catchall_19
    move-exception p0

    .line 112
    return v0

    .line 105
    :cond_1b
    :goto_1b
    return v0
.end method

.method private static collectPackagesFromIntent(Landroid/content/Context;Landroid/content/pm/PackageManager;Landroid/content/Intent;ILjava/util/Map;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/content/pm/PackageManager;",
            "Landroid/content/Intent;",
            "I",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 834
    :try_start_0
    invoke-virtual {p1, p2, p3}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object p2

    .line 835
    if-nez p2, :cond_7

    .line 836
    return-void

    .line 838
    :cond_7
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_b
    :goto_b
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_6e

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/content/pm/ResolveInfo;

    .line 839
    if-eqz p3, :cond_b

    iget-object v0, p3, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    if-eqz v0, :cond_b

    iget-object v0, p3, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-boolean v0, v0, Landroid/content/pm/ActivityInfo;->exported:Z

    if-nez v0, :cond_24

    .line 840
    goto :goto_b

    .line 842
    :cond_24
    iget-object v0, p3, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v0, v0, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    .line 843
    invoke-static {p0, v0}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->isCameraOrSystemPackage(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_b

    invoke-static {p1, v0}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->isPackageEnabled(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_b

    invoke-interface {p4, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3b

    .line 844
    goto :goto_b

    .line 846
    :cond_3b
    invoke-virtual {p3, p1}, Landroid/content/pm/ResolveInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object p3

    .line 847
    if-eqz p3, :cond_4a

    invoke-interface {p3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p3

    goto :goto_4c

    :cond_4a
    const-string p3, ""

    .line 848
    :goto_4c
    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result v1
    :try_end_50
    .catchall {:try_start_0 .. :try_end_50} :catchall_6f

    if-eqz v1, :cond_6a

    .line 850
    const/4 p3, 0x0

    :try_start_53
    invoke-virtual {p1, v0, p3}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p3

    .line 851
    invoke-virtual {p1, p3}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object p3

    .line 852
    if-eqz p3, :cond_66

    invoke-interface {p3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p3
    :try_end_65
    .catchall {:try_start_53 .. :try_end_65} :catchall_68

    goto :goto_67

    :cond_66
    move-object p3, v0

    .line 855
    :goto_67
    goto :goto_6a

    .line 853
    :catchall_68
    move-exception p3

    .line 854
    move-object p3, v0

    .line 857
    :cond_6a
    :goto_6a
    :try_start_6a
    invoke-interface {p4, v0, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_6d
    .catchall {:try_start_6a .. :try_end_6d} :catchall_6f

    .line 858
    goto :goto_b

    .line 860
    :cond_6e
    goto :goto_70

    .line 859
    :catchall_6f
    move-exception p0

    .line 861
    :goto_70
    return-void
.end method

.method public static collectViewerEntries(Landroid/content/Context;)[[Ljava/lang/CharSequence;
    .registers 15

    .line 752
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 753
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 754
    const-string v2, "Google Photos (auto)"

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 755
    const-string v3, ""

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 756
    const-string v4, "System default"

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 757
    const-string v4, "default"

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 759
    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz p0, :cond_134

    .line 760
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v6

    .line 761
    if-eqz v6, :cond_134

    .line 762
    new-instance v7, Ljava/util/LinkedHashMap;

    invoke-direct {v7}, Ljava/util/LinkedHashMap;-><init>()V

    .line 763
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->createImageProbe()Landroid/content/Intent;

    move-result-object v8

    const/high16 v9, 0x10000

    invoke-static {p0, v6, v8, v9, v7}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->collectPackagesFromIntent(Landroid/content/Context;Landroid/content/pm/PackageManager;Landroid/content/Intent;ILjava/util/Map;)V

    .line 764
    new-instance v8, Landroid/content/Intent;

    const-string v10, "android.provider.action.REVIEW"

    invoke-direct {v8, v10}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 765
    const-string v10, "image/*"

    invoke-virtual {v8, v10}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 766
    invoke-static {p0, v6, v8, v9, v7}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->collectPackagesFromIntent(Landroid/content/Context;Landroid/content/pm/PackageManager;Landroid/content/Intent;ILjava/util/Map;)V

    .line 767
    new-instance v8, Landroid/content/Intent;

    const-string v9, "com.google.android.apps.photos.mars.api.ACTION_REVIEW"

    invoke-direct {v8, v9}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 768
    invoke-virtual {v8, v10}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 769
    invoke-static {p0, v6, v8, v4, v7}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->collectPackagesFromIntent(Landroid/content/Context;Landroid/content/pm/PackageManager;Landroid/content/Intent;ILjava/util/Map;)V

    .line 772
    new-instance v6, Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v8

    invoke-direct {v6, v8}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 773
    new-instance v8, Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v7

    invoke-direct {v8, v7}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 774
    move v7, v5

    :goto_65
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v9

    if-ge v7, v9, :cond_b6

    .line 775
    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 776
    invoke-virtual {v8, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    .line 777
    add-int/lit8 v11, v7, -0x1

    .line 778
    :goto_79
    if-ltz v11, :cond_ab

    .line 779
    invoke-virtual {v8, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    invoke-virtual {v12, v10}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v12

    .line 780
    if-nez v12, :cond_91

    .line 781
    invoke-virtual {v6, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    invoke-virtual {v12, v9}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v12

    .line 783
    :cond_91
    if-gtz v12, :cond_94

    .line 784
    goto :goto_ab

    .line 786
    :cond_94
    add-int/lit8 v12, v11, 0x1

    invoke-virtual {v6, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    invoke-virtual {v6, v12, v13}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 787
    invoke-virtual {v8, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    invoke-virtual {v8, v12, v13}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 788
    add-int/lit8 v11, v11, -0x1

    .line 789
    goto :goto_79

    .line 790
    :cond_ab
    :goto_ab
    add-int/lit8 v11, v11, 0x1

    invoke-virtual {v6, v11, v9}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 791
    invoke-virtual {v8, v11, v10}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 774
    add-int/lit8 v7, v7, 0x1

    goto :goto_65

    .line 795
    :cond_b6
    new-instance v7, Ljava/util/HashMap;

    invoke-direct {v7}, Ljava/util/HashMap;-><init>()V

    .line 796
    move v9, v4

    :goto_bc
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v10

    if-ge v9, v10, :cond_e7

    .line 797
    invoke-virtual {v8, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    sget-object v11, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v10, v11}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v10

    .line 798
    invoke-virtual {v7, v10}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Integer;

    .line 799
    if-nez v11, :cond_d8

    move v11, v5

    goto :goto_dd

    :cond_d8
    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v11

    add-int/2addr v11, v5

    :goto_dd
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v7, v10, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 796
    add-int/lit8 v9, v9, 0x1

    goto :goto_bc

    .line 802
    :cond_e7
    move v9, v4

    :goto_e8
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v10

    if-ge v9, v10, :cond_134

    .line 803
    invoke-virtual {v6, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    .line 804
    invoke-virtual {v8, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    .line 805
    sget-object v12, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v11, v12}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v7, v12}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Integer;

    .line 806
    if-eqz v12, :cond_12b

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    if-le v12, v5, :cond_12b

    .line 807
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, " ("

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, ")"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 809
    :cond_12b
    invoke-virtual {v0, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 810
    invoke-virtual {v1, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 802
    add-int/lit8 v9, v9, 0x1

    goto :goto_e8

    .line 815
    :cond_134
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->getConfiguredSelection(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 816
    nop

    .line 817
    invoke-virtual {v1, p0}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v6

    .line 818
    if-ltz v6, :cond_147

    .line 819
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    move-object v3, p0

    goto :goto_148

    .line 821
    :cond_147
    nop

    .line 824
    :goto_148
    new-array p0, v4, [Ljava/lang/CharSequence;

    .line 825
    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/CharSequence;

    new-array v0, v4, [Ljava/lang/CharSequence;

    .line 826
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/CharSequence;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/CharSequence;

    aput-object v3, v1, v4

    aput-object v2, v1, v5

    filled-new-array {p0, v0, v1}, [[Ljava/lang/CharSequence;

    move-result-object p0

    .line 824
    return-object p0
.end method

.method public static configureGalleryIntent(Landroid/content/Context;Landroid/content/Intent;)Landroid/content/Intent;
    .registers 11

    .line 440
    const/4 v0, 0x0

    if-nez p1, :cond_4

    .line 441
    return-object v0

    .line 443
    :cond_4
    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 444
    if-nez p0, :cond_b

    .line 445
    return-object p1

    .line 447
    :cond_b
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    .line 448
    if-nez v2, :cond_12

    .line 449
    return-object p1

    .line 452
    :cond_12
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v3

    .line 453
    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->isSecureReview(Landroid/content/Context;Landroid/content/Intent;)Z

    move-result v4

    .line 454
    invoke-static {p0, v4}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->resolveTargetPackage(Landroid/content/Context;Z)Ljava/lang/String;

    move-result-object v5

    .line 456
    const-string v6, "default"

    const-string v7, "android.intent.action.VIEW"

    if-eqz v4, :cond_7c

    .line 457
    const-string v4, "android.provider.action.REVIEW_SECURE"

    if-eqz v5, :cond_60

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_60

    .line 458
    invoke-static {v2, v5}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->isGooglePhotosPackage(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_53

    .line 459
    invoke-virtual {p1, v5}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 460
    const-string v8, "com.google.android.apps.photos.mars.api.ACTION_REVIEW_SECURE"

    invoke-virtual {v8, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_49

    .line 461
    invoke-virtual {p1, v8}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 462
    invoke-virtual {p1, v2}, Landroid/content/Intent;->resolveActivity(Landroid/content/pm/PackageManager;)Landroid/content/ComponentName;

    move-result-object v3

    if-eqz v3, :cond_49

    .line 463
    return-object p1

    .line 466
    :cond_49
    invoke-virtual {p1, v4}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 467
    invoke-virtual {p1, v2}, Landroid/content/Intent;->resolveActivity(Landroid/content/pm/PackageManager;)Landroid/content/ComponentName;

    move-result-object v2

    if-eqz v2, :cond_60

    .line 468
    return-object p1

    .line 471
    :cond_53
    invoke-virtual {p1, v4}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 472
    invoke-virtual {p1, v5}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 473
    invoke-virtual {p1, v2}, Landroid/content/Intent;->resolveActivity(Landroid/content/pm/PackageManager;)Landroid/content/ComponentName;

    move-result-object v2

    if-eqz v2, :cond_60

    .line 474
    return-object p1

    .line 479
    :cond_60
    invoke-static {p0, v1}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->findFallbackGalleryPackage(Landroid/content/Context;Z)Ljava/lang/String;

    move-result-object p0

    .line 480
    if-eqz p0, :cond_6d

    .line 481
    invoke-virtual {p1, v4}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 482
    invoke-virtual {p1, p0}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 483
    return-object p1

    .line 485
    :cond_6d
    invoke-virtual {p1, v7}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 486
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_77

    goto :goto_78

    :cond_77
    move-object v0, v5

    :goto_78
    invoke-virtual {p1, v0}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 487
    return-object p1

    .line 491
    :cond_7c
    if-eqz v5, :cond_b7

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_85

    goto :goto_b7

    .line 497
    :cond_85
    invoke-static {v2, v5}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->isGooglePhotosPackage(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_b0

    .line 498
    invoke-virtual {p1, v5}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 499
    const-string p0, "com.google.android.apps.photos.mars.api.ACTION_REVIEW"

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a0

    .line 500
    invoke-virtual {p1, p0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 501
    invoke-virtual {p1, v2}, Landroid/content/Intent;->resolveActivity(Landroid/content/pm/PackageManager;)Landroid/content/ComponentName;

    move-result-object p0

    if-eqz p0, :cond_a0

    .line 502
    return-object p1

    .line 505
    :cond_a0
    const-string p0, "android.provider.action.REVIEW"

    invoke-virtual {p1, p0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 506
    invoke-virtual {p1, v2}, Landroid/content/Intent;->resolveActivity(Landroid/content/pm/PackageManager;)Landroid/content/ComponentName;

    move-result-object p0

    if-eqz p0, :cond_ac

    .line 507
    return-object p1

    .line 509
    :cond_ac
    invoke-virtual {p1, v7}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 510
    return-object p1

    .line 513
    :cond_b0
    invoke-virtual {p1, v7}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 514
    invoke-virtual {p1, v5}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 515
    return-object p1

    .line 492
    :cond_b7
    :goto_b7
    invoke-virtual {p1, v7}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 493
    invoke-virtual {p1, v0}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 494
    return-object p1
.end method

.method private static createImageProbe()Landroid/content/Intent;
    .registers 3

    .line 54
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 55
    const-string v1, "content://media/external/images/media/0"

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const-string v2, "image/jpeg"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    .line 56
    return-object v0
.end method

.method public static findFallbackGalleryPackage(Landroid/content/Context;Z)Ljava/lang/String;
    .registers 7

    .line 242
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 243
    return-object v0

    .line 245
    :cond_4
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 246
    if-nez v1, :cond_b

    .line 247
    return-object v0

    .line 249
    :cond_b
    const-string v0, "image/*"

    const/4 v2, 0x0

    if-eqz p1, :cond_2b

    .line 250
    new-instance p1, Landroid/content/Intent;

    const-string v3, "android.provider.action.REVIEW_SECURE"

    invoke-direct {p1, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 251
    invoke-virtual {p1, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 252
    invoke-static {p0, v1, p1, v2, v2}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->firstPackageForIntent(Landroid/content/Context;Landroid/content/pm/PackageManager;Landroid/content/Intent;IZ)Ljava/lang/String;

    move-result-object p1

    .line 253
    if-eqz p1, :cond_21

    .line 254
    return-object p1

    .line 256
    :cond_21
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-static {p0, v1, p1, v2, v2}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->firstPackageForIntent(Landroid/content/Context;Landroid/content/pm/PackageManager;Landroid/content/Intent;IZ)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 261
    :cond_2b
    const/high16 p1, 0x10000

    :try_start_2d
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->createImageProbe()Landroid/content/Intent;

    move-result-object v3

    invoke-virtual {v1, v3, p1}, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;

    move-result-object v3

    .line 262
    if-eqz v3, :cond_52

    iget-object v4, v3, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    if-eqz v4, :cond_52

    iget-object v4, v3, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-boolean v4, v4, Landroid/content/pm/ActivityInfo;->exported:Z

    if-eqz v4, :cond_52

    .line 263
    iget-object v3, v3, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v3, v3, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    .line 264
    invoke-static {p0, v3}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->isCameraOrSystemPackage(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_52

    invoke-static {v1, v3}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->isPackageEnabled(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z

    move-result v4
    :try_end_4f
    .catchall {:try_start_2d .. :try_end_4f} :catchall_53

    if-eqz v4, :cond_52

    .line 265
    return-object v3

    .line 269
    :cond_52
    goto :goto_54

    .line 268
    :catchall_53
    move-exception v3

    .line 271
    :goto_54
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->createImageProbe()Landroid/content/Intent;

    move-result-object v3

    invoke-static {p0, v1, v3, p1, v2}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->firstPackageForIntent(Landroid/content/Context;Landroid/content/pm/PackageManager;Landroid/content/Intent;IZ)Ljava/lang/String;

    move-result-object v3

    .line 272
    if-eqz v3, :cond_5f

    .line 273
    return-object v3

    .line 275
    :cond_5f
    new-instance v3, Landroid/content/Intent;

    const-string v4, "android.provider.action.REVIEW"

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 276
    invoke-virtual {v3, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 277
    invoke-static {p0, v1, v3, p1, v2}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->firstPackageForIntent(Landroid/content/Context;Landroid/content/pm/PackageManager;Landroid/content/Intent;IZ)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static findGooglePhotosPackage(Landroid/content/Context;)Ljava/lang/String;
    .registers 10

    .line 174
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 175
    return-object v0

    .line 177
    :cond_4
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 178
    if-nez v1, :cond_b

    .line 179
    return-object v0

    .line 183
    :cond_b
    const-string v2, "com.google.android.apps.photos"

    invoke-static {v1, v2}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->isPackageEnabled(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z

    move-result v3

    const-string v4, "android.provider.action.REVIEW"

    const-string v5, "com.google.android.apps.photos.mars.api.ACTION_REVIEW"

    const-string v6, "image/*"

    if-eqz v3, :cond_32

    .line 184
    invoke-static {v1, v2, v4, v6}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->canResolveAction(Landroid/content/pm/PackageManager;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_31

    .line 185
    invoke-static {v1, v2, v5, v6}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->canResolveAction(Landroid/content/pm/PackageManager;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_31

    .line 186
    invoke-static {v1, v2}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->canResolveImageView(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_31

    .line 187
    invoke-virtual {v1, v2}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v3

    if-eqz v3, :cond_32

    .line 188
    :cond_31
    return-object v2

    .line 193
    :cond_32
    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 194
    invoke-virtual {v2, v6}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 195
    const/high16 v3, 0x10000

    const/4 v7, 0x0

    invoke-static {p0, v1, v2, v3, v7}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->firstPackageForIntent(Landroid/content/Context;Landroid/content/pm/PackageManager;Landroid/content/Intent;IZ)Ljava/lang/String;

    move-result-object v8

    .line 196
    if-eqz v8, :cond_44

    .line 197
    return-object v8

    .line 199
    :cond_44
    invoke-static {p0, v1, v2, v7, v7}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->firstPackageForIntent(Landroid/content/Context;Landroid/content/pm/PackageManager;Landroid/content/Intent;IZ)Ljava/lang/String;

    move-result-object v2

    .line 200
    if-eqz v2, :cond_4b

    .line 201
    return-object v2

    .line 203
    :cond_4b
    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 204
    invoke-static {p0, v1, v2, v7, v7}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->firstPackageForIntent(Landroid/content/Context;Landroid/content/pm/PackageManager;Landroid/content/Intent;IZ)Ljava/lang/String;

    move-result-object v2

    .line 205
    if-eqz v2, :cond_57

    .line 206
    return-object v2

    .line 210
    :cond_57
    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 211
    invoke-virtual {v2, v6}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 212
    const/4 v4, 0x1

    invoke-static {p0, v1, v2, v3, v4}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->firstPackageForIntent(Landroid/content/Context;Landroid/content/pm/PackageManager;Landroid/content/Intent;IZ)Ljava/lang/String;

    move-result-object v5

    .line 213
    if-eqz v5, :cond_67

    .line 214
    return-object v5

    .line 216
    :cond_67
    invoke-static {p0, v1, v2, v7, v4}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->firstPackageForIntent(Landroid/content/Context;Landroid/content/pm/PackageManager;Landroid/content/Intent;IZ)Ljava/lang/String;

    move-result-object v2

    .line 217
    if-eqz v2, :cond_6e

    .line 218
    return-object v2

    .line 223
    :cond_6e
    :try_start_6e
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->createImageProbe()Landroid/content/Intent;

    move-result-object v2

    invoke-virtual {v1, v2, v3}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v2

    .line 224
    if-eqz v2, :cond_a7

    .line 225
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_7c
    :goto_7c
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_a7

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/pm/ResolveInfo;

    .line 226
    if-eqz v3, :cond_7c

    iget-object v4, v3, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    if-eqz v4, :cond_7c

    iget-object v4, v3, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-boolean v4, v4, Landroid/content/pm/ActivityInfo;->exported:Z

    if-nez v4, :cond_95

    .line 227
    goto :goto_7c

    .line 229
    :cond_95
    iget-object v3, v3, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v3, v3, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    .line 230
    invoke-static {p0, v3}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->isCameraOrSystemPackage(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_a6

    invoke-static {v1, v3}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->isGooglePhotosPackage(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z

    move-result v4
    :try_end_a3
    .catchall {:try_start_6e .. :try_end_a3} :catchall_a8

    if-eqz v4, :cond_a6

    .line 231
    return-object v3

    .line 233
    :cond_a6
    goto :goto_7c

    .line 236
    :cond_a7
    goto :goto_a9

    .line 235
    :catchall_a8
    move-exception p0

    .line 238
    :goto_a9
    return-object v0
.end method

.method private static firstPackageForIntent(Landroid/content/Context;Landroid/content/pm/PackageManager;Landroid/content/Intent;IZ)Ljava/lang/String;
    .registers 8

    .line 144
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p1, p2, p3}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object p2

    .line 145
    if-nez p2, :cond_8

    .line 146
    return-object v0

    .line 148
    :cond_8
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_c
    :goto_c
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_4f

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/content/pm/ResolveInfo;

    .line 149
    if-eqz p3, :cond_c

    iget-object v1, p3, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    if-nez v1, :cond_1f

    .line 150
    goto :goto_c

    .line 152
    :cond_1f
    iget-object p3, p3, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    .line 153
    iget-boolean v1, p3, Landroid/content/pm/ActivityInfo;->exported:Z

    if-eqz v1, :cond_c

    iget-object v1, p3, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2e

    .line 154
    goto :goto_c

    .line 156
    :cond_2e
    iget-object p3, p3, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    .line 157
    invoke-static {p0, p3}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->isCameraOrSystemPackage(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_c

    invoke-static {p1, p3}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->isPackageEnabled(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3d

    .line 158
    goto :goto_c

    .line 160
    :cond_3d
    if-eqz p4, :cond_4e

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p3, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "photos"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1
    :try_end_4b
    .catchall {:try_start_1 .. :try_end_4b} :catchall_50

    if-nez v1, :cond_4e

    .line 161
    goto :goto_c

    .line 163
    :cond_4e
    return-object p3

    .line 166
    :cond_4f
    goto :goto_51

    .line 165
    :catchall_50
    move-exception p0

    .line 167
    :goto_51
    return-object v0
.end method

.method public static getConfiguredSelection(Landroid/content/Context;)Ljava/lang/String;
    .registers 5

    .line 282
    const-string v0, ""

    if-nez p0, :cond_5

    .line 283
    return-object v0

    .line 286
    :cond_5
    :try_start_5
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 287
    if-nez p0, :cond_c

    .line 288
    return-object v0

    .line 290
    :cond_c
    const-string v1, "pref_gallery_package_key"

    const/4 v2, 0x0

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 291
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1f

    .line 292
    const-string v1, "pref_camera_photo_viewer"

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 294
    :cond_1f
    if-nez v1, :cond_22

    .line 295
    return-object v0

    .line 297
    :cond_22
    const-string p0, "__system_default__"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2d

    .line 298
    const-string p0, "default"
    :try_end_2c
    .catchall {:try_start_5 .. :try_end_2c} :catchall_2e

    return-object p0

    .line 300
    :cond_2d
    return-object v1

    .line 301
    :catchall_2e
    move-exception p0

    .line 302
    return-object v0
.end method

.method private static getProcessingMessage(Landroid/content/Context;Landroid/content/Intent;)Ljava/lang/CharSequence;
    .registers 8

    .line 567
    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->getProcessingUri(Landroid/content/Intent;)Landroid/net/Uri;

    move-result-object v1

    .line 568
    if-eqz p0, :cond_3e

    if-eqz v1, :cond_3e

    .line 569
    nop

    .line 571
    const/4 p1, 0x0

    :try_start_a
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string p0, "processing_text"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v3, 0x0

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    .line 573
    if-eqz p1, :cond_35

    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p0

    if-eqz p0, :cond_35

    .line 574
    const/4 p0, 0x0

    invoke-interface {p1, p0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p0

    .line 575
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0
    :try_end_2c
    .catchall {:try_start_a .. :try_end_2c} :catchall_38

    if-nez v0, :cond_35

    .line 576
    nop

    .line 581
    if-eqz p1, :cond_34

    .line 582
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 576
    :cond_34
    return-object p0

    .line 581
    :cond_35
    if-eqz p1, :cond_3e

    .line 582
    goto :goto_3b

    .line 579
    :catchall_38
    move-exception p0

    .line 581
    if-eqz p1, :cond_3e

    .line 582
    :goto_3b
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 586
    :cond_3e
    const-string p0, "Photo is still saving. Tap again when it\u2019s ready."

    return-object p0
.end method

.method private static getProcessingUri(Landroid/content/Intent;)Landroid/net/Uri;
    .registers 3

    .line 556
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 557
    return-object v0

    .line 560
    :cond_4
    :try_start_4
    const-string v1, "processing_uri_intent_extra"

    invoke-virtual {p0, v1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p0

    check-cast p0, Landroid/net/Uri;
    :try_end_c
    .catchall {:try_start_4 .. :try_end_c} :catchall_d

    return-object p0

    .line 561
    :catchall_d
    move-exception p0

    .line 562
    return-object v0
.end method

.method public static getSummaryForValue(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/CharSequence;
    .registers 5

    .line 864
    if-nez p1, :cond_5

    const-string p1, ""

    goto :goto_f

    :cond_5
    const-string v0, "__system_default__"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    const-string p1, "default"

    .line 865
    :cond_f
    :goto_f
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->collectViewerEntries(Landroid/content/Context;)[[Ljava/lang/CharSequence;

    move-result-object p0

    .line 866
    const/4 v0, 0x0

    aget-object v1, p0, v0

    .line 867
    const/4 v2, 0x1

    aget-object p0, p0, v2

    .line 868
    nop

    :goto_1a
    array-length v2, p0

    if-ge v0, v2, :cond_2f

    .line 869
    aget-object v2, p0, v0

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2c

    .line 870
    aget-object p0, v1, v0

    return-object p0

    .line 868
    :cond_2c
    add-int/lit8 v0, v0, 0x1

    goto :goto_1a

    .line 873
    :cond_2f
    const-string p0, "Google Photos (auto)"

    return-object p0
.end method

.method public static handleCustomGalleryReview(Landroid/app/Activity;Landroid/content/Intent;Landroid/view/View;Landroid/view/View;)Z
    .registers 15

    .line 676
    const-string v0, "default"

    const/4 v1, 0x0

    if-eqz p0, :cond_cf

    if-nez p1, :cond_9

    goto/16 :goto_cf

    .line 680
    :cond_9
    :try_start_9
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    .line 681
    if-nez v2, :cond_10

    .line 682
    return v1

    .line 684
    :cond_10
    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->isSecureReview(Landroid/content/Context;Landroid/content/Intent;)Z

    move-result v3

    .line 685
    invoke-static {p0, v3}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->resolveTargetPackage(Landroid/content/Context;Z)Ljava/lang/String;

    move-result-object v4

    .line 686
    if-nez v4, :cond_1b

    .line 687
    return v1

    .line 690
    :cond_1b
    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_28

    invoke-static {v2, v4}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->isGooglePhotosPackage(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_28

    .line 691
    return v1

    .line 694
    :cond_28
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v5

    .line 695
    if-eqz v5, :cond_cc

    const-string v6, "content"

    invoke-virtual {v5}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3c

    goto/16 :goto_cc

    .line 699
    :cond_3c
    const/4 v6, 0x1

    if-nez v3, :cond_7d

    .line 700
    const-string v7, "processing_uri_intent_extra"

    invoke-virtual {p1, v7}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v7

    .line 701
    invoke-virtual {v5}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v8

    .line 702
    const-string v9, "media"

    invoke-virtual {v5}, Landroid/net/Uri;->getAuthority()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_61

    if-eqz v8, :cond_61

    const-string v9, "/images/media/"

    .line 703
    invoke-virtual {v8, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_61

    move v8, v6

    goto :goto_62

    :cond_61
    move v8, v1

    .line 704
    :goto_62
    if-eqz v8, :cond_6a

    invoke-static {p0, v5}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->isMediaSaved(Landroid/content/Context;Landroid/net/Uri;)Z

    move-result v9

    if-eqz v9, :cond_6e

    :cond_6a
    if-eqz v7, :cond_7d

    if-nez v8, :cond_7d

    .line 705
    :cond_6e
    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->getProcessingMessage(Landroid/content/Context;Landroid/content/Intent;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 706
    invoke-static {p2, p3}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->restoreThumbnailUi(Landroid/view/View;Landroid/view/View;)V

    .line 707
    return v6

    .line 711
    :cond_7d
    invoke-virtual {p1, p0}, Landroid/content/Intent;->resolveType(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    .line 712
    if-eqz p1, :cond_cb

    const-string v7, "image/"

    invoke-virtual {p1, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_94

    const-string v7, "video/"

    invoke-virtual {p1, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_94

    goto :goto_cb

    .line 716
    :cond_94
    new-instance v7, Landroid/content/Intent;
    :try_end_96
    .catchall {:try_start_9 .. :try_end_96} :catchall_cd

    const-string v8, "android.intent.action.VIEW"

    if-eqz v3, :cond_9d

    :try_start_9a
    const-string v9, "android.provider.action.REVIEW_SECURE"

    goto :goto_9e

    :cond_9d
    move-object v9, v8

    :goto_9e
    invoke-direct {v7, v9}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 717
    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_aa

    .line 718
    invoke-virtual {v7, v4}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 720
    :cond_aa
    invoke-virtual {v7, v5, p1}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    .line 721
    invoke-virtual {v7, v6}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 722
    const-string p1, "media_uri"

    invoke-static {p1, v5}, Landroid/content/ClipData;->newRawUri(Ljava/lang/CharSequence;Landroid/net/Uri;)Landroid/content/ClipData;

    move-result-object p1

    invoke-virtual {v7, p1}, Landroid/content/Intent;->setClipData(Landroid/content/ClipData;)V

    .line 724
    if-eqz v3, :cond_c4

    invoke-virtual {v7, v2}, Landroid/content/Intent;->resolveActivity(Landroid/content/pm/PackageManager;)Landroid/content/ComponentName;

    move-result-object p1

    if-nez p1, :cond_c4

    .line 725
    invoke-virtual {v7, v8}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 727
    :cond_c4
    invoke-virtual {p0, v7}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 728
    invoke-static {p2, p3}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->restoreThumbnailUi(Landroid/view/View;Landroid/view/View;)V
    :try_end_ca
    .catchall {:try_start_9a .. :try_end_ca} :catchall_cd

    .line 729
    return v6

    .line 713
    :cond_cb
    :goto_cb
    return v1

    .line 696
    :cond_cc
    :goto_cc
    return v1

    .line 730
    :catchall_cd
    move-exception p0

    .line 731
    return v1

    .line 677
    :cond_cf
    :goto_cf
    return v1
.end method

.method public static hasAvailablePhotoViewer(Landroid/content/Context;)Z
    .registers 2

    .line 411
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->resolveTargetPackage(Landroid/content/Context;Z)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_8

    const/4 v0, 0x1

    :cond_8
    return v0
.end method

.method private static isCameraOrSystemPackage(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 4

    .line 72
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_8

    .line 73
    return v1

    .line 75
    :cond_8
    const-string v0, "android"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 76
    return v1

    .line 78
    :cond_11
    const-string v0, "com.google.android.GoogleCamera"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 79
    return v1

    .line 81
    :cond_1a
    if-eqz p0, :cond_27

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_27

    .line 82
    return v1

    .line 84
    :cond_27
    const/4 p0, 0x0

    return p0
.end method

.method public static isGooglePhotosPackage(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z
    .registers 8

    .line 121
    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->isPackageEnabled(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    .line 122
    return v1

    .line 124
    :cond_8
    const-string v0, "com.google.android.apps.photos"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_12

    .line 125
    return v2

    .line 127
    :cond_12
    const-string v0, "com.google.android.apps.photos.mars.api.ACTION_REVIEW"

    const-string v3, "image/*"

    invoke-static {p0, p1, v0, v3}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->canResolveAction(Landroid/content/pm/PackageManager;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_52

    .line 128
    const/4 v4, 0x0

    invoke-static {p0, p1, v0, v4}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->canResolveAction(Landroid/content/pm/PackageManager;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_52

    .line 129
    const-string v0, "com.google.android.apps.photos.mars.api.ACTION_REVIEW_SECURE"

    invoke-static {p0, p1, v0, v3}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->canResolveAction(Landroid/content/pm/PackageManager;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_52

    .line 130
    invoke-static {p0, p1, v0, v4}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->canResolveAction(Landroid/content/pm/PackageManager;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_32

    goto :goto_52

    .line 133
    :cond_32
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 134
    const-string v4, "photos"

    invoke-virtual {v0, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_51

    .line 135
    const-string v0, "android.provider.action.REVIEW"

    invoke-static {p0, p1, v0, v3}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->canResolveAction(Landroid/content/pm/PackageManager;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_50

    .line 136
    const-string v0, "android.provider.action.REVIEW_SECURE"

    invoke-static {p0, p1, v0, v3}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->canResolveAction(Landroid/content/pm/PackageManager;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_51

    .line 137
    :cond_50
    return v2

    .line 139
    :cond_51
    return v1

    .line 131
    :cond_52
    :goto_52
    return v2
.end method

.method public static isKeyguardLocked(Landroid/content/Context;)Z
    .registers 3

    .line 307
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 308
    return v0

    .line 311
    :cond_4
    :try_start_4
    const-string v1, "keyguard"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/KeyguardManager;

    .line 312
    if-eqz p0, :cond_15

    invoke-virtual {p0}, Landroid/app/KeyguardManager;->isKeyguardLocked()Z

    move-result p0
    :try_end_12
    .catchall {:try_start_4 .. :try_end_12} :catchall_16

    if-eqz p0, :cond_15

    const/4 v0, 0x1

    :cond_15
    return v0

    .line 313
    :catchall_16
    move-exception p0

    .line 314
    return v0
.end method

.method private static isMediaSaved(Landroid/content/Context;Landroid/net/Uri;)Z
    .registers 13

    .line 519
    const/4 v0, 0x0

    if-eqz p0, :cond_6f

    if-nez p1, :cond_7

    goto/16 :goto_6f

    .line 523
    :cond_7
    :try_start_7
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    .line 524
    if-nez p0, :cond_e

    .line 525
    return v0

    .line 527
    :cond_e
    const-string v1, "media"

    invoke-virtual {p1}, Landroid/net/Uri;->getAuthority()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_18
    .catchall {:try_start_7 .. :try_end_18} :catchall_6d

    const-wide/16 v7, 0x0

    const/4 v9, 0x1

    if-eqz v1, :cond_57

    .line 528
    nop

    .line 530
    const/4 v10, 0x0

    :try_start_1f
    const-string v1, "is_pending"

    const-string v2, "_size"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v4, 0x0

    move-object v1, p0

    move-object v2, p1

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v10

    .line 531
    if-eqz v10, :cond_4e

    invoke-interface {v10}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_4e

    .line 532
    invoke-interface {v10, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    .line 533
    invoke-interface {v10, v9}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide p0
    :try_end_40
    .catchall {:try_start_1f .. :try_end_40} :catchall_51

    .line 534
    if-nez v1, :cond_47

    cmp-long p0, p0, v7

    if-lez p0, :cond_47

    goto :goto_48

    :cond_47
    move v9, v0

    .line 538
    :goto_48
    if-eqz v10, :cond_4d

    .line 539
    :try_start_4a
    invoke-interface {v10}, Landroid/database/Cursor;->close()V

    .line 534
    :cond_4d
    return v9

    .line 538
    :cond_4e
    if-eqz v10, :cond_57

    .line 539
    goto :goto_54

    .line 536
    :catchall_51
    move-exception v1

    .line 538
    if-eqz v10, :cond_57

    .line 539
    :goto_54
    invoke-interface {v10}, Landroid/database/Cursor;->close()V

    .line 543
    :cond_57
    const-string v1, "r"

    invoke-virtual {p0, p1, v1}, Landroid/content/ContentResolver;->openAssetFileDescriptor(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;

    move-result-object p0

    .line 544
    if-eqz p0, :cond_6c

    .line 545
    invoke-virtual {p0}, Landroid/content/res/AssetFileDescriptor;->getLength()J

    move-result-wide v1

    .line 546
    invoke-virtual {p0}, Landroid/content/res/AssetFileDescriptor;->close()V
    :try_end_66
    .catchall {:try_start_4a .. :try_end_66} :catchall_6d

    .line 547
    cmp-long p0, v1, v7

    if-lez p0, :cond_6b

    move v0, v9

    :cond_6b
    return v0

    .line 550
    :cond_6c
    goto :goto_6e

    .line 549
    :catchall_6d
    move-exception p0

    .line 551
    :goto_6e
    return v0

    .line 520
    :cond_6f
    :goto_6f
    return v0
.end method

.method public static isPackageEnabled(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z
    .registers 4

    .line 60
    const/4 v0, 0x0

    if-eqz p0, :cond_18

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_a

    goto :goto_18

    .line 64
    :cond_a
    :try_start_a
    invoke-virtual {p0, p1, v0}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    .line 65
    if-eqz p0, :cond_15

    iget-boolean p0, p0, Landroid/content/pm/ApplicationInfo;->enabled:Z
    :try_end_12
    .catchall {:try_start_a .. :try_end_12} :catchall_16

    if-eqz p0, :cond_15

    const/4 v0, 0x1

    :cond_15
    return v0

    .line 66
    :catchall_16
    move-exception p0

    .line 67
    return v0

    .line 61
    :cond_18
    :goto_18
    return v0
.end method

.method public static isSecureReview(Landroid/content/Context;Landroid/content/Intent;)Z
    .registers 3

    .line 319
    if-eqz p1, :cond_12

    .line 320
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    .line 321
    if-eqz p1, :cond_12

    const-string v0, "SECURE"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_12

    .line 322
    const/4 p0, 0x1

    return p0

    .line 325
    :cond_12
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->isKeyguardLocked(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method public static isTrustedGalleryOrPhotosPackage(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 6

    .line 419
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    .line 420
    return v1

    .line 422
    :cond_8
    const-string v0, "com.google.android.apps.photos"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_12

    .line 423
    return v2

    .line 425
    :cond_12
    const-string v0, "com.google.android.apps.photos."

    if-nez p0, :cond_1b

    .line 426
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 428
    :cond_1b
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    .line 429
    if-nez v3, :cond_26

    .line 430
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 432
    :cond_26
    invoke-static {v3, p1}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->isGooglePhotosPackage(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2d

    .line 433
    return v2

    .line 435
    :cond_2d
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->getConfiguredSelection(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 436
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_46

    const-string v0, "default"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_46

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_46

    move v1, v2

    :cond_46
    return v1
.end method

.method public static prepareReviewIntent(Landroid/content/Context;Landroid/content/Intent;)Landroid/content/Intent;
    .registers 10

    .line 590
    const-string v0, "com.google.android.apps.photos"

    const/4 v1, 0x0

    if-nez p1, :cond_6

    .line 591
    return-object v1

    .line 594
    :cond_6
    const/4 v2, 0x1

    :try_start_7
    invoke-virtual {p1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 595
    if-eqz p0, :cond_11

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    goto :goto_12

    :cond_11
    move-object v3, v1

    .line 596
    :goto_12
    invoke-virtual {p1}, Landroid/content/Intent;->getPackage()Ljava/lang/String;

    move-result-object v4

    .line 597
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5
    :try_end_1a
    .catchall {:try_start_7 .. :try_end_1a} :catchall_fc

    const-string v6, "default"

    if-eqz v5, :cond_36

    if-eqz p0, :cond_36

    .line 598
    :try_start_20
    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->isSecureReview(Landroid/content/Context;Landroid/content/Intent;)Z

    move-result v0

    invoke-static {p0, v0}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->resolveTargetPackage(Landroid/content/Context;Z)Ljava/lang/String;

    move-result-object v0

    .line 599
    if-eqz v0, :cond_35

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_35

    .line 600
    nop

    .line 601
    invoke-virtual {p1, v0}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-object v4, v0

    .line 603
    :cond_35
    goto :goto_64

    :cond_36
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_35

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_35

    if-eqz v3, :cond_35

    .line 604
    invoke-static {v3, v0}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->isPackageEnabled(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_64

    .line 606
    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->isSecureReview(Landroid/content/Context;Landroid/content/Intent;)Z

    move-result v0

    invoke-static {p0, v0}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->resolveTargetPackage(Landroid/content/Context;Z)Ljava/lang/String;

    move-result-object v4

    .line 607
    if-eqz v4, :cond_5f

    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5f

    .line 608
    nop

    .line 609
    invoke-virtual {p1, v4}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    goto :goto_64

    .line 611
    :cond_5f
    nop

    .line 612
    invoke-virtual {p1, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-object v4, v1

    .line 616
    :cond_64
    :goto_64
    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->getProcessingUri(Landroid/content/Intent;)Landroid/net/Uri;

    move-result-object v0

    .line 617
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v5

    .line 618
    if-eqz v3, :cond_7c

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_7c

    invoke-static {v3, v4}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->isGooglePhotosPackage(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_7c

    move v6, v2

    goto :goto_7d

    :cond_7c
    const/4 v6, 0x0

    .line 620
    :goto_7d
    if-eqz v6, :cond_85

    invoke-static {p0, v5}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->isMediaSaved(Landroid/content/Context;Landroid/net/Uri;)Z

    move-result v6

    if-eqz v6, :cond_8d

    .line 621
    :cond_85
    if-eqz v0, :cond_8d

    .line 622
    const-string v0, "processing_uri_intent_extra"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 623
    move-object v0, v1

    .line 627
    :cond_8d
    if-eqz v0, :cond_b7

    .line 628
    const-string v6, "processing_uri"

    invoke-static {v6, v0}, Landroid/content/ClipData;->newRawUri(Ljava/lang/CharSequence;Landroid/net/Uri;)Landroid/content/ClipData;

    move-result-object v6

    .line 629
    if-eqz v5, :cond_9f

    .line 630
    new-instance v7, Landroid/content/ClipData$Item;

    invoke-direct {v7, v5}, Landroid/content/ClipData$Item;-><init>(Landroid/net/Uri;)V

    invoke-virtual {v6, v7}, Landroid/content/ClipData;->addItem(Landroid/content/ClipData$Item;)V

    .line 632
    :cond_9f
    invoke-virtual {p1, v6}, Landroid/content/Intent;->setClipData(Landroid/content/ClipData;)V

    .line 633
    if-eqz p0, :cond_d0

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6
    :try_end_a8
    .catchall {:try_start_20 .. :try_end_a8} :catchall_fc

    if-nez v6, :cond_d0

    .line 635
    :try_start_aa
    invoke-virtual {p0, v4, v0, v2}, Landroid/content/Context;->grantUriPermission(Ljava/lang/String;Landroid/net/Uri;I)V
    :try_end_ad
    .catchall {:try_start_aa .. :try_end_ad} :catchall_ae

    .line 637
    goto :goto_af

    .line 636
    :catchall_ae
    move-exception v0

    .line 638
    :goto_af
    if-eqz v5, :cond_d0

    .line 640
    :try_start_b1
    invoke-virtual {p0, v4, v5, v2}, Landroid/content/Context;->grantUriPermission(Ljava/lang/String;Landroid/net/Uri;I)V
    :try_end_b4
    .catchall {:try_start_b1 .. :try_end_b4} :catchall_b5

    .line 642
    goto :goto_d0

    .line 641
    :catchall_b5
    move-exception v0

    goto :goto_d0

    .line 645
    :cond_b7
    if-eqz v5, :cond_d0

    .line 646
    :try_start_b9
    const-string v0, "media_uri"

    invoke-static {v0, v5}, Landroid/content/ClipData;->newRawUri(Ljava/lang/CharSequence;Landroid/net/Uri;)Landroid/content/ClipData;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setClipData(Landroid/content/ClipData;)V

    .line 647
    if-eqz p0, :cond_d1

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0
    :try_end_c8
    .catchall {:try_start_b9 .. :try_end_c8} :catchall_fc

    if-nez v0, :cond_d1

    .line 649
    :try_start_ca
    invoke-virtual {p0, v4, v5, v2}, Landroid/content/Context;->grantUriPermission(Ljava/lang/String;Landroid/net/Uri;I)V
    :try_end_cd
    .catchall {:try_start_ca .. :try_end_cd} :catchall_ce

    .line 651
    goto :goto_d1

    .line 650
    :catchall_ce
    move-exception v0

    goto :goto_d1

    .line 645
    :cond_d0
    :goto_d0
    nop

    .line 655
    :cond_d1
    :goto_d1
    if-eqz v3, :cond_fb

    :try_start_d3
    invoke-virtual {p1, v3}, Landroid/content/Intent;->resolveActivity(Landroid/content/pm/PackageManager;)Landroid/content/ComponentName;

    move-result-object v0

    if-nez v0, :cond_fb

    .line 656
    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->isSecureReview(Landroid/content/Context;Landroid/content/Intent;)Z

    move-result p0

    .line 657
    if-eqz p0, :cond_e2

    const-string p0, "android.provider.action.REVIEW_SECURE"

    goto :goto_e4

    :cond_e2
    const-string p0, "android.provider.action.REVIEW"

    :goto_e4
    invoke-virtual {p1, p0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 658
    invoke-virtual {p1, v3}, Landroid/content/Intent;->resolveActivity(Landroid/content/pm/PackageManager;)Landroid/content/ComponentName;

    move-result-object p0

    if-nez p0, :cond_fb

    .line 659
    const-string p0, "android.intent.action.VIEW"

    invoke-virtual {p1, p0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 660
    invoke-virtual {p1, v3}, Landroid/content/Intent;->resolveActivity(Landroid/content/pm/PackageManager;)Landroid/content/ComponentName;

    move-result-object p0

    if-nez p0, :cond_fb

    .line 661
    invoke-virtual {p1, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;
    :try_end_fb
    .catchall {:try_start_d3 .. :try_end_fb} :catchall_fc

    .line 666
    :cond_fb
    goto :goto_fd

    .line 665
    :catchall_fc
    move-exception p0

    .line 667
    :goto_fd
    return-object p1
.end method

.method public static resolvePhotosOrGalleryPackage(Landroid/content/Context;)Ljava/lang/String;
    .registers 5

    .line 392
    const-string v0, "com.google.android.apps.photos"

    if-nez p0, :cond_5

    .line 393
    return-object v0

    .line 395
    :cond_5
    const/4 v1, 0x0

    invoke-static {p0, v1}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->resolveTargetPackage(Landroid/content/Context;Z)Ljava/lang/String;

    move-result-object v2

    .line 396
    if-eqz v2, :cond_15

    const-string v3, "default"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_15

    .line 397
    return-object v2

    .line 399
    :cond_15
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->findGooglePhotosPackage(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    .line 400
    if-eqz v2, :cond_1c

    .line 401
    return-object v2

    .line 403
    :cond_1c
    invoke-static {p0, v1}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->findFallbackGalleryPackage(Landroid/content/Context;Z)Ljava/lang/String;

    move-result-object p0

    .line 404
    if-eqz p0, :cond_23

    .line 405
    return-object p0

    .line 407
    :cond_23
    return-object v0
.end method

.method public static resolveTargetPackage(Landroid/content/Context;Z)Ljava/lang/String;
    .registers 8

    .line 335
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 336
    return-object v0

    .line 338
    :cond_4
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 339
    if-nez v1, :cond_b

    .line 340
    return-object v0

    .line 342
    :cond_b
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->getConfiguredSelection(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    .line 344
    const-string v3, "default"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_2f

    .line 345
    if-eqz p1, :cond_26

    .line 346
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->findGooglePhotosPackage(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    .line 347
    if-eqz p1, :cond_21

    .line 348
    return-object p1

    .line 350
    :cond_21
    invoke-static {p0, v5}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->findFallbackGalleryPackage(Landroid/content/Context;Z)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 352
    :cond_26
    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->findFallbackGalleryPackage(Landroid/content/Context;Z)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_2e

    move-object v0, v3

    :cond_2e
    return-object v0

    .line 355
    :cond_2f
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_76

    .line 356
    invoke-static {v1, v2}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->isPackageEnabled(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_76

    .line 357
    const-string v3, "image/*"

    if-nez p1, :cond_54

    .line 358
    invoke-static {v1, v2}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->isGooglePhotosPackage(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_53

    .line 359
    invoke-static {v1, v2}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->canResolveImageView(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_53

    .line 360
    const-string v0, "android.provider.action.REVIEW"

    invoke-static {v1, v2, v0, v3}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->canResolveAction(Landroid/content/pm/PackageManager;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_76

    .line 361
    :cond_53
    return-object v2

    .line 364
    :cond_54
    invoke-static {v1, v2}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->isGooglePhotosPackage(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_75

    .line 365
    const-string p1, "android.provider.action.REVIEW_SECURE"

    invoke-static {v1, v2, p1, v3}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->canResolveAction(Landroid/content/pm/PackageManager;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_75

    .line 366
    invoke-static {v1, v2, p1, v0}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->canResolveAction(Landroid/content/pm/PackageManager;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_69

    goto :goto_75

    .line 369
    :cond_69
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->findGooglePhotosPackage(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    .line 370
    if-eqz p1, :cond_70

    .line 371
    return-object p1

    .line 373
    :cond_70
    invoke-static {p0, v5}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->findFallbackGalleryPackage(Landroid/content/Context;Z)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 367
    :cond_75
    :goto_75
    return-object v2

    .line 379
    :cond_76
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->findGooglePhotosPackage(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 380
    if-eqz v0, :cond_7d

    .line 381
    return-object v0

    .line 383
    :cond_7d
    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/TomtePhotoViewerHelper;->findFallbackGalleryPackage(Landroid/content/Context;Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static restoreThumbnailUi(Landroid/view/View;Landroid/view/View;)V
    .registers 3

    .line 736
    if-eqz p1, :cond_6

    .line 737
    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 739
    :cond_6
    if-eqz p0, :cond_c

    .line 740
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    .line 742
    :cond_c
    return-void
.end method
