# classes.dex

.class public Lgo/id/absenmobile/nganjukkab/RiwayatModel;
.super Ljava/lang/Object;
.source "RiwayatModel.java"


# instance fields
.field private durasi_psw:Ljava/lang/String;

.field private durasi_tl:Ljava/lang/String;

.field private file_izin:Ljava/lang/String;

.field private id:Ljava/lang/String;

.field private is_verified:Ljava/lang/String;

.field private keterangan:Ljava/lang/String;

.field private keterangan_datang:Ljava/lang/String;

.field private keterangan_pulang:Ljava/lang/String;

.field private kode:Ljava/lang/String;

.field private kode_datang:Ljava/lang/String;

.field private kode_pulang:Ljava/lang/String;

.field private lat_lng_apel:Ljava/lang/String;

.field private lat_lng_datang:Ljava/lang/String;

.field private lat_lng_pulang:Ljava/lang/String;

.field private lokasi_apel:Ljava/lang/String;

.field private lokasi_apel_id:Ljava/lang/String;

.field private lokasi_datang:Ljava/lang/String;

.field private lokasi_datang_id:Ljava/lang/String;

.field private lokasi_pulang:Ljava/lang/String;

.field private lokasi_pulang_id:Ljava/lang/String;

.field private pegawai_id:Ljava/lang/String;

.field private pengurang:Ljava/lang/String;

.field private pengurang_datang:Ljava/lang/String;

.field private pengurang_pulang:Ljava/lang/String;

.field private satker_id:Ljava/lang/String;

.field private shift_datang:Ljava/lang/String;

.field private shift_pulang:Ljava/lang/String;

.field private tanggal:Ljava/lang/String;

.field private waktu_apel:Ljava/lang/String;

.field private waktu_datang:Ljava/lang/String;

.field private waktu_pulang:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 34

    move-object v0, p0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    move-object v1, p1

    .line 6
    iput-object v1, v0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->id:Ljava/lang/String;

    move-object v1, p2

    .line 7
    iput-object v1, v0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->pegawai_id:Ljava/lang/String;

    move-object v1, p3

    .line 8
    iput-object v1, v0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->satker_id:Ljava/lang/String;

    move-object v1, p4

    .line 9
    iput-object v1, v0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->tanggal:Ljava/lang/String;

    move-object v1, p5

    .line 10
    iput-object v1, v0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->kode_datang:Ljava/lang/String;

    move-object v1, p6

    .line 11
    iput-object v1, v0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->lokasi_datang_id:Ljava/lang/String;

    move-object v1, p7

    .line 12
    iput-object v1, v0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->waktu_datang:Ljava/lang/String;

    move-object v1, p8

    .line 13
    iput-object v1, v0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->shift_datang:Ljava/lang/String;

    move-object v1, p9

    .line 14
    iput-object v1, v0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->lat_lng_datang:Ljava/lang/String;

    move-object v1, p10

    .line 15
    iput-object v1, v0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->durasi_tl:Ljava/lang/String;

    move-object v1, p11

    .line 16
    iput-object v1, v0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->keterangan_datang:Ljava/lang/String;

    move-object v1, p12

    .line 17
    iput-object v1, v0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->pengurang_datang:Ljava/lang/String;

    move-object v1, p13

    .line 18
    iput-object v1, v0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->kode_pulang:Ljava/lang/String;

    move-object/from16 v1, p14

    .line 19
    iput-object v1, v0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->lokasi_pulang_id:Ljava/lang/String;

    move-object/from16 v1, p15

    .line 20
    iput-object v1, v0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->waktu_pulang:Ljava/lang/String;

    move-object/from16 v1, p16

    .line 21
    iput-object v1, v0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->shift_pulang:Ljava/lang/String;

    move-object/from16 v1, p17

    .line 22
    iput-object v1, v0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->lat_lng_pulang:Ljava/lang/String;

    move-object/from16 v1, p18

    .line 23
    iput-object v1, v0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->durasi_psw:Ljava/lang/String;

    move-object/from16 v1, p19

    .line 24
    iput-object v1, v0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->keterangan_pulang:Ljava/lang/String;

    move-object/from16 v1, p20

    .line 25
    iput-object v1, v0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->pengurang_pulang:Ljava/lang/String;

    move-object/from16 v1, p21

    .line 26
    iput-object v1, v0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->lokasi_apel_id:Ljava/lang/String;

    move-object/from16 v1, p22

    .line 27
    iput-object v1, v0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->waktu_apel:Ljava/lang/String;

    move-object/from16 v1, p23

    .line 28
    iput-object v1, v0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->lat_lng_apel:Ljava/lang/String;

    move-object/from16 v1, p24

    .line 29
    iput-object v1, v0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->kode:Ljava/lang/String;

    move-object/from16 v1, p25

    .line 30
    iput-object v1, v0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->keterangan:Ljava/lang/String;

    move-object/from16 v1, p26

    .line 31
    iput-object v1, v0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->file_izin:Ljava/lang/String;

    move-object/from16 v1, p27

    .line 32
    iput-object v1, v0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->pengurang:Ljava/lang/String;

    move-object/from16 v1, p28

    .line 33
    iput-object v1, v0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->is_verified:Ljava/lang/String;

    move-object/from16 v1, p29

    .line 35
    iput-object v1, v0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->lokasi_datang:Ljava/lang/String;

    move-object/from16 v1, p30

    .line 36
    iput-object v1, v0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->lokasi_pulang:Ljava/lang/String;

    move-object/from16 v1, p31

    .line 37
    iput-object v1, v0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->lokasi_apel:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getDurasi_psw()Ljava/lang/String;
    .registers 2

    .line 177
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->durasi_psw:Ljava/lang/String;

    return-object v0
