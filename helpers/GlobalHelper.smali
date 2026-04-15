# classes.dex

.class public Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper;
.super Ljava/lang/Object;
.source "GlobalHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper$OnRequestLocationUpdateListener;
    }
.end annotation


# instance fields
.field private client:Lcom/google/android/gms/location/FusedLocationProviderClient;

.field private context:Landroid/content/Context;

.field private distance:D

.field private locationUpdate:Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper$OnRequestLocationUpdateListener;


# direct methods
.method private constructor <init>(D)V
    .registers 5

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 27
    iput-wide v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper;->distance:D

    .line 39
    iput-wide p1, p0, Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper;->distance:D

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 27
    iput-wide v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper;->distance:D

    .line 36
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper;->context:Landroid/content/Context;

    return-void
.end method

.method static synthetic access$000(Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper;)Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper$OnRequestLocationUpdateListener;
    .registers 1

    .line 23
    iget-object p0, p0, Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper;->locationUpdate:Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper$OnRequestLocationUpdateListener;

    return-object p0
.end method

.method public static getInstance(Landroid/content/Context;)Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper;
    .registers 2

    .line 32
    new-instance v0, Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper;

    invoke-direct {v0, p0}, Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method private requestLocationUpdate(Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper$OnRequestLocationUpdateListener;)Lcom/google/android/gms/location/LocationRequest;
    .registers 4

    .line 89
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper;->locationUpdate:Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper$OnRequestLocationUpdateListener;

    .line 90
    new-instance p1, Lcom/google/android/gms/location/LocationRequest;

    invoke-direct {p1}, Lcom/google/android/gms/location/LocationRequest;-><init>()V

    const-wide/16 v0, 0x1388

    .line 91
    invoke-virtual {p1, v0, v1}, Lcom/google/android/gms/location/LocationRequest;->setInterval(J)Lcom/google/android/gms/location/LocationRequest;

    const-wide/16 v0, 0xbb8

    .line 92
    invoke-virtual {p1, v0, v1}, Lcom/google/android/gms/location/LocationRequest;->setFastestInterval(J)Lcom/google/android/gms/location/LocationRequest;

    .line 94
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-le v0, v1, :cond_1d

    const/16 v0, 0x64

    .line 95
    invoke-virtual {p1, v0}, Lcom/google/android/gms/location/LocationRequest;->setPriority(I)Lcom/google/android/gms/location/LocationRequest;

    goto :goto_22

    :cond_1d
    const/16 v0, 0x66

    .line 97
    invoke-virtual {p1, v0}, Lcom/google/android/gms/location/LocationRequest;->setPriority(I)Lcom/google/android/gms/location/LocationRequest;

    :goto_22
    return-object p1
.end method


