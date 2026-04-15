# classes.dex

.class Lgo/id/absenmobile/nganjukkab/HomeActivity$4;
.super Ljava/lang/Object;
.source "HomeActivity.java"

# interfaces
.implements Lretrofit2/Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgo/id/absenmobile/nganjukkab/HomeActivity;->downloadKelengkapan()V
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

.field final synthetic val$image:Landroid/widget/ImageView;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 387
    const-class v0, Lgo/id/absenmobile/nganjukkab/HomeActivity;

    return-void
.end method

.method constructor <init>(Lgo/id/absenmobile/nganjukkab/HomeActivity;Landroid/widget/ImageView;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 387
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity$4;->this$0:Lgo/id/absenmobile/nganjukkab/HomeActivity;

    iput-object p2, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity$4;->val$image:Landroid/widget/ImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Lretrofit2/Call;Ljava/lang/Throwable;)V
    .registers 4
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

    .line 429
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity$4;->this$0:Lgo/id/absenmobile/nganjukkab/HomeActivity;

    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 430
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity$4;->val$image:Landroid/widget/ImageView;

    const p2, 0x7f07008b

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void
.end method

.method public onResponse(Lretrofit2/Call;Lretrofit2/Response;)V
    .registers 8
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

    const-string p1, "nganjuk_absensi"

    const-string v0, "error"

    const-string v1, "backup_dataset"

    const-string v2, "pegawai"

    .line 393
    :try_start_8
    invoke-virtual {p2}, Lretrofit2/Response;->body()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lokhttp3/ResponseBody;

    invoke-virtual {p2}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object p2

    .line 394
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 395
    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p2

    const/4 v4, 0x0

    if-eqz p2, :cond_2c

    .line 396
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity$4;->this$0:Lgo/id/absenmobile/nganjukkab/HomeActivity;

    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 400
    :cond_2c
    invoke-virtual {v3, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_a3

    .line 401
    invoke-virtual {v3, v2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    .line 404
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity$4;->this$0:Lgo/id/absenmobile/nganjukkab/HomeActivity;

    invoke-virtual {v0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, p1, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 405
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 406
    invoke-virtual {p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 407
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 409
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity$4;->this$0:Lgo/id/absenmobile/nganjukkab/HomeActivity;

    invoke-virtual {v0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity$4;->this$0:Lgo/id/absenmobile/nganjukkab/HomeActivity;

    iget-object p1, p1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->pegawaiId:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 410
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 411
    invoke-virtual {p2, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, ""

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_79
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_79} :catch_9f
    .catch Lorg/json/JSONException; {:try_start_8 .. :try_end_79} :catch_9d

    const-string v2, "dataset"

    if-nez v0, :cond_91

    :try_start_7d
    invoke-virtual {p2, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "null"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_91

    .line 412
    invoke-virtual {p2, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, v2, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_94

    .line 414
    :cond_91
    invoke-interface {p1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 416
    :goto_94
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 418
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity$4;->this$0:Lgo/id/absenmobile/nganjukkab/HomeActivity;

    invoke-virtual {p1}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->getKelengkapanLocal()V
    :try_end_9c
    .catch Ljava/io/IOException; {:try_start_7d .. :try_end_9c} :catch_9f
    .catch Lorg/json/JSONException; {:try_start_7d .. :try_end_9c} :catch_9d

    goto :goto_a3

    :catch_9d
    move-exception p1

    goto :goto_a0

    :catch_9f
    move-exception p1

    .line 421
    :goto_a0
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 423
    :cond_a3
    :goto_a3
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity$4;->val$image:Landroid/widget/ImageView;

    const p2, 0x7f07008b

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 424
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity$4;->this$0:Lgo/id/absenmobile/nganjukkab/HomeActivity;

    invoke-virtual {p1}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->checkKelengkapan()V

    return-void
.end method
