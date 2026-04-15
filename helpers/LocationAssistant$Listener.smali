# classes.dex

.class public interface abstract Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Listener;
.super Ljava/lang/Object;
.source "LocationAssistant.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Listener"
.end annotation


# virtual methods
.method public abstract onError(Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$ErrorType;Ljava/lang/String;)V
.end method

.method public abstract onExplainLocationPermission()V
.end method

.method public abstract onFallBackToSystemSettings(Landroid/view/View$OnClickListener;Landroid/content/DialogInterface$OnClickListener;)V
.end method

.method public abstract onLocationPermissionPermanentlyDeclined(Landroid/view/View$OnClickListener;Landroid/content/DialogInterface$OnClickListener;)V
.end method

.method public abstract onMockLocationsDetected(Landroid/view/View$OnClickListener;Landroid/content/DialogInterface$OnClickListener;)V
.end method

.method public abstract onNeedLocationPermission()V
.end method

.method public abstract onNeedLocationSettingsChange()V
.end method

.method public abstract onNewLocationAvailable(Landroid/location/Location;)V
.end method
