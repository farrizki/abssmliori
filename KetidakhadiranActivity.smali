# classes.dex

.class public Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "KetidakhadiranActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field private static final PICK_IMAGE_GALLERY:I = 0x2

.field private static final REQUEST_IMAGE_CAPTURE:I = 0x1


# instance fields
.field protected buttonSimpan:Landroid/widget/TextView;

.field currentPhotoPath:Ljava/lang/String;

.field protected dateNow:Ljava/util/Date;

.field protected dateString:Ljava/lang/String;

.field protected editDeskripsi:Landroid/widget/EditText;

.field protected editWaktu:Landroid/widget/EditText;

.field protected file_tidakhadir:Ljava/lang/String;

.field protected fusedLocationClient:Lcom/google/android/gms/location/FusedLocationProviderClient;

.field protected hariKe:Ljava/lang/String;

.field protected imageBuktiKehadiran:Landroid/widget/ImageView;

.field isLibur:Z

.field isShiftKhusus:Z

.field protected jamDatangAkhir:Ljava/lang/String;

.field protected jamDatangAwal:Ljava/lang/String;

.field protected jamPulangAkhir:Ljava/lang/String;

.field protected jamPulangAwal:Ljava/lang/String;

.field protected kode:Ljava/lang/String;

.field protected lat:D

.field protected layoutHistory:Landroid/widget/LinearLayout;

.field protected layoutHome:Landroid/widget/LinearLayout;

.field protected layoutTidakHadir:Landroid/widget/LinearLayout;

.field protected layoutUser:Landroid/widget/LinearLayout;

