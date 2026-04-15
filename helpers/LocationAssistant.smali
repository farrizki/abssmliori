# classes.dex

.class public Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;
.super Ljava/lang/Object;
.source "LocationAssistant.java"

# interfaces
.implements Lcom/google/android/gms/common/api/GoogleApiClient$ConnectionCallbacks;
.implements Lcom/google/android/gms/common/api/GoogleApiClient$OnConnectionFailedListener;
.implements Lcom/google/android/gms/location/LocationListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Listener;,
        Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Accuracy;,
        Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$ErrorType;
    }
.end annotation


# instance fields
.field private final REQUEST_CHECK_SETTINGS:I

.field private final REQUEST_LOCATION_PERMISSION:I

.field private activity:Landroid/app/Activity;

.field private final allowMockLocations:Z

.field protected bestLocation:Landroid/location/Location;

.field private changeSettings:Z

.field protected context:Landroid/content/Context;

.field private googleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

.field private lastMockLocation:Landroid/location/Location;

.field private listener:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Listener;

.field private locationRequest:Lcom/google/android/gms/location/LocationRequest;

.field private locationRequested:Z

.field private locationStatus:Lcom/google/android/gms/common/api/Status;

.field private locationStatusOk:Z

.field private mockLocationsEnabled:Z

.field private numGoodReadings:I

.field private numTimesPermissionDeclined:I

.field private final onGoToAppSettingsFromDialog:Landroid/content/DialogInterface$OnClickListener;

.field private final onGoToAppSettingsFromView:Landroid/view/View$OnClickListener;

.field private final onGoToDevSettingsFromDialog:Landroid/content/DialogInterface$OnClickListener;

.field private final onGoToDevSettingsFromView:Landroid/view/View$OnClickListener;

.field private final onGoToLocationSettingsFromDialog:Landroid/content/DialogInterface$OnClickListener;

.field private final onGoToLocationSettingsFromView:Landroid/view/View$OnClickListener;

.field onLocationSettingsReceived:Lcom/google/android/gms/common/api/ResultCallback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/android/gms/common/api/ResultCallback<",
            "Lcom/google/android/gms/location/LocationSettingsResult;",
            ">;"
        }
    .end annotation
.end field

.field private permissionGranted:Z

.field private final priority:I

.field private quiet:Z

.field private final updateInterval:J

.field private updatesRequested:Z

