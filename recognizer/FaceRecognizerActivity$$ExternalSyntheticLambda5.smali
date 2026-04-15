# classes.dex

.class public final synthetic Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;

.field public final synthetic f$1:Landroidx/appcompat/app/AlertDialog;

.field public final synthetic f$2:Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;


# direct methods
.method public synthetic constructor <init>(Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;Landroidx/appcompat/app/AlertDialog;Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$$ExternalSyntheticLambda5;->f$0:Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;

    iput-object p2, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$$ExternalSyntheticLambda5;->f$1:Landroidx/appcompat/app/AlertDialog;

    iput-object p3, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$$ExternalSyntheticLambda5;->f$2:Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 5

    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$$ExternalSyntheticLambda5;->f$0:Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;

    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$$ExternalSyntheticLambda5;->f$1:Landroidx/appcompat/app/AlertDialog;

    iget-object v2, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$$ExternalSyntheticLambda5;->f$2:Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;

    invoke-virtual {v0, v1, v2, p1}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->lambda$showAddFaceDialog$9$go-id-absenmobile-nganjukkab-recognizer-FaceRecognizerActivity(Landroidx/appcompat/app/AlertDialog;Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;Landroid/view/View;)V

    return-void
.end method
