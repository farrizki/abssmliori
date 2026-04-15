# classes.dex

.class public Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;
.super Lgo/id/absenmobile/nganjukkab/AbsensiBaseActivity;
.source "PetaLokasiActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field private static final CAMERA_REQUEST:I = 0x760

.field private static final FACERECOG_REQUEST:I = 0xd2


# instance fields
.field protected akhir:Ljava/lang/String;

.field protected awal:Ljava/lang/String;

.field protected buttonAbsen:Landroid/widget/Button;

.field protected buttonKembali:Landroid/widget/LinearLayout;

.field protected currentVersion:Ljava/lang/String;

.field private geoLokasiAbsensi:Lorg/osmdroid/util/GeoPoint;

.field protected hariKe:Ljava/lang/String;

.field protected jarak:D

.field protected jarak_valid:Ljava/lang/Boolean;

.field protected kode:Ljava/lang/String;

.field protected lat:Ljava/lang/String;

.field protected latPegawai:Ljava/lang/String;

.field protected lng:Ljava/lang/String;

.field protected lngPegawai:Ljava/lang/String;

.field protected lokasi_id:Ljava/lang/String;

.field protected mapView:Lorg/osmdroid/views/MapView;

.field protected nama:Ljava/lang/String;

.field protected pegawai_id:Ljava/lang/String;

.field protected radius:Ljava/lang/String;

.field protected satker_id:Ljava/lang/String;

.field protected statusGps:Ljava/lang/Boolean;

.field protected stroke:Ljava/lang/String;

.field protected tanggal:Ljava/lang/String;

.field protected textInformasiLokasi:Landroid/widget/TextView;

.field protected token:Ljava/lang/String;

.field protected waktu:Ljava/lang/String;

.field protected waktuServer:Ljava/util/Date;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    .line 58
    invoke-direct {p0}, Lgo/id/absenmobile/nganjukkab/AbsensiBaseActivity;-><init>()V

    const-wide/16 v0, 0x0

    .line 65
    iput-wide v0, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->jarak:D

    const/4 v0, 0x0

    .line 66
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->jarak_valid:Ljava/lang/Boolean;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->statusGps:Ljava/lang/Boolean;

    const-string v0, "23"

    .line 72
    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->currentVersion:Ljava/lang/String;

    return-void
.end method

.method static synthetic lambda$prosesAbsen$2(Landroid/content/DialogInterface;I)V
    .registers 2

    .line 255
    invoke-interface {p0}, Landroid/content/DialogInterface;->cancel()V

    return-void
.end method


