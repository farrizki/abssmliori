# classes.dex

.class Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$1;
.super Ljava/lang/Object;
.source "FaceRecognizerActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->processImage()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;

.field final synthetic val$currTimestamp:J

.field final synthetic val$faces:Ljava/util/List;


# direct methods
.method constructor <init>(Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;JLjava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 402
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$1;->this$0:Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;

    iput-wide p2, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$1;->val$currTimestamp:J

    iput-object p4, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$1;->val$faces:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public synthetic lambda$run$0$go-id-absenmobile-nganjukkab-recognizer-FaceRecognizerActivity$1(JLjava/util/List;)V
    .registers 5

    .line 405
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$1;->this$0:Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;

    invoke-virtual {v0, p1, p2, p3}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->onFacesDetected(JLjava/util/List;)V

    return-void
.end method

.method public run()V
    .registers 6

    .line 405
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$1;->this$0:Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;

    iget-wide v1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$1;->val$currTimestamp:J

    iget-object v3, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$1;->val$faces:Ljava/util/List;

    new-instance v4, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$1$$ExternalSyntheticLambda0;

    invoke-direct {v4, p0, v1, v2, v3}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$1$$ExternalSyntheticLambda0;-><init>(Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$1;JLjava/util/List;)V

    invoke-static {v0, v4}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->access$200(Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;Ljava/lang/Runnable;)V

    return-void
.end method
