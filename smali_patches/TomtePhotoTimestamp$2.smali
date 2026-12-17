.class Lcom/google/android/patch/cameralooks/TomtePhotoTimestamp$2;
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
.field final synthetic val$input:Landroid/widget/EditText;

.field final synthetic val$onSaved:Ljava/lang/Runnable;

.field final synthetic val$prefs:Landroid/content/SharedPreferences;


# direct methods
.method constructor <init>(Landroid/widget/EditText;Landroid/content/SharedPreferences;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 127
    iput-object p1, p0, Lcom/google/android/patch/cameralooks/TomtePhotoTimestamp$2;->val$input:Landroid/widget/EditText;

    iput-object p2, p0, Lcom/google/android/patch/cameralooks/TomtePhotoTimestamp$2;->val$prefs:Landroid/content/SharedPreferences;

    iput-object p3, p0, Lcom/google/android/patch/cameralooks/TomtePhotoTimestamp$2;->val$onSaved:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 130
    iget-object p1, p0, Lcom/google/android/patch/cameralooks/TomtePhotoTimestamp$2;->val$input:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/google/android/patch/cameralooks/TomtePhotoTimestamp$2;->val$input:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const-string p1, ""

    .line 131
    :goto_0
    iget-object p2, p0, Lcom/google/android/patch/cameralooks/TomtePhotoTimestamp$2;->val$prefs:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    .line 132
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, "pref_camera_timestamp_signature_key"

    if-eqz v0, :cond_1

    .line 133
    invoke-interface {p2, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_1

    .line 135
    :cond_1
    invoke-interface {p2, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 137
    :goto_1
    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 138
    iget-object p1, p0, Lcom/google/android/patch/cameralooks/TomtePhotoTimestamp$2;->val$onSaved:Ljava/lang/Runnable;

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/google/android/patch/cameralooks/TomtePhotoTimestamp$2;->val$onSaved:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 139
    :cond_2
    return-void
.end method
