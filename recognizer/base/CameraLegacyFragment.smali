# classes.dex

.class public Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;
.super Landroidx/fragment/app/Fragment;
.source "CameraLegacyFragment.java"


# static fields
.field private static final KEY_FACING:Ljava/lang/String; = "camera_facing"

.field private static final LOGGER:Lgo/id/absenmobile/nganjukkab/recognizer/environment/Logger;

.field private static final ORIENTATIONS:Landroid/util/SparseIntArray;


# instance fields
.field private backgroundThread:Landroid/os/HandlerThread;

.field private camera:Landroid/hardware/Camera;

.field private final desiredSize:Landroid/util/Size;

.field private facing:I

.field private final imageListener:Landroid/hardware/Camera$PreviewCallback;

.field private final layout:I

.field private final surfaceTextureListener:Landroid/view/TextureView$SurfaceTextureListener;

.field private textureView:Lgo/id/absenmobile/nganjukkab/recognizer/custom_view/AutoFitTextureView;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 27
    new-instance v0, Lgo/id/absenmobile/nganjukkab/recognizer/environment/Logger;

    invoke-direct {v0}, Lgo/id/absenmobile/nganjukkab/recognizer/environment/Logger;-><init>()V

    sput-object v0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;->LOGGER:Lgo/id/absenmobile/nganjukkab/recognizer/environment/Logger;

    .line 32
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    sput-object v0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;->ORIENTATIONS:Landroid/util/SparseIntArray;

    const/4 v1, 0x0

    const/16 v2, 0x5a

    .line 37
    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->append(II)V

    const/4 v2, 0x1

    .line 38
    invoke-virtual {v0, v2, v1}, Landroid/util/SparseIntArray;->append(II)V

    const/4 v1, 0x2

    const/16 v2, 0x10e

    .line 39
    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->append(II)V

    const/4 v1, 0x3

    const/16 v2, 0xb4

    .line 40
    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->append(II)V

    return-void
.end method

.method public constructor <init>(Landroid/hardware/Camera$PreviewCallback;ILandroid/util/Size;I)V
    .registers 6

    .line 125
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    .line 62
    new-instance v0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment$1;

    invoke-direct {v0, p0}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment$1;-><init>(Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;)V

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;->surfaceTextureListener:Landroid/view/TextureView$SurfaceTextureListener;

    .line 126
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;->imageListener:Landroid/hardware/Camera$PreviewCallback;

    .line 127
    iput p2, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;->layout:I

    .line 128
    iput-object p3, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;->desiredSize:Landroid/util/Size;

    .line 129
    iput p4, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;->facing:I

    return-void
.end method

