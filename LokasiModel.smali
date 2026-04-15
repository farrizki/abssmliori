# classes.dex

.class public Lgo/id/absenmobile/nganjukkab/LokasiModel;
.super Ljava/lang/Object;
.source "LokasiModel.java"


# instance fields
.field private id:Ljava/lang/String;

.field private lat:Ljava/lang/String;

.field private lng:Ljava/lang/String;

.field private nama:Ljava/lang/String;

.field private radius:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/LokasiModel;->id:Ljava/lang/String;

    .line 7
    iput-object p2, p0, Lgo/id/absenmobile/nganjukkab/LokasiModel;->nama:Ljava/lang/String;

    .line 8
    iput-object p3, p0, Lgo/id/absenmobile/nganjukkab/LokasiModel;->lat:Ljava/lang/String;

    .line 9
    iput-object p4, p0, Lgo/id/absenmobile/nganjukkab/LokasiModel;->lng:Ljava/lang/String;

    .line 10
    iput-object p5, p0, Lgo/id/absenmobile/nganjukkab/LokasiModel;->radius:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getId()Ljava/lang/String;
    .registers 2

    .line 14
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/LokasiModel;->id:Ljava/lang/String;

    return-object v0
.end method

.method public getLat()Ljava/lang/String;
    .registers 2

    .line 30
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/LokasiModel;->lat:Ljava/lang/String;

    return-object v0
.end method

.method public getLng()Ljava/lang/String;
    .registers 2

    .line 38
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/LokasiModel;->lng:Ljava/lang/String;

    return-object v0
.end method

.method public getNama()Ljava/lang/String;
    .registers 2

    .line 22
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/LokasiModel;->nama:Ljava/lang/String;

    return-object v0
.end method

.method public getRadius()Ljava/lang/String;
    .registers 2

    .line 46
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/LokasiModel;->radius:Ljava/lang/String;

    return-object v0
.end method

.method public setId(Ljava/lang/String;)V
    .registers 2

    .line 18
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/LokasiModel;->id:Ljava/lang/String;

    return-void
.end method

.method public setLat(Ljava/lang/String;)V
    .registers 2

    .line 34
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/LokasiModel;->lat:Ljava/lang/String;

    return-void
.end method

.method public setLng(Ljava/lang/String;)V
    .registers 2

    .line 42
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/LokasiModel;->lng:Ljava/lang/String;

    return-void
.end method

.method public setNama(Ljava/lang/String;)V
    .registers 2

    .line 26
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/LokasiModel;->nama:Ljava/lang/String;

    return-void
.end method

.method public setRadius(Ljava/lang/String;)V
    .registers 2

    .line 50
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/LokasiModel;->radius:Ljava/lang/String;

    return-void
.end method
