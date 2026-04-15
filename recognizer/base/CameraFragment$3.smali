# classes.dex

.class Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment$3;
.super Landroid/hardware/camera2/CameraCaptureSession$StateCallback;
.source "CameraFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->createCameraPreviewSession()V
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

    .line 230
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment$3;->this$0:Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;

    invoke-direct {p0}, Landroid/hardware/camera2/CameraCaptureSession$StateCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onConfigureFailed(Landroid/hardware/camera2/CameraCaptureSession;)V
    .registers 3

    .line 261
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment$3;->this$0:Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;

    const-string v0, "Failed"

    invoke-static {p1, v0}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->access$800(Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;Ljava/lang/String;)V

    return-void
.end method

.method public onConfigured(Landroid/hardware/camera2/CameraCaptureSession;)V
    .registers 5

    .line 235
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment$3;->this$0:Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;

    invoke-static {v0}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->access$100(Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;)Landroid/hardware/camera2/CameraDevice;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    .line 240
    :cond_9
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment$3;->this$0:Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;

    invoke-static {v0, p1}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->access$302(Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;Landroid/hardware/camera2/CameraCaptureSession;)Landroid/hardware/camera2/CameraCaptureSession;

    .line 243
    :try_start_e
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment$3;->this$0:Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;

    invoke-static {p1}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->access$400(Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;)Landroid/hardware/camera2/CaptureRequest$Builder;

    move-result-object p1

    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AF_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v1, 0x4

    .line 245
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 243
    invoke-virtual {p1, v0, v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 247
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment$3;->this$0:Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;

    invoke-static {p1}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->access$400(Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;)Landroid/hardware/camera2/CaptureRequest$Builder;

    move-result-object p1

    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v1, 0x2

    .line 248
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 247
    invoke-virtual {p1, v0, v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 251
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment$3;->this$0:Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;

    invoke-static {p1}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->access$400(Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;)Landroid/hardware/camera2/CaptureRequest$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/hardware/camera2/CaptureRequest$Builder;->build()Landroid/hardware/camera2/CaptureRequest;

    move-result-object v0

    invoke-static {p1, v0}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->access$502(Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;Landroid/hardware/camera2/CaptureRequest;)Landroid/hardware/camera2/CaptureRequest;

    .line 252
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment$3;->this$0:Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;

    invoke-static {p1}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->access$300(Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;)Landroid/hardware/camera2/CameraCaptureSession;

    move-result-object p1

    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment$3;->this$0:Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;

    .line 253
    invoke-static {v0}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->access$500(Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;)Landroid/hardware/camera2/CaptureRequest;

    move-result-object v0

    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment$3;->this$0:Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;

    invoke-static {v1}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->access$600(Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;)Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;

    move-result-object v1

    iget-object v2, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment$3;->this$0:Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;

    invoke-static {v2}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->access$700(Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;)Landroid/os/Handler;

    move-result-object v2

    .line 252
    invoke-virtual {p1, v0, v1, v2}, Landroid/hardware/camera2/CameraCaptureSession;->setRepeatingRequest(Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I
    :try_end_56
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_e .. :try_end_56} :catch_56

    :catch_56
    return-void
.end method
