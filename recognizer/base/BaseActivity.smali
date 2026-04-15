# classes.dex

.class public abstract Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "BaseActivity.java"

# interfaces
.implements Landroid/media/ImageReader$OnImageAvailableListener;
.implements Landroid/hardware/Camera$PreviewCallback;
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# static fields
.field public static final FACE_USING:Ljava/lang/String; = "use_facing"

.field private static final LOGGER:Lgo/id/absenmobile/nganjukkab/recognizer/environment/Logger;

.field private static final PERMISSIONS_REQUEST:I = 0x1

.field private static final PERMISSION_CAMERA:Ljava/lang/String; = "android.permission.CAMERA"


# instance fields
.field protected cropValueTextView:Landroid/widget/TextView;

.field private final debug:Z

.field protected frameValueTextView:Landroid/widget/TextView;

.field private handler:Landroid/os/Handler;

.field private handlerThread:Landroid/os/HandlerThread;

.field private imageConverter:Ljava/lang/Runnable;

.field protected inferenceTimeTextView:Landroid/widget/TextView;

.field private isProcessingFrame:Z

.field private postInferenceCallback:Ljava/lang/Runnable;

.field protected previewHeight:I

.field protected previewWidth:I

.field private rgbBytes:[I

.field private useCamera2API:Z

.field private useFacing:Ljava/lang/Integer;

.field private yRowStride:I

.field private final yuvBytes:[[B


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 39
    new-instance v0, Lgo/id/absenmobile/nganjukkab/recognizer/environment/Logger;

    invoke-direct {v0}, Lgo/id/absenmobile/nganjukkab/recognizer/environment/Logger;-><init>()V

    sput-object v0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->LOGGER:Lgo/id/absenmobile/nganjukkab/recognizer/environment/Logger;

    return-void
.end method

.method protected constructor <init>()V
    .registers 2

    .line 63
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    const/4 v0, 0x0

    .line 44
    iput v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->previewWidth:I

    .line 45
    iput v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->previewHeight:I

    .line 46
    iput-boolean v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->debug:Z

    .line 50
    iput-boolean v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->isProcessingFrame:Z

    const/4 v0, 0x3

    new-array v0, v0, [[B

    .line 51
    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->yuvBytes:[[B

    const/4 v0, 0x0

    .line 52
    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->rgbBytes:[I

    .line 61
    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->useFacing:Ljava/lang/Integer;

    return-void
.end method

.method static synthetic access$000(Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;)[[B
    .registers 1

    .line 35
    iget-object p0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->yuvBytes:[[B

    return-object p0
.end method

.method static synthetic access$100(Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;)I
    .registers 1

    .line 35
    iget p0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->yRowStride:I

    return p0
.end method

.method static synthetic access$200(Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;)[I
    .registers 1

    .line 35
    iget-object p0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->rgbBytes:[I

    return-object p0
.end method

.method static synthetic access$302(Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;Z)Z
    .registers 2

    .line 35
    iput-boolean p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->isProcessingFrame:Z

    return p1
.end method

.method private static allPermissionsGranted([I)Z
    .registers 5

    .line 305
    array-length v0, p0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_3
    if-ge v2, v0, :cond_d

    aget v3, p0, v2

    if-eqz v3, :cond_a

    return v1

    :cond_a
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_d
    const/4 p0, 0x1

    return p0
.end method

.method private chooseCamera()Ljava/lang/String;
    .registers 10

    const-string v0, "camera"

    .line 347
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/camera2/CameraManager;

    const/4 v1, 0x0

    .line 352
    :try_start_9
    invoke-virtual {v0}, Landroid/hardware/camera2/CameraManager;->getCameraIdList()[Ljava/lang/String;

    move-result-object v2

    array-length v3, v2

    const/4 v4, 0x0

    :goto_f
    if-ge v4, v3, :cond_67

    aget-object v5, v2, v4

    .line 353
    invoke-virtual {v0, v5}, Landroid/hardware/camera2/CameraManager;->getCameraCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object v6

    .line 356
    sget-object v7, Landroid/hardware/camera2/CameraCharacteristics;->SCALER_STREAM_CONFIGURATION_MAP:Landroid/hardware/camera2/CameraCharacteristics$Key;

    .line 357
    invoke-virtual {v6, v7}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/hardware/camera2/params/StreamConfigurationMap;

    if-nez v7, :cond_22

    goto :goto_36

    .line 363
    :cond_22
    sget-object v7, Landroid/hardware/camera2/CameraCharacteristics;->LENS_FACING:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v6, v7}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    .line 365
    iget-object v8, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->useFacing:Ljava/lang/Integer;

    if-eqz v8, :cond_39

    if-eqz v7, :cond_39

    .line 367
    invoke-virtual {v7, v8}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_39

    :goto_36
    add-int/lit8 v4, v4, 0x1

    goto :goto_f

    .line 373
    :cond_39
    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eq v0, v2, :cond_4a

    .line 374
    invoke-direct {p0, v6, v3}, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->isHardwareLevelSupported(Landroid/hardware/camera2/CameraCharacteristics;I)Z

    move-result v0

    if-eqz v0, :cond_48

    goto :goto_4a

    :cond_48
    const/4 v0, 0x0

    goto :goto_4b

    :cond_4a
    :goto_4a
    const/4 v0, 0x1

    :goto_4b
    iput-boolean v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->useCamera2API:Z

    .line 378
    sget-object v2, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->LOGGER:Lgo/id/absenmobile/nganjukkab/recognizer/environment/Logger;

    const-string v4, "Camera API lv2?: %s"

    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    aput-object v0, v3, v1

    invoke-virtual {v2, v4, v3}, Lgo/id/absenmobile/nganjukkab/recognizer/environment/Logger;->i(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_5c
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_9 .. :try_end_5c} :catch_5d

    return-object v5

    :catch_5d
    move-exception v0

    .line 382
    sget-object v2, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->LOGGER:Lgo/id/absenmobile/nganjukkab/recognizer/environment/Logger;

    new-array v1, v1, [Ljava/lang/Object;

    const-string v3, "Not allowed to access camera"

    invoke-virtual {v2, v0, v3, v1}, Lgo/id/absenmobile/nganjukkab/recognizer/environment/Logger;->e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_67
    const/4 v0, 0x0

    return-object v0
.end method

.method private hasFrontCamera()Z
    .registers 8

    const-string v0, "camera"

    .line 96
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/camera2/CameraManager;

    const/4 v1, 0x0

    .line 99
    :try_start_9
    invoke-virtual {v0}, Landroid/hardware/camera2/CameraManager;->getCameraIdList()[Ljava/lang/String;

    move-result-object v2

    array-length v3, v2

    const/4 v4, 0x0

    :goto_f
    if-ge v4, v3, :cond_2c

    aget-object v5, v2, v4

    .line 102
    invoke-virtual {v0, v5}, Landroid/hardware/camera2/CameraManager;->getCameraCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object v5

    .line 104
    sget-object v6, Landroid/hardware/camera2/CameraCharacteristics;->LENS_FACING:Landroid/hardware/camera2/CameraCharacteristics$Key;

    .line 105
    invoke-virtual {v5, v6}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    if-eqz v5, :cond_29

    .line 107
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5
    :try_end_25
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_9 .. :try_end_25} :catch_2c

    if-nez v5, :cond_29

    const/4 v0, 0x1

    return v0

    :cond_29
    add-int/lit8 v4, v4, 0x1

    goto :goto_f

    :catch_2c
    :cond_2c
    return v1
.end method

.method private hasPermission()Z
    .registers 4

    .line 314
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v1, 0x1

    const/16 v2, 0x17

    if-lt v0, v2, :cond_11

    const-string v0, "android.permission.CAMERA"

    .line 315
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_10

    goto :goto_11

    :cond_10
    const/4 v1, 0x0

    :cond_11
    :goto_11
    return v1
.end method

.method private isHardwareLevelSupported(Landroid/hardware/camera2/CameraCharacteristics;I)Z
    .registers 6

    .line 337
    sget-object v0, Landroid/hardware/camera2/CameraCharacteristics;->INFO_SUPPORTED_HARDWARE_LEVEL:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p1, v0}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x2

    if-ne p1, v2, :cond_16

    if-ne p2, p1, :cond_14

    goto :goto_15

    :cond_14
    const/4 v0, 0x0

    :goto_15
    return v0

    :cond_16
    if-gt p2, p1, :cond_19

    goto :goto_1a

    :cond_19
    const/4 v0, 0x0

    :goto_1a
    return v0
.end method

.method private requestPermission()V
    .registers 4

    .line 322
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_1f

    const-string v0, "android.permission.CAMERA"

    .line 323
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->shouldShowRequestPermissionRationale(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_18

    const-string v1, "Camera permission is required for this demo"

    .line 324
    invoke-static {p0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    .line 328
    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .line 330
    :cond_18
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, v2}, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->requestPermissions([Ljava/lang/String;I)V

    :cond_1f
    return-void
.end method

.method private restartWith(Landroid/content/Intent;)V
    .registers 3

    const/4 v0, -0x1

    .line 119
    invoke-virtual {p0, v0, p1}, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->setResult(ILandroid/content/Intent;)V

    .line 120
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->finish()V

    const/4 p1, 0x0

    .line 121
    invoke-virtual {p0, p1, p1}, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->overridePendingTransition(II)V

    .line 122
    invoke-virtual {p0, p1, p1}, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->overridePendingTransition(II)V

    return-void
.end method


# virtual methods
.method protected fillBytes([Landroid/media/Image$Plane;[[B)V
    .registers 10

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 426
    :goto_2
    array-length v2, p1

    if-ge v1, v2, :cond_3a

    .line 427
    aget-object v2, p1, v1

    invoke-virtual {v2}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 428
    aget-object v3, p2, v1

    if-nez v3, :cond_32

    .line 429
    sget-object v3, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->LOGGER:Lgo/id/absenmobile/nganjukkab/recognizer/environment/Logger;

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v0

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v6, 0x1

    aput-object v5, v4, v6

    const-string v5, "Initializing buffer %d at size %d"

    invoke-virtual {v3, v5, v4}, Lgo/id/absenmobile/nganjukkab/recognizer/environment/Logger;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 430
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v3

    new-array v3, v3, [B

    aput-object v3, p2, v1

    .line 432
    :cond_32
    aget-object v3, p2, v1

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_3a
    return-void
.end method

.method protected getCameraFacing()Ljava/lang/Integer;
    .registers 2

    .line 67
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->useFacing:Ljava/lang/Integer;

    return-object v0
.end method

.method protected abstract getDesiredPreviewFrameSize()Landroid/util/Size;
.end method

.method protected getRgbBytes()[I
    .registers 2

    .line 126
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->imageConverter:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 127
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->rgbBytes:[I

    return-object v0
.end method

.method protected getScreenOrientation()I
    .registers 3

    .line 447
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Display;->getRotation()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1d

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1a

    const/4 v1, 0x3

    if-eq v0, v1, :cond_17

    const/4 v0, 0x0

    return v0

    :cond_17
    const/16 v0, 0x10e

    return v0

    :cond_1a
    const/16 v0, 0xb4

    return v0

    :cond_1d
    const/16 v0, 0x5a

    return v0
.end method

.method protected abstract getViewCamera()I
.end method

.method public isDebug()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public synthetic lambda$onPreviewFrame$0$go-id-absenmobile-nganjukkab-recognizer-base-BaseActivity([B)V
    .registers 5

    .line 165
    iget v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->previewWidth:I

    iget v1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->previewHeight:I

    iget-object v2, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->rgbBytes:[I

    invoke-static {p1, v0, v1, v2}, Lgo/id/absenmobile/nganjukkab/recognizer/environment/ImageUtils;->convertYUV420SPToARGB8888([BII[I)V

    return-void
.end method

.method public synthetic lambda$onPreviewFrame$1$go-id-absenmobile-nganjukkab-recognizer-base-BaseActivity(Landroid/hardware/Camera;[B)V
    .registers 3

    .line 168
    invoke-virtual {p1, p2}, Landroid/hardware/Camera;->addCallbackBuffer([B)V

    const/4 p1, 0x0

    .line 169
    iput-boolean p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->isProcessingFrame:Z

    return-void
.end method

.method public synthetic lambda$setFragment$2$go-id-absenmobile-nganjukkab-recognizer-base-BaseActivity(Landroid/util/Size;I)V
    .registers 4

    .line 398
    invoke-virtual {p1}, Landroid/util/Size;->getHeight()I

    move-result v0

    iput v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->previewHeight:I

    .line 399
    invoke-virtual {p1}, Landroid/util/Size;->getWidth()I

    move-result v0

    iput v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->previewWidth:I

    .line 400
    invoke-virtual {p0, p1, p2}, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->onPreviewSizeChosen(Landroid/util/Size;I)V

    return-void
.end method

.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .registers 3

    .line 461
    invoke-virtual {p0, p2}, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->setUseNNAPI(Z)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 4

    const/4 p1, 0x0

    .line 73
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 75
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "use_facing"

    const/4 v1, 0x1

    .line 76
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->useFacing:Ljava/lang/Integer;

    .line 78
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-nez p1, :cond_27

    .line 79
    invoke-direct {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->hasFrontCamera()Z

    move-result p1

    if-nez p1, :cond_27

    .line 80
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->useFacing:Ljava/lang/Integer;

    .line 84
    :cond_27
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x80

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    const p1, 0x7f0b001c

    .line 86
    invoke-virtual {p0, p1}, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->setContentView(I)V

    .line 88
    invoke-direct {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->hasPermission()Z

    move-result p1

    if-eqz p1, :cond_40

    .line 89
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->setFragment()V

    goto :goto_43

    .line 91
    :cond_40
    invoke-direct {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->requestPermission()V

    :goto_43
    return-void
.end method

.method public declared-synchronized onDestroy()V
    .registers 4

    monitor-enter p0

    .line 281
    :try_start_1
    sget-object v0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->LOGGER:Lgo/id/absenmobile/nganjukkab/recognizer/environment/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onDestroy "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Lgo/id/absenmobile/nganjukkab/recognizer/environment/Logger;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 282
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onDestroy()V
    :try_end_1d
    .catchall {:try_start_1 .. :try_end_1d} :catchall_1f

    .line 283
    monitor-exit p0

    return-void

    :catchall_1f
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public onImageAvailable(Landroid/media/ImageReader;)V
    .registers 6

    .line 181
    iget v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->previewWidth:I

    if-eqz v0, :cond_6a

    iget v1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->previewHeight:I

    if-nez v1, :cond_9

    goto :goto_6a

    .line 184
    :cond_9
    iget-object v2, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->rgbBytes:[I

    if-nez v2, :cond_13

    mul-int v0, v0, v1

    .line 185
    new-array v0, v0, [I

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->rgbBytes:[I

    :cond_13
    const/4 v0, 0x0

    .line 188
    :try_start_14
    invoke-virtual {p1}, Landroid/media/ImageReader;->acquireLatestImage()Landroid/media/Image;

    move-result-object p1

    if-nez p1, :cond_1b

    return-void

    .line 194
    :cond_1b
    iget-boolean v1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->isProcessingFrame:Z

    if-eqz v1, :cond_23

    .line 195
    invoke-virtual {p1}, Landroid/media/Image;->close()V

    return-void

    :cond_23
    const/4 v1, 0x1

    .line 198
    iput-boolean v1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->isProcessingFrame:Z

    const-string v2, "imageAvailable"

    .line 199
    invoke-static {v2}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    .line 200
    invoke-virtual {p1}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v2

    .line 201
    iget-object v3, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->yuvBytes:[[B

    invoke-virtual {p0, v2, v3}, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->fillBytes([Landroid/media/Image$Plane;[[B)V

    .line 202
    aget-object v3, v2, v0

    invoke-virtual {v3}, Landroid/media/Image$Plane;->getRowStride()I

    move-result v3

    iput v3, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->yRowStride:I

    .line 203
    aget-object v3, v2, v1

    invoke-virtual {v3}, Landroid/media/Image$Plane;->getRowStride()I

    move-result v3

    .line 204
    aget-object v1, v2, v1

    invoke-virtual {v1}, Landroid/media/Image$Plane;->getPixelStride()I

    move-result v1

    .line 206
    new-instance v2, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity$1;

    invoke-direct {v2, p0, v3, v1}, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity$1;-><init>(Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;II)V

    iput-object v2, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->imageConverter:Ljava/lang/Runnable;

    .line 223
    new-instance v1, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity$2;

    invoke-direct {v1, p0, p1}, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity$2;-><init>(Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;Landroid/media/Image;)V

    iput-object v1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->postInferenceCallback:Ljava/lang/Runnable;

    .line 232
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->processImage()V
    :try_end_59
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_59} :catch_5d

    .line 238
    invoke-static {}, Landroid/os/Trace;->endSection()V

    return-void

    :catch_5d
    move-exception p1

    .line 234
    sget-object v1, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->LOGGER:Lgo/id/absenmobile/nganjukkab/recognizer/environment/Logger;

    new-array v0, v0, [Ljava/lang/Object;

    const-string v2, "Exception!"

    invoke-virtual {v1, p1, v2, v0}, Lgo/id/absenmobile/nganjukkab/recognizer/environment/Logger;->e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 235
    invoke-static {}, Landroid/os/Trace;->endSection()V

    :cond_6a
    :goto_6a
    return-void
.end method

.method public declared-synchronized onPause()V
    .registers 5

    monitor-enter p0

    .line 259
    :try_start_1
    sget-object v0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->LOGGER:Lgo/id/absenmobile/nganjukkab/recognizer/environment/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onPause "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v3}, Lgo/id/absenmobile/nganjukkab/recognizer/environment/Logger;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 261
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->handlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->quitSafely()Z
    :try_end_1f
    .catchall {:try_start_1 .. :try_end_1f} :catchall_39

    .line 263
    :try_start_1f
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->handlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->join()V

    const/4 v0, 0x0

    .line 264
    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->handlerThread:Landroid/os/HandlerThread;

    .line 265
    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->handler:Landroid/os/Handler;
    :try_end_29
    .catch Ljava/lang/InterruptedException; {:try_start_1f .. :try_end_29} :catch_2a
    .catchall {:try_start_1f .. :try_end_29} :catchall_39

    goto :goto_34

    :catch_2a
    move-exception v0

    .line 267
    :try_start_2b
    sget-object v1, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->LOGGER:Lgo/id/absenmobile/nganjukkab/recognizer/environment/Logger;

    const-string v3, "Exception!"

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v3, v2}, Lgo/id/absenmobile/nganjukkab/recognizer/environment/Logger;->e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 270
    :goto_34
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onPause()V
    :try_end_37
    .catchall {:try_start_2b .. :try_end_37} :catchall_39

    .line 271
    monitor-exit p0

    return-void

    :catchall_39
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public onPreviewFrame([BLandroid/hardware/Camera;)V
    .registers 8

    .line 135
    iget-boolean v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->isProcessingFrame:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_f

    .line 136
    sget-object p1, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->LOGGER:Lgo/id/absenmobile/nganjukkab/recognizer/environment/Logger;

    new-array p2, v1, [Ljava/lang/Object;

    const-string v0, "Dropping frame!"

    invoke-virtual {p1, v0, p2}, Lgo/id/absenmobile/nganjukkab/recognizer/environment/Logger;->w(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 142
    :cond_f
    :try_start_f
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->rgbBytes:[I

    if-nez v0, :cond_49

    .line 143
    invoke-virtual {p2}, Landroid/hardware/Camera;->getParameters()Landroid/hardware/Camera$Parameters;

    move-result-object v0

    invoke-virtual {v0}, Landroid/hardware/Camera$Parameters;->getPreviewSize()Landroid/hardware/Camera$Size;

    move-result-object v0

    .line 144
    iget v2, v0, Landroid/hardware/Camera$Size;->height:I

    iput v2, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->previewHeight:I

    .line 145
    iget v2, v0, Landroid/hardware/Camera$Size;->width:I

    iput v2, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->previewWidth:I

    .line 147
    iget v3, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->previewHeight:I

    mul-int v2, v2, v3

    new-array v2, v2, [I

    iput-object v2, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->rgbBytes:[I

    const/16 v2, 0x5a

    .line 149
    iget-object v3, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->useFacing:Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-nez v3, :cond_37

    const/16 v2, 0x10e

    .line 152
    :cond_37
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x15

    if-lt v3, v4, :cond_49

    .line 153
    new-instance v3, Landroid/util/Size;

    iget v4, v0, Landroid/hardware/Camera$Size;->width:I

    iget v0, v0, Landroid/hardware/Camera$Size;->height:I

    invoke-direct {v3, v4, v0}, Landroid/util/Size;-><init>(II)V

    invoke-virtual {p0, v3, v2}, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->onPreviewSizeChosen(Landroid/util/Size;I)V
    :try_end_49
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_49} :catch_66

    :cond_49
    const/4 v0, 0x1

    .line 161
    iput-boolean v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->isProcessingFrame:Z

    .line 162
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->yuvBytes:[[B

    aput-object p1, v0, v1

    .line 163
    iget v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->previewWidth:I

    iput v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->yRowStride:I

    .line 165
    new-instance v0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p1}, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity$$ExternalSyntheticLambda2;-><init>(Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;[B)V

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->imageConverter:Ljava/lang/Runnable;

    .line 167
    new-instance v0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p2, p1}, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity$$ExternalSyntheticLambda1;-><init>(Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;Landroid/hardware/Camera;[B)V

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->postInferenceCallback:Ljava/lang/Runnable;

    .line 172
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->processImage()V

    return-void

    :catch_66
    move-exception p1

    .line 157
    sget-object p2, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->LOGGER:Lgo/id/absenmobile/nganjukkab/recognizer/environment/Logger;

    new-array v0, v1, [Ljava/lang/Object;

    const-string v1, "Exception!"

    invoke-virtual {p2, p1, v1, v0}, Lgo/id/absenmobile/nganjukkab/recognizer/environment/Logger;->e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method protected abstract onPreviewSizeChosen(Landroid/util/Size;I)V
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .registers 4

    .line 294
    invoke-super {p0, p1, p2, p3}, Landroidx/appcompat/app/AppCompatActivity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    const/4 p2, 0x1

    if-ne p1, p2, :cond_13

    .line 296
    invoke-static {p3}, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->allPermissionsGranted([I)Z

    move-result p1

    if-eqz p1, :cond_10

    .line 297
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->setFragment()V

    goto :goto_13

    .line 299
    :cond_10
    invoke-direct {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->requestPermission()V

    :cond_13
    :goto_13
    return-void
.end method

.method public declared-synchronized onResume()V
    .registers 4

    monitor-enter p0

    .line 249
    :try_start_1
    sget-object v0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->LOGGER:Lgo/id/absenmobile/nganjukkab/recognizer/environment/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onResume "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Lgo/id/absenmobile/nganjukkab/recognizer/environment/Logger;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 250
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V

    .line 252
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "inference"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->handlerThread:Landroid/os/HandlerThread;

    .line 253
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 254
    new-instance v0, Landroid/os/Handler;

    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->handlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->handler:Landroid/os/Handler;
    :try_end_36
    .catchall {:try_start_1 .. :try_end_36} :catchall_38

    .line 255
    monitor-exit p0

    return-void

    :catchall_38
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized onStart()V
    .registers 4

    monitor-enter p0

    .line 243
    :try_start_1
    sget-object v0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->LOGGER:Lgo/id/absenmobile/nganjukkab/recognizer/environment/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onStart "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Lgo/id/absenmobile/nganjukkab/recognizer/environment/Logger;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 244
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onStart()V
    :try_end_1d
    .catchall {:try_start_1 .. :try_end_1d} :catchall_1f

    .line 245
    monitor-exit p0

    return-void

    :catchall_1f
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized onStop()V
    .registers 4

    monitor-enter p0

    .line 275
    :try_start_1
    sget-object v0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->LOGGER:Lgo/id/absenmobile/nganjukkab/recognizer/environment/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onStop "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Lgo/id/absenmobile/nganjukkab/recognizer/environment/Logger;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 276
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onStop()V
    :try_end_1d
    .catchall {:try_start_1 .. :try_end_1d} :catchall_1f

    .line 277
    monitor-exit p0

    return-void

    :catchall_1f
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method protected abstract processImage()V
.end method

.method protected readyForNextImage()V
    .registers 2

    .line 441
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->postInferenceCallback:Ljava/lang/Runnable;

    if-eqz v0, :cond_7

    .line 442
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_7
    return-void
.end method

.method protected declared-synchronized runInBackground(Ljava/lang/Runnable;)V
    .registers 3

    monitor-enter p0

    .line 286
    :try_start_1
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->handler:Landroid/os/Handler;

    if-eqz v0, :cond_8

    .line 287
    invoke-virtual {v0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_8
    .catchall {:try_start_1 .. :try_end_8} :catchall_a

    .line 289
    :cond_8
    monitor-exit p0

    return-void

    :catchall_a
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method protected setFragment()V
    .registers 5

    .line 391
    invoke-direct {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->chooseCamera()Ljava/lang/String;

    move-result-object v0

    .line 394
    iget-boolean v1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->useCamera2API:Z

    if-eqz v1, :cond_1d

    .line 395
    new-instance v1, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity$$ExternalSyntheticLambda0;-><init>(Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;)V

    .line 403
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->getViewCamera()I

    move-result v2

    .line 404
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->getDesiredPreviewFrameSize()Landroid/util/Size;

    move-result-object v3

    .line 396
    invoke-static {v1, p0, v2, v3}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->newInstance(Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraCallback;Landroid/media/ImageReader$OnImageAvailableListener;ILandroid/util/Size;)Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;

    move-result-object v1

    .line 406
    invoke-virtual {v1, v0}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->setCamera(Ljava/lang/String;)V

    goto :goto_35

    .line 411
    :cond_1d
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->useFacing:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_27

    const/4 v1, 0x0

    .line 414
    :cond_27
    new-instance v0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;

    .line 415
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->getViewCamera()I

    move-result v2

    .line 416
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->getDesiredPreviewFrameSize()Landroid/util/Size;

    move-result-object v3

    invoke-direct {v0, p0, v2, v3, v1}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;-><init>(Landroid/hardware/Camera$PreviewCallback;ILandroid/util/Size;I)V

    move-object v1, v0

    .line 420
    :goto_35
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    const v2, 0x7f08008c

    invoke-virtual {v0, v2, v1}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    return-void
.end method

.method protected abstract setNumThreads(I)V
.end method

.method protected abstract setUseNNAPI(Z)V
.end method

.method protected showCropInfo(Ljava/lang/String;)V
    .registers 3

    .line 469
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->cropValueTextView:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method protected showFrameInfo(Ljava/lang/String;)V
    .registers 3

    .line 465
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->frameValueTextView:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method protected showInference(Ljava/lang/String;)V
    .registers 3

    .line 473
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->inferenceTimeTextView:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
