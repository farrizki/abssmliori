# classes.dex

.class Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$2;
.super Ljava/lang/Object;
.source "FaceRecognizerActivity.java"

# interfaces
.implements Lretrofit2/Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->actionSaveRecognition(Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lretrofit2/Callback<",
        "Lokhttp3/ResponseBody;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;

.field final synthetic val$editor:Landroid/content/SharedPreferences$Editor;

.field final synthetic val$tempDataset:Lorg/json/JSONObject;


# direct methods
.method constructor <init>(Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;Landroid/content/SharedPreferences$Editor;Lorg/json/JSONObject;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 585
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$2;->this$0:Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;

    iput-object p2, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$2;->val$editor:Landroid/content/SharedPreferences$Editor;

    iput-object p3, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$2;->val$tempDataset:Lorg/json/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Lretrofit2/Call;Ljava/lang/Throwable;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lretrofit2/Call<",
            "Lokhttp3/ResponseBody;",
            ">;",
            "Ljava/lang/Throwable;",
            ")V"
        }
    .end annotation

    .line 613
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$2;->this$0:Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;

    invoke-static {p1}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->access$000(Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;)Landroid/app/ProgressDialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/ProgressDialog;->dismiss()V

    .line 614
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$2;->this$0:Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;

    const-string p2, "Terjadi Kesalahan, foto Anda tidak terekam"

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public onResponse(Lretrofit2/Call;Lretrofit2/Response;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lretrofit2/Call<",
            "Lokhttp3/ResponseBody;",
            ">;",
            "Lretrofit2/Response<",
            "Lokhttp3/ResponseBody;",
            ">;)V"
        }
    .end annotation

    const-string p1, "error"

    .line 588
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$2;->this$0:Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;

    invoke-static {v0}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->access$000(Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;)Landroid/app/ProgressDialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    .line 592
    :try_start_b
    invoke-virtual {p2}, Lretrofit2/Response;->body()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lokhttp3/ResponseBody;

    invoke-virtual {p2}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object p2

    .line 593
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 594
    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_2f

    .line 595
    iget-object p2, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$2;->this$0:Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p2, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    :cond_2f
    const-string p1, "success"

    .line 598
    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_55

    .line 599
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$2;->val$editor:Landroid/content/SharedPreferences$Editor;

    const-string p2, "dataset"

    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$2;->val$tempDataset:Lorg/json/JSONObject;

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 600
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$2;->val$editor:Landroid/content/SharedPreferences$Editor;

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 601
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$2;->this$0:Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;

    const-string p2, "Rekam Wajah Berhasil"

    const/4 v0, 0x1

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 603
    :cond_55
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$2;->this$0:Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;

    invoke-static {p1}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->access$100(Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;)V
    :try_end_5a
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_5a} :catch_60
    .catch Lorg/json/JSONException; {:try_start_b .. :try_end_5a} :catch_5b

    goto :goto_64

    :catch_5b
    move-exception p1

    .line 607
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    goto :goto_64

    :catch_60
    move-exception p1

    .line 605
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :goto_64
    return-void
.end method
