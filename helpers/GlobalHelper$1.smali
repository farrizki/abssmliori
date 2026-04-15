# classes.dex

.class Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper$1;
.super Lcom/google/android/gms/location/LocationCallback;
.source "GlobalHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper;->setOnRequestLocationUpdateListener(Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper$OnRequestLocationUpdateListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper;


# direct methods
.method constructor <init>(Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper;)V
    .registers 2

    .line 74
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper$1;->this$0:Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper;

    invoke-direct {p0}, Lcom/google/android/gms/location/LocationCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onLocationResult(Lcom/google/android/gms/location/LocationResult;)V
    .registers 3

    .line 77
    invoke-virtual {p1}, Lcom/google/android/gms/location/LocationResult;->getLastLocation()Landroid/location/Location;

    move-result-object p1

    if-eqz p1, :cond_f

    .line 79
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper$1;->this$0:Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper;

    invoke-static {v0}, Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper;->access$000(Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper;)Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper$OnRequestLocationUpdateListener;

    move-result-object v0

    invoke-interface {v0, p1}, Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper$OnRequestLocationUpdateListener;->onUpdateLocation(Landroid/location/Location;)V

    :cond_f
    return-void
.end method
