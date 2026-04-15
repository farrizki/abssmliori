# classes.dex

.class public Lgo/id/absenmobile/nganjukkab/RetrofitClient2;
.super Ljava/lang/Object;
.source "RetrofitClient2.java"


# static fields
.field private static mInstance:Lgo/id/absenmobile/nganjukkab/RetrofitClient2;


# instance fields
.field private retrofit:Lretrofit2/Retrofit;


# direct methods
.method private constructor <init>()V
    .registers 3

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    new-instance v0, Lretrofit2/Retrofit$Builder;

    invoke-direct {v0}, Lretrofit2/Retrofit$Builder;-><init>()V

    const-string v1, "https://absenmobile.nganjukkab.go.id/"

    .line 14
    invoke-virtual {v0, v1}, Lretrofit2/Retrofit$Builder;->baseUrl(Ljava/lang/String;)Lretrofit2/Retrofit$Builder;

    move-result-object v0

    .line 15
    invoke-static {}, Lretrofit2/converter/gson/GsonConverterFactory;->create()Lretrofit2/converter/gson/GsonConverterFactory;

    move-result-object v1

    invoke-virtual {v0, v1}, Lretrofit2/Retrofit$Builder;->addConverterFactory(Lretrofit2/Converter$Factory;)Lretrofit2/Retrofit$Builder;

    move-result-object v0

    .line 16
    invoke-virtual {v0}, Lretrofit2/Retrofit$Builder;->build()Lretrofit2/Retrofit;

    move-result-object v0

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/RetrofitClient2;->retrofit:Lretrofit2/Retrofit;

    return-void
.end method

.method public static declared-synchronized getInstance()Lgo/id/absenmobile/nganjukkab/RetrofitClient2;
    .registers 2

    const-class v0, Lgo/id/absenmobile/nganjukkab/RetrofitClient2;

    monitor-enter v0

    .line 20
    :try_start_3
    sget-object v1, Lgo/id/absenmobile/nganjukkab/RetrofitClient2;->mInstance:Lgo/id/absenmobile/nganjukkab/RetrofitClient2;

    if-nez v1, :cond_e

    .line 21
    new-instance v1, Lgo/id/absenmobile/nganjukkab/RetrofitClient2;

    invoke-direct {v1}, Lgo/id/absenmobile/nganjukkab/RetrofitClient2;-><init>()V

    sput-object v1, Lgo/id/absenmobile/nganjukkab/RetrofitClient2;->mInstance:Lgo/id/absenmobile/nganjukkab/RetrofitClient2;

    .line 23
    :cond_e
    sget-object v1, Lgo/id/absenmobile/nganjukkab/RetrofitClient2;->mInstance:Lgo/id/absenmobile/nganjukkab/RetrofitClient2;
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_12

    monitor-exit v0

    return-object v1

    :catchall_12
    move-exception v1

    monitor-exit v0

    throw v1
.end method


# virtual methods
.method public getApi()Lgo/id/absenmobile/nganjukkab/Api2;
    .registers 3

    .line 27
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/RetrofitClient2;->retrofit:Lretrofit2/Retrofit;

    const-class v1, Lgo/id/absenmobile/nganjukkab/Api2;

    invoke-virtual {v0, v1}, Lretrofit2/Retrofit;->create(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lgo/id/absenmobile/nganjukkab/Api2;

    return-object v0
.end method
