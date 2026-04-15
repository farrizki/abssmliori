# classes.dex

.class public Lgo/id/absenmobile/nganjukkab/LokasiActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "LokasiActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field protected akhir:Ljava/lang/String;

.field protected awal:Ljava/lang/String;

.field protected buttonKembali:Landroid/widget/LinearLayout;

.field protected hariKe:Ljava/lang/String;

.field protected kode:Ljava/lang/String;

.field protected listLokasi:Landroidx/recyclerview/widget/RecyclerView;

.field protected lokasiAdapter:Lgo/id/absenmobile/nganjukkab/LokasiAdapter;

.field protected lokasiModels:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lgo/id/absenmobile/nganjukkab/LokasiModel;",
            ">;"
        }
    .end annotation
.end field

.field protected pegawaiId:Ljava/lang/String;

.field protected satkerId:Ljava/lang/String;

.field protected stroke:Ljava/lang/String;

.field protected tanggal:Ljava/lang/String;

.field protected textJudulLokasi:Landroid/widget/TextView;

.field protected token:Ljava/lang/String;

.field protected waktu:Ljava/lang/String;

.field protected waktuServer:Ljava/util/Date;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 29
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    .line 36
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->lokasiModels:Ljava/util/List;

    const-string v0, ""

    .line 38
    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->pegawaiId:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method protected autoTime()V
    .registers 5

    .line 114
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lgo/id/absenmobile/nganjukkab/LokasiActivity$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lgo/id/absenmobile/nganjukkab/LokasiActivity$$ExternalSyntheticLambda0;-><init>(Lgo/id/absenmobile/nganjukkab/LokasiActivity;)V

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method protected checkLogin()V
    .registers 4

    .line 82
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "nganjuk_absensi"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "access_token"

    const/4 v2, 0x0

    .line 83
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->token:Ljava/lang/String;

    const-string v1, "pegawai"

    .line 84
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 85
    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->token:Ljava/lang/String;

    if-nez v1, :cond_2c

    .line 86
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->finish()V

    .line 87
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lgo/id/absenmobile/nganjukkab/LoginActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 92
    :cond_2c
    :try_start_2c
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v0, "id_auto"

    .line 93
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->pegawaiId:Ljava/lang/String;

    const-string v0, "id_satker"

    .line 94
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->satkerId:Ljava/lang/String;

    const-string v0, "is_stroke"

    .line 95
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->stroke:Ljava/lang/String;
    :try_end_49
    .catch Lorg/json/JSONException; {:try_start_2c .. :try_end_49} :catch_4a

    goto :goto_4e

    :catch_4a
    move-exception v0

    .line 97
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    .line 99
    :goto_4e
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->token:Ljava/lang/String;

    if-nez v0, :cond_5f

    .line 100
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->finish()V

    .line 101
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lgo/id/absenmobile/nganjukkab/LoginActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->startActivity(Landroid/content/Intent;)V

    :cond_5f
    return-void
.end method

.method protected initializeComponents()V
    .registers 2

    const v0, 0x7f080121

    .line 106
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->listLokasi:Landroidx/recyclerview/widget/RecyclerView;

    const v0, 0x7f0801f8

    .line 107
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->textJudulLokasi:Landroid/widget/TextView;

    const v0, 0x7f08010e

    .line 109
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->buttonKembali:Landroid/widget/LinearLayout;

    .line 110
    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public synthetic lambda$autoTime$0$go-id-absenmobile-nganjukkab-LokasiActivity()V
    .registers 3

    .line 115
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->waktuServer:Ljava/util/Date;

    invoke-virtual {v0}, Ljava/util/Date;->getSeconds()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/Date;->setSeconds(I)V

    .line 116
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "HH:mm:ss"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 117
    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->waktuServer:Ljava/util/Date;

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->waktu:Ljava/lang/String;

    .line 118
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->autoTime()V

    return-void
.end method

