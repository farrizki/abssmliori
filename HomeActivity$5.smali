# classes.dex

.class Lgo/id/absenmobile/nganjukkab/HomeActivity$5;
.super Ljava/lang/Object;
.source "HomeActivity.java"

# interfaces
.implements Lretrofit2/Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgo/id/absenmobile/nganjukkab/HomeActivity;->checkKelengkapan()V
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


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field final synthetic this$0:Lgo/id/absenmobile/nganjukkab/HomeActivity;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 486
    const-class v0, Lgo/id/absenmobile/nganjukkab/HomeActivity;

    return-void
.end method

.method constructor <init>(Lgo/id/absenmobile/nganjukkab/HomeActivity;)V
    .registers 2

    .line 486
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity$5;->this$0:Lgo/id/absenmobile/nganjukkab/HomeActivity;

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

    .line 547
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity$5;->this$0:Lgo/id/absenmobile/nganjukkab/HomeActivity;

    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public onResponse(Lretrofit2/Call;Lretrofit2/Response;)V
    .registers 11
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

    const-string p1, ""

    const-string v0, "is_verified"

    const-string v1, "foto"

    const-string v2, "is_stroke"

    const-string v3, "kelengkapan"

    const-string v4, "error"

    .line 492
    :try_start_c
    invoke-virtual {p2}, Lretrofit2/Response;->body()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lokhttp3/ResponseBody;

    invoke-virtual {p2}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object p2

    .line 493
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 494
    invoke-virtual {v5, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p2

    const/4 v6, 0x0

    if-eqz p2, :cond_30

    .line 495
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity$5;->this$0:Lgo/id/absenmobile/nganjukkab/HomeActivity;

    invoke-virtual {v5, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2, v6}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 499
    :cond_30
    invoke-virtual {v5, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_140

    .line 500
    invoke-virtual {v5, v3}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    .line 502
    iget-object v3, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity$5;->this$0:Lgo/id/absenmobile/nganjukkab/HomeActivity;

    invoke-virtual {v3}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "nganjuk_absensi"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity$5;->this$0:Lgo/id/absenmobile/nganjukkab/HomeActivity;

    iget-object v7, v7, Lgo/id/absenmobile/nganjukkab/HomeActivity;->pegawaiId:Ljava/lang/String;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4, v6}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    .line 503
    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    .line 505
    invoke-virtual {p2, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 506
    invoke-interface {v3, v2, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 508
    invoke-virtual {p2, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 509
    iget-object v4, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity$5;->this$0:Lgo/id/absenmobile/nganjukkab/HomeActivity;

    iput-object v2, v4, Lgo/id/absenmobile/nganjukkab/HomeActivity;->fotoPegawai:Ljava/lang/String;

    .line 510
    invoke-interface {v3, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 512
    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 513
    invoke-interface {v3, v0, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v0, "face_dataset"

    .line 515
    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "dataset"

    .line 516
    invoke-interface {v3, v1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 517
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_89

    const-string p2, "0"

    .line 519
    :cond_89
    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 521
    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v3, 0x1

    const v4, 0x7f0800f0

    if-nez v1, :cond_cb

    const-string v1, "null"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9f

    goto :goto_cb

    .line 525
    :cond_9f
    new-instance v1, Lgo/id/absenmobile/nganjukkab/HomeActivity$DownloadImageTask;

    iget-object v5, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity$5;->this$0:Lgo/id/absenmobile/nganjukkab/HomeActivity;

    invoke-virtual {v5, v4}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/ImageView;

    invoke-direct {v1, v4}, Lgo/id/absenmobile/nganjukkab/HomeActivity$DownloadImageTask;-><init>(Landroid/widget/ImageView;)V

    new-array v4, v3, [Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "http://103.170.104.59/assets"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "storage"

    .line 526
    invoke-virtual {v2, v7, p1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v4, v6

    invoke-virtual {v1, v4}, Lgo/id/absenmobile/nganjukkab/HomeActivity$DownloadImageTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    goto :goto_d9

    .line 522
    :cond_cb
    :goto_cb
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity$5;->this$0:Lgo/id/absenmobile/nganjukkab/HomeActivity;

    invoke-virtual {p1, v4}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    const v1, 0x7f0700a3

    .line 523
    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 529
    :goto_d9
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity$5;->this$0:Lgo/id/absenmobile/nganjukkab/HomeActivity;

    const-string v1, "1"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    iput-boolean p2, p1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->statusVerifikasi:Z

    .line 530
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity$5;->this$0:Lgo/id/absenmobile/nganjukkab/HomeActivity;

    iget-boolean p1, p1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->statusVerifikasi:Z

    const/16 p2, 0x8

    if-eqz p1, :cond_f3

    .line 531
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity$5;->this$0:Lgo/id/absenmobile/nganjukkab/HomeActivity;

    iget-object p1, p1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->layDownloadWajah:Landroid/widget/LinearLayout;

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_fa

    .line 533
    :cond_f3
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity$5;->this$0:Lgo/id/absenmobile/nganjukkab/HomeActivity;

    iget-object p1, p1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->layDownloadWajah:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v6}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 535
    :goto_fa
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity$5;->this$0:Lgo/id/absenmobile/nganjukkab/HomeActivity;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_103

    goto :goto_104

    :cond_103
    const/4 v3, 0x0

    :goto_104
    iput-boolean v3, p1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->statusWajah:Z

    .line 536
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity$5;->this$0:Lgo/id/absenmobile/nganjukkab/HomeActivity;

    iget-object p1, p1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textVerifikasiWajah:Landroid/widget/TextView;

    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity$5;->this$0:Lgo/id/absenmobile/nganjukkab/HomeActivity;

    iget-boolean v0, v0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->statusVerifikasi:Z

    if-eqz v0, :cond_113

    const-string v0, "Sudah"

    goto :goto_115

    :cond_113
    const-string v0, "Belum"

    :goto_115
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 537
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity$5;->this$0:Lgo/id/absenmobile/nganjukkab/HomeActivity;

    iget-object p1, p1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textMatriksWajah:Landroid/widget/TextView;

    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity$5;->this$0:Lgo/id/absenmobile/nganjukkab/HomeActivity;

    iget-boolean v0, v0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->statusWajah:Z

    if-eqz v0, :cond_125

    const-string v0, "Ada"

    goto :goto_127

    :cond_125
    const-string v0, "Tidak Ada"

    :goto_127
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 538
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity$5;->this$0:Lgo/id/absenmobile/nganjukkab/HomeActivity;

    iget-object p1, p1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->buttonRekam:Landroid/widget/Button;

    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity$5;->this$0:Lgo/id/absenmobile/nganjukkab/HomeActivity;

    iget-boolean v0, v0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->statusWajah:Z

    if-eqz v0, :cond_136

    const/16 v6, 0x8

    :cond_136
    invoke-virtual {p1, v6}, Landroid/widget/Button;->setVisibility(I)V
    :try_end_139
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_139} :catch_13c
    .catch Lorg/json/JSONException; {:try_start_c .. :try_end_139} :catch_13a

    goto :goto_140

    :catch_13a
    move-exception p1

    goto :goto_13d

    :catch_13c
    move-exception p1

    .line 541
    :goto_13d
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_140
    :goto_140
    return-void
.end method