.end method

.method public getDurasi_tl()Ljava/lang/String;
    .registers 2

    .line 113
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->durasi_tl:Ljava/lang/String;

    return-object v0
.end method

.method public getFile_izin()Ljava/lang/String;
    .registers 2

    .line 241
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->file_izin:Ljava/lang/String;

    return-object v0
.end method

.method public getId()Ljava/lang/String;
    .registers 2

    .line 41
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->id:Ljava/lang/String;

    return-object v0
.end method

.method public getIs_verified()Ljava/lang/String;
    .registers 2

    .line 257
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->is_verified:Ljava/lang/String;

    return-object v0
.end method

.method public getKeterangan()Ljava/lang/String;
    .registers 2

    .line 233
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->keterangan:Ljava/lang/String;

    return-object v0
.end method

.method public getKeterangan_datang()Ljava/lang/String;
    .registers 2

    .line 121
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->keterangan_datang:Ljava/lang/String;

    return-object v0
.end method

.method public getKeterangan_pulang()Ljava/lang/String;
    .registers 2

    .line 185
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->keterangan_pulang:Ljava/lang/String;

    return-object v0
.end method

.method public getKode()Ljava/lang/String;
    .registers 2

    .line 225
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->kode:Ljava/lang/String;

    return-object v0
.end method

.method public getKode_datang()Ljava/lang/String;
    .registers 2

    .line 73
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->kode_datang:Ljava/lang/String;

    return-object v0
.end method

.method public getKode_pulang()Ljava/lang/String;
    .registers 2

    .line 137
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->kode_pulang:Ljava/lang/String;

    return-object v0
.end method

.method public getLat_lng_apel()Ljava/lang/String;
    .registers 2

    .line 217
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->lat_lng_apel:Ljava/lang/String;

    return-object v0
.end method

.method public getLat_lng_datang()Ljava/lang/String;
    .registers 2

    .line 105
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->lat_lng_datang:Ljava/lang/String;

    return-object v0
.end method

.method public getLat_lng_pulang()Ljava/lang/String;
    .registers 2

    .line 169
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->lat_lng_pulang:Ljava/lang/String;

    return-object v0
.end method

.method public getLokasi_apel()Ljava/lang/String;
    .registers 2

    .line 281
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->lokasi_apel:Ljava/lang/String;

    return-object v0
