# classes.dex

.class public final synthetic Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;

.field public final synthetic f$1:Landroid/hardware/Camera;

.field public final synthetic f$2:[B


# direct methods
.method public synthetic constructor <init>(Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;Landroid/hardware/Camera;[B)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity$$ExternalSyntheticLambda1;->f$0:Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;

    iput-object p2, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity$$ExternalSyntheticLambda1;->f$1:Landroid/hardware/Camera;

    iput-object p3, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity$$ExternalSyntheticLambda1;->f$2:[B

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity$$ExternalSyntheticLambda1;->f$0:Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;

    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity$$ExternalSyntheticLambda1;->f$1:Landroid/hardware/Camera;

    iget-object v2, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity$$ExternalSyntheticLambda1;->f$2:[B

    invoke-virtual {v0, v1, v2}, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->lambda$onPreviewFrame$1$go-id-absenmobile-nganjukkab-recognizer-base-BaseActivity(Landroid/hardware/Camera;[B)V

    return-void
.end method
