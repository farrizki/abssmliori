# classes.dex

.class public interface abstract Lgo/id/absenmobile/nganjukkab/Api2;
.super Ljava/lang/Object;
.source "Api2.java"


# virtual methods
.method public abstract current_time()Lretrofit2/Call;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lretrofit2/Call<",
            "Lokhttp3/ResponseBody;",
            ">;"
        }
    .end annotation

    .annotation runtime Lretrofit2/http/GET;
        value = "current_time"
    .end annotation
.end method