.end method

.method public getLokasi_apel_id()Ljava/lang/String;
    .registers 2

    .line 201
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->lokasi_apel_id:Ljava/lang/String;

    return-object v0
.end method

.method public getLokasi_datang()Ljava/lang/String;
    .registers 2

    .line 265
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->lokasi_datang:Ljava/lang/String;

    return-object v0
.end method

.method public getLokasi_datang_id()Ljava/lang/String;
    .registers 2

    .line 81
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->lokasi_datang_id:Ljava/lang/String;

    return-object v0
.end method

.method public getLokasi_pulang()Ljava/lang/String;
    .registers 2

    .line 273
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->lokasi_pulang:Ljava/lang/String;

    return-object v0
.end method

.method public getLokasi_pulang_id()Ljava/lang/String;
    .registers 2

    .line 145
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->lokasi_pulang_id:Ljava/lang/String;

    return-object v0
.end method

.method public getPegawai_id()Ljava/lang/String;
    .registers 2

    .line 49
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->pegawai_id:Ljava/lang/String;

    return-object v0
.end method

.method public getPengurang()Ljava/lang/String;
    .registers 2

    .line 249
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->pengurang:Ljava/lang/String;

    return-object v0
.end method

.method public getPengurang_datang()Ljava/lang/String;
    .registers 2

    .line 129
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->pengurang_datang:Ljava/lang/String;

    return-object v0
.end method

.method public getPengurang_pulang()Ljava/lang/String;
    .registers 2

    .line 193
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->pengurang_pulang:Ljava/lang/String;

    return-object v0
.end method

.method public getSatker_id()Ljava/lang/String;
    .registers 2

    .line 57
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->satker_id:Ljava/lang/String;

    return-object v0
.end method

.method public getShift_datang()Ljava/lang/String;
    .registers 2

    .line 97
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->shift_datang:Ljava/lang/String;

    return-object v0
.end method

.method public getShift_pulang()Ljava/lang/String;
    .registers 2

    .line 161
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->shift_pulang:Ljava/lang/String;

    return-object v0
.end method

.method public getTanggal()Ljava/lang/String;
    .registers 2

    .line 65
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->tanggal:Ljava/lang/String;

    return-object v0
.end method

.method public getWaktu_apel()Ljava/lang/String;
    .registers 2

    .line 209
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->waktu_apel:Ljava/lang/String;

    return-object v0
.end method

.method public getWaktu_datang()Ljava/lang/String;
    .registers 2

    .line 89
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->waktu_datang:Ljava/lang/String;

    return-object v0
.end method

.method public getWaktu_pulang()Ljava/lang/String;
    .registers 2

    .line 153
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->waktu_pulang:Ljava/lang/String;

    return-object v0
.end method

.method public setDurasi_psw(Ljava/lang/String;)V
    .registers 2

    .line 181
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->durasi_psw:Ljava/lang/String;

    return-void
.end method

.method public setDurasi_tl(Ljava/lang/String;)V
    .registers 2

    .line 117
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->durasi_tl:Ljava/lang/String;

    return-void
.end method

.method public setFile_izin(Ljava/lang/String;)V
    .registers 2

    .line 245
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->file_izin:Ljava/lang/String;

    return-void
.end method

.method public setId(Ljava/lang/String;)V
    .registers 2

    .line 45
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->id:Ljava/lang/String;

    return-void
.end method

.method public setIs_verified(Ljava/lang/String;)V
    .registers 2

    .line 261
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->is_verified:Ljava/lang/String;

    return-void
.end method

.method public setKeterangan(Ljava/lang/String;)V
    .registers 2

    .line 237
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->keterangan:Ljava/lang/String;

    return-void
.end method

.method public setKeterangan_datang(Ljava/lang/String;)V
    .registers 2

    .line 125
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->keterangan_datang:Ljava/lang/String;

    return-void
.end method

