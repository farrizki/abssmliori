# classes.dex

.class public Lgo/id/absenmobile/nganjukkab/UserActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "UserActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field protected adaLog:Z

.field protected buttonLogout:Landroid/widget/Button;

.field protected buttonRekam:Landroid/widget/Button;

.field protected buttonSimpan:Landroid/widget/Button;

.field protected editPassword:Landroid/widget/EditText;

.field protected layDownloadLokasi:Landroid/widget/LinearLayout;

.field protected layDownloadMatriks:Landroid/widget/LinearLayout;

.field protected layDownloadRiwayat:Landroid/widget/LinearLayout;

.field protected layDownloadShift:Landroid/widget/LinearLayout;

.field protected layUploadMatriks:Landroid/widget/LinearLayout;

.field protected layoutHistory:Landroid/widget/LinearLayout;

.field protected layoutHome:Landroid/widget/LinearLayout;

.field protected layoutTidakHadir:Landroid/widget/LinearLayout;

.field protected layoutUser:Landroid/widget/LinearLayout;

.field protected pegawai_id:Ljava/lang/String;

.field satkerId:Ljava/lang/String;

.field shiftKode:Ljava/lang/String;

.field protected token:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 34
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    const/4 v0, 0x0

    .line 40
    iput-boolean v0, p0, Lgo/id/absenmobile/nganjukkab/UserActivity;->adaLog:Z

    const-string v0, ""

    .line 42
    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/UserActivity;->satkerId:Ljava/lang/String;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/UserActivity;->shiftKode:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method protected checkAttendanceLog(Lorg/json/JSONArray;Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    const-string v0, "null"

    const/4 v1, 0x0

    .line 523
    :goto_3
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_25

    .line 526
    :try_start_9
    invoke-virtual {p1, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "tanggal"

    .line 527
    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_22

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0
    :try_end_1d
    .catch Lorg/json/JSONException; {:try_start_9 .. :try_end_1d} :catch_1e

    goto :goto_22

    :catch_1e
    move-exception v2

    .line 529
    invoke-virtual {v2}, Lorg/json/JSONException;->printStackTrace()V

    :cond_22
    :goto_22
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_25
    return-object v0
.end method

.method protected checkLogin()V
    .registers 5

    .line 83
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/UserActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "nganjuk_absensi"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "access_token"

    const/4 v2, 0x0

    .line 84
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lgo/id/absenmobile/nganjukkab/UserActivity;->token:Ljava/lang/String;

    if-nez v1, :cond_23

    .line 86
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/UserActivity;->finish()V

    .line 87
    new-instance v1, Landroid/content/Intent;

    const-class v3, Lgo/id/absenmobile/nganjukkab/LoginActivity;

    invoke-direct {v1, p0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v1}, Lgo/id/absenmobile/nganjukkab/UserActivity;->startActivity(Landroid/content/Intent;)V

    :cond_23
    const-string v1, "pegawai"

    .line 90
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 93
    :try_start_29
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v0, "id_auto"

    .line 94
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/UserActivity;->pegawai_id:Ljava/lang/String;

    const-string v0, "id_satker"

    .line 95
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/UserActivity;->satkerId:Ljava/lang/String;

    const-string v0, "shift_kelompok"

    .line 96
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/UserActivity;->shiftKode:Ljava/lang/String;
    :try_end_46
    .catch Lorg/json/JSONException; {:try_start_29 .. :try_end_46} :catch_47

    goto :goto_4b

    :catch_47
    move-exception v0

    .line 98
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    :goto_4b
    return-void
.end method

.method protected downloadKelengkapan()V
    .registers 5

    const v0, 0x7f0800ec

    .line 275
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/UserActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    const v1, 0x7f07008f

    .line 276
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 278
    invoke-static {}, Lgo/id/absenmobile/nganjukkab/RetrofitClient;->getInstance()Lgo/id/absenmobile/nganjukkab/RetrofitClient;

    move-result-object v1

    .line 279
    invoke-virtual {v1}, Lgo/id/absenmobile/nganjukkab/RetrofitClient;->getApi()Lgo/id/absenmobile/nganjukkab/Api;

    move-result-object v1

    iget-object v2, p0, Lgo/id/absenmobile/nganjukkab/UserActivity;->token:Ljava/lang/String;

    const-string v3, "1"

    .line 280
    invoke-interface {v1, v2, v3}, Lgo/id/absenmobile/nganjukkab/Api;->check_kelengkapan(Ljava/lang/String;Ljava/lang/String;)Lretrofit2/Call;

    move-result-object v1

    .line 281
    new-instance v2, Lgo/id/absenmobile/nganjukkab/UserActivity$4;

    invoke-direct {v2, p0, v0}, Lgo/id/absenmobile/nganjukkab/UserActivity$4;-><init>(Lgo/id/absenmobile/nganjukkab/UserActivity;Landroid/widget/ImageView;)V

    invoke-interface {v1, v2}, Lretrofit2/Call;->enqueue(Lretrofit2/Callback;)V

    return-void
.end method

.method protected downloadLokasi()V
    .registers 5

    const v0, 0x7f0800eb

    .line 334
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/UserActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    const v1, 0x7f07008f

    .line 335
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 337
    invoke-static {}, Lgo/id/absenmobile/nganjukkab/RetrofitClient;->getInstance()Lgo/id/absenmobile/nganjukkab/RetrofitClient;

    move-result-object v1

    .line 338
    invoke-virtual {v1}, Lgo/id/absenmobile/nganjukkab/RetrofitClient;->getApi()Lgo/id/absenmobile/nganjukkab/Api;

    move-result-object v1

    iget-object v2, p0, Lgo/id/absenmobile/nganjukkab/UserActivity;->token:Ljava/lang/String;

    iget-object v3, p0, Lgo/id/absenmobile/nganjukkab/UserActivity;->satkerId:Ljava/lang/String;

    .line 339
    invoke-interface {v1, v2, v3}, Lgo/id/absenmobile/nganjukkab/Api;->lokasiFull(Ljava/lang/String;Ljava/lang/String;)Lretrofit2/Call;

    move-result-object v1

    .line 341
    new-instance v2, Lgo/id/absenmobile/nganjukkab/UserActivity$5;

    invoke-direct {v2, p0, v0}, Lgo/id/absenmobile/nganjukkab/UserActivity$5;-><init>(Lgo/id/absenmobile/nganjukkab/UserActivity;Landroid/widget/ImageView;)V

    invoke-interface {v1, v2}, Lretrofit2/Call;->enqueue(Lretrofit2/Callback;)V

    return-void
.end method

.method protected downloadRiwayat()V
    .registers 6

    const-string v0, ""

    .line 455
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/UserActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "nganjuk_absensi"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lgo/id/absenmobile/nganjukkab/UserActivity;->pegawai_id:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "log_attendance"

    const-string v3, "[]"

    .line 457
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 460
    :try_start_26
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2, v1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 461
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-lez v1, :cond_48

    .line 462
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v1

    const/4 v3, 0x1

    sub-int/2addr v1, v3

    invoke-virtual {v2, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "tanggal"

    .line 463
    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 464
    iput-boolean v3, p0, Lgo/id/absenmobile/nganjukkab/UserActivity;->adaLog:Z
    :try_end_43
    .catch Lorg/json/JSONException; {:try_start_26 .. :try_end_43} :catch_44

    goto :goto_48

    :catch_44
    move-exception v1

    .line 467
    invoke-virtual {v1}, Lorg/json/JSONException;->printStackTrace()V

    :cond_48
    :goto_48
    const v1, 0x7f0800ed

    .line 471
    invoke-virtual {p0, v1}, Lgo/id/absenmobile/nganjukkab/UserActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    const v2, 0x7f07008f

    .line 472
    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 474
    invoke-static {}, Lgo/id/absenmobile/nganjukkab/RetrofitClient;->getInstance()Lgo/id/absenmobile/nganjukkab/RetrofitClient;

    move-result-object v2

    .line 475
    invoke-virtual {v2}, Lgo/id/absenmobile/nganjukkab/RetrofitClient;->getApi()Lgo/id/absenmobile/nganjukkab/Api;

    move-result-object v2

    iget-object v3, p0, Lgo/id/absenmobile/nganjukkab/UserActivity;->token:Ljava/lang/String;

    iget-object v4, p0, Lgo/id/absenmobile/nganjukkab/UserActivity;->pegawai_id:Ljava/lang/String;

    .line 476
    invoke-interface {v2, v3, v4, v0}, Lgo/id/absenmobile/nganjukkab/Api;->attendance_log_baru(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lretrofit2/Call;

    move-result-object v0

    .line 477
    new-instance v2, Lgo/id/absenmobile/nganjukkab/UserActivity$7;

    invoke-direct {v2, p0, v1}, Lgo/id/absenmobile/nganjukkab/UserActivity$7;-><init>(Lgo/id/absenmobile/nganjukkab/UserActivity;Landroid/widget/ImageView;)V

    invoke-interface {v0, v2}, Lretrofit2/Call;->enqueue(Lretrofit2/Callback;)V

    return-void
.end method

.method protected downloadShift()V
    .registers 5

    const v0, 0x7f0800ee

    .line 386
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/UserActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    const v1, 0x7f07008f

    .line 387
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 389
    invoke-static {}, Lgo/id/absenmobile/nganjukkab/RetrofitClient;->getInstance()Lgo/id/absenmobile/nganjukkab/RetrofitClient;

    move-result-object v1

    .line 390
    invoke-virtual {v1}, Lgo/id/absenmobile/nganjukkab/RetrofitClient;->getApi()Lgo/id/absenmobile/nganjukkab/Api;

    move-result-object v1

    iget-object v2, p0, Lgo/id/absenmobile/nganjukkab/UserActivity;->pegawai_id:Ljava/lang/String;

    iget-object v3, p0, Lgo/id/absenmobile/nganjukkab/UserActivity;->shiftKode:Ljava/lang/String;

    .line 391
    invoke-interface {v1, v2, v3}, Lgo/id/absenmobile/nganjukkab/Api;->shiftFull(Ljava/lang/String;Ljava/lang/String;)Lretrofit2/Call;

    move-result-object v1

    .line 392
    new-instance v2, Lgo/id/absenmobile/nganjukkab/UserActivity$6;

    invoke-direct {v2, p0, v0}, Lgo/id/absenmobile/nganjukkab/UserActivity$6;-><init>(Lgo/id/absenmobile/nganjukkab/UserActivity;Landroid/widget/ImageView;)V

    invoke-interface {v1, v2}, Lretrofit2/Call;->enqueue(Lretrofit2/Callback;)V

    return-void
.end method

.method protected getKelengkapanLocal()V
    .registers 7

    .line 164
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/UserActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "nganjuk_absensi"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v3, "pegawai"

    const/4 v4, 0x0

    .line 166
    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "access_token"

    const-string v5, ""

    .line 167
    invoke-interface {v0, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/UserActivity;->token:Ljava/lang/String;

    if-nez v3, :cond_2c

    .line 169
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/UserActivity;->finish()V

    .line 170
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lgo/id/absenmobile/nganjukkab/LoginActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/UserActivity;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 175
    :cond_2c
    :try_start_2c
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 176
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/UserActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "id_auto"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "dataset"

    .line 177
    invoke-interface {v0, v1, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 178
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_5c

    const/4 v0, 0x1

    goto :goto_5d

    :cond_5c
    const/4 v0, 0x0

    .line 180
    :goto_5d
    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/UserActivity;->buttonRekam:Landroid/widget/Button;

    if-eqz v0, :cond_63

    const/16 v2, 0x8

    :cond_63
    invoke-virtual {v1, v2}, Landroid/widget/Button;->setVisibility(I)V
    :try_end_66
    .catch Lorg/json/JSONException; {:try_start_2c .. :try_end_66} :catch_67

    goto :goto_6b

    :catch_67
    move-exception v0

    .line 182
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    :goto_6b
    return-void
.end method

.method protected hapus_session()V
    .registers 4

    .line 155
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/UserActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "nganjuk_absensi"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 156
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "pegawai"

    .line 157
    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v1, "token"

    .line 158
    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v1, "dataset"

    .line 159
    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 160
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method protected initializeComponents()V
    .registers 2

    const v0, 0x7f0800b7

    .line 56
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/UserActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/UserActivity;->editPassword:Landroid/widget/EditText;

    const v0, 0x7f080072

    .line 57
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/UserActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/UserActivity;->buttonSimpan:Landroid/widget/Button;

    const v0, 0x7f08006e

    .line 58
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/UserActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/UserActivity;->buttonLogout:Landroid/widget/Button;

    const v0, 0x7f080070

    .line 60
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/UserActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/UserActivity;->buttonRekam:Landroid/widget/Button;

    .line 61
    invoke-virtual {v0, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0800fc

    .line 63
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/UserActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/UserActivity;->layDownloadMatriks:Landroid/widget/LinearLayout;

    .line 64
    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f080104

    .line 66
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/UserActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/UserActivity;->layUploadMatriks:Landroid/widget/LinearLayout;

    .line 67
    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0800fd

    .line 69
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/UserActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/UserActivity;->layDownloadLokasi:Landroid/widget/LinearLayout;

    .line 70
    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0800ff

    .line 72
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/UserActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/UserActivity;->layDownloadShift:Landroid/widget/LinearLayout;

    .line 73
    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0800fe

    .line 75
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/UserActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/UserActivity;->layDownloadRiwayat:Landroid/widget/LinearLayout;

    .line 76
    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 78
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/UserActivity;->buttonLogout:Landroid/widget/Button;

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 79
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/UserActivity;->buttonSimpan:Landroid/widget/Button;

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public synthetic lambda$menu_bottom$0$go-id-absenmobile-nganjukkab-UserActivity(Landroid/view/View;)V
    .registers 4

    .line 110
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/UserActivity;->finish()V

    .line 111
    new-instance p1, Landroid/content/Intent;

    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/UserActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Lgo/id/absenmobile/nganjukkab/HomeActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lgo/id/absenmobile/nganjukkab/UserActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public synthetic lambda$menu_bottom$1$go-id-absenmobile-nganjukkab-UserActivity(Landroid/view/View;)V
    .registers 4

    .line 114
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/UserActivity;->finish()V

    .line 115
    new-instance p1, Landroid/content/Intent;

    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/UserActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lgo/id/absenmobile/nganjukkab/UserActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public synthetic lambda$menu_bottom$2$go-id-absenmobile-nganjukkab-UserActivity(Landroid/view/View;)V
    .registers 4

    .line 118
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/UserActivity;->finish()V

    .line 119
    new-instance p1, Landroid/content/Intent;

    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/UserActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Lgo/id/absenmobile/nganjukkab/UserActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lgo/id/absenmobile/nganjukkab/UserActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public synthetic lambda$menu_bottom$3$go-id-absenmobile-nganjukkab-UserActivity(Landroid/view/View;)V
    .registers 4

    .line 122
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/UserActivity;->finish()V

    .line 123
    new-instance p1, Landroid/content/Intent;

    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/UserActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lgo/id/absenmobile/nganjukkab/UserActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method protected logout()V
    .registers 4

    .line 129
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/UserActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "nganjuk_absensi"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "access_token"

    const/4 v2, 0x0

    .line 130
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 131
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "logout: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "TAG"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 134
    invoke-static {}, Lgo/id/absenmobile/nganjukkab/RetrofitClient;->getInstance()Lgo/id/absenmobile/nganjukkab/RetrofitClient;

    move-result-object v1

    .line 135
    invoke-virtual {v1}, Lgo/id/absenmobile/nganjukkab/RetrofitClient;->getApi()Lgo/id/absenmobile/nganjukkab/Api;

    move-result-object v1

    .line 136
    invoke-interface {v1, v0}, Lgo/id/absenmobile/nganjukkab/Api;->logout(Ljava/lang/String;)Lretrofit2/Call;

    move-result-object v0

    .line 137
    new-instance v1, Lgo/id/absenmobile/nganjukkab/UserActivity$1;

    invoke-direct {v1, p0}, Lgo/id/absenmobile/nganjukkab/UserActivity$1;-><init>(Lgo/id/absenmobile/nganjukkab/UserActivity;)V

    invoke-interface {v0, v1}, Lretrofit2/Call;->enqueue(Lretrofit2/Callback;)V

    return-void
.end method

.method protected menu_bottom()V
    .registers 3

    const v0, 0x7f08010c

    .line 104
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/UserActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/UserActivity;->layoutHome:Landroid/widget/LinearLayout;

    const v0, 0x7f08010b

    .line 105
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/UserActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/UserActivity;->layoutHistory:Landroid/widget/LinearLayout;

    const v0, 0x7f080111

    .line 106
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/UserActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/UserActivity;->layoutTidakHadir:Landroid/widget/LinearLayout;

    const v0, 0x7f080112

    .line 107
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/UserActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/UserActivity;->layoutUser:Landroid/widget/LinearLayout;

    .line 109
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/UserActivity;->layoutHome:Landroid/widget/LinearLayout;

    new-instance v1, Lgo/id/absenmobile/nganjukkab/UserActivity$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lgo/id/absenmobile/nganjukkab/UserActivity$$ExternalSyntheticLambda0;-><init>(Lgo/id/absenmobile/nganjukkab/UserActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 113
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/UserActivity;->layoutTidakHadir:Landroid/widget/LinearLayout;

    new-instance v1, Lgo/id/absenmobile/nganjukkab/UserActivity$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lgo/id/absenmobile/nganjukkab/UserActivity$$ExternalSyntheticLambda1;-><init>(Lgo/id/absenmobile/nganjukkab/UserActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 117
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/UserActivity;->layoutUser:Landroid/widget/LinearLayout;

    new-instance v1, Lgo/id/absenmobile/nganjukkab/UserActivity$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lgo/id/absenmobile/nganjukkab/UserActivity$$ExternalSyntheticLambda2;-><init>(Lgo/id/absenmobile/nganjukkab/UserActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 121
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/UserActivity;->layoutHistory:Landroid/widget/LinearLayout;

    new-instance v1, Lgo/id/absenmobile/nganjukkab/UserActivity$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lgo/id/absenmobile/nganjukkab/UserActivity$$ExternalSyntheticLambda3;-><init>(Lgo/id/absenmobile/nganjukkab/UserActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 541
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/UserActivity;->buttonRekam:Landroid/widget/Button;

    if-ne p1, v0, :cond_7

    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/UserActivity;->openRekamWajah()V

    .line 542
    :cond_7
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/UserActivity;->buttonLogout:Landroid/widget/Button;

    if-ne p1, v0, :cond_e

    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/UserActivity;->logout()V

    .line 543
    :cond_e
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/UserActivity;->buttonSimpan:Landroid/widget/Button;

    if-ne p1, v0, :cond_15

    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/UserActivity;->simpan_password()V

    .line 544
    :cond_15
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/UserActivity;->layDownloadMatriks:Landroid/widget/LinearLayout;

    if-ne p1, v0, :cond_1c

    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/UserActivity;->downloadKelengkapan()V

    .line 545
    :cond_1c
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/UserActivity;->layUploadMatriks:Landroid/widget/LinearLayout;

    if-ne p1, v0, :cond_23

    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/UserActivity;->uploadMatriks()V

    .line 546
    :cond_23
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/UserActivity;->layDownloadLokasi:Landroid/widget/LinearLayout;

    if-ne p1, v0, :cond_2a

    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/UserActivity;->downloadLokasi()V

    .line 547
    :cond_2a
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/UserActivity;->layDownloadShift:Landroid/widget/LinearLayout;

    if-ne p1, v0, :cond_31

    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/UserActivity;->downloadShift()V

    .line 548
    :cond_31
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/UserActivity;->layDownloadRiwayat:Landroid/widget/LinearLayout;

    if-ne p1, v0, :cond_38

    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/UserActivity;->downloadRiwayat()V

    :cond_38
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 2

    .line 46
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0b0026

    .line 47
    invoke-virtual {p0, p1}, Lgo/id/absenmobile/nganjukkab/UserActivity;->setContentView(I)V

    .line 49
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/UserActivity;->checkLogin()V

    .line 50
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/UserActivity;->initializeComponents()V

    .line 51
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/UserActivity;->getKelengkapanLocal()V

    .line 52
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/UserActivity;->menu_bottom()V

    return-void
.end method

.method protected openRekamWajah()V
    .registers 7

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/16 v3, 0xc8

    const-string v4, "0"

    const-string v5, ""

    move-object v0, p0

    .line 536
    invoke-static/range {v0 .. v5}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->start(Landroid/app/Activity;IIILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected simpan_password()V
    .registers 4

    .line 189
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/UserActivity;->editPassword:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    .line 190
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1f

    .line 191
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/UserActivity;->editPassword:Landroid/widget/EditText;

    const-string v1, "Kolom ini harus dilengkapi"

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setError(Ljava/lang/CharSequence;)V

    .line 192
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/UserActivity;->editPassword:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    return-void

    .line 196
    :cond_1f
    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/UserActivity;->buttonSimpan:Landroid/widget/Button;

    const-string v2, "Loading ..."

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 198
    invoke-static {}, Lgo/id/absenmobile/nganjukkab/RetrofitClient;->getInstance()Lgo/id/absenmobile/nganjukkab/RetrofitClient;

    move-result-object v1

    .line 199
    invoke-virtual {v1}, Lgo/id/absenmobile/nganjukkab/RetrofitClient;->getApi()Lgo/id/absenmobile/nganjukkab/Api;

    move-result-object v1

    iget-object v2, p0, Lgo/id/absenmobile/nganjukkab/UserActivity;->token:Ljava/lang/String;

    .line 200
    invoke-interface {v1, v2, v0}, Lgo/id/absenmobile/nganjukkab/Api;->change_password(Ljava/lang/String;Ljava/lang/String;)Lretrofit2/Call;

    move-result-object v0

    .line 201
    new-instance v1, Lgo/id/absenmobile/nganjukkab/UserActivity$2;

    invoke-direct {v1, p0}, Lgo/id/absenmobile/nganjukkab/UserActivity$2;-><init>(Lgo/id/absenmobile/nganjukkab/UserActivity;)V

    invoke-interface {v0, v1}, Lretrofit2/Call;->enqueue(Lretrofit2/Callback;)V

    return-void
.end method

.method protected uploadMatriks()V
    .registers 5

    .line 231
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/UserActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "nganjuk_absensi"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lgo/id/absenmobile/nganjukkab/UserActivity;->pegawai_id:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "dataset"

    const-string v3, ""

    .line 232
    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 234
    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_34

    const-string v0, "Anda Belum Rekam Wajah"

    .line 235
    invoke-static {p0, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    :cond_34
    const v1, 0x7f0800f1

    .line 239
    invoke-virtual {p0, v1}, Lgo/id/absenmobile/nganjukkab/UserActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    const v2, 0x7f07008f

    .line 240
    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 242
    invoke-static {}, Lgo/id/absenmobile/nganjukkab/RetrofitClient;->getInstance()Lgo/id/absenmobile/nganjukkab/RetrofitClient;

    move-result-object v2

    .line 243
    invoke-virtual {v2}, Lgo/id/absenmobile/nganjukkab/RetrofitClient;->getApi()Lgo/id/absenmobile/nganjukkab/Api;

    move-result-object v2

    iget-object v3, p0, Lgo/id/absenmobile/nganjukkab/UserActivity;->token:Ljava/lang/String;

    .line 244
    invoke-interface {v2, v3, v0}, Lgo/id/absenmobile/nganjukkab/Api;->backupwajah(Ljava/lang/String;Ljava/lang/String;)Lretrofit2/Call;

    move-result-object v0

    .line 245
    new-instance v2, Lgo/id/absenmobile/nganjukkab/UserActivity$3;

    invoke-direct {v2, p0, v1}, Lgo/id/absenmobile/nganjukkab/UserActivity$3;-><init>(Lgo/id/absenmobile/nganjukkab/UserActivity;Landroid/widget/ImageView;)V

    invoke-interface {v0, v2}, Lretrofit2/Call;->enqueue(Lretrofit2/Callback;)V

    return-void
.end method
