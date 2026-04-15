# classes.dex

.class Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment$1;
.super Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;
.source "CameraFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;


# direct methods
.method constructor <init>(Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;)V
    .registers 2

    .line 96
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment$1;->this$0:Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;

    invoke-direct {p0}, Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onCaptureCompleted(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/TotalCaptureResult;)V
    .registers 4

    return-void
.end method

.method public onCaptureProgressed(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CaptureResult;)V
    .registers 4

    return-void
.end method