# virtual methods
.method public canAccessAllPermission()V
    .registers 4

    .line 104
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 105
    new-instance v1, Landroidx/appcompat/app/AlertDialog$Builder;

    iget-object v2, p0, Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper;->context:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "Peringatan!"

    .line 106
    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    const-string v2, "Anda belum mengaktifkan Permission aplikasi."

    .line 107
    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    const/4 v2, 0x0

    .line 108
    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setCancelable(Z)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 109
    new-instance v2, Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v0}, Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper$$ExternalSyntheticLambda0;-><init>(Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper;Landroid/content/Intent;)V

    const-string v0, "Aktifkan Sekarang"

    invoke-virtual {v1, v0, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 119
    invoke-virtual {v1}, Landroidx/appcompat/app/AlertDialog$Builder;->create()Landroidx/appcompat/app/AlertDialog;

    move-result-object v0

    .line 120
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog;->show()V

    return-void
.end method

.method public distance(DDDD)Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper;
    .registers 9

    .line 59
    invoke-virtual/range {p0 .. p8}, Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper;->getCountDistance(DDDD)D

    move-result-wide p1

    .line 60
    new-instance p3, Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper;

    invoke-direct {p3, p1, p2}, Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper;-><init>(D)V

    return-object p3
.end method

.method public getCountDistance(DDDD)D
    .registers 11

    .line 43
    new-instance v0, Landroid/location/Location;

    const-string v1, "Titik GPS"

    invoke-direct {v0, v1}, Landroid/location/Location;-><init>(Ljava/lang/String;)V

    .line 44
    invoke-virtual {v0, p1, p2}, Landroid/location/Location;->setLatitude(D)V

    .line 45
    invoke-virtual {v0, p3, p4}, Landroid/location/Location;->setLongitude(D)V

    .line 47
    new-instance p1, Landroid/location/Location;

    const-string p2, "Titik Absensi"

    invoke-direct {p1, p2}, Landroid/location/Location;-><init>(Ljava/lang/String;)V

    .line 48
    invoke-virtual {p1, p5, p6}, Landroid/location/Location;->setLatitude(D)V

    .line 49
    invoke-virtual {p1, p7, p8}, Landroid/location/Location;->setLongitude(D)V

    .line 51
    invoke-virtual {v0, p1}, Landroid/location/Location;->distanceTo(Landroid/location/Location;)F

    move-result p1

    float-to-double p1, p1

    const-wide p3, 0x408f400000000000L  # 1000.0

    div-double/2addr p1, p3

    const-wide/high16 p3, 0x4059000000000000L  # 100.0

    mul-double p1, p1, p3

    .line 53
    invoke-static {p1, p2}, Ljava/lang/Math;->round(D)J

    move-result-wide p1

    long-to-double p1, p1

    div-double/2addr p1, p3

    return-wide p1
.end method

.method public synthetic lambda$canAccessAllPermission$1$go-id-absenmobile-nganjukkab-helpers-GlobalHelper(Landroid/content/Intent;Landroid/content/DialogInterface;I)V
    .registers 5

    const-string p3, "android.settings.APPLICATION_DETAILS_SETTINGS"

    .line 110
    invoke-virtual {p1, p3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string p3, "android.intent.category.DEFAULT"

    .line 111
    invoke-virtual {p1, p3}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 112
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "package:"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    const/high16 p3, 0x10000000

    .line 113
    invoke-virtual {p1, p3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const/high16 p3, 0x40000000  # 2.0f

    .line 114
    invoke-virtual {p1, p3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const/high16 p3, 0x800000

    .line 115
    invoke-virtual {p1, p3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 116
    iget-object p3, p0, Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper;->context:Landroid/content/Context;

    invoke-virtual {p3, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 117
    invoke-interface {p2}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method

.method public synthetic lambda$setOnRequestLocationUpdateListener$0$go-id-absenmobile-nganjukkab-helpers-GlobalHelper(Landroid/location/Location;)V
    .registers 3

    .line 70
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper;->locationUpdate:Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper$OnRequestLocationUpdateListener;

    invoke-interface {v0, p1}, Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper$OnRequestLocationUpdateListener;->onUpdateLocation(Landroid/location/Location;)V

    return-void
.end method

.method public onConversionKmtoMeter()D
    .registers 5

    .line 64
    iget-wide v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper;->distance:D

    const-wide v2, 0x408f400000000000L  # 1000.0

    mul-double v0, v0, v2

    return-wide v0
.end method

.method public setOnRequestLocationUpdateListener(Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper$OnRequestLocationUpdateListener;)V
    .registers 5

    .line 69
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/google/android/gms/location/LocationServices;->getFusedLocationProviderClient(Landroid/content/Context;)Lcom/google/android/gms/location/FusedLocationProviderClient;

    move-result-object v0

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper;->client:Lcom/google/android/gms/location/FusedLocationProviderClient;

    .line 70
    invoke-virtual {v0}, Lcom/google/android/gms/location/FusedLocationProviderClient;->getLastLocation()Lcom/google/android/gms/tasks/Task;

    move-result-object v0

    new-instance v1, Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper$$ExternalSyntheticLambda1;-><init>(Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper;)V

    invoke-virtual {v0, v1}, Lcom/google/android/gms/tasks/Task;->addOnSuccessListener(Lcom/google/android/gms/tasks/OnSuccessListener;)Lcom/google/android/gms/tasks/Task;

    .line 72
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper;->context:Landroid/content/Context;

    const-string v1, "android.permission.ACCESS_FINE_LOCATION"

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_31

    .line 74
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper;->client:Lcom/google/android/gms/location/FusedLocationProviderClient;

    invoke-direct {p0, p1}, Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper;->requestLocationUpdate(Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper$OnRequestLocationUpdateListener;)Lcom/google/android/gms/location/LocationRequest;

    move-result-object p1

    new-instance v1, Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper$1;

    invoke-direct {v1, p0}, Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper$1;-><init>(Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper;)V

    .line 82
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    .line 74
    invoke-virtual {v0, p1, v1, v2}, Lcom/google/android/gms/location/FusedLocationProviderClient;->requestLocationUpdates(Lcom/google/android/gms/location/LocationRequest;Lcom/google/android/gms/location/LocationCallback;Landroid/os/Looper;)Lcom/google/android/gms/tasks/Task;

    goto :goto_34

    .line 84
    :cond_31
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper;->canAccessAllPermission()V

    :goto_34
    return-void
.end method
