# classes.dex

.class public Lgo/id/absenmobile/nganjukkab/ListLokasiActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "ListLokasiActivity.java"

# interfaces
.implements Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Listener;
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private assistant:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;

.field protected firstLoad:Z

.field protected layoutKembali:Landroid/widget/LinearLayout;

.field private final listAbsen:Ljava/util/ArrayList;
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

.field protected listLokasiAbsen:Landroid/widget/ListView;

.field protected listLokasiApel:Landroid/widget/ListView;

.field protected mapView:Lorg/osmdroid/views/MapView;

.field protected pegawaiId:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 42
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    .line 48
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/ListLokasiActivity;->listAbsen:Ljava/util/ArrayList;

    .line 49
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/ListLokasiActivity;->listApel:Ljava/util/ArrayList;

    const/4 v0, 0x1

    .line 50
    iput-boolean v0, p0, Lgo/id/absenmobile/nganjukkab/ListLokasiActivity;->firstLoad:Z

    const-string v0, ""

    .line 51
    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/ListLokasiActivity;->pegawaiId:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method protected addOverlay(Lorg/osmdroid/util/GeoPoint;I)V
    .registers 6

    .line 176
    new-instance v0, Lorg/osmdroid/views/overlay/ScaleDiskOverlay;

    sget-object v1, Lorg/osmdroid/util/constants/GeoConstants$UnitOfMeasure;->meter:Lorg/osmdroid/util/constants/GeoConstants$UnitOfMeasure;

    invoke-direct {v0, p0, p1, p2, v1}, Lorg/osmdroid/views/overlay/ScaleDiskOverlay;-><init>(Landroid/content/Context;Lorg/osmdroid/util/GeoPoint;ILorg/osmdroid/util/constants/GeoConstants$UnitOfMeasure;)V

    .line 177
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    const/16 p2, 0x80

    .line 178
    invoke-static {p2, p2, p2}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 179
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 v1, 0x40000000  # 2.0f

    .line 180
    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 181
    invoke-virtual {v0, p1}, Lorg/osmdroid/views/overlay/ScaleDiskOverlay;->setCirclePaint2(Landroid/graphics/Paint;)V

    .line 182
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    .line 183
    invoke-static {p2, p2, p2, p2}, Landroid/graphics/Color;->argb(IIII)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 184
    sget-object p2, Landroid/graphics/Paint$Style;->FILL_AND_STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 185
    invoke-virtual {v0, p1}, Lorg/osmdroid/views/overlay/ScaleDiskOverlay;->setCirclePaint1(Landroid/graphics/Paint;)V

    .line 186
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    const/4 p2, 0x1

    .line 187
    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    const/high16 p2, -0x1000000

    .line 188
    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 189
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/ListLokasiActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    iget p2, p2, Landroid/util/DisplayMetrics;->density:F

    const/high16 v2, 0x41200000  # 10.0f

    mul-float p2, p2, v2

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 190
    invoke-virtual {v0, p1}, Lorg/osmdroid/views/overlay/ScaleDiskOverlay;->setTextPaint(Landroid/graphics/Paint;)V

    .line 191
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/ListLokasiActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    const/high16 p2, -0x40000000  # -2.0f

    mul-float p1, p1, p2

    float-to-int p1, p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/osmdroid/views/overlay/ScaleDiskOverlay;->setLabelOffsetBottom(Ljava/lang/Integer;)V

    .line 192
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/ListLokasiActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    mul-float p1, p1, v1

    float-to-int p1, p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/osmdroid/views/overlay/ScaleDiskOverlay;->setLabelOffsetTop(Ljava/lang/Integer;)V

    .line 193
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/ListLokasiActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    mul-float p1, p1, v1

    float-to-int p1, p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/osmdroid/views/overlay/ScaleDiskOverlay;->setLabelOffsetLeft(Ljava/lang/Integer;)V

    .line 194
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/ListLokasiActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    mul-float p1, p1, p2

    float-to-int p1, p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/osmdroid/views/overlay/ScaleDiskOverlay;->setLabelOffsetRight(Ljava/lang/Integer;)V

    const/16 p1, 0x64

    .line 195
    invoke-virtual {v0, p1}, Lorg/osmdroid/views/overlay/ScaleDiskOverlay;->setDisplaySizeMin(I)V

    const/16 p1, 0x320

    .line 196
    invoke-virtual {v0, p1}, Lorg/osmdroid/views/overlay/ScaleDiskOverlay;->setDisplaySizeMax(I)V

    .line 198
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/ListLokasiActivity;->mapView:Lorg/osmdroid/views/MapView;

    invoke-virtual {p1}, Lorg/osmdroid/views/MapView;->getOverlays()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method protected getLokasiLocal()V
    .registers 13

    const-string v0, "longitude"

    const-string v1, "latitude"

    .line 113
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/ListLokasiActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "nganjuk_absensi"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lgo/id/absenmobile/nganjukkab/ListLokasiActivity;->pegawaiId:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v3, "location"

    const-string v5, "[]"

    .line 115
    invoke-interface {v2, v3, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v6, "location_apel"

    .line 116
    invoke-interface {v2, v6, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 119
    :try_start_2d
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2, v3}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 120
    iget-object v3, p0, Lgo/id/absenmobile/nganjukkab/ListLokasiActivity;->listAbsen:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->clear()V

    const/4 v3, 0x0

    .line 121
    :goto_38
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v5
    :try_end_3c
    .catch Lorg/json/JSONException; {:try_start_2d .. :try_end_3c} :catch_db

    const-string v6, "nama"

    const-string v7, "radius"

    if-ge v3, v5, :cond_ae

    .line 122
    :try_start_42
    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    .line 123
    new-instance v8, Ljava/util/HashMap;

    invoke-direct {v8}, Ljava/util/HashMap;-><init>()V

    .line 124
    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v6, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 125
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, " meter"

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v8, v7, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v6, "lat"

    .line 126
    invoke-virtual {v5, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v6, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v6, "lng"

    .line 127
    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v6, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 128
    iget-object v6, p0, Lgo/id/absenmobile/nganjukkab/ListLokasiActivity;->listAbsen:Ljava/util/ArrayList;

    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 130
    new-instance v6, Lorg/osmdroid/util/GeoPoint;

    .line 131
    invoke-virtual {v5, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v9, v8

    check-cast v9, Ljava/lang/String;

    invoke-static {v8}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v8

    float-to-double v8, v8

    .line 132
    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v11, v10

    check-cast v11, Ljava/lang/String;

    invoke-static {v10}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v10

    float-to-double v10, v10

    invoke-direct {v6, v8, v9, v10, v11}, Lorg/osmdroid/util/GeoPoint;-><init>(DD)V

    .line 134
    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {p0, v6, v5}, Lgo/id/absenmobile/nganjukkab/ListLokasiActivity;->addOverlay(Lorg/osmdroid/util/GeoPoint;I)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_38

    .line 136
    :cond_ae
    new-instance v0, Landroid/widget/SimpleAdapter;

    iget-object v3, p0, Lgo/id/absenmobile/nganjukkab/ListLokasiActivity;->listAbsen:Ljava/util/ArrayList;

    const v5, 0x7f0b0044

    filled-new-array {v6, v7}, [Ljava/lang/String;

    move-result-object v6

    const/4 v1, 0x2

    new-array v7, v1, [I

    const v1, 0x7f080205

    aput v1, v7, v4

    const v1, 0x7f080209

    const/4 v2, 0x1

    aput v1, v7, v2

    move-object v1, v0

    move-object v2, p0

    move v4, v5

    move-object v5, v6

    move-object v6, v7

    invoke-direct/range {v1 .. v6}, Landroid/widget/SimpleAdapter;-><init>(Landroid/content/Context;Ljava/util/List;I[Ljava/lang/String;[I)V

    .line 140
    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/ListLokasiActivity;->listLokasiAbsen:Landroid/widget/ListView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    .line 141
    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/ListLokasiActivity;->listLokasiAbsen:Landroid/widget/ListView;

    invoke-virtual {v1, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V
    :try_end_da
    .catch Lorg/json/JSONException; {:try_start_42 .. :try_end_da} :catch_db

    goto :goto_df

    :catch_db
    move-exception v0

    .line 170
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    :goto_df
    return-void
.end method

.method public getMyLocationNewOverlay()Lorg/osmdroid/views/overlay/mylocation/MyLocationNewOverlay;
    .registers 5

    .line 202
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/ListLokasiActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f070093

    invoke-static {v0, v1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 203
    new-instance v1, Lorg/osmdroid/views/overlay/mylocation/MyLocationNewOverlay;

    new-instance v2, Lorg/osmdroid/views/overlay/mylocation/GpsMyLocationProvider;

    invoke-direct {v2, p0}, Lorg/osmdroid/views/overlay/mylocation/GpsMyLocationProvider;-><init>(Landroid/content/Context;)V

    iget-object v3, p0, Lgo/id/absenmobile/nganjukkab/ListLokasiActivity;->mapView:Lorg/osmdroid/views/MapView;

    invoke-direct {v1, v2, v3}, Lorg/osmdroid/views/overlay/mylocation/MyLocationNewOverlay;-><init>(Lorg/osmdroid/views/overlay/mylocation/IMyLocationProvider;Lorg/osmdroid/views/MapView;)V

    .line 204
    invoke-virtual {v1}, Lorg/osmdroid/views/overlay/mylocation/MyLocationNewOverlay;->enableMyLocation()Z

    const/4 v2, 0x1

    .line 205
    invoke-virtual {v1, v2}, Lorg/osmdroid/views/overlay/mylocation/MyLocationNewOverlay;->setDrawAccuracyEnabled(Z)V

    .line 206
    invoke-virtual {v1, v0}, Lorg/osmdroid/views/overlay/mylocation/MyLocationNewOverlay;->setPersonIcon(Landroid/graphics/Bitmap;)V

    .line 207
    invoke-virtual {v1, v0, v0}, Lorg/osmdroid/views/overlay/mylocation/MyLocationNewOverlay;->setDirectionArrow(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)V

    return-object v1
.end method

.method protected informasiPegawai()V
    .registers 4

    .line 100
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/ListLokasiActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "nganjuk_absensi"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "pegawai"

    const/4 v2, 0x0

    .line 101
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 104
    :try_start_12
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v0, "id_auto"

    .line 105
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/ListLokasiActivity;->pegawaiId:Ljava/lang/String;
    :try_end_1f
    .catch Lorg/json/JSONException; {:try_start_12 .. :try_end_1f} :catch_20

    goto :goto_24

    :catch_20
    move-exception v0

    .line 107
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    :goto_24
    return-void
.end method

.method protected initializeComponents()V
    .registers 10

    .line 64
    invoke-static {}, Lorg/osmdroid/config/Configuration;->getInstance()Lorg/osmdroid/config/IConfigurationProvider;

    move-result-object v0

    const-string v1, "go.id.absenmobile.nganjukkab"

    invoke-interface {v0, v1}, Lorg/osmdroid/config/IConfigurationProvider;->setUserAgentValue(Ljava/lang/String;)V

    .line 65
    new-instance v0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;

    sget-object v5, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Accuracy;->HIGH:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Accuracy;

    const-wide/16 v6, 0xbb8

    const/4 v8, 0x0

    move-object v2, v0

    move-object v3, p0

    move-object v4, p0

    invoke-direct/range {v2 .. v8}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;-><init>(Landroid/content/Context;Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Listener;Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Accuracy;JZ)V

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/ListLokasiActivity;->assistant:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;

    const v0, 0x7f080129

    .line 67
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/ListLokasiActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lorg/osmdroid/views/MapView;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/ListLokasiActivity;->mapView:Lorg/osmdroid/views/MapView;

    .line 68
    invoke-virtual {v0}, Lorg/osmdroid/views/MapView;->getController()Lorg/osmdroid/api/IMapController;

    move-result-object v0

    const/16 v1, 0x13

    invoke-interface {v0, v1}, Lorg/osmdroid/api/IMapController;->setZoom(I)I

    .line 69
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/ListLokasiActivity;->mapView:Lorg/osmdroid/views/MapView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/osmdroid/views/MapView;->setMultiTouchControls(Z)V

    .line 70
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/ListLokasiActivity;->mapView:Lorg/osmdroid/views/MapView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/osmdroid/views/MapView;->setHorizontalMapRepetitionEnabled(Z)V

    .line 71
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/ListLokasiActivity;->mapView:Lorg/osmdroid/views/MapView;

    invoke-virtual {v0, v1}, Lorg/osmdroid/views/MapView;->setVerticalMapRepetitionEnabled(Z)V

    .line 73
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/ListLokasiActivity;->mapView:Lorg/osmdroid/views/MapView;

    invoke-virtual {v0}, Lorg/osmdroid/views/MapView;->getOverlays()Ljava/util/List;

    move-result-object v0

    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/ListLokasiActivity;->getMyLocationNewOverlay()Lorg/osmdroid/views/overlay/mylocation/MyLocationNewOverlay;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const v0, 0x7f080122

    .line 75
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/ListLokasiActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/ListLokasiActivity;->listLokasiAbsen:Landroid/widget/ListView;

    .line 76
    new-instance v1, Lgo/id/absenmobile/nganjukkab/ListLokasiActivity$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lgo/id/absenmobile/nganjukkab/ListLokasiActivity$$ExternalSyntheticLambda1;-><init>(Lgo/id/absenmobile/nganjukkab/ListLokasiActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    const v0, 0x7f080123

    .line 85
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/ListLokasiActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/ListLokasiActivity;->listLokasiApel:Landroid/widget/ListView;

    .line 86
    new-instance v1, Lgo/id/absenmobile/nganjukkab/ListLokasiActivity$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lgo/id/absenmobile/nganjukkab/ListLokasiActivity$$ExternalSyntheticLambda2;-><init>(Lgo/id/absenmobile/nganjukkab/ListLokasiActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    const v0, 0x7f08010e

    .line 95
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/ListLokasiActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/ListLokasiActivity;->layoutKembali:Landroid/widget/LinearLayout;

    .line 96
    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public synthetic lambda$initializeComponents$0$go-id-absenmobile-nganjukkab-ListLokasiActivity(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .registers 6

    .line 77
    new-instance p1, Lorg/osmdroid/util/GeoPoint;

    iget-object p2, p0, Lgo/id/absenmobile/nganjukkab/ListLokasiActivity;->listAbsen:Ljava/util/ArrayList;

    .line 78
    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/HashMap;

    const-string p4, "lat"

    invoke-virtual {p2, p4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object p4, p2

    check-cast p4, Ljava/lang/String;

    invoke-static {p2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p2

    float-to-double p4, p2

    iget-object p2, p0, Lgo/id/absenmobile/nganjukkab/ListLokasiActivity;->listAbsen:Ljava/util/ArrayList;

    .line 79
    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/HashMap;

    const-string p3, "lng"

    invoke-virtual {p2, p3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object p3, p2

    check-cast p3, Ljava/lang/String;

    invoke-static {p2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p2

    float-to-double p2, p2

    invoke-direct {p1, p4, p5, p2, p3}, Lorg/osmdroid/util/GeoPoint;-><init>(DD)V

    .line 81
    iget-object p2, p0, Lgo/id/absenmobile/nganjukkab/ListLokasiActivity;->mapView:Lorg/osmdroid/views/MapView;

    invoke-virtual {p2}, Lorg/osmdroid/views/MapView;->getController()Lorg/osmdroid/api/IMapController;

    move-result-object p2

    invoke-interface {p2, p1}, Lorg/osmdroid/api/IMapController;->setCenter(Lorg/osmdroid/api/IGeoPoint;)V

    .line 82
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/ListLokasiActivity;->mapView:Lorg/osmdroid/views/MapView;

    invoke-virtual {p1}, Lorg/osmdroid/views/MapView;->getController()Lorg/osmdroid/api/IMapController;

    move-result-object p1

    const/16 p2, 0x13

    invoke-interface {p1, p2}, Lorg/osmdroid/api/IMapController;->setZoom(I)I

    return-void
.end method

.method public synthetic lambda$initializeComponents$1$go-id-absenmobile-nganjukkab-ListLokasiActivity(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .registers 6

    .line 87
    new-instance p1, Lorg/osmdroid/util/GeoPoint;

    iget-object p2, p0, Lgo/id/absenmobile/nganjukkab/ListLokasiActivity;->listApel:Ljava/util/ArrayList;

    .line 88
    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/HashMap;

    const-string p4, "lat"

    invoke-virtual {p2, p4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object p4, p2

    check-cast p4, Ljava/lang/String;

    invoke-static {p2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p2

    float-to-double p4, p2

    iget-object p2, p0, Lgo/id/absenmobile/nganjukkab/ListLokasiActivity;->listApel:Ljava/util/ArrayList;

    .line 89
    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/HashMap;

    const-string p3, "lng"

    invoke-virtual {p2, p3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object p3, p2

    check-cast p3, Ljava/lang/String;

    invoke-static {p2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p2

    float-to-double p2, p2

    invoke-direct {p1, p4, p5, p2, p3}, Lorg/osmdroid/util/GeoPoint;-><init>(DD)V

    .line 91
    iget-object p2, p0, Lgo/id/absenmobile/nganjukkab/ListLokasiActivity;->mapView:Lorg/osmdroid/views/MapView;

    invoke-virtual {p2}, Lorg/osmdroid/views/MapView;->getController()Lorg/osmdroid/api/IMapController;

    move-result-object p2

    invoke-interface {p2, p1}, Lorg/osmdroid/api/IMapController;->setCenter(Lorg/osmdroid/api/IGeoPoint;)V

    .line 92
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/ListLokasiActivity;->mapView:Lorg/osmdroid/views/MapView;

    invoke-virtual {p1}, Lorg/osmdroid/views/MapView;->getController()Lorg/osmdroid/api/IMapController;

    move-result-object p1

    const/16 p2, 0x14

    invoke-interface {p1, p2}, Lorg/osmdroid/api/IMapController;->setZoom(I)I

    return-void
.end method

.method public synthetic lambda$onMockLocationsDetected$2$go-id-absenmobile-nganjukkab-ListLokasiActivity(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 256
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/ListLokasiActivity;->finish()V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 268
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/ListLokasiActivity;->layoutKembali:Landroid/widget/LinearLayout;

    if-ne p1, v0, :cond_7

    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/ListLokasiActivity;->finish()V

    :cond_7
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 2

    .line 55
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0b001f

    .line 56
    invoke-virtual {p0, p1}, Lgo/id/absenmobile/nganjukkab/ListLokasiActivity;->setContentView(I)V

    .line 58
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/ListLokasiActivity;->initializeComponents()V

    .line 59
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/ListLokasiActivity;->informasiPegawai()V

    .line 60
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/ListLokasiActivity;->getLokasiLocal()V

    return-void
.end method

.method public onError(Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$ErrorType;Ljava/lang/String;)V
    .registers 3

    return-void
.end method

.method public onExplainLocationPermission()V
    .registers 1

    return-void
.end method

.method public onFallBackToSystemSettings(Landroid/view/View$OnClickListener;Landroid/content/DialogInterface$OnClickListener;)V
    .registers 3

    return-void
.end method

.method public onLocationPermissionPermanentlyDeclined(Landroid/view/View$OnClickListener;Landroid/content/DialogInterface$OnClickListener;)V
    .registers 3

    return-void
.end method

.method public onMockLocationsDetected(Landroid/view/View$OnClickListener;Landroid/content/DialogInterface$OnClickListener;)V
    .registers 5

    .line 252
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/ListLokasiActivity;->assistant:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;

    invoke-virtual {p1}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->stop()V

    .line 253
    new-instance p1, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {p1, p0}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const p2, 0x7f1000a0

    .line 254
    invoke-virtual {p1, p2}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p2

    const/4 v0, 0x0

    .line 255
    invoke-virtual {p2, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setCancelable(Z)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p2

    new-instance v0, Lgo/id/absenmobile/nganjukkab/ListLokasiActivity$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lgo/id/absenmobile/nganjukkab/ListLokasiActivity$$ExternalSyntheticLambda0;-><init>(Lgo/id/absenmobile/nganjukkab/ListLokasiActivity;)V

    const-string v1, "OK"

    .line 256
    invoke-virtual {p2, v1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 257
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog$Builder;->create()Landroidx/appcompat/app/AlertDialog;

    move-result-object p1

    .line 258
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog;->show()V

    return-void
.end method

.method public onNeedLocationPermission()V
    .registers 2

    .line 213
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/ListLokasiActivity;->assistant:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;

    invoke-virtual {v0}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->requestLocationPermission()V

    return-void
.end method

.method public onNeedLocationSettingsChange()V
    .registers 1

    return-void
.end method

.method public onNewLocationAvailable(Landroid/location/Location;)V
    .registers 7

    .line 238
    iget-boolean v0, p0, Lgo/id/absenmobile/nganjukkab/ListLokasiActivity;->firstLoad:Z

    if-eqz v0, :cond_2f

    .line 239
    new-instance v0, Lorg/osmdroid/util/GeoPoint;

    .line 240
    invoke-virtual {p1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    float-to-double v1, v1

    .line 241
    invoke-virtual {p1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v3

    float-to-double v3, v3

    invoke-direct {v0, v1, v2, v3, v4}, Lorg/osmdroid/util/GeoPoint;-><init>(DD)V

    .line 243
    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/ListLokasiActivity;->mapView:Lorg/osmdroid/views/MapView;

    invoke-virtual {v1}, Lorg/osmdroid/views/MapView;->getController()Lorg/osmdroid/api/IMapController;

    move-result-object v1

    invoke-interface {v1, v0}, Lorg/osmdroid/api/IMapController;->setCenter(Lorg/osmdroid/api/IGeoPoint;)V

    const/4 v0, 0x0

    .line 244
    iput-boolean v0, p0, Lgo/id/absenmobile/nganjukkab/ListLokasiActivity;->firstLoad:Z

    .line 246
    :cond_2f
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onNewLocationAvailable: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v3

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 247
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