.field private verbose:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Listener;Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Accuracy;JZ)V
    .registers 9

    .line 198
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 158
    iput v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->REQUEST_CHECK_SETTINGS:I

    const/4 v0, 0x1

    .line 159
    iput v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->REQUEST_LOCATION_PERMISSION:I

    .line 564
    new-instance v1, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$2;

    invoke-direct {v1, p0}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$2;-><init>(Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;)V

    iput-object v1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->onGoToLocationSettingsFromDialog:Landroid/content/DialogInterface$OnClickListener;

    .line 577
    new-instance v1, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$3;

    invoke-direct {v1, p0}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$3;-><init>(Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;)V

    iput-object v1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->onGoToLocationSettingsFromView:Landroid/view/View$OnClickListener;

    .line 590
    new-instance v1, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$4;

    invoke-direct {v1, p0}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$4;-><init>(Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;)V

    iput-object v1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->onGoToDevSettingsFromDialog:Landroid/content/DialogInterface$OnClickListener;

    .line 603
    new-instance v1, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$5;

    invoke-direct {v1, p0}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$5;-><init>(Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;)V

    iput-object v1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->onGoToDevSettingsFromView:Landroid/view/View$OnClickListener;

    .line 616
    new-instance v1, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$6;

    invoke-direct {v1, p0}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$6;-><init>(Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;)V

    iput-object v1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->onGoToAppSettingsFromDialog:Landroid/content/DialogInterface$OnClickListener;

    .line 632
    new-instance v1, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$7;

    invoke-direct {v1, p0}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$7;-><init>(Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;)V

    iput-object v1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->onGoToAppSettingsFromView:Landroid/view/View$OnClickListener;

    .line 711
    new-instance v1, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$8;

    invoke-direct {v1, p0}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$8;-><init>(Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;)V

    iput-object v1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->onLocationSettingsReceived:Lcom/google/android/gms/common/api/ResultCallback;

    .line 199
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->context:Landroid/content/Context;

    .line 200
    instance-of v1, p1, Landroid/app/Activity;

    if-eqz v1, :cond_45

    .line 201
    move-object v1, p1

    check-cast v1, Landroid/app/Activity;

    iput-object v1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->activity:Landroid/app/Activity;

    .line 202
    :cond_45
    iput-object p2, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->listener:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Listener;

    .line 203
    sget-object p2, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$9;->$SwitchMap$go$id$absenmobile$nganjukkab$helpers$LocationAssistant$Accuracy:[I

    invoke-virtual {p3}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Accuracy;->ordinal()I

    move-result p3

    aget p2, p2, p3

    if-eq p2, v0, :cond_66

    const/4 p3, 0x2

    if-eq p2, p3, :cond_61

    const/4 p3, 0x3

    if-eq p2, p3, :cond_5c

    const/16 p2, 0x69

    .line 215
    iput p2, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->priority:I

    goto :goto_6a

    :cond_5c
    const/16 p2, 0x68

    .line 211
    iput p2, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->priority:I

    goto :goto_6a

    :cond_61
    const/16 p2, 0x66

    .line 208
    iput p2, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->priority:I

    goto :goto_6a

    :cond_66
    const/16 p2, 0x64

    .line 205
    iput p2, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->priority:I

    .line 217
    :goto_6a
    iput-wide p4, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->updateInterval:J

    .line 218
    iput-boolean p6, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->allowMockLocations:Z

    .line 221
    iget-object p2, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->googleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

    if-nez p2, :cond_8b

    .line 222
    new-instance p2, Lcom/google/android/gms/common/api/GoogleApiClient$Builder;

    invoke-direct {p2, p1}, Lcom/google/android/gms/common/api/GoogleApiClient$Builder;-><init>(Landroid/content/Context;)V

    .line 223
    invoke-virtual {p2, p0}, Lcom/google/android/gms/common/api/GoogleApiClient$Builder;->addConnectionCallbacks(Lcom/google/android/gms/common/api/GoogleApiClient$ConnectionCallbacks;)Lcom/google/android/gms/common/api/GoogleApiClient$Builder;

    move-result-object p1

    .line 224
    invoke-virtual {p1, p0}, Lcom/google/android/gms/common/api/GoogleApiClient$Builder;->addOnConnectionFailedListener(Lcom/google/android/gms/common/api/GoogleApiClient$OnConnectionFailedListener;)Lcom/google/android/gms/common/api/GoogleApiClient$Builder;

    move-result-object p1

    sget-object p2, Lcom/google/android/gms/location/LocationServices;->API:Lcom/google/android/gms/common/api/Api;

    .line 225
    invoke-virtual {p1, p2}, Lcom/google/android/gms/common/api/GoogleApiClient$Builder;->addApi(Lcom/google/android/gms/common/api/Api;)Lcom/google/android/gms/common/api/GoogleApiClient$Builder;

    move-result-object p1

    .line 226
    invoke-virtual {p1}, Lcom/google/android/gms/common/api/GoogleApiClient$Builder;->build()Lcom/google/android/gms/common/api/GoogleApiClient;

    move-result-object p1

    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->googleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

    :cond_8b
    return-void
.end method

.method static synthetic access$000(Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;)Landroid/app/Activity;
    .registers 1

    .line 40
    iget-object p0, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->activity:Landroid/app/Activity;

    return-object p0
.end method

.method static synthetic access$100(Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;)Z
    .registers 1

    .line 40
    iget-boolean p0, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->quiet:Z

    return p0
.end method

.method static synthetic access$202(Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;Z)Z
    .registers 2

    .line 40
    iput-boolean p1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->locationRequested:Z

    return p1
.end method

.method static synthetic access$300(Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;)Lcom/google/android/gms/common/api/Status;
    .registers 1

    .line 40
    iget-object p0, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->locationStatus:Lcom/google/android/gms/common/api/Status;

    return-object p0
.end method

.method static synthetic access$302(Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;Lcom/google/android/gms/common/api/Status;)Lcom/google/android/gms/common/api/Status;
    .registers 2

    .line 40
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->locationStatus:Lcom/google/android/gms/common/api/Status;

    return-object p1
.end method

.method static synthetic access$402(Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;Z)Z
    .registers 2

    .line 40
    iput-boolean p1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->locationStatusOk:Z

    return p1
.end method

.method static synthetic access$502(Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;Z)Z
    .registers 2

    .line 40
    iput-boolean p1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->changeSettings:Z

    return p1
.end method

.method private checkLocationAvailability()Z
    .registers 7

    .line 521
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->googleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

    invoke-virtual {v0}, Lcom/google/android/gms/common/api/GoogleApiClient;->isConnected()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_63

    iget-boolean v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->permissionGranted:Z

    if-nez v0, :cond_e

    goto :goto_63

    .line 523
    :cond_e
    :try_start_e
    sget-object v0, Lcom/google/android/gms/location/LocationServices;->FusedLocationApi:Lcom/google/android/gms/location/FusedLocationProviderApi;

    iget-object v2, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->googleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

    invoke-interface {v0, v2}, Lcom/google/android/gms/location/FusedLocationProviderApi;->getLocationAvailability(Lcom/google/android/gms/common/api/GoogleApiClient;)Lcom/google/android/gms/location/LocationAvailability;

    move-result-object v0

    if-eqz v0, :cond_1f

    .line 524
    invoke-virtual {v0}, Lcom/google/android/gms/location/LocationAvailability;->isLocationAvailable()Z

    move-result v0
    :try_end_1c
    .catch Ljava/lang/SecurityException; {:try_start_e .. :try_end_1c} :catch_20

    if-eqz v0, :cond_1f

    const/4 v1, 0x1

    :cond_1f
    return v1

    :catch_20
    move-exception v0

    .line 526
    iget-boolean v2, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->quiet:Z

    if-nez v2, :cond_45

    .line 527
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Error while checking location availability:\n "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/SecurityException;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 528
    :cond_45
    iget-object v2, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->listener:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Listener;

    if-eqz v2, :cond_63

    .line 529
    sget-object v3, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$ErrorType;->RETRIEVAL:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$ErrorType;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Could not check location availability:\n"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 530
    invoke-virtual {v0}, Ljava/lang/SecurityException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 529
    invoke-interface {v2, v3, v0}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Listener;->onError(Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$ErrorType;Ljava/lang/String;)V

    :cond_63
    :goto_63
    return v1
.end method

.method private checkLocationPermission()V
    .registers 3

    .line 502
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_13

    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->context:Landroid/content/Context;

    const-string v1, "android.permission.ACCESS_FINE_LOCATION"

    .line 503
    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_11

    goto :goto_13

    :cond_11
    const/4 v0, 0x0

    goto :goto_14

    :cond_13
    :goto_13
    const/4 v0, 0x1

    :goto_14
    iput-boolean v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->permissionGranted:Z

    return-void
.end method

.method private checkMockLocations()V
    .registers 4

    .line 491
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x12

    if-ge v0, v1, :cond_29

    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->context:Landroid/content/Context;

    .line 492
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "mock_location"

    invoke-static {v0, v1}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "0"

    .line 493
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_29

    const/4 v0, 0x1

    .line 494
    iput-boolean v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->mockLocationsEnabled:Z

    .line 495
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->listener:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Listener;

    if-eqz v0, :cond_2c

    .line 496
    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->onGoToDevSettingsFromView:Landroid/view/View$OnClickListener;

    iget-object v2, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->onGoToDevSettingsFromDialog:Landroid/content/DialogInterface$OnClickListener;

    invoke-interface {v0, v1, v2}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Listener;->onMockLocationsDetected(Landroid/view/View$OnClickListener;Landroid/content/DialogInterface$OnClickListener;)V

    goto :goto_2c

    :cond_29
    const/4 v0, 0x0

    .line 498
    iput-boolean v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->mockLocationsEnabled:Z

    :cond_2c
    :goto_2c
    return-void
.end method

.method private checkProviders()V
    .registers 4

    .line 537
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->context:Landroid/content/Context;

    const-string v1, "location"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/location/LocationManager;

    const-string v1, "gps"

    .line 538
    invoke-virtual {v0, v1}, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z

    move-result v1

    const-string v2, "network"

    .line 539
    invoke-virtual {v0, v2}, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z

    move-result v0

    if-nez v1, :cond_54

    if-eqz v0, :cond_1b

    goto :goto_54

    .line 541
    :cond_1b
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->listener:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Listener;

    if-eqz v0, :cond_27

    .line 542
    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->onGoToLocationSettingsFromView:Landroid/view/View$OnClickListener;

    iget-object v2, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->onGoToLocationSettingsFromDialog:Landroid/content/DialogInterface$OnClickListener;

    invoke-interface {v0, v1, v2}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Listener;->onFallBackToSystemSettings(Landroid/view/View$OnClickListener;Landroid/content/DialogInterface$OnClickListener;)V

    goto :goto_54

    .line 543
    :cond_27
    iget-boolean v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->quiet:Z

    if-nez v0, :cond_54

    .line 544
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Location providers need to be enabled, but no listener is registered! Specify a valid listener when constructing "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 545
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " or register it explicitly with register()."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 544
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_54
    :goto_54
    return-void
.end method

.method private isLocationPlausible(Landroid/location/Location;)Z
    .registers 9

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 651
    :cond_4
    iget-boolean v1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->mockLocationsEnabled:Z

    const/4 v2, 0x1

    if-nez v1, :cond_18

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x12

    if-lt v1, v3, :cond_16

    invoke-virtual {p1}, Landroid/location/Location;->isFromMockProvider()Z

    move-result v1

    if-eqz v1, :cond_16

    goto :goto_18

    :cond_16
    const/4 v1, 0x0

    goto :goto_19

    :cond_18
    :goto_18
    const/4 v1, 0x1

    :goto_19
    if-eqz v1, :cond_20

    .line 653
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->lastMockLocation:Landroid/location/Location;

    .line 654
    iput v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->numGoodReadings:I

    goto :goto_2c

    .line 656
    :cond_20
    iget v1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->numGoodReadings:I

    add-int/2addr v1, v2

    const v3, 0xf4240

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    iput v1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->numGoodReadings:I

    .line 659
    :goto_2c
    iget v1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->numGoodReadings:I

    const/16 v3, 0x14

    if-lt v1, v3, :cond_35

    const/4 v1, 0x0

    iput-object v1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->lastMockLocation:Landroid/location/Location;

    .line 662
    :cond_35
    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->lastMockLocation:Landroid/location/Location;

    if-nez v1, :cond_3a

    return v2

    .line 665
    :cond_3a
    invoke-virtual {p1, v1}, Landroid/location/Location;->distanceTo(Landroid/location/Location;)F

    move-result p1

    float-to-double v3, p1

    const-wide v5, 0x408f400000000000L  # 1000.0

    cmpl-double p1, v3, v5

    if-lez p1, :cond_49

    const/4 v0, 0x1

    :cond_49
    return v0
.end method

.method private requestLocation()V
    .registers 4

    .line 508
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->googleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

    invoke-virtual {v0}, Lcom/google/android/gms/common/api/GoogleApiClient;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_46

    iget-boolean v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->permissionGranted:Z

    if-nez v0, :cond_d

    goto :goto_46

    .line 509
    :cond_d
    invoke-static {}, Lcom/google/android/gms/location/LocationRequest;->create()Lcom/google/android/gms/location/LocationRequest;

    move-result-object v0

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->locationRequest:Lcom/google/android/gms/location/LocationRequest;

    .line 510
    iget v1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->priority:I

    invoke-virtual {v0, v1}, Lcom/google/android/gms/location/LocationRequest;->setPriority(I)Lcom/google/android/gms/location/LocationRequest;

    .line 511
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->locationRequest:Lcom/google/android/gms/location/LocationRequest;

    iget-wide v1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->updateInterval:J

    invoke-virtual {v0, v1, v2}, Lcom/google/android/gms/location/LocationRequest;->setInterval(J)Lcom/google/android/gms/location/LocationRequest;

    .line 512
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->locationRequest:Lcom/google/android/gms/location/LocationRequest;

    iget-wide v1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->updateInterval:J

    invoke-virtual {v0, v1, v2}, Lcom/google/android/gms/location/LocationRequest;->setFastestInterval(J)Lcom/google/android/gms/location/LocationRequest;

    .line 513
    new-instance v0, Lcom/google/android/gms/location/LocationSettingsRequest$Builder;

    invoke-direct {v0}, Lcom/google/android/gms/location/LocationSettingsRequest$Builder;-><init>()V

    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->locationRequest:Lcom/google/android/gms/location/LocationRequest;

    .line 514
    invoke-virtual {v0, v1}, Lcom/google/android/gms/location/LocationSettingsRequest$Builder;->addLocationRequest(Lcom/google/android/gms/location/LocationRequest;)Lcom/google/android/gms/location/LocationSettingsRequest$Builder;

    move-result-object v0

    const/4 v1, 0x1

    .line 515
    invoke-virtual {v0, v1}, Lcom/google/android/gms/location/LocationSettingsRequest$Builder;->setAlwaysShow(Z)Lcom/google/android/gms/location/LocationSettingsRequest$Builder;

    .line 516
    sget-object v1, Lcom/google/android/gms/location/LocationServices;->SettingsApi:Lcom/google/android/gms/location/SettingsApi;

    iget-object v2, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->googleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

    invoke-virtual {v0}, Lcom/google/android/gms/location/LocationSettingsRequest$Builder;->build()Lcom/google/android/gms/location/LocationSettingsRequest;

    move-result-object v0

    invoke-interface {v1, v2, v0}, Lcom/google/android/gms/location/SettingsApi;->checkLocationSettings(Lcom/google/android/gms/common/api/GoogleApiClient;Lcom/google/android/gms/location/LocationSettingsRequest;)Lcom/google/android/gms/common/api/PendingResult;

    move-result-object v0

    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->onLocationSettingsReceived:Lcom/google/android/gms/common/api/ResultCallback;

    .line 517
    invoke-virtual {v0, v1}, Lcom/google/android/gms/common/api/PendingResult;->setResultCallback(Lcom/google/android/gms/common/api/ResultCallback;)V

    :cond_46
    :goto_46
    return-void
.end method

.method private requestLocationUpdates()V
    .registers 6

    .line 550
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->googleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

    invoke-virtual {v0}, Lcom/google/android/gms/common/api/GoogleApiClient;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_61

    iget-boolean v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->permissionGranted:Z

    if-eqz v0, :cond_61

    iget-boolean v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->locationRequested:Z

    if-nez v0, :cond_11

    goto :goto_61

    .line 552
    :cond_11
    :try_start_11
    sget-object v0, Lcom/google/android/gms/location/LocationServices;->FusedLocationApi:Lcom/google/android/gms/location/FusedLocationProviderApi;

    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->googleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

    iget-object v2, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->locationRequest:Lcom/google/android/gms/location/LocationRequest;

    invoke-interface {v0, v1, v2, p0}, Lcom/google/android/gms/location/FusedLocationProviderApi;->requestLocationUpdates(Lcom/google/android/gms/common/api/GoogleApiClient;Lcom/google/android/gms/location/LocationRequest;Lcom/google/android/gms/location/LocationListener;)Lcom/google/android/gms/common/api/PendingResult;

    const/4 v0, 0x1

    .line 553
    iput-boolean v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->updatesRequested:Z
    :try_end_1d
    .catch Ljava/lang/SecurityException; {:try_start_11 .. :try_end_1d} :catch_1e

    goto :goto_61

    :catch_1e
    move-exception v0

    .line 555
    iget-boolean v1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->quiet:Z

    if-nez v1, :cond_43

    .line 556
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Error while requesting location updates:\n "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 557
    invoke-virtual {v0}, Ljava/lang/SecurityException;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 556
    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 558
    :cond_43
    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->listener:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Listener;

    if-eqz v1, :cond_61

    .line 559
    sget-object v2, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$ErrorType;->RETRIEVAL:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$ErrorType;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Could not request location updates:\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 560
    invoke-virtual {v0}, Ljava/lang/SecurityException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 559
    invoke-interface {v1, v2, v0}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Listener;->onError(Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$ErrorType;Ljava/lang/String;)V

    :cond_61
    :goto_61
    return-void
.end method


# virtual methods
.method protected acquireLocation()V
    .registers 5

    .line 427
    iget-boolean v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->permissionGranted:Z

    if-nez v0, :cond_7

    invoke-direct {p0}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->checkLocationPermission()V

    .line 428
    :cond_7
    iget-boolean v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->permissionGranted:Z

    const-string v1, " or register it explicitly with register()."

    if-nez v0, :cond_47

    .line 429
    iget v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->numTimesPermissionDeclined:I

    const/4 v2, 0x2

    if-lt v0, v2, :cond_13

    return-void

    .line 430
    :cond_13
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->listener:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Listener;

    if-eqz v0, :cond_1b

    .line 431
    invoke-interface {v0}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Listener;->onNeedLocationPermission()V

    goto :goto_46

    .line 432
    :cond_1b
    iget-boolean v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->quiet:Z

    if-nez v0, :cond_46

    .line 433
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Need location permission, but no listener is registered! Specify a valid listener when constructing "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 434
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 433
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_46
    :goto_46
    return-void

    .line 438
    :cond_47
    iget-boolean v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->locationRequested:Z

    if-nez v0, :cond_4f

    .line 439
    invoke-direct {p0}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->requestLocation()V

    return-void

    .line 442
    :cond_4f
    iget-boolean v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->locationStatusOk:Z

    if-nez v0, :cond_8f

    .line 443
    iget-boolean v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->changeSettings:Z

    if-eqz v0, :cond_8b

    .line 444
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->listener:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Listener;

    if-eqz v0, :cond_5f

    .line 445
    invoke-interface {v0}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Listener;->onNeedLocationSettingsChange()V

    goto :goto_8e

    .line 446
    :cond_5f
    iget-boolean v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->quiet:Z

    if-nez v0, :cond_8e

    .line 447
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Need location settings change, but no listener is registered! Specify a valid listener when constructing "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 448
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 447
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_8e

    .line 451
    :cond_8b
    invoke-direct {p0}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->checkProviders()V

    :cond_8e
    :goto_8e
    return-void

    .line 454
    :cond_8f
    iget-boolean v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->updatesRequested:Z

    if-nez v0, :cond_a6

    .line 455
    invoke-direct {p0}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->requestLocationUpdates()V

    .line 457
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v1, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$1;

    invoke-direct {v1, p0}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$1;-><init>(Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;)V

    const-wide/16 v2, 0x2710

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 466
    :cond_a6
    invoke-direct {p0}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->checkLocationAvailability()Z

    move-result v0

    if-nez v0, :cond_af

    .line 468
    invoke-direct {p0}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->checkProviders()V

    :cond_af
    return-void
.end method

.method public changeLocationSettings()V
    .registers 7

    .line 404
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->locationStatus:Lcom/google/android/gms/common/api/Status;

    if-nez v0, :cond_5

    return-void

    .line 405
    :cond_5
    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->activity:Landroid/app/Activity;

    if-nez v1, :cond_37

    .line 406
    iget-boolean v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->quiet:Z

    if-nez v0, :cond_36

    .line 407
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Need to resolve location status issues, but no activity is registered! Specify a valid activity when constructing "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 408
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " or register it explicitly with register()."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 407
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_36
    return-void

    :cond_37
    const/4 v2, 0x0

    .line 413
    :try_start_38
    invoke-virtual {v0, v1, v2}, Lcom/google/android/gms/common/api/Status;->startResolutionForResult(Landroid/app/Activity;I)V
    :try_end_3b
    .catch Landroid/content/IntentSender$SendIntentException; {:try_start_38 .. :try_end_3b} :catch_3c

    goto :goto_84

    :catch_3c
    move-exception v0

    .line 415
    iget-boolean v1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->quiet:Z

    if-nez v1, :cond_61

    .line 416
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Error while attempting to resolve location status issues:\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 417
    invoke-virtual {v0}, Landroid/content/IntentSender$SendIntentException;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 416
    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 418
    :cond_61
    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->listener:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Listener;

    if-eqz v1, :cond_7f

    .line 419
    sget-object v3, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$ErrorType;->SETTINGS:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$ErrorType;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Could not resolve location settings issue:\n"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 420
    invoke-virtual {v0}, Landroid/content/IntentSender$SendIntentException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 419
    invoke-interface {v1, v3, v0}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Listener;->onError(Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$ErrorType;Ljava/lang/String;)V

    .line 421
    :cond_7f
    iput-boolean v2, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->changeSettings:Z

    .line 422
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->acquireLocation()V

    :goto_84
    return-void
.end method

.method protected checkInitialLocation()V
    .registers 6

    .line 473
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->googleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

    invoke-virtual {v0}, Lcom/google/android/gms/common/api/GoogleApiClient;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_64

    iget-boolean v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->permissionGranted:Z

    if-eqz v0, :cond_64

    iget-boolean v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->locationRequested:Z

    if-eqz v0, :cond_64

    iget-boolean v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->locationStatusOk:Z

    if-nez v0, :cond_15

    goto :goto_64

    .line 475
    :cond_15
    :try_start_15
    sget-object v0, Lcom/google/android/gms/location/LocationServices;->FusedLocationApi:Lcom/google/android/gms/location/FusedLocationProviderApi;

    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->googleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

    invoke-interface {v0, v1}, Lcom/google/android/gms/location/FusedLocationProviderApi;->getLastLocation(Lcom/google/android/gms/common/api/GoogleApiClient;)Landroid/location/Location;

    move-result-object v0

    .line 476
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->onLocationChanged(Landroid/location/Location;)V
    :try_end_20
    .catch Ljava/lang/SecurityException; {:try_start_15 .. :try_end_20} :catch_21

    goto :goto_64

    :catch_21
    move-exception v0

    .line 478
    iget-boolean v1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->quiet:Z

    if-nez v1, :cond_46

    .line 479
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Error while requesting last location:\n "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 480
    invoke-virtual {v0}, Ljava/lang/SecurityException;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 479
    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 481
    :cond_46
    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->listener:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Listener;

    if-eqz v1, :cond_64

    .line 482
    sget-object v2, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$ErrorType;->RETRIEVAL:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$ErrorType;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Could not retrieve initial location:\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 483
    invoke-virtual {v0}, Ljava/lang/SecurityException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 482
    invoke-interface {v1, v2, v0}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Listener;->onError(Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$ErrorType;Ljava/lang/String;)V

    :cond_64
    :goto_64
    return-void
.end method

.method public getBestLocation()Landroid/location/Location;
    .registers 2

    .line 318
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->bestLocation:Landroid/location/Location;

    return-object v0
.end method

.method public onActivityResult(II)V
    .registers 3

    if-eqz p1, :cond_3

    return-void

    :cond_3
    const/4 p1, -0x1

    if-ne p2, p1, :cond_c

    const/4 p1, 0x0

    .line 391
    iput-boolean p1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->changeSettings:Z

    const/4 p1, 0x1

    .line 392
    iput-boolean p1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->locationStatusOk:Z

    .line 394
    :cond_c
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->acquireLocation()V

    return-void
.end method

.method public onConnected(Landroid/os/Bundle;)V
    .registers 2

    .line 671
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->acquireLocation()V

    return-void
.end method

.method public onConnectionFailed(Lcom/google/android/gms/common/ConnectionResult;)V
    .registers 6

    .line 703
    iget-boolean v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->quiet:Z

    if-nez v0, :cond_24

    .line 704
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Error while trying to connect to Google API:\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 705
    invoke-virtual {p1}, Lcom/google/android/gms/common/ConnectionResult;->getErrorMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 704
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 706
    :cond_24
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->listener:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Listener;

    if-eqz v0, :cond_42

    .line 707
    sget-object v1, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$ErrorType;->RETRIEVAL:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$ErrorType;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Could not connect to Google API:\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 708
    invoke-virtual {p1}, Lcom/google/android/gms/common/ConnectionResult;->getErrorMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 707
    invoke-interface {v0, v1, p1}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Listener;->onError(Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$ErrorType;Ljava/lang/String;)V

    :cond_42
    return-void
.end method

.method public onConnectionSuspended(I)V
    .registers 2

    return-void
.end method

.method public onLocationChanged(Landroid/location/Location;)V
    .registers 6

    if-nez p1, :cond_3

    return-void

    .line 681
    :cond_3
    invoke-direct {p0, p1}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->isLocationPlausible(Landroid/location/Location;)Z

    move-result v0

    .line 682
    iget-boolean v1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->verbose:Z

    if-eqz v1, :cond_34

    iget-boolean v1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->quiet:Z

    if-nez v1, :cond_34

    .line 683
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Landroid/location/Location;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v0, :cond_28

    const-string v3, " -> plausible"

    goto :goto_2a

    :cond_28
    const-string v3, " -> not plausible"

    .line 684
    :goto_2a
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 683
    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 686
    :cond_34
    iget-boolean v1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->allowMockLocations:Z

    if-nez v1, :cond_46

    if-nez v0, :cond_46

    .line 687
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->listener:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Listener;

    if-eqz p1, :cond_45

    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->onGoToDevSettingsFromView:Landroid/view/View$OnClickListener;

    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->onGoToDevSettingsFromDialog:Landroid/content/DialogInterface$OnClickListener;

    invoke-interface {p1, v0, v1}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Listener;->onMockLocationsDetected(Landroid/view/View$OnClickListener;Landroid/content/DialogInterface$OnClickListener;)V

    :cond_45
    return-void

    .line 692
    :cond_46
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->bestLocation:Landroid/location/Location;

    .line 693
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->listener:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Listener;

    if-eqz v0, :cond_50

    .line 694
    invoke-interface {v0, p1}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Listener;->onNewLocationAvailable(Landroid/location/Location;)V

    goto :goto_7d

    .line 695
    :cond_50
    iget-boolean p1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->quiet:Z

    if-nez p1, :cond_7d

    .line 696
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "New location is available, but no listener is registered!\nSpecify a valid listener when constructing "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 697
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " or register it explicitly with register()."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 696
    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_7d
    :goto_7d
    return-void
.end method

.method public onPermissionsUpdated(I[I)Z
    .registers 5

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eq p1, v1, :cond_5

    return v0

    .line 367
    :cond_5
    array-length p1, p2

    if-lez p1, :cond_10

    aget p1, p2, v0

    if-nez p1, :cond_10

    .line 368
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->acquireLocation()V

    return v1

    .line 371
    :cond_10
    iget p1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->numTimesPermissionDeclined:I

    add-int/2addr p1, v1

    iput p1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->numTimesPermissionDeclined:I

    .line 372
    iget-boolean p1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->quiet:Z

    if-nez p1, :cond_26

    .line 373
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const-string p2, "Location permission request denied."

    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 374
    :cond_26
    iget p1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->numTimesPermissionDeclined:I

    const/4 p2, 0x2

    if-lt p1, p2, :cond_36

    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->listener:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Listener;

    if-eqz p1, :cond_36

    .line 375
    iget-object p2, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->onGoToAppSettingsFromView:Landroid/view/View$OnClickListener;

    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->onGoToAppSettingsFromDialog:Landroid/content/DialogInterface$OnClickListener;

    invoke-interface {p1, p2, v1}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Listener;->onLocationPermissionPermanentlyDeclined(Landroid/view/View$OnClickListener;Landroid/content/DialogInterface$OnClickListener;)V

    :cond_36
    return v0
.end method

.method public register(Landroid/app/Activity;Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Listener;)V
    .registers 3

    .line 267
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->activity:Landroid/app/Activity;

    .line 268
    iput-object p2, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->listener:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Listener;

    .line 269
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->checkInitialLocation()V

    .line 270
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->acquireLocation()V

    return-void
.end method

.method public requestAndPossiblyExplainLocationPermission()V
    .registers 4

    .line 327
    iget-boolean v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->permissionGranted:Z

    if-eqz v0, :cond_5

    return-void

    .line 328
    :cond_5
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->activity:Landroid/app/Activity;

    if-nez v0, :cond_37

    .line 329
    iget-boolean v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->quiet:Z

    if-nez v0, :cond_36

    .line 330
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Need location permission, but no activity is registered! Specify a valid activity when constructing "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 331
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " or register it explicitly with register()."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 330
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_36
    return-void

    :cond_37
    const-string v1, "android.permission.ACCESS_FINE_LOCATION"

    .line 335
    invoke-static {v0, v1}, Landroidx/core/app/ActivityCompat;->shouldShowRequestPermissionRationale(Landroid/app/Activity;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_47

    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->listener:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Listener;

    if-eqz v0, :cond_47

    .line 337
    invoke-interface {v0}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Listener;->onExplainLocationPermission()V

    goto :goto_4a

    .line 339
    :cond_47
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->requestLocationPermission()V

    :goto_4a
    return-void
.end method

.method public requestLocationPermission()V
    .registers 4

    .line 346
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->activity:Landroid/app/Activity;

    if-nez v0, :cond_32

    .line 347
    iget-boolean v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->quiet:Z

    if-nez v0, :cond_31

    .line 348
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Need location permission, but no activity is registered! Specify a valid activity when constructing "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 349
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " or register it explicitly with register()."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 348
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_31
    return-void

    :cond_32
    const-string v1, "android.permission.ACCESS_FINE_LOCATION"

    .line 353
    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroidx/core/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V

    return-void
.end method

.method public reset()V
    .registers 2

    const/4 v0, 0x0

    .line 304
    iput-boolean v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->permissionGranted:Z

    .line 305
    iput-boolean v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->locationRequested:Z

    .line 306
    iput-boolean v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->locationStatusOk:Z

    .line 307
    iput-boolean v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->updatesRequested:Z

    .line 308
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->acquireLocation()V

    return-void
.end method

.method public setQuiet(Z)V
    .registers 2

    .line 246
    iput-boolean p1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->quiet:Z

    return-void
.end method

.method public setVerbose(Z)V
    .registers 2

    .line 236
    iput-boolean p1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->verbose:Z

    return-void
.end method

.method public start()V
    .registers 2

    .line 254
    invoke-direct {p0}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->checkMockLocations()V

    .line 255
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->googleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

    invoke-virtual {v0}, Lcom/google/android/gms/common/api/GoogleApiClient;->connect()V

    return-void
.end method

.method public stop()V
    .registers 3

    .line 278
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->googleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

    invoke-virtual {v0}, Lcom/google/android/gms/common/api/GoogleApiClient;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 279
    sget-object v0, Lcom/google/android/gms/location/LocationServices;->FusedLocationApi:Lcom/google/android/gms/location/FusedLocationProviderApi;

    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->googleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

    invoke-interface {v0, v1, p0}, Lcom/google/android/gms/location/FusedLocationProviderApi;->removeLocationUpdates(Lcom/google/android/gms/common/api/GoogleApiClient;Lcom/google/android/gms/location/LocationListener;)Lcom/google/android/gms/common/api/PendingResult;

    .line 280
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->googleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

    invoke-virtual {v0}, Lcom/google/android/gms/common/api/GoogleApiClient;->disconnect()V

    :cond_14
    const/4 v0, 0x0

    .line 282
    iput-boolean v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->permissionGranted:Z

    .line 283
    iput-boolean v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->locationRequested:Z

    .line 284
    iput-boolean v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->locationStatusOk:Z

    .line 285
    iput-boolean v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->updatesRequested:Z

    return-void
.end method

.method public unregister()V
    .registers 2

    const/4 v0, 0x0

    .line 295
    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->activity:Landroid/app/Activity;

    .line 296
    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->listener:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Listener;

    return-void
.end method
