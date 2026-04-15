# classes.dex

.class public Lgo/id/absenmobile/nganjukkab/Config;
.super Ljava/lang/Object;
.source "Config.java"


# static fields
.field public static final BaseURL:Ljava/lang/String; = "https://apibaruabsen.nganjukkab.go.id/"

.field public static final BulanText:[Ljava/lang/String;

.field public static final GemaURL:Ljava/lang/String; = "https://gemasolusindo.co.id/"

.field public static final SESSION_NAME:Ljava/lang/String; = "nganjuk_absensi"

.field public static final StorageUrl:Ljava/lang/String; = "https://apibaruabsen.nganjukkab.go.id/storage/"

.field public static final WebURL:Ljava/lang/String; = "https://absenmobile.nganjukkab.go.id/"


# direct methods
.method static constructor <clinit>()V
    .registers 12

    const-string v0, "Januari"

    const-string v1, "Februari"

    const-string v2, "Maret"

    const-string v3, "April"

    const-string v4, "Mei"

    const-string v5, "Juni"

    const-string v6, "Juli"

    const-string v7, "Agustus"

    const-string v8, "September"

    const-string v9, "Oktober"

    const-string v10, "November"

    const-string v11, "Desember"

    .line 5
    filled-new-array/range {v0 .. v11}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lgo/id/absenmobile/nganjukkab/Config;->BulanText:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
