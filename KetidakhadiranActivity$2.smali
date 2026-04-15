# classes.dex

.class Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity$2;
.super Ljava/lang/Object;
.source "KetidakhadiranActivity.java"

# interfaces
.implements Lretrofit2/Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->waktuServer()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lretrofit2/Callback<",
        "Lokhttp3/ResponseBody;",
        ">;"
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field final synthetic this$0:Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 187
    const-class v0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;

    return-void
.end method

.method constructor <init>(Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;)V
    .registers 2

    .line 187
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity$2;->this$0:Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Lretrofit2/Call;Ljava/lang/Throwable;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lretrofit2/Call<",
            "Lokhttp3/ResponseBody;",
            ">;",
            "Ljava/lang/Throwable;",
            ")V"
        }
    .end annotation

    const-string p1, "TAG"

    const-string v0, "onFailure: ============================================================"

    .line 227
    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 228
    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 229
    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 230
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onFailure: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 231
    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 232
    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 233
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity$2;->this$0:Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;

    invoke-virtual {p1}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->getTimeAgain()V

    return-void
.end method

.method public onResponse(Lretrofit2/Call;Lretrofit2/Response;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lretrofit2/Call<",
            "Lokhttp3/ResponseBody;",
            ">;",
            "Lretrofit2/Response<",
            "Lokhttp3/ResponseBody;",
            ">;)V"
        }
    .end annotation

    .line 193
    :try_start_0
    invoke-virtual {p2}, Lretrofit2/Response;->body()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lokhttp3/ResponseBody;

    invoke-virtual {p1}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object p1

    .line 194
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "time"

    .line 196
    invoke-virtual {p2, p1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 197
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity$2;->this$0:Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;

    const-string v1, "date"

    invoke-virtual {p2, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->dateString:Ljava/lang/String;

    .line 198
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity$2;->this$0:Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;

    const-string v1, "day_n"

    invoke-virtual {p2, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, v0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->hariKe:Ljava/lang/String;

    const/4 p2, 0x0

    .line 201
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    if-lt v0, v1, :cond_37

    .line 202
    new-instance p2, Ljava/text/SimpleDateFormat;

    const-string v0, "yyyy-MM-dd"

    invoke-direct {p2, v0}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 205
    :cond_37
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity$2;->this$0:Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;

    iget-object v1, v0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->dateString:Ljava/lang/String;

    invoke-virtual {p2, v1}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p2

    iput-object p2, v0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->dateNow:Ljava/util/Date;

    .line 208
    new-instance p2, Ljava/text/SimpleDateFormat;

    const-string v0, "HH:mm:ss"

    invoke-direct {p2, v0}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V
    :try_end_48
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_48} :catch_79
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_48} :catch_77
    .catch Ljava/text/ParseException; {:try_start_0 .. :try_end_48} :catch_75

    .line 210
    :try_start_48
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity$2;->this$0:Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;

    invoke-virtual {p2, p1}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p1

    iput-object p1, v0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->waktuServer:Ljava/util/Date;

    .line 211
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity$2;->this$0:Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;

    invoke-virtual {p1}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->autoTime()V
    :try_end_55
    .catch Ljava/text/ParseException; {:try_start_48 .. :try_end_55} :catch_56
    .catch Ljava/io/IOException; {:try_start_48 .. :try_end_55} :catch_79
    .catch Lorg/json/JSONException; {:try_start_48 .. :try_end_55} :catch_77

    goto :goto_5a

    :catch_56
    move-exception p1

    .line 213
    :try_start_57
    invoke-virtual {p1}, Ljava/text/ParseException;->printStackTrace()V

    .line 215
    :goto_5a
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity$2;->this$0:Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;

    iget-object p1, p1, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->shpStatus:Landroid/widget/RelativeLayout;

    iget-object p2, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity$2;->this$0:Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;

    const v0, 0x7f0700da

    invoke-static {p2, v0}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/RelativeLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 217
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity$2;->this$0:Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;

    invoke-virtual {p1}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->getHariLibur()V

    .line 218
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity$2;->this$0:Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;

    invoke-virtual {p1}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->getLogLocal()V
    :try_end_74
    .catch Ljava/io/IOException; {:try_start_57 .. :try_end_74} :catch_79
    .catch Lorg/json/JSONException; {:try_start_57 .. :try_end_74} :catch_77
    .catch Ljava/text/ParseException; {:try_start_57 .. :try_end_74} :catch_75

    goto :goto_82

    :catch_75
    move-exception p1

    goto :goto_7a

    :catch_77
    move-exception p1

    goto :goto_7a

    :catch_79
    move-exception p1

    .line 220
    :goto_7a
    iget-object p2, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity$2;->this$0:Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;

    invoke-virtual {p2}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->getTimeAgain()V

    .line 221
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_82
    return-void
.end method
