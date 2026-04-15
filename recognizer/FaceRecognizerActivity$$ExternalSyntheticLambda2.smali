# classes.dex

.class public final synthetic Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$$ExternalSyntheticLambda2;->f$0:Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;

    iput p2, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$$ExternalSyntheticLambda2;->f$1:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$$ExternalSyntheticLambda2;->f$0:Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;

    iget v1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$$ExternalSyntheticLambda2;->f$1:I

    invoke-virtual {v0, v1}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->lambda$setNumThreads$6$go-id-absenmobile-nganjukkab-recognizer-FaceRecognizerActivity(I)V

    return-void
.end method
