# classes.dex

.class public final synthetic Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;

.field public final synthetic f$1:[B


# direct methods
.method public synthetic constructor <init>(Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;[B)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity$$ExternalSyntheticLambda2;->f$0:Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;

    iput-object p2, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity$$ExternalSyntheticLambda2;->f$1:[B

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity$$ExternalSyntheticLambda2;->f$0:Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;

    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity$$ExternalSyntheticLambda2;->f$1:[B

    invoke-virtual {v0, v1}, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->lambda$onPreviewFrame$0$go-id-absenmobile-nganjukkab-recognizer-base-BaseActivity([B)V

    return-void
.end method
