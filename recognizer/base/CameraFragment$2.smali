# classes.dex

.class Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment$2;
.super Landroid/hardware/camera2/CameraDevice$StateCallback;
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

    .line 171
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment$2;->this$0:Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;

    invoke-direct {p0}, Landroid/hardware/camera2/CameraDevice$StateCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onDisconnected(Landroid/hardware/camera2/CameraDevice;)V
    .registers 3

    .line 182
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment$2;->this$0:Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;

    invoke-static {v0}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->access$000(Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;)Ljava/util/concurrent/Semaphore;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/Semaphore;->release()V

    .line 183
    invoke-virtual {p1}, Landroid/hardware/camera2/CameraDevice;->close()V

    .line 184
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment$2;->this$0:Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->access$102(Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;Landroid/hardware/camera2/CameraDevice;)Landroid/hardware/camera2/CameraDevice;

    return-void
.end method

.method public onError(Landroid/hardware/camera2/CameraDevice;I)V
    .registers 3

    .line 189
    iget-object p2, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment$2;->this$0:Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;

    invoke-static {p2}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->access$000(Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;)Ljava/util/concurrent/Semaphore;

    move-result-object p2

    invoke-virtual {p2}, Ljava/util/concurrent/Semaphore;->release()V

    .line 190
    invoke-virtual {p1}, Landroid/hardware/camera2/CameraDevice;->close()V

    .line 191
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment$2;->this$0:Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->access$102(Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;Landroid/hardware/camera2/CameraDevice;)Landroid/hardware/camera2/CameraDevice;

    .line 192
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment$2;->this$0:Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;

    invoke-virtual {p1}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    if-eqz p1, :cond_1d

    .line 194
    invoke-virtual {p1}, Landroid/app/Activity;->finish()V

    :cond_1d
    return-void
.end method

.method public onOpened(Landroid/hardware/camera2/CameraDevice;)V
    .registers 3

    .line 175
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment$2;->this$0:Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;

    invoke-static {v0}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->access$000(Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;)Ljava/util/concurrent/Semaphore;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/Semaphore;->release()V

    .line 176
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment$2;->this$0:Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;

    invoke-static {v0, p1}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->access$102(Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;Landroid/hardware/camera2/CameraDevice;)Landroid/hardware/camera2/CameraDevice;

    .line 177
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment$2;->this$0:Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;

    invoke-static {p1}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->access$200(Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;)V

    return-void
.end method
