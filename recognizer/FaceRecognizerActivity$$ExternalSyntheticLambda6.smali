# classes.dex

.class public final synthetic Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/google/android/gms/tasks/OnSuccessListener;


# instance fields
.field public final synthetic f$0:Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;

.field public final synthetic f$1:J


# direct methods
.method public synthetic constructor <init>(Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;J)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$$ExternalSyntheticLambda6;->f$0:Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;

    iput-wide p2, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$$ExternalSyntheticLambda6;->f$1:J

    return-void
.end method


# virtual methods
.method public final onSuccess(Ljava/lang/Object;)V
    .registers 5

    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$$ExternalSyntheticLambda6;->f$0:Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;

    iget-wide v1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$$ExternalSyntheticLambda6;->f$1:J

    check-cast p1, Ljava/util/List;

    invoke-virtual {v0, v1, v2, p1}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->lambda$processImage$4$go-id-absenmobile-nganjukkab-recognizer-FaceRecognizerActivity(JLjava/util/List;)V

    return-void
.end method
