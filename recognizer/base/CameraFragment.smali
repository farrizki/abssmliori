# classes.dex

.class public Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;
.super Landroidx/fragment/app/Fragment;
.source "CameraFragment.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment$ErrorDialog;,
        Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment$CompareSizesByArea;
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field private static final FRAGMENT_DIALOG:Ljava/lang/String; = "dialog"

.field private static final MINIMUM_PREVIEW_SIZE:I = 0x140

.field private static final ORIENTATIONS:Landroid/util/SparseIntArray;


# instance fields
.field private backgroundHandler:Landroid/os/Handler;

.field private backgroundThread:Landroid/os/HandlerThread;

.field private final cameraConnectionCallback:Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraCallback;

.field private cameraDevice:Landroid/hardware/camera2/CameraDevice;

.field private cameraId:Ljava/lang/String;

.field private final cameraOpenCloseLock:Ljava/util/concurrent/Semaphore;

.field private final captureCallback:Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;

.field private captureSession:Landroid/hardware/camera2/CameraCaptureSession;

.field private final imageListener:Landroid/media/ImageReader$OnImageAvailableListener;

.field private final inputSize:Landroid/util/Size;

.field private final layout:I

.field private previewReader:Landroid/media/ImageReader;

.field private previewRequest:Landroid/hardware/camera2/CaptureRequest;

.field private previewRequestBuilder:Landroid/hardware/camera2/CaptureRequest$Builder;

.field private previewSize:Landroid/util/Size;

.field private sensorOrientation:Ljava/lang/Integer;

.field private final stateCallback:Landroid/hardware/camera2/CameraDevice$StateCallback;

.field private final surfaceTextureListener:Landroid/view/TextureView$SurfaceTextureListener;

.field private textureView:Lgo/id/absenmobile/nganjukkab/recognizer/custom_view/AutoFitTextureView;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 62
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    sput-object v0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->ORIENTATIONS:Landroid/util/SparseIntArray;

    const/16 v1, 0x5a

    const/4 v2, 0x0

    .line 67
    invoke-virtual {v0, v2, v1}, Landroid/util/SparseIntArray;->append(II)V

    const/4 v1, 0x1

    .line 68
    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->append(II)V

    const/4 v1, 0x2

    const/16 v2, 0x10e

    .line 69
    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->append(II)V

    const/4 v1, 0x3

    const/16 v2, 0xb4

    .line 70
    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->append(II)V

    return-void
.end method

.method private constructor <init>(Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraCallback;Landroid/media/ImageReader$OnImageAvailableListener;ILandroid/util/Size;)V
    .registers 7

    .line 448
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    .line 76
    new-instance v0, Ljava/util/concurrent/Semaphore;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/Semaphore;-><init>(I)V

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->cameraOpenCloseLock:Ljava/util/concurrent/Semaphore;

    .line 95
    new-instance v0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment$1;

    invoke-direct {v0, p0}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment$1;-><init>(Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;)V

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->captureCallback:Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;

    .line 170
    new-instance v0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment$2;

    invoke-direct {v0, p0}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment$2;-><init>(Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;)V

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->stateCallback:Landroid/hardware/camera2/CameraDevice$StateCallback;

    .line 274
    new-instance v0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment$4;

    invoke-direct {v0, p0}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment$4;-><init>(Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;)V

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->surfaceTextureListener:Landroid/view/TextureView$SurfaceTextureListener;

    .line 449
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->cameraConnectionCallback:Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraCallback;

    .line 450
    iput-object p2, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->imageListener:Landroid/media/ImageReader$OnImageAvailableListener;

    .line 451
    iput p3, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->layout:I

    .line 452
    iput-object p4, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->inputSize:Landroid/util/Size;

    return-void
.end method

.method static synthetic access$000(Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;)Ljava/util/concurrent/Semaphore;
    .registers 1

    .line 51
    iget-object p0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->cameraOpenCloseLock:Ljava/util/concurrent/Semaphore;

    return-object p0
