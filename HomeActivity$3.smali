# classes.dex

.class Lgo/id/absenmobile/nganjukkab/HomeActivity$3;
.super Ljava/lang/Object;
.source "HomeActivity.java"

# interfaces
.implements Lretrofit2/Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgo/id/absenmobile/nganjukkab/HomeActivity;->waktuServer2()V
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
.field final synthetic this$0:Lgo/id/absenmobile/nganjukkab/HomeActivity;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 299
    const-class v0, Lgo/id/absenmobile/nganjukkab/HomeActivity;

    return-void
.end method

.method constructor <init>(Lgo/id/absenmobile/nganjukkab/HomeActivity;)V
    .registers 2

    .line 299
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity$3;->this$0:Lgo/id/absenmobile/nganjukkab/HomeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Lretrofit2/Call;Ljava/lang/Throwable;)V
    .registers 3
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

    .line 343
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity$3;->this$0:Lgo/id/absenmobile/nganjukkab/HomeActivity;

    invoke-virtual {p1}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->getTimeAgain()V

    return-void
.end method

.method public onResponse(Lretrofit2/Call;Lretrofit2/Response;)V
    .registers 6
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

    .line 305
    :try_start_0
    invoke-virtual {p2}, Lretrofit2/Response;->body()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lokhttp3/ResponseBody;

    invoke-virtual {p1}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object p1

    .line 306
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "time"

    .line 308
    invoke-virtual {p2, p1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 309
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity$3;->this$0:Lgo/id/absenmobile/nganjukkab/HomeActivity;

    iget-object v0, v0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textTanggal:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "day_word"

    invoke-virtual {p2, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "date_indo"

    invoke-virtual {p2, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 310
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity$3;->this$0:Lgo/id/absenmobile/nganjukkab/HomeActivity;

    iget-object v0, v0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textWaktu:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 311
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity$3;->this$0:Lgo/id/absenmobile/nganjukkab/HomeActivity;

    const-string v1, "date"

    invoke-virtual {p2, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->dateString:Ljava/lang/String;

    .line 312
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity$3;->this$0:Lgo/id/absenmobile/nganjukkab/HomeActivity;

    const-string v1, "day_n"

    invoke-virtual {p2, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, v0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->hariKe:Ljava/lang/String;

    const/4 p2, 0x0

    .line 315
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    if-lt v0, v1, :cond_65

    .line 316
    new-instance p2, Ljava/text/SimpleDateFormat;

    const-string v0, "yyyy-MM-dd"

    invoke-direct {p2, v0}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 319
    :cond_65
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity$3;->this$0:Lgo/id/absenmobile/nganjukkab/HomeActivity;

    iget-object v1, v0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->dateString:Ljava/lang/String;

    invoke-virtual {p2, v1}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p2

    iput-object p2, v0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->dateNow:Ljava/util/Date;

    .line 322
    new-instance p2, Ljava/text/SimpleDateFormat;

    const-string v0, "HH:mm:ss"

    invoke-direct {p2, v0}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V
    :try_end_76
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_76} :catch_ac
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_76} :catch_aa
    .catch Ljava/text/ParseException; {:try_start_0 .. :try_end_76} :catch_a8

    .line 324
    :try_start_76
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity$3;->this$0:Lgo/id/absenmobile/nganjukkab/HomeActivity;

    invoke-virtual {p2, p1}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p1

    iput-object p1, v0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->waktuServer:Ljava/util/Date;

    .line 325
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity$3;->this$0:Lgo/id/absenmobile/nganjukkab/HomeActivity;

    invoke-virtual {p1}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->autoTime()V
    :try_end_83
    .catch Ljava/text/ParseException; {:try_start_76 .. :try_end_83} :catch_84
    .catch Ljava/io/IOException; {:try_start_76 .. :try_end_83} :catch_ac
    .catch Lorg/json/JSONException; {:try_start_76 .. :try_end_83} :catch_aa

    goto :goto_88

    :catch_84
    move-exception p1

    .line 327
    :try_start_85
    invoke-virtual {p1}, Ljava/text/ParseException;->printStackTrace()V

    .line 330
    :goto_88
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity$3;->this$0:Lgo/id/absenmobile/nganjukkab/HomeActivity;

    invoke-virtual {p1}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->getHariLibur()V

    .line 331
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity$3;->this$0:Lgo/id/absenmobile/nganjukkab/HomeActivity;

    invoke-virtual {p1}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->getLogLocal()V

    .line 333
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity$3;->this$0:Lgo/id/absenmobile/nganjukkab/HomeActivity;

    const/4 p2, 0x1

    iput p2, p1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->status:I

    .line 334
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity$3;->this$0:Lgo/id/absenmobile/nganjukkab/HomeActivity;

    iget-object p1, p1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->shpStatus:Landroid/widget/RelativeLayout;

    iget-object p2, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity$3;->this$0:Lgo/id/absenmobile/nganjukkab/HomeActivity;

    const v0, 0x7f0700da

    invoke-static {p2, v0}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/RelativeLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V
    :try_end_a7
    .catch Ljava/io/IOException; {:try_start_85 .. :try_end_a7} :catch_ac
    .catch Lorg/json/JSONException; {:try_start_85 .. :try_end_a7} :catch_aa
    .catch Ljava/text/ParseException; {:try_start_85 .. :try_end_a7} :catch_a8

    goto :goto_b5

    :catch_a8
    move-exception p1

    goto :goto_ad

    :catch_aa
    move-exception p1

    goto :goto_ad

    :catch_ac
    move-exception p1

    .line 336
    :goto_ad
    iget-object p2, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity$3;->this$0:Lgo/id/absenmobile/nganjukkab/HomeActivity;

    invoke-virtual {p2}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->getTimeAgain()V

    .line 337
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_b5
    return-void
.end method
