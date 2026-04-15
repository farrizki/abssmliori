# classes.dex

.class Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity$2;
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

.field final synthetic val$image:Landroid/media/Image;


# direct methods
.method constructor <init>(Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;Landroid/media/Image;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 224
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity$2;->this$0:Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;

    iput-object p2, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity$2;->val$image:Landroid/media/Image;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 227
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity$2;->val$image:Landroid/media/Image;

    invoke-virtual {v0}, Landroid/media/Image;->close()V

    .line 228
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity$2;->this$0:Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->access$302(Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;Z)Z

    return-void
.end method
