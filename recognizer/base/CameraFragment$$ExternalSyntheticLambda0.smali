# classes.dex

.class public final synthetic Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment$$ExternalSyntheticLambda0;->f$0:Landroid/app/Activity;

    iput-object p2, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment$$ExternalSyntheticLambda0;->f$0:Landroid/app/Activity;

    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    invoke-static {v0, v1}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;->lambda$showToast$0(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method
