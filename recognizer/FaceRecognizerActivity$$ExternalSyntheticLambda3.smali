# classes.dex

.class public final synthetic Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;Z)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$$ExternalSyntheticLambda3;->f$0:Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;

    iput-boolean p2, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$$ExternalSyntheticLambda3;->f$1:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$$ExternalSyntheticLambda3;->f$0:Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;

    iget-boolean v1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$$ExternalSyntheticLambda3;->f$1:Z

    invoke-virtual {v0, v1}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->lambda$setUseNNAPI$5$go-id-absenmobile-nganjukkab-recognizer-FaceRecognizerActivity(Z)V

    return-void
.end method
