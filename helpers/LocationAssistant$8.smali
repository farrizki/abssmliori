# classes.dex

.class Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$8;
.super Ljava/lang/Object;
.source "LocationAssistant.java"

# interfaces
.implements Lcom/google/android/gms/common/api/ResultCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/common/api/ResultCallback<",
        "Lcom/google/android/gms/location/LocationSettingsResult;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;


# direct methods
.method constructor <init>(Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;)V
    .registers 2

    .line 711
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$8;->this$0:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onResult(Lcom/google/android/gms/common/api/Result;)V
    .registers 2

    .line 711
    check-cast p1, Lcom/google/android/gms/location/LocationSettingsResult;

    invoke-virtual {p0, p1}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$8;->onResult(Lcom/google/android/gms/location/LocationSettingsResult;)V

    return-void
.end method

.method public onResult(Lcom/google/android/gms/location/LocationSettingsResult;)V
    .registers 5

    .line 714
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$8;->this$0:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->access$202(Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;Z)Z

    .line 715
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$8;->this$0:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;

    invoke-virtual {p1}, Lcom/google/android/gms/location/LocationSettingsResult;->getStatus()Lcom/google/android/gms/common/api/Status;

    move-result-object p1

    invoke-static {v0, p1}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->access$302(Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;Lcom/google/android/gms/common/api/Status;)Lcom/google/android/gms/common/api/Status;

    .line 716
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$8;->this$0:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;

    invoke-static {p1}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->access$300(Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;)Lcom/google/android/gms/common/api/Status;

    move-result-object p1

    invoke-virtual {p1}, Lcom/google/android/gms/common/api/Status;->getStatusCode()I

    move-result p1

    if-eqz p1, :cond_35

    const/4 v0, 0x6

    const/4 v2, 0x0

    if-eq p1, v0, :cond_2a

    const/16 v0, 0x2136

    if-eq p1, v0, :cond_24

    goto :goto_3f

    .line 726
    :cond_24
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$8;->this$0:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;

    invoke-static {p1, v2}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->access$402(Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;Z)Z

    goto :goto_3f

    .line 722
    :cond_2a
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$8;->this$0:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;

    invoke-static {p1, v2}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->access$402(Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;Z)Z

    .line 723
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$8;->this$0:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;

    invoke-static {p1, v1}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->access$502(Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;Z)Z

    goto :goto_3f

    .line 718
    :cond_35
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$8;->this$0:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;

    invoke-static {p1, v1}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->access$402(Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;Z)Z

    .line 719
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$8;->this$0:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;

    invoke-virtual {p1}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->checkInitialLocation()V

    .line 729
    :goto_3f
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$8;->this$0:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;

    invoke-virtual {p1}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->acquireLocation()V

    return-void
.end method