.field protected listKeterangan:[Ljava/lang/String;

.field protected lng:D

.field protected locationCallback:Lcom/google/android/gms/location/LocationCallback;

.field protected locationRequest:Lcom/google/android/gms/location/LocationRequest;

.field protected merk:Ljava/lang/String;

.field protected pegawai_id:Ljava/lang/String;

.field protected satker_id:Ljava/lang/String;

.field protected shpStatus:Landroid/widget/RelativeLayout;

.field protected spinnerKeterangan:Landroid/widget/Spinner;

.field protected textWaktu:Landroid/widget/TextView;

.field protected token:Ljava/lang/String;

.field protected waktuDatang:Ljava/lang/String;

.field protected waktuServer:Ljava/util/Date;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>()V
    .registers 11

    .line 65
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    const-string v0, ""

    .line 72
    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->kode:Ljava/lang/String;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->file_tidakhadir:Ljava/lang/String;

    const-string v1, "DL"

    const-string v2, "DD"

    const-string v3, "D"

    const-string v4, "CT"

    const-string v5, "MTD Datang"

    const-string v6, "MTD Pulang"

    const-string v7, "WFH FULL"

    const-string v8, "WFH P"

    const-string v9, "WFH S"

    .line 73
    filled-new-array/range {v1 .. v9}, [Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->listKeterangan:[Ljava/lang/String;

    .line 89
    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->waktuDatang:Ljava/lang/String;

    const/4 v0, 0x0

    .line 91
    iput-boolean v0, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->isShiftKhusus:Z

    iput-boolean v0, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->isLibur:Z

    return-void
.end method

.method private createImageFile()Ljava/io/File;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 502
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyyMMdd_HHmmss"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    .line 503
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "JPEG_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "_"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 504
    sget-object v1, Landroid/os/Environment;->DIRECTORY_PICTURES:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    const-string v2, ".jpg"

    .line 505
    invoke-static {v0, v2, v1}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    .line 512
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->currentPhotoPath:Ljava/lang/String;

    return-object v0
.end method

.method private dispatchTakePictureIntent()V
    .registers 4

    .line 520
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->merk:Ljava/lang/String;

    const-string v1, "OPPO"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3f

    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->merk:Ljava/lang/String;

    const-string v1, "VIVO"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    goto :goto_3f

    .line 525
    :cond_15
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.media.action.IMAGE_CAPTURE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 527
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->resolveActivity(Landroid/content/pm/PackageManager;)Landroid/content/ComponentName;

    move-result-object v1

    if-eqz v1, :cond_4f

    const/4 v1, 0x0

    .line 531
    :try_start_27
    invoke-direct {p0}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->createImageFile()Ljava/io/File;

    move-result-object v1
    :try_end_2b
    .catch Ljava/io/IOException; {:try_start_27 .. :try_end_2b} :catch_2c

    goto :goto_2d

    :catch_2c
    nop

    :goto_2d
    if-eqz v1, :cond_4f

    const-string v2, "go.id.absenmobile.nganjukkab.fileprovider"

    .line 538
    invoke-static {p0, v2, v1}, Landroidx/core/content/FileProvider;->getUriForFile(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Landroid/net/Uri;

    move-result-object v1

    const-string v2, "output"

    .line 539
    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const/4 v1, 0x1

    .line 540
    invoke-virtual {p0, v0, v1}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->startActivityForResult(Landroid/content/Intent;I)V

    goto :goto_4f

    .line 521
    :cond_3f
    :goto_3f
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.PICK"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "image/*"

    .line 522
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const/4 v1, 0x2

    .line 523
    invoke-virtual {p0, v0, v1}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->startActivityForResult(Landroid/content/Intent;I)V

    :cond_4f
    :goto_4f
    return-void
.end method

.method private encodeImage(Landroid/graphics/Bitmap;)Ljava/lang/String;
    .registers 6

    .line 434
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 437
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    .line 438
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    const/4 v3, 0x0

    .line 439
    invoke-static {p1, v1, v2, v3}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 440
    sget-object v1, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v2, 0x14

    invoke-virtual {p1, v1, v2, v0}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 442
    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->imageBuktiKehadiran:Landroid/widget/ImageView;

    invoke-virtual {v1, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 443
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    .line 444
    invoke-static {p1, v3}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private openCamera()V
    .registers 3

    .line 566
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.media.action.IMAGE_CAPTURE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 567
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->resolveActivity(Landroid/content/pm/PackageManager;)Landroid/content/ComponentName;

    move-result-object v1

    if-eqz v1, :cond_15

    const/4 v1, 0x1

    .line 568
    invoke-virtual {p0, v0, v1}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->startActivityForResult(Landroid/content/Intent;I)V

    :cond_15
    return-void
.end method

.method private openGallery()V
    .registers 4

    .line 573
    new-instance v0, Landroid/content/Intent;

    sget-object v1, Landroid/provider/MediaStore$Images$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    const-string v2, "android.intent.action.PICK"

    invoke-direct {v0, v2, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const/4 v1, 0x2

    .line 574
    invoke-virtual {p0, v0, v1}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method private showImageSelectionDialog()V
    .registers 5

    .line 549
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "Select Image"

    .line 550
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/CharSequence;

    const/4 v2, 0x0

    const-string v3, "Take Photo"

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const-string v3, "Choose from Gallery"

    aput-object v3, v1, v2

    .line 551
    new-instance v2, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity$$ExternalSyntheticLambda1;-><init>(Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;)V

    invoke-virtual {v0, v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 562
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method

.method private showTimePickerDialog()V
    .registers 9

    .line 155
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    const/16 v1, 0xb

    .line 156
    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v5

    const/16 v1, 0xc

    .line 157
    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v6

    .line 159
    new-instance v0, Landroid/app/TimePickerDialog;

    new-instance v4, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity$$ExternalSyntheticLambda0;

    invoke-direct {v4, p0}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity$$ExternalSyntheticLambda0;-><init>(Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;)V

    const/4 v7, 0x1

    move-object v2, v0

    move-object v3, p0

    invoke-direct/range {v2 .. v7}, Landroid/app/TimePickerDialog;-><init>(Landroid/content/Context;Landroid/app/TimePickerDialog$OnTimeSetListener;IIZ)V

    .line 165
    invoke-virtual {v0}, Landroid/app/TimePickerDialog;->show()V

    return-void
.end method


# virtual methods
.method protected autoTime()V
    .registers 5

    .line 244
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity$$ExternalSyntheticLambda7;-><init>(Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;)V

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method protected checkLogin()V
    .registers 5

    .line 114
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "nganjuk_absensi"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "access_token"

    const/4 v2, 0x0

    .line 115
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->token:Ljava/lang/String;

    if-nez v1, :cond_23

    .line 117
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->finish()V

    .line 118
    new-instance v1, Landroid/content/Intent;

    const-class v3, Lgo/id/absenmobile/nganjukkab/LoginActivity;

    invoke-direct {v1, p0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v1}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->startActivity(Landroid/content/Intent;)V

    :cond_23
    const-string v1, "pegawai"

    .line 121
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 125
    :try_start_29
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v0, "id_auto"

    .line 126
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->pegawai_id:Ljava/lang/String;

    const-string v0, "id_satker"

    .line 127
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->satker_id:Ljava/lang/String;
    :try_end_3e
    .catch Lorg/json/JSONException; {:try_start_29 .. :try_end_3e} :catch_3f

    goto :goto_43

    :catch_3f
    move-exception v0

    .line 129
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    :goto_43
    return-void
.end method

.method protected getCurrentLocation()V
    .registers 5

    .line 695
    invoke-static {p0}, Lcom/google/android/gms/location/LocationServices;->getFusedLocationProviderClient(Landroid/app/Activity;)Lcom/google/android/gms/location/FusedLocationProviderClient;

    move-result-object v0

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->fusedLocationClient:Lcom/google/android/gms/location/FusedLocationProviderClient;

    const-string v0, "android.permission.ACCESS_FINE_LOCATION"

    .line 697
    invoke-static {p0, v0}, Landroidx/core/app/ActivityCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_17

    const-string v0, "android.permission.ACCESS_COARSE_LOCATION"

    .line 698
    invoke-static {p0, v0}, Landroidx/core/app/ActivityCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_17

    return-void

    .line 701
    :cond_17
    invoke-static {}, Lcom/google/android/gms/location/LocationRequest;->create()Lcom/google/android/gms/location/LocationRequest;

    move-result-object v0

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->locationRequest:Lcom/google/android/gms/location/LocationRequest;

    const/16 v1, 0x64

    .line 702
    invoke-virtual {v0, v1}, Lcom/google/android/gms/location/LocationRequest;->setPriority(I)Lcom/google/android/gms/location/LocationRequest;

    move-result-object v0

    const-wide/16 v1, 0x5dc

    .line 703
    invoke-virtual {v0, v1, v2}, Lcom/google/android/gms/location/LocationRequest;->setInterval(J)Lcom/google/android/gms/location/LocationRequest;

    .line 704
    new-instance v0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity$4;

    invoke-direct {v0, p0}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity$4;-><init>(Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;)V

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->locationCallback:Lcom/google/android/gms/location/LocationCallback;

    .line 718
    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->fusedLocationClient:Lcom/google/android/gms/location/FusedLocationProviderClient;

    iget-object v2, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->locationRequest:Lcom/google/android/gms/location/LocationRequest;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-virtual {v1, v2, v0, v3}, Lcom/google/android/gms/location/FusedLocationProviderClient;->requestLocationUpdates(Lcom/google/android/gms/location/LocationRequest;Lcom/google/android/gms/location/LocationCallback;Landroid/os/Looper;)Lcom/google/android/gms/tasks/Task;

    return-void
.end method

.method protected getHariLibur()V
    .registers 10

    .line 252
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "nganjuk_absensi"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "list_libur"

    const-string v3, "[]"

    .line 254
    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 258
    :try_start_14
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x18

    if-lt v3, v4, :cond_21

    .line 259
    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string v3, "yyyy-MM-dd"

    invoke-direct {v1, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 261
    :cond_21
    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3, v0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 262
    :goto_27
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v0, v4, :cond_89

    .line 263
    invoke-virtual {v3, v0}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    const-string v5, "tanggal_awal"

    .line 264
    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "tanggal_akhir"

    .line 265
    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 267
    invoke-virtual {v1, v5}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v6

    .line 268
    invoke-virtual {v1, v4}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v7

    .line 269
    iget-object v8, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->dateNow:Ljava/util/Date;

    invoke-virtual {v8, v6}, Ljava/util/Date;->after(Ljava/util/Date;)Z

    move-result v6

    const/4 v8, 0x1

    if-nez v6, :cond_56

    iget-object v6, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->dateString:Ljava/lang/String;

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_74

    :cond_56
    iget-object v5, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->dateNow:Ljava/util/Date;

    invoke-virtual {v5, v7}, Ljava/util/Date;->before(Ljava/util/Date;)Z

    move-result v5

    if-nez v5, :cond_66

    iget-object v5, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->dateString:Ljava/lang/String;

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_74

    .line 270
    :cond_66
    iput-boolean v8, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->isLibur:Z

    .line 271
    iget-object v4, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->buttonSimpan:Landroid/widget/TextView;

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 272
    iget-object v4, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->buttonSimpan:Landroid/widget/TextView;

    const-string v5, "Hari Libur Tidak Dapat Proses DL"

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 275
    :cond_74
    iget-boolean v4, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->isLibur:Z

    if-nez v4, :cond_80

    .line 276
    iget-object v4, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->buttonSimpan:Landroid/widget/TextView;

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 277
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->getShiftKhusus()V
    :try_end_80
    .catch Lorg/json/JSONException; {:try_start_14 .. :try_end_80} :catch_85
    .catch Ljava/text/ParseException; {:try_start_14 .. :try_end_80} :catch_83

    :cond_80
    add-int/lit8 v0, v0, 0x1

    goto :goto_27

    :catch_83
    move-exception v0

    goto :goto_86

    :catch_85
    move-exception v0

    .line 281
    :goto_86
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_89
    return-void
.end method

.method protected getLogHariIni(Lorg/json/JSONArray;)Lorg/json/JSONArray;
    .registers 7

    .line 392
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    const/4 v1, 0x0

    .line 393
    :goto_6
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_29

    .line 396
    :try_start_c
    invoke-virtual {p1, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "tanggal"

    .line 397
    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 398
    iget-object v4, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->dateString:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_26

    .line 399
    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_21
    .catch Lorg/json/JSONException; {:try_start_c .. :try_end_21} :catch_22

    goto :goto_26

    :catch_22
    move-exception v2

    .line 402
    invoke-virtual {v2}, Lorg/json/JSONException;->printStackTrace()V

    :cond_26
    :goto_26
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_29
    return-object v0
.end method

.method protected getLogLocal()V
    .registers 6

    .line 367
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "nganjuk_absensi"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "log_attendance"

    const-string v3, "[]"

    .line 369
    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 371
    :try_start_13
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1, v0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 372
    invoke-virtual {p0, v1}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->getLogHariIni(Lorg/json/JSONArray;)Lorg/json/JSONArray;

    move-result-object v0

    .line 374
    :goto_1c
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v2, v1, :cond_3f

    .line 375
    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    const-string v3, "kode_datang"

    .line 377
    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "null"

    .line 378
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3c

    const-string v3, "waktu_datang"

    .line 379
    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->waktuDatang:Ljava/lang/String;

    :cond_3c
    add-int/lit8 v2, v2, 0x1

    goto :goto_1c

    .line 384
    :cond_3f
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->setSpinnerJenis()V
    :try_end_42
    .catch Lorg/json/JSONException; {:try_start_13 .. :try_end_42} :catch_43

    goto :goto_47

    :catch_43
    move-exception v0

    .line 386
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    :goto_47
    return-void
.end method

.method protected getShiftKhusus()V
    .registers 11

    .line 287
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "nganjuk_absensi"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "shift_khusus"

    const-string v3, "[]"

    .line 288
    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x0

    .line 292
    :try_start_14
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x18

    if-lt v4, v5, :cond_21

    .line 293
    new-instance v3, Ljava/text/SimpleDateFormat;

    const-string v4, "yyyy-MM-dd"

    invoke-direct {v3, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 296
    :cond_21
    new-instance v4, Lorg/json/JSONArray;

    invoke-direct {v4, v0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 297
    :goto_26
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge v2, v0, :cond_8e

    .line 298
    invoke-virtual {v4, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    const-string v5, "tanggal_awal"

    .line 300
    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "tanggal_akhir"

    .line 301
    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 303
    invoke-virtual {v3, v5}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v7

    .line 304
    invoke-virtual {v3, v6}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v8

    .line 305
    iget-object v9, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->dateNow:Ljava/util/Date;

    invoke-virtual {v9, v7}, Ljava/util/Date;->after(Ljava/util/Date;)Z

    move-result v7

    if-nez v7, :cond_54

    iget-object v7, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->dateString:Ljava/lang/String;

    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_8b

    :cond_54
    iget-object v5, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->dateNow:Ljava/util/Date;

    invoke-virtual {v5, v8}, Ljava/util/Date;->before(Ljava/util/Date;)Z

    move-result v5

    if-nez v5, :cond_64

    iget-object v5, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->dateString:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_8b

    :cond_64
    const/4 v5, 0x1

    .line 306
    iput-boolean v5, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->isShiftKhusus:Z

    .line 308
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v5, "jam_masuk_awal"

    .line 309
    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->jamDatangAwal:Ljava/lang/String;

    const-string v5, "jam_masuk_akhir"

    .line 310
    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->jamDatangAkhir:Ljava/lang/String;

    const-string v5, "jam_pulang_awal"

    .line 311
    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->jamPulangAwal:Ljava/lang/String;

    const-string v5, "jam_pulang_akhir"

    .line 312
    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->jamPulangAkhir:Ljava/lang/String;

    :cond_8b
    add-int/lit8 v2, v2, 0x1

    goto :goto_26

    .line 316
    :cond_8e
    iget-boolean v0, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->isShiftKhusus:Z

    if-nez v0, :cond_9c

    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->getShiftUmum()V
    :try_end_95
    .catch Lorg/json/JSONException; {:try_start_14 .. :try_end_95} :catch_98
    .catch Ljava/text/ParseException; {:try_start_14 .. :try_end_95} :catch_96

    goto :goto_9c

    :catch_96
    move-exception v0

    goto :goto_99

    :catch_98
    move-exception v0

    .line 318
    :goto_99
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_9c
    :goto_9c
    return-void
.end method

.method protected getShiftUmum()V
    .registers 12

    .line 324
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "nganjuk_absensi"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "shift_umum"

    const-string v3, "[]"

    .line 325
    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 329
    :try_start_14
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x18

    if-lt v3, v4, :cond_21

    .line 330
    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string v3, "yyyy-MM-dd"

    invoke-direct {v1, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 334
    :cond_21
    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3, v0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x0

    const/4 v4, 0x0

    .line 335
    :goto_28
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v0, v5, :cond_b5

    .line 336
    invoke-virtual {v3, v0}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    if-nez v4, :cond_ab

    const-string v6, "tanggal_awal"

    .line 339
    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "tanggal_akhir"

    .line 340
    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 342
    invoke-virtual {v1, v6}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v8

    .line 343
    invoke-virtual {v1, v7}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v9

    .line 344
    iget-object v10, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->dateNow:Ljava/util/Date;

    invoke-virtual {v10, v8}, Ljava/util/Date;->after(Ljava/util/Date;)Z

    move-result v8

    if-nez v8, :cond_58

    iget-object v8, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->dateString:Ljava/lang/String;

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_ab

    :cond_58
    iget-object v6, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->dateNow:Ljava/util/Date;

    invoke-virtual {v6, v9}, Ljava/util/Date;->before(Ljava/util/Date;)Z

    move-result v6

    if-nez v6, :cond_68

    iget-object v6, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->dateString:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_ab

    :cond_68
    const-string v4, "jam_kerja"

    .line 346
    invoke-virtual {v5, v4}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    const/4 v5, 0x0

    .line 347
    :goto_6f
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v5, v6, :cond_aa

    .line 348
    invoke-virtual {v4, v5}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    const-string v7, "hari_ke"

    .line 349
    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    iget-object v8, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->hariKe:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_a7

    const-string v7, "jam_masuk_awal"

    .line 350
    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    iput-object v7, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->jamDatangAwal:Ljava/lang/String;

    const-string v7, "jam_masuk_akhir"

    .line 351
    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    iput-object v7, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->jamDatangAkhir:Ljava/lang/String;

    const-string v7, "jam_pulang_awal"

    .line 352
    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    iput-object v7, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->jamPulangAwal:Ljava/lang/String;

    const-string v7, "jam_pulang_akhir"

    .line 353
    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->jamPulangAkhir:Ljava/lang/String;
    :try_end_a7
    .catch Lorg/json/JSONException; {:try_start_14 .. :try_end_a7} :catch_b1
    .catch Ljava/text/ParseException; {:try_start_14 .. :try_end_a7} :catch_af

    :cond_a7
    add-int/lit8 v5, v5, 0x1

    goto :goto_6f

    :cond_aa
    const/4 v4, 0x1

    :cond_ab
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_28

    :catch_af
    move-exception v0

    goto :goto_b2

    :catch_b1
    move-exception v0

    .line 361
    :goto_b2
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_b5
    return-void
.end method

.method protected getTimeAgain()V
    .registers 5

    .line 239
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->shpStatus:Landroid/widget/RelativeLayout;

    const v1, 0x7f0700e2

    invoke-static {p0, v1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 240
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity$$ExternalSyntheticLambda8;-><init>(Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;)V

    const-wide/16 v2, 0xbb8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method protected initializeComponents()V
    .registers 3

    const v0, 0x7f0800ea

    .line 135
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->imageBuktiKehadiran:Landroid/widget/ImageView;

    const v0, 0x7f0801bd

    .line 136
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->spinnerKeterangan:Landroid/widget/Spinner;

    const v0, 0x7f0800b6

    .line 137
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->editDeskripsi:Landroid/widget/EditText;

    const v0, 0x7f080072

    .line 138
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->buttonSimpan:Landroid/widget/TextView;

    .line 140
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 141
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->imageBuktiKehadiran:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0800ba

    .line 143
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->editWaktu:Landroid/widget/EditText;

    const v0, 0x7f0801f0

    .line 144
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->textWaktu:Landroid/widget/TextView;

    const/16 v1, 0x8

    .line 145
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 146
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->editWaktu:Landroid/widget/EditText;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setVisibility(I)V

    .line 148
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->editWaktu:Landroid/widget/EditText;

    new-instance v1, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity$$ExternalSyntheticLambda2;-><init>(Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0801b0

    .line 150
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->shpStatus:Landroid/widget/RelativeLayout;

    return-void
.end method

.method public synthetic lambda$autoTime$2$go-id-absenmobile-nganjukkab-KetidakhadiranActivity()V
    .registers 3

    .line 245
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->waktuServer:Ljava/util/Date;

    invoke-virtual {v0}, Ljava/util/Date;->getSeconds()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/Date;->setSeconds(I)V

    .line 246
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->autoTime()V

    return-void
.end method

.method public synthetic lambda$initializeComponents$0$go-id-absenmobile-nganjukkab-KetidakhadiranActivity(Landroid/view/View;)V
    .registers 2

    .line 148
    invoke-direct {p0}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->showTimePickerDialog()V

    return-void
.end method

.method public synthetic lambda$menu_bottom$3$go-id-absenmobile-nganjukkab-KetidakhadiranActivity(Landroid/view/View;)V
    .registers 4

    .line 416
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->finish()V

    .line 417
    new-instance p1, Landroid/content/Intent;

    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Lgo/id/absenmobile/nganjukkab/HomeActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public synthetic lambda$menu_bottom$4$go-id-absenmobile-nganjukkab-KetidakhadiranActivity(Landroid/view/View;)V
    .registers 4

    .line 420
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->finish()V

    .line 421
    new-instance p1, Landroid/content/Intent;

    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public synthetic lambda$menu_bottom$5$go-id-absenmobile-nganjukkab-KetidakhadiranActivity(Landroid/view/View;)V
    .registers 4

    .line 424
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->finish()V

    .line 425
    new-instance p1, Landroid/content/Intent;

    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Lgo/id/absenmobile/nganjukkab/UserActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public synthetic lambda$menu_bottom$6$go-id-absenmobile-nganjukkab-KetidakhadiranActivity(Landroid/view/View;)V
    .registers 4

    .line 428
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->finish()V

    .line 429
    new-instance p1, Landroid/content/Intent;

    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public synthetic lambda$showImageSelectionDialog$7$go-id-absenmobile-nganjukkab-KetidakhadiranActivity(Landroid/content/DialogInterface;I)V
    .registers 3

    if-eqz p2, :cond_a

    const/4 p1, 0x1

    if-eq p2, p1, :cond_6

    goto :goto_d

    .line 558
    :cond_6
    invoke-direct {p0}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->openGallery()V

    goto :goto_d

    .line 555
    :cond_a
    invoke-direct {p0}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->openCamera()V

    :goto_d
    return-void
.end method

.method public synthetic lambda$showTimePickerDialog$1$go-id-absenmobile-nganjukkab-KetidakhadiranActivity(Landroid/widget/TimePicker;II)V
    .registers 6

    .line 162
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->editWaktu:Landroid/widget/EditText;

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const/4 v1, 0x0

    aput-object p2, v0, v1

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const/4 p3, 0x1

    aput-object p2, v0, p3

    const-string p2, "%02d:%02d"

    invoke-static {p2, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method protected menu_bottom()V
    .registers 3

    const v0, 0x7f08010c

    .line 410
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->layoutHome:Landroid/widget/LinearLayout;

    const v0, 0x7f08010b

    .line 411
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->layoutHistory:Landroid/widget/LinearLayout;

    const v0, 0x7f080111

    .line 412
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->layoutTidakHadir:Landroid/widget/LinearLayout;

    const v0, 0x7f080112

    .line 413
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->layoutUser:Landroid/widget/LinearLayout;

    .line 415
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->layoutHome:Landroid/widget/LinearLayout;

    new-instance v1, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity$$ExternalSyntheticLambda3;-><init>(Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 419
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->layoutTidakHadir:Landroid/widget/LinearLayout;

    new-instance v1, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity$$ExternalSyntheticLambda4;-><init>(Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 423
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->layoutUser:Landroid/widget/LinearLayout;

    new-instance v1, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity$$ExternalSyntheticLambda5;-><init>(Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 427
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->layoutHistory:Landroid/widget/LinearLayout;

    new-instance v1, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity$$ExternalSyntheticLambda6;-><init>(Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .registers 5

    .line 579
    invoke-super {p0, p1, p2, p3}, Landroidx/appcompat/app/AppCompatActivity;->onActivityResult(IILandroid/content/Intent;)V

    const/4 v0, -0x1

    if-ne p2, v0, :cond_41

    const/4 p2, 0x1

    if-eq p1, p2, :cond_2a

    const/4 p2, 0x2

    if-eq p1, p2, :cond_d

    goto :goto_41

    .line 589
    :cond_d
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    .line 590
    iget-object p2, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->imageBuktiKehadiran:Landroid/widget/ImageView;

    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setImageURI(Landroid/net/Uri;)V

    .line 592
    :try_start_16
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p2

    invoke-static {p2, p1}, Landroid/provider/MediaStore$Images$Media;->getBitmap(Landroid/content/ContentResolver;Landroid/net/Uri;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 593
    invoke-direct {p0, p1}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->encodeImage(Landroid/graphics/Bitmap;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->file_tidakhadir:Ljava/lang/String;
    :try_end_24
    .catch Ljava/io/IOException; {:try_start_16 .. :try_end_24} :catch_25

    goto :goto_41

    :catch_25
    move-exception p1

    .line 595
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_41

    .line 583
    :cond_2a
    invoke-virtual {p3}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "data"

    .line 584
    invoke-virtual {p1, p2}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Bitmap;

    .line 585
    iget-object p2, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->imageBuktiKehadiran:Landroid/widget/ImageView;

    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 586
    invoke-direct {p0, p1}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->encodeImage(Landroid/graphics/Bitmap;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->file_tidakhadir:Ljava/lang/String;

    :cond_41
    :goto_41
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 723
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->imageBuktiKehadiran:Landroid/widget/ImageView;

    if-ne p1, v0, :cond_7

    invoke-direct {p0}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->showImageSelectionDialog()V

    .line 724
    :cond_7
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->buttonSimpan:Landroid/widget/TextView;

    if-ne p1, v0, :cond_e

    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->simpanAbsen()V

    :cond_e
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 2

    .line 100
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0b001e

    .line 101
    invoke-virtual {p0, p1}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->setContentView(I)V

    .line 103
    sget-object p1, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->merk:Ljava/lang/String;

    .line 105
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->checkLogin()V

    .line 106
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->initializeComponents()V

    .line 107
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->waktuServer()V

    .line 108
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->getCurrentLocation()V

    .line 110
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->menu_bottom()V

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .registers 4

    .line 604
    invoke-super {p0, p1, p2, p3}, Landroidx/appcompat/app/AppCompatActivity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    .line 605
    array-length p2, p3

    if-lez p2, :cond_18

    const/4 p2, 0x0

    aget p2, p3, p2

    if-nez p2, :cond_18

    const/4 p2, 0x1

    if-ne p1, p2, :cond_12

    .line 607
    invoke-direct {p0}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->openCamera()V

    goto :goto_18

    :cond_12
    const/4 p2, 0x2

    if-ne p1, p2, :cond_18

    .line 609
    invoke-direct {p0}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->openGallery()V

    :cond_18
    :goto_18
    return-void
.end method

.method protected setSpinnerJenis()V
    .registers 4

    .line 169
    new-instance v0, Landroid/widget/ArrayAdapter;

    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->listKeterangan:[Ljava/lang/String;

    const v2, 0x1090009

    invoke-direct {v0, p0, v2, v1}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    .line 170
    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->spinnerKeterangan:Landroid/widget/Spinner;

    invoke-virtual {v1, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 171
    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->spinnerKeterangan:Landroid/widget/Spinner;

    new-instance v2, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity$1;

    invoke-direct {v2, p0, v0}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity$1;-><init>(Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;Landroid/widget/ArrayAdapter;)V

    invoke-virtual {v1, v2}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    return-void
.end method

.method protected simpanAbsen()V
    .registers 11

    .line 615
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->editDeskripsi:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    const-string v0, ""

    .line 617
    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_73

    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->kode:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_73

    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->file_tidakhadir:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_24

    goto :goto_73

    .line 622
    :cond_24
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "simpanAbsen: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->kode:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TAG"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 623
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->buttonSimpan:Landroid/widget/TextView;

    const-string v1, "Loading ..."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 624
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->buttonSimpan:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 626
    invoke-static {}, Lgo/id/absenmobile/nganjukkab/RetrofitClient;->getInstance()Lgo/id/absenmobile/nganjukkab/RetrofitClient;

    move-result-object v0

    .line 627
    invoke-virtual {v0}, Lgo/id/absenmobile/nganjukkab/RetrofitClient;->getApi()Lgo/id/absenmobile/nganjukkab/Api;

    move-result-object v1

    iget-object v2, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->token:Ljava/lang/String;

    iget-object v3, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->pegawai_id:Ljava/lang/String;

    iget-object v4, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->satker_id:Ljava/lang/String;

    iget-wide v5, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->lat:D

    .line 628
    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v5

    iget-wide v6, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->lng:D

    invoke-static {v6, v7}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v6

    iget-object v7, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->kode:Ljava/lang/String;

    iget-object v9, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->file_tidakhadir:Ljava/lang/String;

    invoke-interface/range {v1 .. v9}, Lgo/id/absenmobile/nganjukkab/Api;->absence2(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lretrofit2/Call;

    move-result-object v0

    .line 629
    new-instance v1, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity$3;

    invoke-direct {v1, p0}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity$3;-><init>(Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;)V

    invoke-interface {v0, v1}, Lretrofit2/Call;->enqueue(Lretrofit2/Callback;)V

    return-void

    :cond_73
    :goto_73
    const-string v0, "Lengkapi kolom !"

    .line 618
    invoke-static {p0, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method protected waktuServer()V
    .registers 3

    .line 183
    invoke-static {}, Lgo/id/absenmobile/nganjukkab/RetrofitClient2;->getInstance()Lgo/id/absenmobile/nganjukkab/RetrofitClient2;

    move-result-object v0

    .line 184
    invoke-virtual {v0}, Lgo/id/absenmobile/nganjukkab/RetrofitClient2;->getApi()Lgo/id/absenmobile/nganjukkab/Api2;

    move-result-object v0

    .line 185
    invoke-interface {v0}, Lgo/id/absenmobile/nganjukkab/Api2;->current_time()Lretrofit2/Call;

    move-result-object v0

    .line 187
    new-instance v1, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity$2;

    invoke-direct {v1, p0}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity$2;-><init>(Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;)V

    invoke-interface {v0, v1}, Lretrofit2/Call;->enqueue(Lretrofit2/Callback;)V

    return-void
.end method
