# classes.dex

.class Lgo/id/absenmobile/nganjukkab/RiwayatActivity$3;
.super Ljava/lang/Object;
.source "RiwayatActivity.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->getLogLocal()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lorg/json/JSONObject;",
        ">;"
    }
.end annotation


# static fields
.field private static final KEY_NAME:Ljava/lang/String; = "tanggal"


# instance fields
.field final synthetic this$0:Lgo/id/absenmobile/nganjukkab/RiwayatActivity;


# direct methods
.method constructor <init>(Lgo/id/absenmobile/nganjukkab/RiwayatActivity;)V
    .registers 2

    .line 294
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/RiwayatActivity$3;->this$0:Lgo/id/absenmobile/nganjukkab/RiwayatActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 294
    check-cast p1, Lorg/json/JSONObject;

    check-cast p2, Lorg/json/JSONObject;

    invoke-virtual {p0, p1, p2}, Lgo/id/absenmobile/nganjukkab/RiwayatActivity$3;->compare(Lorg/json/JSONObject;Lorg/json/JSONObject;)I

    move-result p1

    return p1
.end method

.method public compare(Lorg/json/JSONObject;Lorg/json/JSONObject;)I
    .registers 6

    const-string v0, "tanggal"

    .line 300
    new-instance v1, Ljava/lang/String;

    invoke-direct {v1}, Ljava/lang/String;-><init>()V

    .line 301
    new-instance v2, Ljava/lang/String;

    invoke-direct {v2}, Ljava/lang/String;-><init>()V

    .line 304
    :try_start_c
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;
    :try_end_12
    .catch Lorg/json/JSONException; {:try_start_c .. :try_end_12} :catch_1b

    .line 305
    :try_start_12
    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;
    :try_end_18
    .catch Lorg/json/JSONException; {:try_start_12 .. :try_end_18} :catch_1a

    move-object v2, p2

    goto :goto_1c

    :catch_1a
    move-object v1, p1

    :catch_1b
    move-object p1, v1

    .line 311
    :goto_1c
    invoke-virtual {p1, v2}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p1

    return p1
.end method
