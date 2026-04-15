# classes.dex

.class Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment$4;
.super Ljava/lang/Object;
.source "CameraFragment.java"

# interfaces
.implements Landroid/view/TextureView$SurfaceTextureListener;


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

    .line 275
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment$4;->this$0:Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSurfaceTextureAvailable(Landroid/graphics/SurfaceTexture;II)V
    .registers 4

    .line 279
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment$4;->this$0:Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;

    invoke-static {p1, p2, p3}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->access$900(Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;II)V

    return-void
.end method

.method public onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z
    .registers 2

    const/4 p1, 0x1

    return p1
.end method

.method public onSurfaceTextureSizeChanged(Landroid/graphics/SurfaceTexture;II)V
    .registers 4

    .line 285
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment$4;->this$0:Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;

    invoke-static {p1, p2, p3}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->access$1000(Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;II)V

    return-void
.end method

.method public onSurfaceTextureUpdated(Landroid/graphics/SurfaceTexture;)V
    .registers 2

    return-void
.end method
