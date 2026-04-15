# classes.dex

.class Lgo/id/absenmobile/nganjukkab/UserActivity$4;
.super Ljava/lang/Object;
.source "UserActivity.java"

# interfaces
.implements Lretrofit2/Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgo/id/absenmobile/nganjukkab/UserActivity;->downloadKelengkapan()V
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
.field final synthetic this$0:Lgo/id/absenmobile/nganjukkab/UserActivity;

.field final synthetic val$image:Landroid/widget/ImageView;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 281
    const-class v0, Lgo/id/absenmobile/nganjukkab/UserActivity;

    return-void
.end method

.method constructor <init>(Lgo/id/absenmobile/nganjukkab/UserActivity;Landroid/widget/ImageView;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 281
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/UserActivity$4;->this$0:Lgo/id/absenmobile/nganjukkab/UserActivity;

    iput-object p2, p0, Lgo/id/absenmobile/nganjukkab/UserActivity$4;->val$image:Landroid/widget/ImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$onResponse$0(Landroid/content/DialogInterface;I)V
    .registers 2

    .line 320
    invoke-interface {p0}, Landroid/content/DialogInterface;->cancel()V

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

    .line 327
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/UserActivity$4;->this$0:Lgo/id/absenmobile/nganjukkab/UserActivity;

    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 328
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/UserActivity$4;->val$image:Landroid/widget/ImageView;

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

    const/4 v3, 0x0

    .line 287
    :try_start_9
    invoke-virtual {p2}, Lretrofit2/Response;->body()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lokhttp3/ResponseBody;

    invoke-virtual {p2}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object p2

    .line 288
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 289
    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_2c

    .line 290
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/UserActivity$4;->this$0:Lgo/id/absenmobile/nganjukkab/UserActivity;

    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 294
    :cond_2c
    invoke-virtual {v4, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_9e

    .line 295
    invoke-virtual {v4, v2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    .line 297
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/UserActivity$4;->this$0:Lgo/id/absenmobile/nganjukkab/UserActivity;

    invoke-virtual {v0}, Lgo/id/absenmobile/nganjukkab/UserActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, p1, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 298
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 299
    invoke-virtual {p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v2, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 300
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 302
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/UserActivity$4;->this$0:Lgo/id/absenmobile/nganjukkab/UserActivity;

    invoke-virtual {v0}, Lgo/id/absenmobile/nganjukkab/UserActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/UserActivity$4;->this$0:Lgo/id/absenmobile/nganjukkab/UserActivity;

    iget-object p1, p1, Lgo/id/absenmobile/nganjukkab/UserActivity;->pegawai_id:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 303
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 304
    invoke-virtual {p2, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, ""

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_79
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_79} :catch_9a
    .catch Lorg/json/JSONException; {:try_start_9 .. :try_end_79} :catch_98

    const-string v2, "dataset"

    if-nez v0, :cond_91

    :try_start_7d
    invoke-virtual {p2, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v4, "null"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_91

    .line 305
    invoke-virtual {p2, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, v2, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_94

    .line 307
    :cond_91
    invoke-interface {p1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 309
    :goto_94
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_97
    .catch Ljava/io/IOException; {:try_start_7d .. :try_end_97} :catch_9a
    .catch Lorg/json/JSONException; {:try_start_7d .. :try_end_97} :catch_98

    goto :goto_9e

    :catch_98
    move-exception p1

    goto :goto_9b

    :catch_9a
    move-exception p1

    .line 312
    :goto_9b
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 314
    :cond_9e
    :goto_9e
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/UserActivity$4;->val$image:Landroid/widget/ImageView;

    const p2, 0x7f07008b

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 315
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/UserActivity$4;->this$0:Lgo/id/absenmobile/nganjukkab/UserActivity;

    invoke-virtual {p1}, Lgo/id/absenmobile/nganjukkab/UserActivity;->getKelengkapanLocal()V

    .line 317
    new-instance p1, Landroidx/appcompat/app/AlertDialog$Builder;

    iget-object p2, p0, Lgo/id/absenmobile/nganjukkab/UserActivity$4;->this$0:Lgo/id/absenmobile/nganjukkab/UserActivity;

    invoke-direct {p1, p2}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string p2, "Download Matriks dan Status Verifikasi Wajah Berhasil"

    .line 318
    invoke-virtual {p1, p2}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p2

    .line 319
    invoke-virtual {p2, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setCancelable(Z)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p2

    sget-object v0, Lgo/id/absenmobile/nganjukkab/UserActivity$4$$ExternalSyntheticLambda0;->INSTANCE:Lgo/id/absenmobile/nganjukkab/UserActivity$4$$ExternalSyntheticLambda0;

    const-string v1, "OK"

    .line 320
    invoke-virtual {p2, v1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 321
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog$Builder;->create()Landroidx/appcompat/app/AlertDialog;

    move-result-object p1

    .line 322
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog;->show()V

    return-void
.end method