.method protected listKehadiran()V
    .registers 11

    .line 123
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "nganjuk_absensi"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->pegawaiId:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "location"

    const-string v3, "[]"

    .line 125
    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 127
    :try_start_24
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1, v0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 128
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->lokasiModels:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 130
    :goto_2e
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge v2, v0, :cond_64

    .line 131
    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    .line 133
    new-instance v9, Lgo/id/absenmobile/nganjukkab/LokasiModel;

    const-string v3, "id"

    .line 134
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v3, "nama"

    .line 135
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v3, "latitude"

    .line 136
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v3, "longitude"

    .line 137
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v3, "radius"

    .line 138
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    move-object v3, v9

    invoke-direct/range {v3 .. v8}, Lgo/id/absenmobile/nganjukkab/LokasiModel;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 140
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->lokasiModels:Ljava/util/List;

    invoke-interface {v0, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_2e

    .line 143
    :cond_64
    new-instance v0, Lgo/id/absenmobile/nganjukkab/LokasiAdapter;

    iget-object v3, p0, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->lokasiModels:Ljava/util/List;

    iget-object v4, p0, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->kode:Ljava/lang/String;

    iget-object v5, p0, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->waktu:Ljava/lang/String;

    iget-object v6, p0, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->tanggal:Ljava/lang/String;

    iget-object v7, p0, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->awal:Ljava/lang/String;

    iget-object v8, p0, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->akhir:Ljava/lang/String;

    iget-object v9, p0, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->hariKe:Ljava/lang/String;

    move-object v1, v0

    move-object v2, p0

    invoke-direct/range {v1 .. v9}, Lgo/id/absenmobile/nganjukkab/LokasiAdapter;-><init>(Landroid/content/Context;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->lokasiAdapter:Lgo/id/absenmobile/nganjukkab/LokasiAdapter;

    .line 144
    new-instance v0, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 145
    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/LinearLayoutManager;->setOrientation(I)V

    .line 146
    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->listLokasi:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 147
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->listLokasi:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->lokasiAdapter:Lgo/id/absenmobile/nganjukkab/LokasiAdapter;

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
    :try_end_94
    .catch Lorg/json/JSONException; {:try_start_24 .. :try_end_94} :catch_95

    goto :goto_99

    :catch_95
    move-exception v0

    .line 151
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    :goto_99
    return-void
.end method

.method protected listLokasiApel()V
    .registers 11

    .line 156
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "nganjuk_absensi"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->pegawaiId:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "location_apel"

    const-string v3, "[]"

    .line 158
    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 160
    :try_start_24
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1, v0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 161
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->lokasiModels:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 163
    :goto_2e
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge v2, v0, :cond_64

    .line 164
    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    .line 166
    new-instance v9, Lgo/id/absenmobile/nganjukkab/LokasiModel;

    const-string v3, "id"

    .line 167
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v3, "nama"

    .line 168
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v3, "latitude"

    .line 169
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v3, "longitude"

    .line 170
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v3, "radius"

    .line 171
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    move-object v3, v9

    invoke-direct/range {v3 .. v8}, Lgo/id/absenmobile/nganjukkab/LokasiModel;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 173
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->lokasiModels:Ljava/util/List;

    invoke-interface {v0, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_2e

    .line 176
    :cond_64
    new-instance v0, Lgo/id/absenmobile/nganjukkab/LokasiAdapter;

    iget-object v3, p0, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->lokasiModels:Ljava/util/List;

    iget-object v4, p0, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->kode:Ljava/lang/String;

    iget-object v5, p0, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->waktu:Ljava/lang/String;

    iget-object v6, p0, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->tanggal:Ljava/lang/String;

    iget-object v7, p0, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->awal:Ljava/lang/String;

    iget-object v8, p0, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->akhir:Ljava/lang/String;

    iget-object v9, p0, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->hariKe:Ljava/lang/String;

    move-object v1, v0

    move-object v2, p0

    invoke-direct/range {v1 .. v9}, Lgo/id/absenmobile/nganjukkab/LokasiAdapter;-><init>(Landroid/content/Context;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->lokasiAdapter:Lgo/id/absenmobile/nganjukkab/LokasiAdapter;

    .line 177
    new-instance v0, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 178
    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/LinearLayoutManager;->setOrientation(I)V

    .line 179
    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->listLokasi:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 180
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->listLokasi:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->lokasiAdapter:Lgo/id/absenmobile/nganjukkab/LokasiAdapter;

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
    :try_end_94
    .catch Lorg/json/JSONException; {:try_start_24 .. :try_end_94} :catch_95

    goto :goto_99

    :catch_95
    move-exception v0

    .line 184
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    :goto_99
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 190
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->buttonKembali:Landroid/widget/LinearLayout;

    if-ne p1, v0, :cond_7

    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->finish()V

    :cond_7
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 5

    .line 45
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0b0021

    .line 46
    invoke-virtual {p0, p1}, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->setContentView(I)V

    .line 48
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->checkLogin()V

    .line 49
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->initializeComponents()V

    .line 51
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "kode"

    .line 52
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->kode:Ljava/lang/String;

    const-string v0, "tanggal"

    .line 53
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->tanggal:Ljava/lang/String;

    const-string v0, "awal"

    .line 54
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->awal:Ljava/lang/String;

    const-string v0, "akhir"

    .line 55
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->akhir:Ljava/lang/String;

    const-string v0, "waktu"

    .line 56
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->waktu:Ljava/lang/String;

    const-string v0, "hari_ke"

    .line 57
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->hariKe:Ljava/lang/String;

    .line 60
    new-instance p1, Ljava/text/SimpleDateFormat;

    const-string v0, "HH:mm:ss"

    invoke-direct {p1, v0}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 62
    :try_start_4a
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->waktu:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p1

    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->waktuServer:Ljava/util/Date;

    .line 63
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->autoTime()V
    :try_end_55
    .catch Ljava/text/ParseException; {:try_start_4a .. :try_end_55} :catch_56

    goto :goto_5a

    :catch_56
    move-exception p1

    .line 65
    invoke-virtual {p1}, Ljava/text/ParseException;->printStackTrace()V

    .line 69
    :goto_5a
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->kode:Ljava/lang/String;

    const-string v0, "D"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_67

    const-string p1, "Datang"

    goto :goto_69

    :cond_67
    const-string p1, ""

    .line 70
    :goto_69
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->kode:Ljava/lang/String;

    const-string v1, "P"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_75

    const-string p1, "Pulang"

    .line 71
    :cond_75
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->kode:Ljava/lang/String;

    const-string v1, "A"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_81

    const-string p1, "Apel"

    .line 72
    :cond_81
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->textJudulLokasi:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Proses Kehadiran "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 73
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/LokasiActivity;->listKehadiran()V

    return-void
.end method
