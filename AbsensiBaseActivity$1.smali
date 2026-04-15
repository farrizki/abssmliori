# classes.dex

.class Lgo/id/absenmobile/nganjukkab/AbsensiBaseActivity$1;
.super Ljava/lang/Object;
.source "AbsensiBaseActivity.java"

# interfaces
.implements Lcom/karumi/dexter/listener/multi/MultiplePermissionsListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgo/id/absenmobile/nganjukkab/AbsensiBaseActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lgo/id/absenmobile/nganjukkab/AbsensiBaseActivity;


# direct methods
.method constructor <init>(Lgo/id/absenmobile/nganjukkab/AbsensiBaseActivity;)V
    .registers 2

    .line 60
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/AbsensiBaseActivity$1;->this$0:Lgo/id/absenmobile/nganjukkab/AbsensiBaseActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPermissionRationaleShouldBeShown(Ljava/util/List;Lcom/karumi/dexter/PermissionToken;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/karumi/dexter/listener/PermissionRequest;",
            ">;",
            "Lcom/karumi/dexter/PermissionToken;",
            ")V"
        }
    .end annotation

    return-void
.end method

.method public onPermissionsChecked(Lcom/karumi/dexter/MultiplePermissionsReport;)V
    .registers 2

    return-void
.end method
