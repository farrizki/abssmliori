# classes.dex

.class Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity$1;
.super Ljava/lang/Object;
.source "BaseActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->onImageAvailable(Landroid/media/ImageReader;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;

.field final synthetic val$uvPixelStride:I

.field final synthetic val$uvRowStride:I


# direct methods
.method constructor <init>(Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;II)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 207
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity$1;->this$0:Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;

    iput p2, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity$1;->val$uvRowStride:I

    iput p3, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity$1;->val$uvPixelStride:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 12

    .line 210
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity$1;->this$0:Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;

    .line 211
    invoke-static {v0}, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->access$000(Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;)[[B

    move-result-object v0

    const/4 v1, 0x0

    aget-object v2, v0, v1

    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity$1;->this$0:Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;

    .line 212
    invoke-static {v0}, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->access$000(Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;)[[B

    move-result-object v0

    const/4 v1, 0x1

    aget-object v3, v0, v1

    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity$1;->this$0:Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;

    .line 213
    invoke-static {v0}, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->access$000(Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;)[[B

    move-result-object v0

    const/4 v1, 0x2

    aget-object v4, v0, v1

    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity$1;->this$0:Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;

    iget v5, v0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->previewWidth:I

    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity$1;->this$0:Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;

    iget v6, v0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->previewHeight:I

    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity$1;->this$0:Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;

    .line 216
    invoke-static {v0}, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->access$100(Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;)I

    move-result v7

    iget v8, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity$1;->val$uvRowStride:I

    iget v9, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity$1;->val$uvPixelStride:I

    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity$1;->this$0:Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;

    .line 219
    invoke-static {v0}, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->access$200(Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;)[I

    move-result-object v10

    .line 210
    invoke-static/range {v2 .. v10}, Lgo/id/absenmobile/nganjukkab/recognizer/environment/ImageUtils;->convertYUV420ToARGB8888([B[B[BIIIII[I)V

    return-void
.end method