# virtual methods
.method protected autoTime()V
    .registers 5

    .line 137
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity$$ExternalSyntheticLambda3;-><init>(Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;)V

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method protected checkLibur(Ljava/lang/String;)Ljava/lang/String;
    .registers 18

    move-object/from16 v1, p1

    const-string v2, ""

    .line 279
    invoke-virtual/range {p0 .. p0}, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "nganjuk_absensi"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v4, p0

    iget-object v5, v4, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->pegawai_id:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x0

    invoke-virtual {v0, v3, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v3, "list_libur"

    const-string v6, "[]"

    .line 280
    invoke-interface {v0, v3, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v7, "shift_khusus"

    .line 281
    invoke-interface {v0, v7, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    const-string v7, "shift_umum"

    .line 282
    invoke-interface {v0, v7, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v6, 0x0

    .line 286
    :try_start_36
    sget v7, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v8, 0x18

    if-lt v7, v8, :cond_43

    .line 287
    new-instance v6, Ljava/text/SimpleDateFormat;

    const-string v7, "yyyy-MM-dd"

    invoke-direct {v6, v7}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 290
    :cond_43
    invoke-virtual {v6, v1}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v7

    .line 291
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v8

    .line 292
    invoke-virtual {v8, v7}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    const/4 v9, 0x7

    .line 293
    invoke-virtual {v8, v9}, Ljava/util/Calendar;->get(I)I

    move-result v8

    packed-switch v8, :pswitch_data_172

    const/4 v9, 0x0

    goto :goto_63

    :pswitch_58  #0x7
    const/4 v9, 0x6

    goto :goto_63

    :pswitch_5a  #0x6
    const/4 v9, 0x5

    goto :goto_63

    :pswitch_5c  #0x5
    const/4 v9, 0x4

    goto :goto_63

    :pswitch_5e  #0x4
    const/4 v9, 0x3

    goto :goto_63

    :pswitch_60  #0x3
    const/4 v9, 0x2

    goto :goto_63

    :pswitch_62  #0x2
    const/4 v9, 0x1

    .line 305
    :goto_63
    :pswitch_63  #0x1
    new-instance v8, Lorg/json/JSONArray;

    invoke-direct {v8, v3}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V
    :try_end_68
    .catch Lorg/json/JSONException; {:try_start_36 .. :try_end_68} :catch_14d
    .catch Ljava/text/ParseException; {:try_start_36 .. :try_end_68} :catch_14b

    move-object v11, v2

    const/4 v3, 0x0

    .line 306
    :goto_6a
    :try_start_6a
    invoke-virtual {v8}, Lorg/json/JSONArray;->length()I

    move-result v12
    :try_end_6e
    .catch Lorg/json/JSONException; {:try_start_6a .. :try_end_6e} :catch_148
    .catch Ljava/text/ParseException; {:try_start_6a .. :try_end_6e} :catch_146

    const-string v13, "tanggal_akhir"

    const-string v14, "tanggal_awal"

    if-ge v3, v12, :cond_be

    .line 307
    :try_start_74
    invoke-virtual {v8, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v12

    .line 308
    invoke-virtual {v12, v14}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 309
    invoke-virtual {v12, v13}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 311
    invoke-virtual {v6, v14}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v15

    .line 312
    invoke-virtual {v6, v13}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v5

    .line 313
    invoke-virtual {v7, v15}, Ljava/util/Date;->after(Ljava/util/Date;)Z

    move-result v15

    if-nez v15, :cond_94

    invoke-virtual {v1, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_ba

    :cond_94
    invoke-virtual {v7, v5}, Ljava/util/Date;->before(Ljava/util/Date;)Z

    move-result v5

    if-nez v5, :cond_a0

    invoke-virtual {v1, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_ba

    .line 314
    :cond_a0
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, ";LBR;"

    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, "nama"

    invoke-virtual {v12, v13}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    :cond_ba
    add-int/lit8 v3, v3, 0x1

    const/4 v5, 0x0

    goto :goto_6a

    .line 336
    :cond_be
    invoke-virtual {v11, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_152

    .line 337
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2, v0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x0

    const/4 v3, 0x0

    .line 339
    :goto_cb
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v0, v5, :cond_152

    .line 340
    invoke-virtual {v2, v0}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    if-nez v3, :cond_143

    .line 343
    invoke-virtual {v5, v14}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 344
    invoke-virtual {v5, v13}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 346
    invoke-virtual {v6, v8}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v15

    .line 347
    invoke-virtual {v6, v12}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v10

    .line 348
    invoke-virtual {v7, v15}, Ljava/util/Date;->after(Ljava/util/Date;)Z

    move-result v15

    if-nez v15, :cond_f3

    invoke-virtual {v1, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_143

    :cond_f3
    invoke-virtual {v7, v10}, Ljava/util/Date;->before(Ljava/util/Date;)Z

    move-result v8

    if-nez v8, :cond_ff

    invoke-virtual {v1, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_143

    :cond_ff
    const-string v3, "jamKerja"

    .line 350
    invoke-virtual {v5, v3}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    const/4 v5, 0x0

    .line 351
    :goto_106
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v5, v8, :cond_142

    .line 352
    invoke-virtual {v3, v5}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    const-string v10, "kode"

    .line 353
    invoke-virtual {v8, v10}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v9}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_13f

    const-string v10, "flag_libur"

    .line 354
    invoke-virtual {v8, v10}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v10, "1"

    .line 355
    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_13f

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, ";LBR;Libur Shift"

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11
    :try_end_13f
    .catch Lorg/json/JSONException; {:try_start_74 .. :try_end_13f} :catch_148
    .catch Ljava/text/ParseException; {:try_start_74 .. :try_end_13f} :catch_146

    :cond_13f
    add-int/lit8 v5, v5, 0x1

    goto :goto_106

    :cond_142
    const/4 v3, 0x1

    :cond_143
    add-int/lit8 v0, v0, 0x1

    goto :goto_cb

    :catch_146
    move-exception v0

    goto :goto_149

    :catch_148
    move-exception v0

    :goto_149
    move-object v2, v11

    goto :goto_14e

    :catch_14b
    move-exception v0

    goto :goto_14e

    :catch_14d
    move-exception v0

    .line 363
    :goto_14e
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    move-object v11, v2

    .line 365
    :cond_152
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "simpanAbsen: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TAG"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v11

    nop

    :pswitch_data_172
    .packed-switch 0x1
        :pswitch_63  #00000001
        :pswitch_62  #00000002
        :pswitch_60  #00000003
        :pswitch_5e  #00000004
        :pswitch_5c  #00000005
        :pswitch_5a  #00000006
        :pswitch_58  #00000007
    .end packed-switch
.end method

.method protected checkLogin()V
    .registers 4

    .line 84
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "nganjuk_absensi"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "access_token"

    const/4 v2, 0x0

    .line 85
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->token:Ljava/lang/String;

    const-string v1, "pegawai"

    .line 86
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 89
    :try_start_1a
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v0, "id_auto"

    .line 90
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->pegawai_id:Ljava/lang/String;

    const-string v0, "is_stroke"

    .line 91
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->stroke:Ljava/lang/String;

    const-string v0, "id_satker"

    .line 92
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->satker_id:Ljava/lang/String;
    :try_end_37
    .catch Lorg/json/JSONException; {:try_start_1a .. :try_end_37} :catch_38

    goto :goto_3c

    :catch_38
    move-exception v0

    .line 94
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    .line 96
    :goto_3c
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->token:Ljava/lang/String;

    if-nez v0, :cond_4d

    .line 97
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->finish()V

    .line 98
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lgo/id/absenmobile/nganjukkab/LoginActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->startActivity(Landroid/content/Intent;)V

    :cond_4d
    return-void
.end method

.method public getDisplayMetrics()Landroid/util/DisplayMetrics;
    .registers 2

    .line 194
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    return-object v0
.end method

.method public getMapView()Lorg/osmdroid/views/MapView;
    .registers 2

    .line 147
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->mapView:Lorg/osmdroid/views/MapView;

    return-object v0
.end method

.method public getMyLocationNewOverlay()Lorg/osmdroid/views/overlay/mylocation/MyLocationNewOverlay;
    .registers 4

    .line 152
    new-instance v0, Lorg/osmdroid/views/overlay/mylocation/MyLocationNewOverlay;

    new-instance v1, Lorg/osmdroid/views/overlay/mylocation/GpsMyLocationProvider;

    invoke-direct {v1, p0}, Lorg/osmdroid/views/overlay/mylocation/GpsMyLocationProvider;-><init>(Landroid/content/Context;)V

    iget-object v2, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->mapView:Lorg/osmdroid/views/MapView;

    invoke-direct {v0, v1, v2}, Lorg/osmdroid/views/overlay/mylocation/MyLocationNewOverlay;-><init>(Lorg/osmdroid/views/overlay/mylocation/IMyLocationProvider;Lorg/osmdroid/views/MapView;)V

    .line 153
    invoke-virtual {v0}, Lorg/osmdroid/views/overlay/mylocation/MyLocationNewOverlay;->enableMyLocation()Z

    .line 154
    invoke-virtual {v0}, Lorg/osmdroid/views/overlay/mylocation/MyLocationNewOverlay;->enableFollowLocation()V

    const/4 v1, 0x1

    .line 155
    invoke-virtual {v0, v1}, Lorg/osmdroid/views/overlay/mylocation/MyLocationNewOverlay;->setDrawAccuracyEnabled(Z)V

    return-object v0
.end method

.method public getStartMaker()Lorg/osmdroid/views/overlay/Marker;
    .registers 4

    .line 200
    new-instance v0, Lorg/osmdroid/views/overlay/Marker;

    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->mapView:Lorg/osmdroid/views/MapView;

    invoke-direct {v0, v1}, Lorg/osmdroid/views/overlay/Marker;-><init>(Lorg/osmdroid/views/MapView;)V

    .line 201
    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->geoLokasiAbsensi:Lorg/osmdroid/util/GeoPoint;

    invoke-virtual {v0, v1}, Lorg/osmdroid/views/overlay/Marker;->setPosition(Lorg/osmdroid/util/GeoPoint;)V

    const/high16 v1, 0x3f000000  # 0.5f

    const/high16 v2, 0x3f800000  # 1.0f

    .line 202
    invoke-virtual {v0, v1, v2}, Lorg/osmdroid/views/overlay/Marker;->setAnchor(FF)V

    .line 203
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f070087

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/osmdroid/views/overlay/Marker;->setIcon(Landroid/graphics/drawable/Drawable;)V

    const-string v1, "Lokasi Absensi"

    .line 204
    invoke-virtual {v0, v1}, Lorg/osmdroid/views/overlay/Marker;->setTitle(Ljava/lang/String;)V

    .line 205
    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->nama:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/osmdroid/views/overlay/Marker;->setSnippet(Ljava/lang/String;)V

    return-object v0
.end method

.method protected initializeComponents()V
    .registers 6

    const v0, 0x7f0801f3

    .line 103
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->textInformasiLokasi:Landroid/widget/TextView;

    const v0, 0x7f080068

    .line 104
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->buttonAbsen:Landroid/widget/Button;

    const v0, 0x7f08010e

    .line 105
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->buttonKembali:Landroid/widget/LinearLayout;

    const v0, 0x7f080129

    .line 106
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lorg/osmdroid/views/MapView;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->mapView:Lorg/osmdroid/views/MapView;

    .line 108
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "id"

    .line 109
    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->lokasi_id:Ljava/lang/String;

    const-string v1, "nama"

    .line 110
    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->nama:Ljava/lang/String;

    const-string v1, "lat"

    .line 111
    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->lat:Ljava/lang/String;

    const-string v1, "lng"

    .line 112
    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->lng:Ljava/lang/String;

    const-string v1, "radius"

    .line 113
    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->radius:Ljava/lang/String;

    const-string v1, "kode"

    .line 114
    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->kode:Ljava/lang/String;

    const-string v1, "waktu"

    .line 115
    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->waktu:Ljava/lang/String;

    const-string v1, "tanggal"

    .line 116
    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->tanggal:Ljava/lang/String;

    const-string v1, "awal"

    .line 117
    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->awal:Ljava/lang/String;

    const-string v1, "akhir"

    .line 118
    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->akhir:Ljava/lang/String;

    const-string v1, "hari_ke"

    .line 119
    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->hariKe:Ljava/lang/String;

    .line 121
    new-instance v0, Lorg/osmdroid/util/GeoPoint;

    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->lat:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    float-to-double v1, v1

    iget-object v3, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->lng:Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v3

    float-to-double v3, v3

    invoke-direct {v0, v1, v2, v3, v4}, Lorg/osmdroid/util/GeoPoint;-><init>(DD)V

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->geoLokasiAbsensi:Lorg/osmdroid/util/GeoPoint;

    .line 123
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->buttonAbsen:Landroid/widget/Button;

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 124
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->buttonKembali:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 127
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "HH:mm:ss"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 129
    :try_start_ae
    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->waktu:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v0

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->waktuServer:Ljava/util/Date;

    .line 130
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->autoTime()V
    :try_end_b9
    .catch Ljava/text/ParseException; {:try_start_ae .. :try_end_b9} :catch_ba

    goto :goto_be

    :catch_ba
    move-exception v0

    .line 132
    invoke-virtual {v0}, Ljava/text/ParseException;->printStackTrace()V

    :goto_be
    return-void
.end method

.method public synthetic lambda$autoTime$0$go-id-absenmobile-nganjukkab-PetaLokasiActivity()V
    .registers 3

    .line 138
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->waktuServer:Ljava/util/Date;

    invoke-virtual {v0}, Ljava/util/Date;->getSeconds()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/Date;->setSeconds(I)V

    .line 139
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "HH:mm:ss"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 140
    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->waktuServer:Ljava/util/Date;

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->waktu:Ljava/lang/String;

    .line 141
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->autoTime()V

    return-void
.end method

.method public synthetic lambda$prosesAbsen$1$go-id-absenmobile-nganjukkab-PetaLokasiActivity(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 239
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 240
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->finish()V

    return-void
.end method

.method public synthetic lambda$simpanAbsen$3$go-id-absenmobile-nganjukkab-PetaLokasiActivity(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 377
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 378
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->finish()V

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .registers 4

    .line 263
    invoke-super {p0, p1, p2, p3}, Lgo/id/absenmobile/nganjukkab/AbsensiBaseActivity;->onActivityResult(IILandroid/content/Intent;)V

    const/4 p3, -0x1

    if-ne p2, p3, :cond_e

    const/16 p2, 0xd2

    if-eq p1, p2, :cond_b

    goto :goto_e

    .line 270
    :cond_b
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->simpanAbsen()V

    :cond_e
    :goto_e
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 496
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->buttonKembali:Landroid/widget/LinearLayout;

    if-ne p1, v0, :cond_7

    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->finish()V

    .line 497
    :cond_7
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->buttonAbsen:Landroid/widget/Button;

    if-ne p1, v0, :cond_e

    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->prosesAbsen()V

    :cond_e
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 3

    const v0, 0x7f0b0023

    .line 75
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->setContentView(I)V

    .line 77
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->checkLogin()V

    .line 78
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->initializeComponents()V

    .line 80
    invoke-super {p0, p1}, Lgo/id/absenmobile/nganjukkab/AbsensiBaseActivity;->onCreate(Landroid/os/Bundle;)V

    return-void
.end method

.method public onNewLocationAvailable(Landroid/location/Location;)V
    .registers 11

    .line 212
    invoke-virtual {p1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v1

    .line 213
    invoke-virtual {p1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v3

    .line 215
    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->latPegawai:Ljava/lang/String;

    .line 216
    invoke-static {v3, v4}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->lngPegawai:Ljava/lang/String;

    .line 218
    invoke-static {p0}, Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper;->getInstance(Landroid/content/Context;)Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper;

    move-result-object v0

    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->lat:Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p1

    float-to-double v5, p1

    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->lng:Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p1

    float-to-double v7, p1

    invoke-virtual/range {v0 .. v8}, Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper;->distance(DDDD)Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper;

    move-result-object p1

    invoke-virtual {p1}, Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper;->onConversionKmtoMeter()D

    move-result-wide v0

    iput-wide v0, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->jarak:D

    .line 220
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->radius:Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p1

    float-to-double v2, p1

    cmpl-double p1, v0, v2

    if-gtz p1, :cond_3d

    const/4 p1, 0x1

    goto :goto_3e

    :cond_3d
    const/4 p1, 0x0

    :goto_3e
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->jarak_valid:Ljava/lang/Boolean;

    .line 221
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->kode:Ljava/lang/String;

    const-string v0, "D"

    .line 222
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_50

    const-string p1, "Datang"

    .line 223
    :cond_50
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->kode:Ljava/lang/String;

    const-string v1, "P"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5c

    const-string p1, "Pulang"

    .line 224
    :cond_5c
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->kode:Ljava/lang/String;

    const-string v1, "A"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_68

    const-string p1, "Apel"

    .line 226
    :cond_68
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->buttonAbsen:Landroid/widget/Button;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Absen "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 228
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->jarak_valid:Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_89

    const-string p1, "(TERPENUHI)"

    goto :goto_8b

    :cond_89
    const-string p1, "(TIDAK TERPENUHI)"

    .line 229
    :goto_8b
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->textInformasiLokasi:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Nama Lokasi : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->nama:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\nJarak : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->jarak:D

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v2, "m "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method protected prosesAbsen()V
    .registers 9

    const-string v0, "location"

    .line 233
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/location/LocationManager;

    const-string v1, "gps"

    .line 234
    invoke-virtual {v0, v1}, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->statusGps:Ljava/lang/Boolean;

    .line 235
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_39

    .line 236
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "GPS anda tidak aktif!"

    .line 237
    invoke-virtual {v0, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v2, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity$$ExternalSyntheticLambda0;-><init>(Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;)V

    const-string v3, "Oke"

    .line 238
    invoke-virtual {v0, v3, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 241
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setCancelable(Z)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    return-void

    .line 246
    :cond_39
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->jarak_valid:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_4e

    const/4 v3, 0x2

    const/4 v4, 0x0

    const/16 v5, 0xd2

    .line 250
    iget-object v6, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->stroke:Ljava/lang/String;

    iget-object v7, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->kode:Ljava/lang/String;

    move-object v2, p0

    invoke-static/range {v2 .. v7}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->start(Landroid/app/Activity;IIILjava/lang/String;Ljava/lang/String;)V

    goto :goto_6b

    .line 252
    :cond_4e
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "Tidak Dapat Absen karena lokasi anda berada diluar radius !"

    .line 253
    invoke-virtual {v0, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v2

    .line 254
    invoke-virtual {v2, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setCancelable(Z)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    sget-object v2, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity$$ExternalSyntheticLambda2;->INSTANCE:Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity$$ExternalSyntheticLambda2;

    const-string v3, "OK"

    .line 255
    invoke-virtual {v1, v3, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 256
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->create()Landroidx/appcompat/app/AlertDialog;

    move-result-object v0

    .line 257
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog;->show()V

    :goto_6b
    return-void
.end method

.method public scaleDiskLokasiAbsensiOverlay()Lorg/osmdroid/views/overlay/ScaleDiskOverlay;
    .registers 6

    .line 169
    new-instance v0, Lorg/osmdroid/views/overlay/ScaleDiskOverlay;

    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->geoLokasiAbsensi:Lorg/osmdroid/util/GeoPoint;

    iget-object v2, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->radius:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    sget-object v3, Lorg/osmdroid/util/constants/GeoConstants$UnitOfMeasure;->meter:Lorg/osmdroid/util/constants/GeoConstants$UnitOfMeasure;

    invoke-direct {v0, p0, v1, v2, v3}, Lorg/osmdroid/views/overlay/ScaleDiskOverlay;-><init>(Landroid/content/Context;Lorg/osmdroid/util/GeoPoint;ILorg/osmdroid/util/constants/GeoConstants$UnitOfMeasure;)V

    .line 170
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    const/16 v2, 0x80

    .line 171
    invoke-static {v2, v2, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 172
    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 v3, 0x40000000  # 2.0f

    .line 173
    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 174
    invoke-virtual {v0, v1}, Lorg/osmdroid/views/overlay/ScaleDiskOverlay;->setCirclePaint2(Landroid/graphics/Paint;)V

    .line 175
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    .line 176
    invoke-static {v2, v2, v2, v2}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 177
    sget-object v2, Landroid/graphics/Paint$Style;->FILL_AND_STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 178
    invoke-virtual {v0, v1}, Lorg/osmdroid/views/overlay/ScaleDiskOverlay;->setCirclePaint1(Landroid/graphics/Paint;)V

    .line 179
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    const/4 v2, 0x1

    .line 180
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    const/high16 v2, -0x1000000

    .line 181
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 182
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    const/high16 v4, 0x41200000  # 10.0f

    mul-float v2, v2, v4

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 183
    invoke-virtual {v0, v1}, Lorg/osmdroid/views/overlay/ScaleDiskOverlay;->setTextPaint(Landroid/graphics/Paint;)V

    .line 184
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v2, -0x40000000  # -2.0f

    mul-float v1, v1, v2

    float-to-int v1, v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/osmdroid/views/overlay/ScaleDiskOverlay;->setLabelOffsetBottom(Ljava/lang/Integer;)V

    .line 185
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    mul-float v1, v1, v3

    float-to-int v1, v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/osmdroid/views/overlay/ScaleDiskOverlay;->setLabelOffsetTop(Ljava/lang/Integer;)V

    .line 186
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    mul-float v1, v1, v3

    float-to-int v1, v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/osmdroid/views/overlay/ScaleDiskOverlay;->setLabelOffsetLeft(Ljava/lang/Integer;)V

    .line 187
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    mul-float v1, v1, v2

    float-to-int v1, v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/osmdroid/views/overlay/ScaleDiskOverlay;->setLabelOffsetRight(Ljava/lang/Integer;)V

    const/16 v1, 0x64

    .line 188
    invoke-virtual {v0, v1}, Lorg/osmdroid/views/overlay/ScaleDiskOverlay;->setDisplaySizeMin(I)V

    const/16 v1, 0x320

    .line 189
    invoke-virtual {v0, v1}, Lorg/osmdroid/views/overlay/ScaleDiskOverlay;->setDisplaySizeMax(I)V

    return-object v0
.end method

.method public setMapView(Lorg/osmdroid/views/MapView;)V
    .registers 5

    .line 161
    invoke-virtual {p1}, Lorg/osmdroid/views/MapView;->getController()Lorg/osmdroid/api/IMapController;

    move-result-object v0

    const-wide v1, 0x4031266666666666L  # 17.15

    invoke-interface {v0, v1, v2}, Lorg/osmdroid/api/IMapController;->setZoom(D)D

    const/4 v0, 0x1

    .line 162
    invoke-virtual {p1, v0}, Lorg/osmdroid/views/MapView;->setMultiTouchControls(Z)V

    const/4 v0, 0x0

    .line 163
    invoke-virtual {p1, v0}, Lorg/osmdroid/views/MapView;->setHorizontalMapRepetitionEnabled(Z)V

    .line 164
    invoke-virtual {p1, v0}, Lorg/osmdroid/views/MapView;->setVerticalMapRepetitionEnabled(Z)V

    return-void
.end method

.method protected simpanAbsen()V
    .registers 16

    const-string v0, ""

    const-string v1, "location"

    .line 371
    invoke-virtual {p0, v1}, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/location/LocationManager;

    const-string v2, "gps"

    .line 372
    invoke-virtual {v1, v2}, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iput-object v1, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->statusGps:Ljava/lang/Boolean;

    .line 373
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_3b

    .line 374
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "GPS anda tidak aktif!"

    .line 375
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity$$ExternalSyntheticLambda1;-><init>(Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;)V

    const-string v3, "Oke"

    .line 376
    invoke-virtual {v0, v3, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 379
    invoke-virtual {v0, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setCancelable(Z)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    return-void

    .line 383
    :cond_3b
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v3, 0x0

    .line 387
    :try_start_41
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_43
    .catch Ljava/text/ParseException; {:try_start_41 .. :try_end_43} :catch_88

    const/16 v5, 0x18

    const-string v6, "yyyy-MM-dd"

    if-lt v4, v5, :cond_4e

    .line 388
    :try_start_49
    new-instance v3, Ljava/text/SimpleDateFormat;

    invoke-direct {v3, v6}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 391
    :cond_4e
    iget-object v4, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->tanggal:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v4

    .line 392
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v5

    const/4 v7, 0x1

    const/4 v8, 0x1

    :goto_5a
    if-eqz v8, :cond_8c

    .line 394
    invoke-virtual {v5, v4}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    const/4 v4, 0x5

    const/4 v8, -0x1

    .line 395
    invoke-virtual {v5, v4, v8}, Ljava/util/Calendar;->add(II)V

    .line 396
    new-instance v4, Ljava/text/SimpleDateFormat;

    invoke-direct {v4, v6}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v8

    invoke-virtual {v4, v8}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v4

    .line 397
    invoke-virtual {p0, v4}, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->checkLibur(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 398
    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_7e

    invoke-interface {v1, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 399
    :cond_7e
    invoke-virtual {v3, v4}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v4

    .line 400
    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8
    :try_end_86
    .catch Ljava/text/ParseException; {:try_start_49 .. :try_end_86} :catch_88

    xor-int/2addr v8, v7

    goto :goto_5a

    :catch_88
    move-exception v0

    .line 403
    invoke-virtual {v0}, Ljava/text/ParseException;->printStackTrace()V

    .line 407
    :cond_8c
    invoke-static {}, Lgo/id/absenmobile/nganjukkab/RetrofitClient;->getInstance()Lgo/id/absenmobile/nganjukkab/RetrofitClient;

    move-result-object v0

    .line 408
    invoke-virtual {v0}, Lgo/id/absenmobile/nganjukkab/RetrofitClient;->getApi()Lgo/id/absenmobile/nganjukkab/Api;

    move-result-object v3

    iget-object v4, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->token:Ljava/lang/String;

    iget-object v5, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->lokasi_id:Ljava/lang/String;

    iget-object v6, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->pegawai_id:Ljava/lang/String;

    iget-object v7, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->satker_id:Ljava/lang/String;

    iget-object v8, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->latPegawai:Ljava/lang/String;

    iget-object v9, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->lngPegawai:Ljava/lang/String;

    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->kode:Ljava/lang/String;

    .line 409
    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v10

    iget-object v11, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->awal:Ljava/lang/String;

    iget-object v12, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->akhir:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v13

    iget-object v14, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->currentVersion:Ljava/lang/String;

    invoke-interface/range {v3 .. v14}, Lgo/id/absenmobile/nganjukkab/Api;->attendance2(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lretrofit2/Call;

    move-result-object v0

    .line 410
    new-instance v1, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity$1;

    invoke-direct {v1, p0}, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity$1;-><init>(Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;)V

    invoke-interface {v0, v1}, Lretrofit2/Call;->enqueue(Lretrofit2/Callback;)V

    return-void
.end method