.end method

.method static synthetic access$100(Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;)Landroid/hardware/camera2/CameraDevice;
    .registers 1

    .line 51
    iget-object p0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->cameraDevice:Landroid/hardware/camera2/CameraDevice;

    return-object p0
.end method

.method static synthetic access$1000(Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;II)V
    .registers 3

    .line 51
    invoke-direct {p0, p1, p2}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->configureTransform(II)V

    return-void
.end method

.method static synthetic access$102(Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;Landroid/hardware/camera2/CameraDevice;)Landroid/hardware/camera2/CameraDevice;
    .registers 2

    .line 51
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->cameraDevice:Landroid/hardware/camera2/CameraDevice;

    return-object p1
.end method

.method static synthetic access$200(Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;)V
    .registers 1

    .line 51
    invoke-direct {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->createCameraPreviewSession()V

    return-void
.end method

.method static synthetic access$300(Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;)Landroid/hardware/camera2/CameraCaptureSession;
    .registers 1

    .line 51
    iget-object p0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->captureSession:Landroid/hardware/camera2/CameraCaptureSession;

    return-object p0
.end method

.method static synthetic access$302(Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;Landroid/hardware/camera2/CameraCaptureSession;)Landroid/hardware/camera2/CameraCaptureSession;
    .registers 2

    .line 51
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->captureSession:Landroid/hardware/camera2/CameraCaptureSession;

    return-object p1
.end method

.method static synthetic access$400(Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;)Landroid/hardware/camera2/CaptureRequest$Builder;
    .registers 1

    .line 51
    iget-object p0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->previewRequestBuilder:Landroid/hardware/camera2/CaptureRequest$Builder;

    return-object p0
.end method

.method static synthetic access$500(Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;)Landroid/hardware/camera2/CaptureRequest;
    .registers 1

    .line 51
    iget-object p0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->previewRequest:Landroid/hardware/camera2/CaptureRequest;

    return-object p0
.end method

.method static synthetic access$502(Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;Landroid/hardware/camera2/CaptureRequest;)Landroid/hardware/camera2/CaptureRequest;
    .registers 2

    .line 51
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->previewRequest:Landroid/hardware/camera2/CaptureRequest;

    return-object p1
.end method

.method static synthetic access$600(Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;)Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;
    .registers 1

    .line 51
    iget-object p0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->captureCallback:Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;

    return-object p0
.end method

.method static synthetic access$700(Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;)Landroid/os/Handler;
    .registers 1

    .line 51
    iget-object p0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->backgroundHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$800(Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;Ljava/lang/String;)V
    .registers 2

    .line 51
    invoke-direct {p0, p1}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->showToast(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$900(Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;II)V
    .registers 3

    .line 51
    invoke-direct {p0, p1, p2}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->openCamera(II)V

    return-void
.end method

.method protected static chooseOptimalSize([Landroid/util/Size;II)Landroid/util/Size;
    .registers 11

    .line 405
    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/16 v1, 0x140

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 406
    new-instance v1, Landroid/util/Size;

    invoke-direct {v1, p1, p2}, Landroid/util/Size;-><init>(II)V

    .line 410
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 411
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 412
    array-length v2, p0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_1d
    if-ge v4, v2, :cond_3e

    aget-object v6, p0, v4

    .line 413
    invoke-virtual {v6, v1}, Landroid/util/Size;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_28

    const/4 v5, 0x1

    .line 418
    :cond_28
    invoke-virtual {v6}, Landroid/util/Size;->getHeight()I

    move-result v7

    if-lt v7, v0, :cond_38

    invoke-virtual {v6}, Landroid/util/Size;->getWidth()I

    move-result v7

    if-lt v7, v0, :cond_38

    .line 419
    invoke-interface {p1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3b

    .line 421
    :cond_38
    invoke-interface {p2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_3b
    add-int/lit8 v4, v4, 0x1

    goto :goto_1d

    :cond_3e
    if-eqz v5, :cond_41

    return-object v1

    .line 435
    :cond_41
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p2

    if-lez p2, :cond_53

    .line 437
    new-instance p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment$CompareSizesByArea;

    invoke-direct {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment$CompareSizesByArea;-><init>()V

    invoke-static {p1, p0}, Ljava/util/Collections;->min(Ljava/util/Collection;Ljava/util/Comparator;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/util/Size;

    return-object p0

    .line 440
    :cond_53
    aget-object p0, p0, v3

    return-object p0
.end method

.method private closeCamera()V
    .registers 4

    .line 534
    :try_start_0
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->cameraOpenCloseLock:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v0}, Ljava/util/concurrent/Semaphore;->acquire()V

    .line 535
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->captureSession:Landroid/hardware/camera2/CameraCaptureSession;

    const/4 v1, 0x0

    if-eqz v0, :cond_f

    .line 536
    invoke-virtual {v0}, Landroid/hardware/camera2/CameraCaptureSession;->close()V

    .line 537
    iput-object v1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->captureSession:Landroid/hardware/camera2/CameraCaptureSession;

    .line 539
    :cond_f
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->cameraDevice:Landroid/hardware/camera2/CameraDevice;

    if-eqz v0, :cond_18

    .line 540
    invoke-virtual {v0}, Landroid/hardware/camera2/CameraDevice;->close()V

    .line 541
    iput-object v1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->cameraDevice:Landroid/hardware/camera2/CameraDevice;

    .line 543
    :cond_18
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->previewReader:Landroid/media/ImageReader;

    if-eqz v0, :cond_21

    .line 544
    invoke-virtual {v0}, Landroid/media/ImageReader;->close()V

    .line 545
    iput-object v1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->previewReader:Landroid/media/ImageReader;
    :try_end_21
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_21} :catch_29
    .catchall {:try_start_0 .. :try_end_21} :catchall_27

    .line 550
    :cond_21
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->cameraOpenCloseLock:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v0}, Ljava/util/concurrent/Semaphore;->release()V

    return-void

    :catchall_27
    move-exception v0

    goto :goto_32

    :catch_29
    move-exception v0

    .line 548
    :try_start_2a
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "Interrupted while trying to lock camera closing."

    invoke-direct {v1, v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
    :try_end_32
    .catchall {:try_start_2a .. :try_end_32} :catchall_27

    .line 550
    :goto_32
    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->cameraOpenCloseLock:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v1}, Ljava/util/concurrent/Semaphore;->release()V

    .line 551
    throw v0
.end method

.method private configureTransform(II)V
    .registers 12

    .line 328
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    .line 329
    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->textureView:Lgo/id/absenmobile/nganjukkab/recognizer/custom_view/AutoFitTextureView;

    if-eqz v1, :cond_8b

    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->previewSize:Landroid/util/Size;

    if-eqz v1, :cond_8b

    if-nez v0, :cond_10

    goto/16 :goto_8b

    .line 332
    :cond_10
    invoke-virtual {v0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Display;->getRotation()I

    move-result v0

    .line 333
    new-instance v1, Landroid/graphics/Matrix;

    invoke-direct {v1}, Landroid/graphics/Matrix;-><init>()V

    .line 334
    new-instance v2, Landroid/graphics/RectF;

    int-to-float p1, p1

    int-to-float p2, p2

    const/4 v3, 0x0

    invoke-direct {v2, v3, v3, p1, p2}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 335
    new-instance v4, Landroid/graphics/RectF;

    iget-object v5, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->previewSize:Landroid/util/Size;

    invoke-virtual {v5}, Landroid/util/Size;->getHeight()I

    move-result v5

    int-to-float v5, v5

    iget-object v6, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->previewSize:Landroid/util/Size;

    invoke-virtual {v6}, Landroid/util/Size;->getWidth()I

    move-result v6

    int-to-float v6, v6

    invoke-direct {v4, v3, v3, v5, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 336
    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    .line 337
    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v5

    const/4 v6, 0x1

    const/4 v7, 0x2

    if-eq v6, v0, :cond_54

    const/4 v6, 0x3

    if-ne v6, v0, :cond_4c

    goto :goto_54

    :cond_4c
    if-ne v7, v0, :cond_86

    const/high16 p1, 0x43340000  # 180.0f

    .line 348
    invoke-virtual {v1, p1, v3, v5}, Landroid/graphics/Matrix;->postRotate(FFF)Z

    goto :goto_86

    .line 339
    :cond_54
    :goto_54
    invoke-virtual {v4}, Landroid/graphics/RectF;->centerX()F

    move-result v6

    sub-float v6, v3, v6

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v8

    sub-float v8, v5, v8

    invoke-virtual {v4, v6, v8}, Landroid/graphics/RectF;->offset(FF)V

    .line 340
    sget-object v6, Landroid/graphics/Matrix$ScaleToFit;->FILL:Landroid/graphics/Matrix$ScaleToFit;

    invoke-virtual {v1, v2, v4, v6}, Landroid/graphics/Matrix;->setRectToRect(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/Matrix$ScaleToFit;)Z

    .line 341
    iget-object v2, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->previewSize:Landroid/util/Size;

    .line 343
    invoke-virtual {v2}, Landroid/util/Size;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr p2, v2

    iget-object v2, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->previewSize:Landroid/util/Size;

    .line 344
    invoke-virtual {v2}, Landroid/util/Size;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr p1, v2

    .line 342
    invoke-static {p2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 345
    invoke-virtual {v1, p1, p1, v3, v5}, Landroid/graphics/Matrix;->postScale(FFFF)Z

    sub-int/2addr v0, v7

    mul-int/lit8 v0, v0, 0x5a

    int-to-float p1, v0

    .line 346
    invoke-virtual {v1, p1, v3, v5}, Landroid/graphics/Matrix;->postRotate(FFF)Z

    .line 350
    :cond_86
    :goto_86
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->textureView:Lgo/id/absenmobile/nganjukkab/recognizer/custom_view/AutoFitTextureView;

    invoke-virtual {p1, v1}, Lgo/id/absenmobile/nganjukkab/recognizer/custom_view/AutoFitTextureView;->setTransform(Landroid/graphics/Matrix;)V

    :cond_8b
    :goto_8b
    return-void
.end method

.method private createCameraPreviewSession()V
    .registers 7

    .line 204
    :try_start_0
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->textureView:Lgo/id/absenmobile/nganjukkab/recognizer/custom_view/AutoFitTextureView;

    invoke-virtual {v0}, Lgo/id/absenmobile/nganjukkab/recognizer/custom_view/AutoFitTextureView;->getSurfaceTexture()Landroid/graphics/SurfaceTexture;

    move-result-object v0

    .line 208
    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->previewSize:Landroid/util/Size;

    invoke-virtual {v1}, Landroid/util/Size;->getWidth()I

    move-result v1

    iget-object v2, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->previewSize:Landroid/util/Size;

    invoke-virtual {v2}, Landroid/util/Size;->getHeight()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/SurfaceTexture;->setDefaultBufferSize(II)V

    .line 211
    new-instance v1, Landroid/view/Surface;

    invoke-direct {v1, v0}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    .line 214
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->cameraDevice:Landroid/hardware/camera2/CameraDevice;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/hardware/camera2/CameraDevice;->createCaptureRequest(I)Landroid/hardware/camera2/CaptureRequest$Builder;

    move-result-object v0

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->previewRequestBuilder:Landroid/hardware/camera2/CaptureRequest$Builder;

    .line 215
    invoke-virtual {v0, v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->addTarget(Landroid/view/Surface;)V

    .line 220
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->previewSize:Landroid/util/Size;

    .line 222
    invoke-virtual {v0}, Landroid/util/Size;->getWidth()I

    move-result v0

    iget-object v3, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->previewSize:Landroid/util/Size;

    invoke-virtual {v3}, Landroid/util/Size;->getHeight()I

    move-result v3

    const/16 v4, 0x23

    const/4 v5, 0x2

    .line 221
    invoke-static {v0, v3, v4, v5}, Landroid/media/ImageReader;->newInstance(IIII)Landroid/media/ImageReader;

    move-result-object v0

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->previewReader:Landroid/media/ImageReader;

    .line 224
    iget-object v3, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->imageListener:Landroid/media/ImageReader$OnImageAvailableListener;

    iget-object v4, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->backgroundHandler:Landroid/os/Handler;

    invoke-virtual {v0, v3, v4}, Landroid/media/ImageReader;->setOnImageAvailableListener(Landroid/media/ImageReader$OnImageAvailableListener;Landroid/os/Handler;)V

    .line 225
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->previewRequestBuilder:Landroid/hardware/camera2/CaptureRequest$Builder;

    iget-object v3, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->previewReader:Landroid/media/ImageReader;

    invoke-virtual {v3}, Landroid/media/ImageReader;->getSurface()Landroid/view/Surface;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/hardware/camera2/CaptureRequest$Builder;->addTarget(Landroid/view/Surface;)V

    .line 228
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->cameraDevice:Landroid/hardware/camera2/CameraDevice;

    new-array v3, v5, [Landroid/view/Surface;

    const/4 v4, 0x0

    aput-object v1, v3, v4

    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->previewReader:Landroid/media/ImageReader;

    .line 229
    invoke-virtual {v1}, Landroid/media/ImageReader;->getSurface()Landroid/view/Surface;

    move-result-object v1

    aput-object v1, v3, v2

    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    new-instance v2, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment$3;

    invoke-direct {v2, p0}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment$3;-><init>(Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;)V

    const/4 v3, 0x0

    .line 228
    invoke-virtual {v0, v1, v2, v3}, Landroid/hardware/camera2/CameraDevice;->createCaptureSession(Ljava/util/List;Landroid/hardware/camera2/CameraCaptureSession$StateCallback;Landroid/os/Handler;)V
    :try_end_69
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_0 .. :try_end_69} :catch_69

    :catch_69
    return-void
.end method

.method static synthetic lambda$showToast$0(Landroid/app/Activity;Ljava/lang/String;)V
    .registers 3

    const/4 v0, 0x0

    .line 558
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public static newInstance(Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraCallback;Landroid/media/ImageReader$OnImageAvailableListener;ILandroid/util/Size;)Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;
    .registers 5

    .line 460
    new-instance v0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;

    invoke-direct {v0, p0, p1, p2, p3}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;-><init>(Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraCallback;Landroid/media/ImageReader$OnImageAvailableListener;ILandroid/util/Size;)V

    return-object v0
.end method

.method private openCamera(II)V
    .registers 6

    .line 303
    invoke-direct {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->setUpCameraOutputs()V

    .line 304
    invoke-direct {p0, p1, p2}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->configureTransform(II)V

    .line 305
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    const-string p2, "camera"

    .line 306
    invoke-virtual {p1, p2}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/hardware/camera2/CameraManager;

    .line 308
    :try_start_12
    iget-object p2, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->cameraOpenCloseLock:Ljava/util/concurrent/Semaphore;

    const-wide/16 v0, 0x9c4

    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {p2, v0, v1, v2}, Ljava/util/concurrent/Semaphore;->tryAcquire(JLjava/util/concurrent/TimeUnit;)Z

    move-result p2

    if-eqz p2, :cond_28

    .line 311
    iget-object p2, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->cameraId:Ljava/lang/String;

    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->stateCallback:Landroid/hardware/camera2/CameraDevice$StateCallback;

    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->backgroundHandler:Landroid/os/Handler;

    invoke-virtual {p1, p2, v0, v1}, Landroid/hardware/camera2/CameraManager;->openCamera(Ljava/lang/String;Landroid/hardware/camera2/CameraDevice$StateCallback;Landroid/os/Handler;)V

    goto :goto_39

    .line 309
    :cond_28
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "Time out waiting to lock camera opening."

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_30
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_12 .. :try_end_30} :catch_39
    .catch Ljava/lang/InterruptedException; {:try_start_12 .. :try_end_30} :catch_30

    :catch_30
    move-exception p1

    .line 315
    new-instance p2, Ljava/lang/RuntimeException;

    const-string v0, "Interrupted while trying to lock camera opening."

    invoke-direct {p2, v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    :catch_39
    :goto_39
    return-void
.end method

.method private setUpCameraOutputs()V
    .registers 5

    .line 357
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const-string v1, "camera"

    .line 358
    invoke-virtual {v0, v1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/camera2/CameraManager;

    .line 360
    :try_start_c
    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->cameraId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/hardware/camera2/CameraManager;->getCameraCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object v0

    .line 362
    sget-object v1, Landroid/hardware/camera2/CameraCharacteristics;->SCALER_STREAM_CONFIGURATION_MAP:Landroid/hardware/camera2/CameraCharacteristics$Key;

    .line 363
    invoke-virtual {v0, v1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/camera2/params/StreamConfigurationMap;

    .line 365
    sget-object v2, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_ORIENTATION:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v0, v2}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->sensorOrientation:Ljava/lang/Integer;

    .line 370
    const-class v0, Landroid/graphics/SurfaceTexture;

    .line 371
    invoke-virtual {v1, v0}, Landroid/hardware/camera2/params/StreamConfigurationMap;->getOutputSizes(Ljava/lang/Class;)[Landroid/util/Size;

    move-result-object v0

    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->inputSize:Landroid/util/Size;

    .line 372
    invoke-virtual {v1}, Landroid/util/Size;->getWidth()I

    move-result v1

    iget-object v2, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->inputSize:Landroid/util/Size;

    .line 373
    invoke-virtual {v2}, Landroid/util/Size;->getHeight()I

    move-result v2

    .line 370
    invoke-static {v0, v1, v2}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->chooseOptimalSize([Landroid/util/Size;II)Landroid/util/Size;

    move-result-object v0

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->previewSize:Landroid/util/Size;

    .line 376
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_5b

    .line 378
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->textureView:Lgo/id/absenmobile/nganjukkab/recognizer/custom_view/AutoFitTextureView;

    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->previewSize:Landroid/util/Size;

    invoke-virtual {v1}, Landroid/util/Size;->getWidth()I

    move-result v1

    iget-object v2, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->previewSize:Landroid/util/Size;

    invoke-virtual {v2}, Landroid/util/Size;->getHeight()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lgo/id/absenmobile/nganjukkab/recognizer/custom_view/AutoFitTextureView;->setAspectRatio(II)V

    goto :goto_8b

    .line 380
    :cond_5b
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->textureView:Lgo/id/absenmobile/nganjukkab/recognizer/custom_view/AutoFitTextureView;

    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->previewSize:Landroid/util/Size;

    invoke-virtual {v1}, Landroid/util/Size;->getHeight()I

    move-result v1

    iget-object v2, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->previewSize:Landroid/util/Size;

    invoke-virtual {v2}, Landroid/util/Size;->getWidth()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lgo/id/absenmobile/nganjukkab/recognizer/custom_view/AutoFitTextureView;->setAspectRatio(II)V
    :try_end_6c
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_c .. :try_end_6c} :catch_8b
    .catch Ljava/lang/NullPointerException; {:try_start_c .. :try_end_6c} :catch_6d

    goto :goto_8b

    :catch_6d
    const v0, 0x7f10006e

    .line 387
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment$ErrorDialog;->newInstance(Ljava/lang/String;)Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment$ErrorDialog;

    move-result-object v1

    .line 388
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->getChildFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v2

    const-string v3, "dialog"

    invoke-virtual {v1, v2, v3}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment$ErrorDialog;->show(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V

    .line 389
    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 392
    :catch_8b
    :goto_8b
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->cameraConnectionCallback:Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraCallback;

    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->previewSize:Landroid/util/Size;

    iget-object v2, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->sensorOrientation:Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-interface {v0, v1, v2}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraCallback;->onPreviewSizeChosen(Landroid/util/Size;I)V

    return-void
.end method

.method private showToast(Ljava/lang/String;)V
    .registers 4

    .line 555
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    if-eqz v0, :cond_e

    .line 557
    new-instance v1, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment$$ExternalSyntheticLambda0;

    invoke-direct {v1, v0, p1}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment$$ExternalSyntheticLambda0;-><init>(Landroid/app/Activity;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_e
    return-void
.end method

.method private startBackgroundThread()V
    .registers 3

    .line 510
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "ImageListener"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->backgroundThread:Landroid/os/HandlerThread;

    .line 511
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 512
    new-instance v0, Landroid/os/Handler;

    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->backgroundThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->backgroundHandler:Landroid/os/Handler;

    return-void
.end method

.method private stopBackgroundThread()V
    .registers 2

    .line 519
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->backgroundThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->quitSafely()Z

    .line 521
    :try_start_5
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->backgroundThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->join()V

    const/4 v0, 0x0

    .line 522
    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->backgroundThread:Landroid/os/HandlerThread;

    .line 523
    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->backgroundHandler:Landroid/os/Handler;
    :try_end_f
    .catch Ljava/lang/InterruptedException; {:try_start_5 .. :try_end_f} :catch_f

    :catch_f
    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/os/Bundle;)V
    .registers 2

    .line 480
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onActivityCreated(Landroid/os/Bundle;)V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .registers 5

    .line 470
    iget p3, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->layout:I

    const/4 v0, 0x0

    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public onPause()V
    .registers 1

    .line 501
    invoke-direct {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->closeCamera()V

    .line 502
    invoke-direct {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->stopBackgroundThread()V

    .line 503
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onPause()V

    return-void
.end method

.method public onResume()V
    .registers 3

    .line 485
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onResume()V

    .line 486
    invoke-direct {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->startBackgroundThread()V

    .line 492
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->textureView:Lgo/id/absenmobile/nganjukkab/recognizer/custom_view/AutoFitTextureView;

    invoke-virtual {v0}, Lgo/id/absenmobile/nganjukkab/recognizer/custom_view/AutoFitTextureView;->isAvailable()Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 493
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->textureView:Lgo/id/absenmobile/nganjukkab/recognizer/custom_view/AutoFitTextureView;

    invoke-virtual {v0}, Lgo/id/absenmobile/nganjukkab/recognizer/custom_view/AutoFitTextureView;->getWidth()I

    move-result v0

    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->textureView:Lgo/id/absenmobile/nganjukkab/recognizer/custom_view/AutoFitTextureView;

    invoke-virtual {v1}, Lgo/id/absenmobile/nganjukkab/recognizer/custom_view/AutoFitTextureView;->getHeight()I

    move-result v1

    invoke-direct {p0, v0, v1}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->openCamera(II)V

    goto :goto_25

    .line 495
    :cond_1e
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->textureView:Lgo/id/absenmobile/nganjukkab/recognizer/custom_view/AutoFitTextureView;

    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->surfaceTextureListener:Landroid/view/TextureView$SurfaceTextureListener;

    invoke-virtual {v0, v1}, Lgo/id/absenmobile/nganjukkab/recognizer/custom_view/AutoFitTextureView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    :goto_25
    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .registers 3

    const p2, 0x7f08021b

    .line 475
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lgo/id/absenmobile/nganjukkab/recognizer/custom_view/AutoFitTextureView;

    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->textureView:Lgo/id/absenmobile/nganjukkab/recognizer/custom_view/AutoFitTextureView;

    return-void
.end method

.method public setCamera(Ljava/lang/String;)V
    .registers 2

    .line 464
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->cameraId:Ljava/lang/String;

    return-void
.end method