.method public setKeterangan_pulang(Ljava/lang/String;)V
    .registers 2

    .line 189
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->keterangan_pulang:Ljava/lang/String;

    return-void
.end method

.method public setKode(Ljava/lang/String;)V
    .registers 2

    .line 229
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->kode:Ljava/lang/String;

    return-void
.end method

.method public setKode_datang(Ljava/lang/String;)V
    .registers 2

    .line 77
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->kode_datang:Ljava/lang/String;

    return-void
.end method

.method public setKode_pulang(Ljava/lang/String;)V
    .registers 2

    .line 141
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->kode_pulang:Ljava/lang/String;

    return-void
.end method

.method public setLat_lng_apel(Ljava/lang/String;)V
    .registers 2

    .line 221
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->lat_lng_apel:Ljava/lang/String;

    return-void
.end method

.method public setLat_lng_datang(Ljava/lang/String;)V
    .registers 2

    .line 109
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->lat_lng_datang:Ljava/lang/String;

    return-void
.end method

.method public setLat_lng_pulang(Ljava/lang/String;)V
    .registers 2

    .line 173
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->lat_lng_pulang:Ljava/lang/String;

    return-void
.end method

.method public setLokasi_apel(Ljava/lang/String;)V
    .registers 2

    .line 285
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->lokasi_apel:Ljava/lang/String;

    return-void
.end method

.method public setLokasi_apel_id(Ljava/lang/String;)V
    .registers 2

    .line 205
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->lokasi_apel_id:Ljava/lang/String;

    return-void
.end method

.method public setLokasi_datang(Ljava/lang/String;)V
    .registers 2

    .line 269
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->lokasi_datang:Ljava/lang/String;

    return-void
.end method

.method public setLokasi_datang_id(Ljava/lang/String;)V
    .registers 2

    .line 85
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->lokasi_datang_id:Ljava/lang/String;

    return-void
.end method

.method public setLokasi_pulang(Ljava/lang/String;)V
    .registers 2

    .line 277
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->lokasi_pulang:Ljava/lang/String;

    return-void
.end method

.method public setLokasi_pulang_id(Ljava/lang/String;)V
    .registers 2

    .line 149
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->lokasi_pulang_id:Ljava/lang/String;

    return-void
.end method

.method public setPegawai_id(Ljava/lang/String;)V
    .registers 2

    .line 53
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->pegawai_id:Ljava/lang/String;

    return-void
.end method

.method public setPengurang(Ljava/lang/String;)V
    .registers 2

    .line 253
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->pengurang:Ljava/lang/String;

    return-void
.end method

.method public setPengurang_datang(Ljava/lang/String;)V
    .registers 2

    .line 133
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->pengurang_datang:Ljava/lang/String;

    return-void
.end method

.method public setPengurang_pulang(Ljava/lang/String;)V
    .registers 2

    .line 197
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->pengurang_pulang:Ljava/lang/String;

    return-void
.end method

.method public setSatker_id(Ljava/lang/String;)V
    .registers 2

    .line 61
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->satker_id:Ljava/lang/String;

    return-void
.end method

.method public setShift_datang(Ljava/lang/String;)V
    .registers 2

    .line 101
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->shift_datang:Ljava/lang/String;

    return-void
.end method

.method public setShift_pulang(Ljava/lang/String;)V
    .registers 2

    .line 165
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->shift_pulang:Ljava/lang/String;

    return-void
.end method

.method public setTanggal(Ljava/lang/String;)V
    .registers 2

    .line 69
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->tanggal:Ljava/lang/String;

    return-void
.end method

.method public setWaktu_apel(Ljava/lang/String;)V
    .registers 2

    .line 213
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->waktu_apel:Ljava/lang/String;

    return-void
.end method

.method public setWaktu_datang(Ljava/lang/String;)V
    .registers 2

    .line 93
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->waktu_datang:Ljava/lang/String;

    return-void
.end method

.method public setWaktu_pulang(Ljava/lang/String;)V
    .registers 2

    .line 157
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->waktu_pulang:Ljava/lang/String;

    return-void
.end method
