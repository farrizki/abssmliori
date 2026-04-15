# classes.dex

.class public Lgo/id/absenmobile/nganjukkab/ShiftActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "ShiftActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field protected dateNow:Ljava/util/Date;

.field protected dateString:Ljava/lang/String;

.field protected layoutKembali:Landroid/widget/LinearLayout;

.field private final listApel:Ljava/util/ArrayList;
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

.field private final listHari:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field protected listJadwalApel:Landroid/widget/ListView;

.field private final listKhusus:Ljava/util/ArrayList;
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

.field protected listShiftKhusus:Landroid/widget/ListView;

.field protected listShiftUmum:Landroid/widget/ListView;

.field private final listUmum:Ljava/util/ArrayList;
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

.field protected pegawaiId:Ljava/lang/String;

.field protected webViewShift:Landroid/webkit/WebView;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 30
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    .line 34
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/ShiftActivity;->listApel:Ljava/util/ArrayList;

    .line 35
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/ShiftActivity;->listUmum:Ljava/util/ArrayList;

    .line 36
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/ShiftActivity;->listKhusus:Ljava/util/ArrayList;

    .line 37
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/ShiftActivity;->listHari:Ljava/util/ArrayList;

    const-string v0, ""

    .line 38
    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/ShiftActivity;->dateString:Ljava/lang/String;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/ShiftActivity;->pegawaiId:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method protected getJamApel()V
    .registers 13

    .line 109
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/ShiftActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "nganjuk_absensi"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lgo/id/absenmobile/nganjukkab/ShiftActivity;->pegawaiId:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "jam_apel"

    const-string v3, "[]"

    .line 110
    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 112
    :try_start_24
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1, v0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 113
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/ShiftActivity;->listApel:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    const/4 v0, 0x0

    .line 114
    :goto_2f
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3
    :try_end_33
    .catch Lorg/json/JSONException; {:try_start_24 .. :try_end_33} :catch_ba

    const-string v4, "jam_kerja"

    const-string v5, "hari"

    const/4 v6, 0x1

    if-ge v0, v3, :cond_8f

    .line 115
    :try_start_3a
    invoke-virtual {v1, v0}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    .line 116
    new-instance v7, Ljava/util/HashMap;

    invoke-direct {v7}, Ljava/util/HashMap;-><init>()V

    const-string v8, "jam_awal"

    .line 118
    invoke-virtual {v3, v8}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "jam_akhir"

    .line 119
    invoke-virtual {v3, v9}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 121
    iget-object v10, p0, Lgo/id/absenmobile/nganjukkab/ShiftActivity;->listHari:Ljava/util/ArrayList;

    const-string v11, "hari_apel"

    invoke-virtual {v3, v11}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    sub-int/2addr v3, v6

    invoke-virtual {v10, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v7, v5, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v3, "null"

    .line 122
    invoke-virtual {v8, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_70

    const-string v3, "Libur"

    goto :goto_84

    :cond_70
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " s/d "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_84
    invoke-virtual {v7, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 124
    iget-object v3, p0, Lgo/id/absenmobile/nganjukkab/ShiftActivity;->listApel:Ljava/util/ArrayList;

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_2f

    .line 127
    :cond_8f
    new-instance v0, Landroid/widget/SimpleAdapter;

    iget-object v3, p0, Lgo/id/absenmobile/nganjukkab/ShiftActivity;->listApel:Ljava/util/ArrayList;

    const v7, 0x7f0b0041

    filled-new-array {v5, v4}, [Ljava/lang/String;

    move-result-object v5

    const/4 v1, 0x2

    new-array v8, v1, [I

    const v1, 0x7f0801f2

    aput v1, v8, v2

    const v1, 0x7f0801f7

    aput v1, v8, v6

    move-object v1, v0

    move-object v2, p0

    move v4, v7

    move-object v6, v8

    invoke-direct/range {v1 .. v6}, Landroid/widget/SimpleAdapter;-><init>(Landroid/content/Context;Ljava/util/List;I[Ljava/lang/String;[I)V

    .line 131
    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/ShiftActivity;->listJadwalApel:Landroid/widget/ListView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    .line 132
    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/ShiftActivity;->listJadwalApel:Landroid/widget/ListView;

    invoke-virtual {v1, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V
    :try_end_b9
    .catch Lorg/json/JSONException; {:try_start_3a .. :try_end_b9} :catch_ba

    goto :goto_be

    :catch_ba
    move-exception v0

    .line 135
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    :goto_be
    return-void
.end method

.method protected getShiftKhusus()V
    .registers 18

    move-object/from16 v7, p0

    const-string v0, "-"

    .line 141
    invoke-virtual/range {p0 .. p0}, Lgo/id/absenmobile/nganjukkab/ShiftActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "nganjuk_absensi"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v7, Lgo/id/absenmobile/nganjukkab/ShiftActivity;->pegawaiId:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "shift_khusus"

    const-string v4, "[]"

    .line 142
    invoke-interface {v1, v2, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 146
    :try_start_28
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x18

    if-lt v4, v5, :cond_36

    .line 147
    new-instance v4, Ljava/text/SimpleDateFormat;

    const-string v5, "yyyy-MM-dd"

    invoke-direct {v4, v5}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    goto :goto_37

    :cond_36
    const/4 v4, 0x0

    .line 150
    :goto_37
    iget-object v5, v7, Lgo/id/absenmobile/nganjukkab/ShiftActivity;->listKhusus:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->clear()V

    .line 151
    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5, v1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 152
    :goto_42
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v6
    :try_end_46
    .catch Lorg/json/JSONException; {:try_start_28 .. :try_end_46} :catch_115
    .catch Ljava/text/ParseException; {:try_start_28 .. :try_end_46} :catch_113

    const-string v9, "pulang"

    const-string v10, "datang"

    const-string v11, "tanggal"

    if-ge v1, v6, :cond_e1

    .line 153
    :try_start_4e
    invoke-virtual {v5, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    .line 154
    invoke-virtual {v6, v2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v12

    const-string v13, "tanggal_awal"

    .line 155
    invoke-virtual {v6, v13}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    const-string v14, "tanggal_akhir"

    invoke-virtual {v6, v14}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v14, "jam_masuk_awal"

    .line 156
    invoke-virtual {v12, v14}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    const-string v15, "jam_masuk_akhir"

    .line 157
    invoke-virtual {v12, v15}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    const-string v8, "jam_pulang_awal"

    .line 158
    invoke-virtual {v12, v8}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v3, "jam_pulang_akhir"

    .line 159
    invoke-virtual {v12, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 161
    invoke-virtual {v4, v13}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v12

    move-object/from16 v16, v2

    .line 164
    iget-object v2, v7, Lgo/id/absenmobile/nganjukkab/ShiftActivity;->dateNow:Ljava/util/Date;

    invoke-virtual {v12, v2}, Ljava/util/Date;->after(Ljava/util/Date;)Z

    move-result v2

    if-eqz v2, :cond_da

    .line 165
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 167
    invoke-virtual {v13, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_94

    goto :goto_a8

    :cond_94
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, " s/d "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    :goto_a8
    invoke-virtual {v2, v11, v13}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 168
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v10, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 169
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v9, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 171
    iget-object v3, v7, Lgo/id/absenmobile/nganjukkab/ShiftActivity;->listKhusus:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_da
    add-int/lit8 v1, v1, 0x1

    move-object/from16 v2, v16

    const/4 v3, 0x0

    goto/16 :goto_42

    .line 175
    :cond_e1
    new-instance v0, Landroid/widget/SimpleAdapter;

    iget-object v3, v7, Lgo/id/absenmobile/nganjukkab/ShiftActivity;->listKhusus:Ljava/util/ArrayList;

    const v4, 0x7f0b0042

    filled-new-array {v11, v10, v9}, [Ljava/lang/String;

    move-result-object v5

    const/4 v1, 0x3

    new-array v6, v1, [I

    const v1, 0x7f08020f

    const/4 v2, 0x0

    aput v1, v6, v2

    const v1, 0x7f0801f1

    const/4 v2, 0x1

    aput v1, v6, v2

    const/4 v1, 0x2

    const v2, 0x7f080208

    aput v2, v6, v1

    move-object v1, v0

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v6}, Landroid/widget/SimpleAdapter;-><init>(Landroid/content/Context;Ljava/util/List;I[Ljava/lang/String;[I)V

    .line 179
    iget-object v1, v7, Lgo/id/absenmobile/nganjukkab/ShiftActivity;->listShiftKhusus:Landroid/widget/ListView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    .line 180
    iget-object v1, v7, Lgo/id/absenmobile/nganjukkab/ShiftActivity;->listShiftKhusus:Landroid/widget/ListView;

    invoke-virtual {v1, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V
    :try_end_112
    .catch Lorg/json/JSONException; {:try_start_4e .. :try_end_112} :catch_115
    .catch Ljava/text/ParseException; {:try_start_4e .. :try_end_112} :catch_113

    goto :goto_119

    :catch_113
    move-exception v0

    goto :goto_116

    :catch_115
    move-exception v0

    .line 182
    :goto_116
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_119
    return-void
.end method

.method protected getShiftUmum()V
    .registers 18

    move-object/from16 v7, p0

    .line 188
    invoke-virtual/range {p0 .. p0}, Lgo/id/absenmobile/nganjukkab/ShiftActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "nganjuk_absensi"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v7, Lgo/id/absenmobile/nganjukkab/ShiftActivity;->pegawaiId:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "shift_umum"

    const-string v3, "[]"

    .line 189
    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 193
    :try_start_26
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x18

    if-lt v1, v3, :cond_34

    .line 194
    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string v3, "yyyy-MM-dd"

    invoke-direct {v1, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    goto :goto_35

    :cond_34
    const/4 v1, 0x0

    .line 197
    :goto_35
    iget-object v3, v7, Lgo/id/absenmobile/nganjukkab/ShiftActivity;->listUmum:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->clear()V

    .line 199
    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3, v0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 200
    :goto_40
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v4
    :try_end_44
    .catch Lorg/json/JSONException; {:try_start_26 .. :try_end_44} :catch_141
    .catch Ljava/text/ParseException; {:try_start_26 .. :try_end_44} :catch_13f

    const-string v5, "hari"

    const-string v6, "jam_kerja"

    if-ge v0, v4, :cond_113

    .line 201
    :try_start_4a
    invoke-virtual {v3, v0}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    const-string v10, "tanggal_awal"

    .line 204
    invoke-virtual {v4, v10}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-string v11, "tanggal_akhir"

    .line 205
    invoke-virtual {v4, v11}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 207
    invoke-virtual {v1, v10}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v12

    .line 208
    invoke-virtual {v1, v11}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v13

    .line 209
    iget-object v14, v7, Lgo/id/absenmobile/nganjukkab/ShiftActivity;->dateNow:Ljava/util/Date;

    invoke-virtual {v14, v12}, Ljava/util/Date;->after(Ljava/util/Date;)Z

    move-result v12

    if-nez v12, :cond_72

    iget-object v12, v7, Lgo/id/absenmobile/nganjukkab/ShiftActivity;->dateString:Ljava/lang/String;

    invoke-virtual {v12, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_10e

    :cond_72
    iget-object v10, v7, Lgo/id/absenmobile/nganjukkab/ShiftActivity;->dateNow:Ljava/util/Date;

    invoke-virtual {v10, v13}, Ljava/util/Date;->before(Ljava/util/Date;)Z

    move-result v10

    if-nez v10, :cond_82

    iget-object v10, v7, Lgo/id/absenmobile/nganjukkab/ShiftActivity;->dateString:Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_10e

    :cond_82
    const-string v10, "jamKerja"

    .line 210
    invoke-virtual {v4, v10}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    const/4 v10, 0x0

    .line 211
    :goto_89
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v11

    if-ge v10, v11, :cond_10e

    .line 212
    invoke-virtual {v4, v10}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v11

    const-string v12, "jam_datang"

    .line 214
    invoke-virtual {v11, v12}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    const-string v13, "jam_datang_akhir"

    .line 215
    invoke-virtual {v11, v13}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    const-string v14, "jam_pulang"

    .line 216
    invoke-virtual {v11, v14}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    const-string v15, "jam_pulang_akhir"

    .line 217
    invoke-virtual {v11, v15}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    .line 219
    new-instance v8, Ljava/util/HashMap;

    invoke-direct {v8}, Ljava/util/HashMap;-><init>()V

    .line 220
    iget-object v2, v7, Lgo/id/absenmobile/nganjukkab/ShiftActivity;->listHari:Ljava/util/ArrayList;

    const-string v9, "kode"

    invoke-virtual {v11, v9}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9

    const/16 v16, 0x1

    add-int/lit8 v9, v9, -0x1

    invoke-virtual {v2, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v8, v5, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "flag_libur"

    .line 221
    invoke-virtual {v11, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v9, "0"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_ff

    .line 222
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v9, 0x2d

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, " s/d "

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "-"

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v8, v6, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_104

    :cond_ff
    const-string v2, "Libur"

    .line 224
    invoke-virtual {v8, v6, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 227
    :goto_104
    iget-object v2, v7, Lgo/id/absenmobile/nganjukkab/ShiftActivity;->listUmum:Ljava/util/ArrayList;

    invoke-virtual {v2, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v10, v10, 0x1

    const/4 v2, 0x0

    goto/16 :goto_89

    :cond_10e
    add-int/lit8 v0, v0, 0x1

    const/4 v2, 0x0

    goto/16 :goto_40

    .line 233
    :cond_113
    new-instance v0, Landroid/widget/SimpleAdapter;

    iget-object v3, v7, Lgo/id/absenmobile/nganjukkab/ShiftActivity;->listUmum:Ljava/util/ArrayList;

    const v4, 0x7f0b0041

    filled-new-array {v5, v6}, [Ljava/lang/String;

    move-result-object v5

    const/4 v1, 0x2

    new-array v6, v1, [I

    const v1, 0x7f0801f2

    const/4 v2, 0x0

    aput v1, v6, v2

    const v1, 0x7f0801f7

    const/4 v2, 0x1

    aput v1, v6, v2

    move-object v1, v0

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v6}, Landroid/widget/SimpleAdapter;-><init>(Landroid/content/Context;Ljava/util/List;I[Ljava/lang/String;[I)V

    .line 237
    iget-object v1, v7, Lgo/id/absenmobile/nganjukkab/ShiftActivity;->listShiftUmum:Landroid/widget/ListView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    .line 238
    iget-object v1, v7, Lgo/id/absenmobile/nganjukkab/ShiftActivity;->listShiftUmum:Landroid/widget/ListView;

    invoke-virtual {v1, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V
    :try_end_13e
    .catch Lorg/json/JSONException; {:try_start_4a .. :try_end_13e} :catch_141
    .catch Ljava/text/ParseException; {:try_start_4a .. :try_end_13e} :catch_13f

    goto :goto_145

    :catch_13f
    move-exception v0

    goto :goto_142

    :catch_141
    move-exception v0

    .line 240
    :goto_142
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_145
    return-void
.end method

.method protected informasiPegawai()V
    .registers 4

    .line 88
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/ShiftActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "nganjuk_absensi"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "pegawai"

    const/4 v2, 0x0

    .line 89
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 92
    :try_start_12
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v0, "id_auto"

    .line 93
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/ShiftActivity;->pegawaiId:Ljava/lang/String;

    .line 95
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/ShiftActivity;->webViewShift:Landroid/webkit/WebView;

    new-instance v1, Landroid/webkit/WebViewClient;

    invoke-direct {v1}, Landroid/webkit/WebViewClient;-><init>()V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 98
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/ShiftActivity;->webViewShift:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    const/4 v1, 0x1

    .line 99
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 102
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/ShiftActivity;->webViewShift:Landroid/webkit/WebView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "https://absenmobile.nganjukkab.go.id/lihat_shift_khusus?pegawai_id="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lgo/id/absenmobile/nganjukkab/ShiftActivity;->pegawaiId:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V
    :try_end_4b
    .catch Lorg/json/JSONException; {:try_start_12 .. :try_end_4b} :catch_4c

    goto :goto_50

    :catch_4c
    move-exception v0

    .line 104
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    :goto_50
    return-void
.end method

.method protected initializeComponents()V
    .registers 3

    const v0, 0x7f08010e

    .line 56
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/ShiftActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/ShiftActivity;->layoutKembali:Landroid/widget/LinearLayout;

    .line 57
    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f080120

    .line 59
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/ShiftActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/ShiftActivity;->listJadwalApel:Landroid/widget/ListView;

    const v0, 0x7f080126

    .line 60
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/ShiftActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/ShiftActivity;->listShiftUmum:Landroid/widget/ListView;

    const v0, 0x7f080125

    .line 61
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/ShiftActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/ShiftActivity;->listShiftKhusus:Landroid/widget/ListView;

    const v0, 0x7f080243

    .line 63
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/ShiftActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/webkit/WebView;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/ShiftActivity;->webViewShift:Landroid/webkit/WebView;

    .line 65
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/ShiftActivity;->listHari:Ljava/util/ArrayList;

    const-string v1, "Senin"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 66
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/ShiftActivity;->listHari:Ljava/util/ArrayList;

    const-string v1, "Selasa"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 67
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/ShiftActivity;->listHari:Ljava/util/ArrayList;

    const-string v1, "Rabu"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 68
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/ShiftActivity;->listHari:Ljava/util/ArrayList;

    const-string v1, "Kamis"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 69
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/ShiftActivity;->listHari:Ljava/util/ArrayList;

    const-string v1, "Jum\'at"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 70
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/ShiftActivity;->listHari:Ljava/util/ArrayList;

    const-string v1, "Sabtu"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 71
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/ShiftActivity;->listHari:Ljava/util/ArrayList;

    const-string v1, "Minggu"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 73
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/ShiftActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "tanggal"

    .line 74
    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/ShiftActivity;->dateString:Ljava/lang/String;

    .line 76
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    if-lt v0, v1, :cond_85

    .line 77
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    goto :goto_86

    :cond_85
    const/4 v0, 0x0

    .line 81
    :goto_86
    :try_start_86
    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/ShiftActivity;->dateString:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v0

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/ShiftActivity;->dateNow:Ljava/util/Date;
    :try_end_8e
    .catch Ljava/text/ParseException; {:try_start_86 .. :try_end_8e} :catch_8f

    goto :goto_93

    :catch_8f
    move-exception v0

    .line 83
    invoke-virtual {v0}, Ljava/text/ParseException;->printStackTrace()V

    :goto_93
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 246
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/ShiftActivity;->layoutKembali:Landroid/widget/LinearLayout;

    if-ne p1, v0, :cond_7

    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/ShiftActivity;->finish()V

    :cond_7
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 2

    .line 44
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0b0025

    .line 45
    invoke-virtual {p0, p1}, Lgo/id/absenmobile/nganjukkab/ShiftActivity;->setContentView(I)V

    .line 47
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/ShiftActivity;->initializeComponents()V

    .line 48
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/ShiftActivity;->informasiPegawai()V

    .line 51
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/ShiftActivity;->getShiftUmum()V

    return-void
.end method
