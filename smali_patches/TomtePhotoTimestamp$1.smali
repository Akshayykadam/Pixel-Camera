.class Lcom/google/android/patch/cameralooks/TomtePhotoTimestamp$1;
.super Ljava/lang/Object;
.source "TomtePhotoTimestamp.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/patch/cameralooks/TomtePhotoTimestamp;->showSignatureDialog(Landroid/content/Context;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$onSaved:Ljava/lang/Runnable;

.field final synthetic val$prefs:Landroid/content/SharedPreferences;


# direct methods
.method constructor <init>(Landroid/content/SharedPreferences;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 141
    iput-object p1, p0, Lcom/google/android/patch/cameralooks/TomtePhotoTimestamp$1;->val$prefs:Landroid/content/SharedPreferences;

    iput-object p2, p0, Lcom/google/android/patch/cameralooks/TomtePhotoTimestamp$1;->val$onSaved:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 144
    iget-object p1, p0, Lcom/google/android/patch/cameralooks/TomtePhotoTimestamp$1;->val$prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "pref_camera_timestamp_signature_key"

    invoke-interface {p1, p2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 145
    iget-object p1, p0, Lcom/google/android/patch/cameralooks/TomtePhotoTimestamp$1;->val$onSaved:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/google/android/patch/cameralooks/TomtePhotoTimestamp$1;->val$onSaved:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 146
    :cond_0
    return-void
.end method
