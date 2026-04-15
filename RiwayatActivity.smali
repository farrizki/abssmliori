# classes.dex

.class public Lgo/id/absenmobile/nganjukkab/RiwayatActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "RiwayatActivity.java"


# static fields
.field static final synthetic $assertionsDisabled:Z

.field protected static final listBulan:[Ljava/lang/String;

.field protected static final listTahun:[Ljava/lang/String;


# instance fields
.field protected bulan:Ljava/lang/String;

.field protected buttonCari:Landroid/widget/Button;

.field protected layoutHistory:Landroid/widget/LinearLayout;

.field protected layoutHome:Landroid/widget/LinearLayout;

.field protected layoutTidakHadir:Landroid/widget/LinearLayout;

.field protected layoutUser:Landroid/widget/LinearLayout;

.field private list:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field protected listRiwayat:Landroidx/recyclerview/widget/RecyclerView;

.field protected pegawaiId:Ljava/lang/String;

.field protected riwayatAdapter:Lgo/id/absenmobile/nganjukkab/RiwayatAdapter;

.field protected riwayatModels:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lgo/id/absenmobile/nganjukkab/RiwayatModel;",
            ">;"
        }
    .end annotation
.end field

.field protected spinnerBulan:Landroid/widget/Spinner;

.field protected spinnerTahun:Landroid/widget/Spinner;

.field protected tahun:Ljava/lang/String;

.field protected textPersentase:Landroid/widget/TextView;

.field protected token:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 12

    const-string v0, "1. Januari"

    const-string v1, "2. Februari"

    const-string v2, "3. Maret"

    const-string v3, "4. April"

    const-string v4, "5. Mei"

    const-string v5, "6. Juni"

    const-string v6, "7. Juli"

    const-string v7, "8. Agustus"

    const-string v8, "9. September"

    const-string v9, "10. Oktober"

    const-string v10, "11. Nopember"

    const-string v11, "12. Desember"

    .line 50
    filled-new-array/range {v0 .. v11}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->listBulan:[Ljava/lang/String;

    const-string v0, "2026"

    const-string v1, "2025"

    const-string v2, "2024"

    const-string v3, "2023"

    .line 64
    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->listTahun:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 36
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    .line 45
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->list:Ljava/util/ArrayList;

    .line 48
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->riwayatModels:Ljava/util/List;

    return-void
.end method


# virtual methods
.method protected checkHariLibur(Lorg/json/JSONArray;Ljava/lang/String;)Z
    .registers 11

    .line 253
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    if-lt v0, v1, :cond_e

    .line 254
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 258
    :goto_11
    :try_start_11
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v1, v3, :cond_4f

    .line 259
    invoke-virtual {p1, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "tanggal_awal"

    .line 260
    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "tanggal_akhir"

    .line 261
    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 263
    invoke-virtual {v0, v4}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v5

    .line 264
    invoke-virtual {v0, v3}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v6

    .line 265
    invoke-virtual {v0, p2}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v7

    .line 266
    invoke-virtual {v7, v5}, Ljava/util/Date;->after(Ljava/util/Date;)Z

    move-result v5

    if-nez v5, :cond_3f

    invoke-virtual {p2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4c

    :cond_3f
    invoke-virtual {v7, v6}, Ljava/util/Date;->before(Ljava/util/Date;)Z

    move-result v4

    if-nez v4, :cond_4b

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_49
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_49} :catch_4f

    if-eqz v3, :cond_4c

    :cond_4b
    const/4 v2, 0x1

    :cond_4c
    add-int/lit8 v1, v1, 0x1

    goto :goto_11

    :catch_4f
    :cond_4f
    return v2
.end method

.method protected checkLogin()V
    .registers 4

    .line 81
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "nganjuk_absensi"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "access_token"

    const/4 v2, 0x0

    .line 82
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->token:Ljava/lang/String;

    const-string v1, "pegawai"

    .line 83
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 85
    :try_start_1a
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v0, "id_auto"

    .line 86
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->pegawaiId:Ljava/lang/String;
    :try_end_27
    .catch Lorg/json/JSONException; {:try_start_1a .. :try_end_27} :catch_28

    goto :goto_2c

    :catch_28
    move-exception v0

    .line 88
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    .line 91
    :goto_2c
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->token:Ljava/lang/String;

    if-nez v0, :cond_3d

    .line 92
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->finish()V

    .line 93
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lgo/id/absenmobile/nganjukkab/LoginActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->startActivity(Landroid/content/Intent;)V

    :cond_3d
    return-void
.end method

.method protected getLogLocal()V
    .registers 40

    move-object/from16 v1, p0

    const-string v0, "tanggal"

    .line 279
    invoke-virtual/range {p0 .. p0}, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "nganjuk_absensi"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v1, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->pegawaiId:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v3, "log_attendance"

    const-string v5, "[]"

    .line 280
    invoke-interface {v2, v3, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 282
    :try_start_28
    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3, v2}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 283
    iget-object v2, v1, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->riwayatModels:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 288
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    .line 290
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    const/4 v6, 0x0

    .line 291
    :goto_3d
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge v6, v7, :cond_4d

    .line 292
    invoke-virtual {v3, v6}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    invoke-interface {v5, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_3d

    .line 294
    :cond_4d
    new-instance v6, Lgo/id/absenmobile/nganjukkab/RiwayatActivity$3;

    invoke-direct {v6, v1}, Lgo/id/absenmobile/nganjukkab/RiwayatActivity$3;-><init>(Lgo/id/absenmobile/nganjukkab/RiwayatActivity;)V

    invoke-static {v5, v6}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    const/4 v6, 0x0

    .line 317
    :goto_56
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge v6, v7, :cond_66

    .line 318
    invoke-interface {v5, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v2, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    add-int/lit8 v6, v6, 0x1

    goto :goto_56

    :cond_66
    const/4 v3, 0x0

    .line 322
    :goto_67
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v3, v5, :cond_15f

    .line 323
    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    .line 325
    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x7

    .line 326
    invoke-virtual {v6, v4, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    .line 331
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v8, v1, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->tahun:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "-"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v1, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->bulan:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_15b

    .line 332
    new-instance v6, Lgo/id/absenmobile/nganjukkab/RiwayatModel;

    const-string v7, "id"

    .line 333
    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v7, "pegawai_id"

    .line 334
    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v7, "satker_id"

    .line 335
    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 336
    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const-string v7, "kode_datang"

    .line 337
    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    const-string v7, "lokasi_datang_id"

    .line 338
    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    const-string v7, "waktu_datang"

    .line 339
    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    const-string v7, "shift_datang"

    .line 340
    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    const-string v7, "lat_lng_datang"

    .line 341
    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    const-string v7, "durasi_tl"

    .line 342
    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v17

    const-string v7, "keterangan_datang"

    .line 343
    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v18

    const-string v7, "skor_datang"

    .line 344
    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v19

    const-string v7, "kode_pulang"

    .line 345
    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v20

    const-string v7, "lokasi_pulang_id"

    .line 346
    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v21

    const-string v7, "waktu_pulang"

    .line 347
    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v22

    const-string v7, "shift_pulang"

    .line 348
    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v23

    const-string v7, "lat_lng_pulang"

    .line 349
    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v24

    const-string v7, "durasi_psw"

    .line 350
    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v25

    const-string v7, "keterangan_pulang"

    .line 351
    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v26

    const-string v7, "skor_pulang"

    .line 352
    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v27

    const-string v7, "lokasi_apel_id"

    .line 353
    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v28

    const-string v7, "waktu_apel"

    .line 354
    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v29

    const-string v7, "lat_lng_apel"

    .line 355
    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v30

    const-string v7, "kode"

    .line 356
    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v31

    const-string v7, "keterangan"

    .line 357
    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v32

    const-string v7, "file_izin"

    .line 358
    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v33

    const-string v7, "skor"

    .line 359
    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v34

    const-string v7, "is_verified"

    .line 360
    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v35

    const-string v7, "lokasi_datang"

    .line 361
    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v36

    const-string v7, "lokasi_pulang"

    .line 362
    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v37

    const-string v7, "lokasi_apel"

    .line 363
    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v38

    move-object v7, v6

    invoke-direct/range {v7 .. v38}, Lgo/id/absenmobile/nganjukkab/RiwayatModel;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 365
    iget-object v5, v1, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->riwayatModels:Ljava/util/List;

    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_15b
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_67

    .line 374
    :cond_15f
    iget-object v0, v1, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->textPersentase:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const/high16 v3, 0x42c80000  # 100.0f

    invoke-static {v3}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "%"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 376
    new-instance v0, Lgo/id/absenmobile/nganjukkab/RiwayatAdapter;

    iget-object v2, v1, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->riwayatModels:Ljava/util/List;

    invoke-direct {v0, v1, v2}, Lgo/id/absenmobile/nganjukkab/RiwayatAdapter;-><init>(Landroid/content/Context;Ljava/util/List;)V

    iput-object v0, v1, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->riwayatAdapter:Lgo/id/absenmobile/nganjukkab/RiwayatAdapter;

    .line 377
    new-instance v0, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual/range {p0 .. p0}, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v0, v2}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    .line 378
    invoke-virtual {v0, v2}, Landroidx/recyclerview/widget/LinearLayoutManager;->setOrientation(I)V

    .line 379
    iget-object v2, v1, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->listRiwayat:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v2, v0}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 380
    iget-object v0, v1, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->listRiwayat:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v2, v1, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->riwayatAdapter:Lgo/id/absenmobile/nganjukkab/RiwayatAdapter;

    invoke-virtual {v0, v2}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
    :try_end_19d
    .catch Lorg/json/JSONException; {:try_start_28 .. :try_end_19d} :catch_19e

    goto :goto_1a2

    :catch_19e
    move-exception v0

    .line 383
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    :goto_1a2
    return-void
.end method

.method protected initializeComponents()V
    .registers 7

    const v0, 0x7f0801bc

    .line 98
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->spinnerBulan:Landroid/widget/Spinner;

    const v0, 0x7f0801be

    .line 99
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->spinnerTahun:Landroid/widget/Spinner;

    const v0, 0x7f080207

    .line 100
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->textPersentase:Landroid/widget/TextView;

    const v0, 0x7f080124

    .line 101
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->listRiwayat:Landroidx/recyclerview/widget/RecyclerView;

    const v0, 0x7f08006a

    .line 102
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->buttonCari:Landroid/widget/Button;

    .line 103
    new-instance v1, Lgo/id/absenmobile/nganjukkab/RiwayatActivity$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lgo/id/absenmobile/nganjukkab/RiwayatActivity$$ExternalSyntheticLambda0;-><init>(Lgo/id/absenmobile/nganjukkab/RiwayatActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 105
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "M"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 106
    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    .line 107
    invoke-virtual {v0, v1}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->bulan:Ljava/lang/String;

    .line 108
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_6d

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "0"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->bulan:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->bulan:Ljava/lang/String;

    .line 110
    :cond_6d
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v2

    .line 111
    invoke-virtual {v2, v3}, Ljava/util/Calendar;->get(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->tahun:Ljava/lang/String;

    .line 113
    new-instance v2, Landroid/widget/ArrayAdapter;

    sget-object v4, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->listBulan:[Ljava/lang/String;

    const v5, 0x1090009

    invoke-direct {v2, p0, v5, v4}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    .line 114
    iget-object v4, p0, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->spinnerBulan:Landroid/widget/Spinner;

    invoke-virtual {v4, v2}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 115
    iget-object v4, p0, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->spinnerBulan:Landroid/widget/Spinner;

    invoke-virtual {v0, v1}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    sub-int/2addr v0, v3

    invoke-virtual {v4, v0}, Landroid/widget/Spinner;->setSelection(I)V

    .line 116
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->spinnerBulan:Landroid/widget/Spinner;

    new-instance v1, Lgo/id/absenmobile/nganjukkab/RiwayatActivity$1;

    invoke-direct {v1, p0, v2}, Lgo/id/absenmobile/nganjukkab/RiwayatActivity$1;-><init>(Lgo/id/absenmobile/nganjukkab/RiwayatActivity;Landroid/widget/ArrayAdapter;)V

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 132
    new-instance v0, Landroid/widget/ArrayAdapter;

    sget-object v1, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->listTahun:[Ljava/lang/String;

    invoke-direct {v0, p0, v5, v1}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    .line 133
    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->spinnerTahun:Landroid/widget/Spinner;

    invoke-virtual {v1, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 134
    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->spinnerTahun:Landroid/widget/Spinner;

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Landroid/widget/Spinner;->setSelection(I)V

    .line 135
    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->spinnerTahun:Landroid/widget/Spinner;

    new-instance v2, Lgo/id/absenmobile/nganjukkab/RiwayatActivity$2;

    invoke-direct {v2, p0, v0}, Lgo/id/absenmobile/nganjukkab/RiwayatActivity$2;-><init>(Lgo/id/absenmobile/nganjukkab/RiwayatActivity;Landroid/widget/ArrayAdapter;)V

    invoke-virtual {v1, v2}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    return-void
.end method

.method public synthetic lambda$initializeComponents$0$go-id-absenmobile-nganjukkab-RiwayatActivity(Landroid/view/View;)V
    .registers 2

    .line 103
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->getLogLocal()V

    return-void
.end method

.method public synthetic lambda$menu_bottom$1$go-id-absenmobile-nganjukkab-RiwayatActivity(Landroid/view/View;)V
    .registers 4

    .line 158
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->finish()V

    .line 159
    new-instance p1, Landroid/content/Intent;

    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Lgo/id/absenmobile/nganjukkab/HomeActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public synthetic lambda$menu_bottom$2$go-id-absenmobile-nganjukkab-RiwayatActivity(Landroid/view/View;)V
    .registers 4

    .line 162
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->finish()V

    .line 163
    new-instance p1, Landroid/content/Intent;

    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public synthetic lambda$menu_bottom$3$go-id-absenmobile-nganjukkab-RiwayatActivity(Landroid/view/View;)V
    .registers 4

    .line 166
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->finish()V

    .line 167
    new-instance p1, Landroid/content/Intent;

    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Lgo/id/absenmobile/nganjukkab/UserActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public synthetic lambda$menu_bottom$4$go-id-absenmobile-nganjukkab-RiwayatActivity(Landroid/view/View;)V
    .registers 4

    .line 170
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->finish()V

    .line 171
    new-instance p1, Landroid/content/Intent;

    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method protected menu_bottom()V
    .registers 3

    const v0, 0x7f08010c

    .line 152
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->layoutHome:Landroid/widget/LinearLayout;

    const v0, 0x7f08010b

    .line 153
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->layoutHistory:Landroid/widget/LinearLayout;

    const v0, 0x7f080111

    .line 154
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->layoutTidakHadir:Landroid/widget/LinearLayout;

    const v0, 0x7f080112

    .line 155
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->layoutUser:Landroid/widget/LinearLayout;

    .line 157
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->layoutHome:Landroid/widget/LinearLayout;

    new-instance v1, Lgo/id/absenmobile/nganjukkab/RiwayatActivity$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lgo/id/absenmobile/nganjukkab/RiwayatActivity$$ExternalSyntheticLambda1;-><init>(Lgo/id/absenmobile/nganjukkab/RiwayatActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 161
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->layoutTidakHadir:Landroid/widget/LinearLayout;

    new-instance v1, Lgo/id/absenmobile/nganjukkab/RiwayatActivity$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lgo/id/absenmobile/nganjukkab/RiwayatActivity$$ExternalSyntheticLambda2;-><init>(Lgo/id/absenmobile/nganjukkab/RiwayatActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 165
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->layoutUser:Landroid/widget/LinearLayout;

    new-instance v1, Lgo/id/absenmobile/nganjukkab/RiwayatActivity$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lgo/id/absenmobile/nganjukkab/RiwayatActivity$$ExternalSyntheticLambda3;-><init>(Lgo/id/absenmobile/nganjukkab/RiwayatActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 169
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->layoutHistory:Landroid/widget/LinearLayout;

    new-instance v1, Lgo/id/absenmobile/nganjukkab/RiwayatActivity$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lgo/id/absenmobile/nganjukkab/RiwayatActivity$$ExternalSyntheticLambda4;-><init>(Lgo/id/absenmobile/nganjukkab/RiwayatActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 2

    .line 70
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0b0024

    .line 71
    invoke-virtual {p0, p1}, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->setContentView(I)V

    .line 73
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->checkLogin()V

    .line 74
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->initializeComponents()V

    .line 75
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->getLogLocal()V

    .line 77
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->menu_bottom()V

    return-void
.end method

.method protected tampilkan_riwayat()V
    .registers 1

    return-void
.end method
