# classes.dex

.class public abstract Lgo/id/absenmobile/nganjukkab/AbsensiBaseActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "AbsensiBaseActivity.java"

# interfaces
.implements Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Listener;


# instance fields
.field private assistant:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 34
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    return-void
.end method

.method private static deg2rad(D)D
    .registers 4

    const-wide v0, 0x400921fb54442d18L  # Math.PI

    mul-double p0, p0, v0

    const-wide v0, 0x4066800000000000L  # 180.0

    div-double/2addr p0, v0

    return-wide p0
.end method

.method private static rad2deg(D)D
    .registers 4

    const-wide v0, 0x4066800000000000L  # 180.0

    mul-double p0, p0, v0

    const-wide v0, 0x400921fb54442d18L  # Math.PI

    div-double/2addr p0, v0

    return-wide p0
.end method


# virtual methods
.method protected distance(Landroid/location/Location;Landroid/location/Location;)D
    .registers 9

    .line 97
    invoke-virtual {p1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v0

    invoke-virtual {p2}, Landroid/location/Location;->getLongitude()D

    move-result-wide v2

    sub-double/2addr v0, v2

    .line 98
    invoke-virtual {p1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v2

    invoke-static {v2, v3}, Lgo/id/absenmobile/nganjukkab/AbsensiBaseActivity;->deg2rad(D)D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    invoke-virtual {p2}, Landroid/location/Location;->getLatitude()D

    move-result-wide v4

    invoke-static {v4, v5}, Lgo/id/absenmobile/nganjukkab/AbsensiBaseActivity;->deg2rad(D)D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    mul-double v2, v2, v4

    .line 99
    invoke-virtual {p1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v4

    invoke-static {v4, v5}, Lgo/id/absenmobile/nganjukkab/AbsensiBaseActivity;->deg2rad(D)D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    invoke-virtual {p2}, Landroid/location/Location;->getLatitude()D

    move-result-wide p1

    invoke-static {p1, p2}, Lgo/id/absenmobile/nganjukkab/AbsensiBaseActivity;->deg2rad(D)D

    move-result-wide p1

    invoke-static {p1, p2}, Ljava/lang/Math;->cos(D)D

    move-result-wide p1

    mul-double v4, v4, p1

    invoke-static {v0, v1}, Lgo/id/absenmobile/nganjukkab/AbsensiBaseActivity;->deg2rad(D)D

    move-result-wide p1

    invoke-static {p1, p2}, Ljava/lang/Math;->cos(D)D

    move-result-wide p1

    mul-double v4, v4, p1

    add-double/2addr v2, v4

    .line 101
    invoke-static {v2, v3}, Ljava/lang/Math;->acos(D)D

    move-result-wide p1

    .line 103
    invoke-static {p1, p2}, Lgo/id/absenmobile/nganjukkab/AbsensiBaseActivity;->rad2deg(D)D

    move-result-wide p1

    const-wide/high16 v0, 0x404e000000000000L  # 60.0

    mul-double p1, p1, v0

    const-wide v0, 0x3ff26c8b43958106L  # 1.1515

    mul-double p1, p1, v0

    const-wide v0, 0x3ff9bfdf7e8038a0L  # 1.609344

    mul-double p1, p1, v0

    return-wide p1
.end method

.method public getDisplayMetrics()Landroid/util/DisplayMetrics;
    .registers 2

    .line 89
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/AbsensiBaseActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    return-object v0
.end method

.method public getLocationAssistant()Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;
    .registers 2

    .line 93
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/AbsensiBaseActivity;->assistant:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;

    return-object v0
.end method

.method public abstract getMapView()Lorg/osmdroid/views/MapView;
.end method

.method public abstract getMyLocationNewOverlay()Lorg/osmdroid/views/overlay/mylocation/MyLocationNewOverlay;
.end method

.method public abstract getStartMaker()Lorg/osmdroid/views/overlay/Marker;
.end method

.method public synthetic lambda$onMockLocationsDetected$0$go-id-absenmobile-nganjukkab-AbsensiBaseActivity(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 170
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/AbsensiBaseActivity;->finish()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 9

    .line 50
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 52
    invoke-static {p0}, Lcom/karumi/dexter/Dexter;->withContext(Landroid/content/Context;)Lcom/karumi/dexter/DexterBuilder$Permission;

    move-result-object p1

    const-string v0, "android.permission.CAMERA"

    const-string v1, "android.permission.VIBRATE"

    const-string v2, "android.permission.WRITE_EXTERNAL_STORAGE"

    const-string v3, "android.permission.READ_EXTERNAL_STORAGE"

    const-string v4, "android.permission.ACCESS_FINE_LOCATION"

    const-string v5, "android.permission.ACCESS_COARSE_LOCATION"

    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

    move-result-object v0

    .line 53
    invoke-interface {p1, v0}, Lcom/karumi/dexter/DexterBuilder$Permission;->withPermissions([Ljava/lang/String;)Lcom/karumi/dexter/DexterBuilder$MultiPermissionListener;

    move-result-object p1

    new-instance v0, Lgo/id/absenmobile/nganjukkab/AbsensiBaseActivity$1;

    invoke-direct {v0, p0}, Lgo/id/absenmobile/nganjukkab/AbsensiBaseActivity$1;-><init>(Lgo/id/absenmobile/nganjukkab/AbsensiBaseActivity;)V

    .line 60
    invoke-interface {p1, v0}, Lcom/karumi/dexter/DexterBuilder$MultiPermissionListener;->withListener(Lcom/karumi/dexter/listener/multi/MultiplePermissionsListener;)Lcom/karumi/dexter/DexterBuilder;

    move-result-object p1

    .line 66
    invoke-interface {p1}, Lcom/karumi/dexter/DexterBuilder;->check()V

    .line 68
    new-instance p1, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;

    sget-object v3, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Accuracy;->HIGH:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Accuracy;

    const-wide/16 v4, 0xbb8

    const/4 v6, 0x0

    move-object v0, p1

    move-object v1, p0

    move-object v2, p0

    invoke-direct/range {v0 .. v6}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;-><init>(Landroid/content/Context;Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Listener;Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Accuracy;JZ)V

    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/AbsensiBaseActivity;->assistant:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;

    .line 73
    invoke-static {}, Lorg/osmdroid/config/Configuration;->getInstance()Lorg/osmdroid/config/IConfigurationProvider;

    move-result-object p1

    const-string v0, "com.karumi.dexter"

    .line 74
    invoke-interface {p1, v0}, Lorg/osmdroid/config/IConfigurationProvider;->setUserAgentValue(Ljava/lang/String;)V

    .line 76
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/AbsensiBaseActivity;->getMapView()Lorg/osmdroid/views/MapView;

    move-result-object p1

    invoke-virtual {p0, p1}, Lgo/id/absenmobile/nganjukkab/AbsensiBaseActivity;->setMapView(Lorg/osmdroid/views/MapView;)V

    .line 78
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/AbsensiBaseActivity;->scaleDiskLokasiAbsensiOverlay()Lorg/osmdroid/views/overlay/ScaleDiskOverlay;

    move-result-object p1

    if-eqz p1, :cond_5b

    .line 79
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/AbsensiBaseActivity;->getMapView()Lorg/osmdroid/views/MapView;

    move-result-object p1

    invoke-virtual {p1}, Lorg/osmdroid/views/MapView;->getOverlays()Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/AbsensiBaseActivity;->scaleDiskLokasiAbsensiOverlay()Lorg/osmdroid/views/overlay/ScaleDiskOverlay;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 81
    :cond_5b
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/AbsensiBaseActivity;->getStartMaker()Lorg/osmdroid/views/overlay/Marker;

    move-result-object p1

    if-eqz p1, :cond_70

    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/AbsensiBaseActivity;->getMapView()Lorg/osmdroid/views/MapView;

    move-result-object p1

    invoke-virtual {p1}, Lorg/osmdroid/views/MapView;->getOverlays()Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/AbsensiBaseActivity;->getStartMaker()Lorg/osmdroid/views/overlay/Marker;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 83
    :cond_70
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/AbsensiBaseActivity;->getMapView()Lorg/osmdroid/views/MapView;

    move-result-object p1

    invoke-virtual {p1}, Lorg/osmdroid/views/MapView;->getOverlays()Ljava/util/List;

    move-result-object p1

    new-instance v0, Lorg/osmdroid/views/overlay/ScaleBarOverlay;

    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/AbsensiBaseActivity;->getMapView()Lorg/osmdroid/views/MapView;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/osmdroid/views/overlay/ScaleBarOverlay;-><init>(Lorg/osmdroid/views/MapView;)V

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 85
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/AbsensiBaseActivity;->getMapView()Lorg/osmdroid/views/MapView;

    move-result-object p1

    invoke-virtual {p1}, Lorg/osmdroid/views/MapView;->getOverlays()Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/AbsensiBaseActivity;->getMyLocationNewOverlay()Lorg/osmdroid/views/overlay/mylocation/MyLocationNewOverlay;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method protected onDestroy()V
    .registers 1

    .line 183
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onDestroy()V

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

    .line 165
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/AbsensiBaseActivity;->assistant:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;

    invoke-virtual {p1}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->stop()V

    .line 166
    new-instance p1, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {p1, p0}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const p2, 0x7f1000a0

    .line 167
    invoke-virtual {p1, p2}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p2

    const/4 v0, 0x0

    .line 168
    invoke-virtual {p2, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setCancelable(Z)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p2

    new-instance v0, Lgo/id/absenmobile/nganjukkab/AbsensiBaseActivity$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lgo/id/absenmobile/nganjukkab/AbsensiBaseActivity$$ExternalSyntheticLambda0;-><init>(Lgo/id/absenmobile/nganjukkab/AbsensiBaseActivity;)V

    const-string v1, "OK"

    .line 169
    invoke-virtual {p2, v1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 172
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog$Builder;->create()Landroidx/appcompat/app/AlertDialog;

    move-result-object p1

    .line 173
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog;->show()V

    return-void
.end method

.method public onNeedLocationPermission()V
    .registers 2

    .line 134
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/AbsensiBaseActivity;->assistant:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;

    invoke-virtual {v0}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->requestLocationPermission()V

    return-void
.end method

.method public onNeedLocationSettingsChange()V
    .registers 1

    return-void
.end method

.method public onNewLocationAvailable(Landroid/location/Location;)V
    .registers 7

    .line 159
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

    .line 160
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

.method protected onPause()V
    .registers 2

    .line 128
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onPause()V

    .line 129
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/AbsensiBaseActivity;->assistant:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;

    invoke-virtual {v0}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->stop()V

    return-void
.end method

.method protected onResume()V
    .registers 2

    .line 122
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V

    .line 123
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/AbsensiBaseActivity;->assistant:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;

    invoke-virtual {v0}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->start()V

    return-void
.end method

.method public abstract scaleDiskLokasiAbsensiOverlay()Lorg/osmdroid/views/overlay/ScaleDiskOverlay;
.end method

.method public abstract setMapView(Lorg/osmdroid/views/MapView;)V
.end method
