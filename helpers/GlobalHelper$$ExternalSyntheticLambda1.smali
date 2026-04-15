# classes.dex

.class public final synthetic Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/google/android/gms/tasks/OnSuccessListener;


# instance fields
.field public final synthetic f$0:Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper;


# direct methods
.method public synthetic constructor <init>(Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper$$ExternalSyntheticLambda1;->f$0:Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper;

    return-void
.end method


# virtual methods
.method public final onSuccess(Ljava/lang/Object;)V
    .registers 3

    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper$$ExternalSyntheticLambda1;->f$0:Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper;

    check-cast p1, Landroid/location/Location;

    invoke-virtual {v0, p1}, Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper;->lambda$setOnRequestLocationUpdateListener$0$go-id-absenmobile-nganjukkab-helpers-GlobalHelper(Landroid/location/Location;)V

    return-void
.end method
