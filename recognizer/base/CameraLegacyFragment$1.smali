# classes.dex

.class Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment$1;
.super Ljava/lang/Object;
.source "CameraLegacyFragment.java"

# interfaces
.implements Landroid/view/TextureView$SurfaceTextureListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;


# direct methods
.method constructor <init>(Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;)V
    .registers 2

    .line 63
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment$1;->this$0:Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSurfaceTextureAvailable(Landroid/graphics/SurfaceTexture;II)V
    .registers 10

    const-string p2, "continuous-picture"

    .line 68
    iget-object p3, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment$1;->this$0:Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;

    invoke-static {p3}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;->access$000(Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;)I

    move-result p3

    .line 69
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment$1;->this$0:Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;

    invoke-static {p3}, Landroid/hardware/Camera;->open(I)Landroid/hardware/Camera;

    move-result-object p3

    invoke-static {v0, p3}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;->access$102(Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;Landroid/hardware/Camera;)Landroid/hardware/Camera;

    .line 72
    :try_start_11
    iget-object p3, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment$1;->this$0:Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;

    invoke-static {p3}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;->access$100(Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;)Landroid/hardware/Camera;

    move-result-object p3

    invoke-virtual {p3}, Landroid/hardware/Camera;->getParameters()Landroid/hardware/Camera$Parameters;

    move-result-object p3

    .line 73
    invoke-virtual {p3}, Landroid/hardware/Camera$Parameters;->getSupportedFocusModes()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_2a

    .line 75
    invoke-interface {v0, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2a

    .line 76
    invoke-virtual {p3, p2}, Landroid/hardware/Camera$Parameters;->setFocusMode(Ljava/lang/String;)V

    .line 78
    :cond_2a
    invoke-virtual {p3}, Landroid/hardware/Camera$Parameters;->getSupportedPreviewSizes()Ljava/util/List;

    move-result-object p2

    .line 79
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Landroid/util/Size;

    const/4 v1, 0x0

    .line 81
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_39
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_54

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/hardware/Camera$Size;

    add-int/lit8 v3, v1, 0x1

    .line 82
    new-instance v4, Landroid/util/Size;

    iget v5, v2, Landroid/hardware/Camera$Size;->width:I

    iget v2, v2, Landroid/hardware/Camera$Size;->height:I

    invoke-direct {v4, v5, v2}, Landroid/util/Size;-><init>(II)V

    aput-object v4, v0, v1

    move v1, v3

    goto :goto_39

    .line 84
    :cond_54
    iget-object p2, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment$1;->this$0:Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;

    .line 86
    invoke-static {p2}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;->access$200(Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;)Landroid/util/Size;

    move-result-object p2

    invoke-virtual {p2}, Landroid/util/Size;->getWidth()I

    move-result p2

    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment$1;->this$0:Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;

    invoke-static {v1}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;->access$200(Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;)Landroid/util/Size;

    move-result-object v1

    invoke-virtual {v1}, Landroid/util/Size;->getHeight()I

    move-result v1

    .line 85
    invoke-static {v0, p2, v1}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->chooseOptimalSize([Landroid/util/Size;II)Landroid/util/Size;

    move-result-object p2

    .line 87
    invoke-virtual {p2}, Landroid/util/Size;->getWidth()I

    move-result v0

    invoke-virtual {p2}, Landroid/util/Size;->getHeight()I

    move-result p2

    invoke-virtual {p3, v0, p2}, Landroid/hardware/Camera$Parameters;->setPreviewSize(II)V

    .line 88
    iget-object p2, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment$1;->this$0:Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;

    invoke-static {p2}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;->access$100(Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;)Landroid/hardware/Camera;

    move-result-object p2

    const/16 v0, 0x5a

    invoke-virtual {p2, v0}, Landroid/hardware/Camera;->setDisplayOrientation(I)V

    .line 89
    iget-object p2, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment$1;->this$0:Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;

    invoke-static {p2}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;->access$100(Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;)Landroid/hardware/Camera;

    move-result-object p2

    invoke-virtual {p2, p3}, Landroid/hardware/Camera;->setParameters(Landroid/hardware/Camera$Parameters;)V

    .line 90
    iget-object p2, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment$1;->this$0:Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;

    invoke-static {p2}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;->access$100(Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;)Landroid/hardware/Camera;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/hardware/Camera;->setPreviewTexture(Landroid/graphics/SurfaceTexture;)V
    :try_end_94
    .catch Ljava/io/IOException; {:try_start_11 .. :try_end_94} :catch_95

    goto :goto_9e

    .line 92
    :catch_95
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment$1;->this$0:Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;

    invoke-static {p1}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;->access$100(Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;)Landroid/hardware/Camera;

    move-result-object p1

    invoke-virtual {p1}, Landroid/hardware/Camera;->release()V

    .line 95
    :goto_9e
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment$1;->this$0:Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;

    invoke-static {p1}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;->access$100(Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;)Landroid/hardware/Camera;

    move-result-object p1

    iget-object p2, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment$1;->this$0:Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;

    invoke-static {p2}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;->access$300(Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;)Landroid/hardware/Camera$PreviewCallback;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/hardware/Camera;->setPreviewCallbackWithBuffer(Landroid/hardware/Camera$PreviewCallback;)V

    .line 96
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment$1;->this$0:Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;

    invoke-static {p1}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;->access$100(Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;)Landroid/hardware/Camera;

    move-result-object p1

    invoke-virtual {p1}, Landroid/hardware/Camera;->getParameters()Landroid/hardware/Camera$Parameters;

    move-result-object p1

    invoke-virtual {p1}, Landroid/hardware/Camera$Parameters;->getPreviewSize()Landroid/hardware/Camera$Size;

    move-result-object p1

    .line 97
    iget-object p2, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment$1;->this$0:Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;

    invoke-static {p2}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;->access$100(Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;)Landroid/hardware/Camera;

    move-result-object p2

    iget p3, p1, Landroid/hardware/Camera$Size;->height:I

    iget v0, p1, Landroid/hardware/Camera$Size;->width:I

    invoke-static {p3, v0}, Lgo/id/absenmobile/nganjukkab/recognizer/environment/ImageUtils;->getYUVByteSize(II)I

    move-result p3

    new-array p3, p3, [B

    invoke-virtual {p2, p3}, Landroid/hardware/Camera;->addCallbackBuffer([B)V

    .line 99
    iget-object p2, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment$1;->this$0:Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;

    invoke-static {p2}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;->access$400(Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;)Lgo/id/absenmobile/nganjukkab/recognizer/custom_view/AutoFitTextureView;

    move-result-object p2

    iget p3, p1, Landroid/hardware/Camera$Size;->height:I

    iget p1, p1, Landroid/hardware/Camera$Size;->width:I

    invoke-virtual {p2, p3, p1}, Lgo/id/absenmobile/nganjukkab/recognizer/custom_view/AutoFitTextureView;->setAspectRatio(II)V

    .line 101
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment$1;->this$0:Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;

    invoke-static {p1}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;->access$100(Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraLegacyFragment;)Landroid/hardware/Camera;

    move-result-object p1

    invoke-virtual {p1}, Landroid/hardware/Camera;->startPreview()V

    return-void
.end method

.method public onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z
    .registers 2

    const/4 p1, 0x1

    return p1
.end method

.method public onSurfaceTextureSizeChanged(Landroid/graphics/SurfaceTexture;II)V
    .registers 4

    return-void
.end method

.method public onSurfaceTextureUpdated(Landroid/graphics/SurfaceTexture;)V
    .registers 2

    return-void
.end method
