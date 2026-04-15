# classes.dex

.class public final synthetic Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lgo/id/absenmobile/nganjukkab/recognizer/custom_view/OverlayView$DrawCallback;


# instance fields
.field public final synthetic f$0:Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;


# direct methods
.method public synthetic constructor <init>(Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$$ExternalSyntheticLambda7;->f$0:Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;

    return-void
.end method


# virtual methods
.method public final drawCallback(Landroid/graphics/Canvas;)V
    .registers 3

    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$$ExternalSyntheticLambda7;->f$0:Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;

    invoke-virtual {v0, p1}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->lambda$onPreviewSizeChosen$3$go-id-absenmobile-nganjukkab-recognizer-FaceRecognizerActivity(Landroid/graphics/Canvas;)V

    return-void
.end method
