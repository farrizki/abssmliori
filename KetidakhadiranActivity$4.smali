# classes.dex

.class Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity$4;
.super Lcom/google/android/gms/location/LocationCallback;
.source "KetidakhadiranActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->getCurrentLocation()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;


# direct methods
.method constructor <init>(Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;)V
    .registers 2

    .line 704
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity$4;->this$0:Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;

    invoke-direct {p0}, Lcom/google/android/gms/location/LocationCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onLocationResult(Lcom/google/android/gms/location/LocationResult;)V
    .registers 6

    if-nez p1, :cond_3

    return-void

    .line 710
    :cond_3
    invoke-virtual {p1}, Lcom/google/android/gms/location/LocationResult;->getLocations()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_b
    :goto_b
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2a

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/location/Location;

    if-eqz v0, :cond_b

    .line 712
    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity$4;->this$0:Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;

    invoke-virtual {v0}, Landroid/location/Location;->getLatitude()D

    move-result-wide v2

    iput-wide v2, v1, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->lat:D

    .line 713
    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity$4;->this$0:Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;

    invoke-virtual {v0}, Landroid/location/Location;->getLongitude()D

    move-result-wide v2

    iput-wide v2, v1, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->lng:D

    goto :goto_b

    :cond_2a
    return-void
.end method