.method static synthetic access$000(Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;)I
    .registers 1

    .line 26
    invoke-direct {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;->getCameraId()I

    move-result p0

    return p0
.end method

.method static synthetic access$100(Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;)Landroid/hardware/Camera;
    .registers 1

    .line 26
    iget-object p0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;->camera:Landroid/hardware/Camera;

    return-object p0
.end method

.method static synthetic access$102(Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;Landroid/hardware/Camera;)Landroid/hardware/Camera;
    .registers 2

    .line 26
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;->camera:Landroid/hardware/Camera;

    return-object p1
.end method

.method static synthetic access$200(Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;)Landroid/util/Size;
    .registers 1

    .line 26
    iget-object p0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;->desiredSize:Landroid/util/Size;

    return-object p0
.end method

.method static synthetic access$300(Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;)Landroid/hardware/Camera$PreviewCallback;
    .registers 1

    .line 26
    iget-object p0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;->imageListener:Landroid/hardware/Camera$PreviewCallback;

    return-object p0
.end method

.method static synthetic access$400(Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;)Lgo/id/absenmobile/nganjukkab/recognizer/custom_view/AutoFitTextureView;
    .registers 1

    .line 26
    iget-object p0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;->textureView:Lgo/id/absenmobile/nganjukkab/recognizer/custom_view/AutoFitTextureView;

    return-object p0
.end method

.method private getCameraId()I
    .registers 5

    .line 211
    new-instance v0, Landroid/hardware/Camera$CameraInfo;

    invoke-direct {v0}, Landroid/hardware/Camera$CameraInfo;-><init>()V

    const/4 v1, 0x0

    .line 212
    :goto_6
    invoke-static {}, Landroid/hardware/Camera;->getNumberOfCameras()I

    move-result v2

    if-ge v1, v2, :cond_19

    .line 213
    invoke-static {v1, v0}, Landroid/hardware/Camera;->getCameraInfo(ILandroid/hardware/Camera$CameraInfo;)V

    .line 214
    iget v2, v0, Landroid/hardware/Camera$CameraInfo;->facing:I

    iget v3, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;->facing:I

    if-ne v2, v3, :cond_16

    return v1

    :cond_16
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_19
    const/4 v0, -0x1

    return v0
.end method

.method private startBackgroundThread()V
    .registers 3

    .line 184
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "CameraBackground"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;->backgroundThread:Landroid/os/HandlerThread;

    .line 185
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    return-void
.end method

.method private stopBackgroundThread()V
    .registers 5

    .line 192
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;->backgroundThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->quitSafely()Z

    .line 194
    :try_start_5
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;->backgroundThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->join()V

    const/4 v0, 0x0

    .line 195
    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;->backgroundThread:Landroid/os/HandlerThread;
    :try_end_d
    .catch Ljava/lang/InterruptedException; {:try_start_5 .. :try_end_d} :catch_e

    goto :goto_19

    :catch_e
    move-exception v0

    .line 197
    sget-object v1, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;->LOGGER:Lgo/id/absenmobile/nganjukkab/recognizer/environment/Logger;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "Exception!"

    invoke-virtual {v1, v0, v3, v2}, Lgo/id/absenmobile/nganjukkab/recognizer/environment/Logger;->e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_19
    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/os/Bundle;)V
    .registers 2

    .line 154
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onActivityCreated(Landroid/os/Bundle;)V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .registers 5

    .line 144
    iget p3, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;->layout:I

    const/4 v0, 0x0

    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public onPause()V
    .registers 1

    .line 175
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;->stopCamera()V

    .line 176
    invoke-direct {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;->stopBackgroundThread()V

    .line 177
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onPause()V

    return-void
.end method

.method public onResume()V
    .registers 3

    .line 159
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onResume()V

    .line 160
    invoke-direct {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;->startBackgroundThread()V

    .line 166
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;->textureView:Lgo/id/absenmobile/nganjukkab/recognizer/custom_view/AutoFitTextureView;

    invoke-virtual {v0}, Lgo/id/absenmobile/nganjukkab/recognizer/custom_view/AutoFitTextureView;->isAvailable()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 167
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;->camera:Landroid/hardware/Camera;

    invoke-virtual {v0}, Landroid/hardware/Camera;->startPreview()V

    goto :goto_1b

    .line 169
    :cond_14
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;->textureView:Lgo/id/absenmobile/nganjukkab/recognizer/custom_view/AutoFitTextureView;

    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;->surfaceTextureListener:Landroid/view/TextureView$SurfaceTextureListener;

    invoke-virtual {v0, v1}, Lgo/id/absenmobile/nganjukkab/recognizer/custom_view/AutoFitTextureView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    :goto_1b
    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .registers 3

    const p2, 0x7f08021b

    .line 149
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lgo/id/absenmobile/nganjukkab/recognizer/custom_view/AutoFitTextureView;

    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;->textureView:Lgo/id/absenmobile/nganjukkab/recognizer/custom_view/AutoFitTextureView;

    return-void
.end method

.method public setArguments(Landroid/os/Bundle;)V
    .registers 4

    .line 135
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->setArguments(Landroid/os/Bundle;)V

    const-string v0, "camera_facing"

    const/4 v1, 0x1

    .line 137
    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;->facing:I

    return-void
.end method

.method protected stopCamera()V
    .registers 3

    .line 202
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;->camera:Landroid/hardware/Camera;

    if-eqz v0, :cond_14

    .line 203
    invoke-virtual {v0}, Landroid/hardware/Camera;->stopPreview()V

    .line 204
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;->camera:Landroid/hardware/Camera;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/hardware/Camera;->setPreviewCallback(Landroid/hardware/Camera$PreviewCallback;)V

    .line 205
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;->camera:Landroid/hardware/Camera;

    invoke-virtual {v0}, Landroid/hardware/Camera;->release()V

    .line 206
    iput-object v1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;->camera:Landroid/hardware/Camera;

    :cond_14
    return-void
.end method
