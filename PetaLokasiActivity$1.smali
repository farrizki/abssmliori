# classes.dex

.class Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity$1;
.super Ljava/lang/Object;
.source "PetaLokasiActivity.java"

# interfaces
.implements Lretrofit2/Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->simpanAbsen()V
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
.field final synthetic this$0:Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 410
    const-class v0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;

    return-void
.end method

.method constructor <init>(Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;)V
    .registers 2

    .line 410
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity$1;->this$0:Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public synthetic lambda$onResponse$0$go-id-absenmobile-nganjukkab-PetaLokasiActivity$1(Landroid/content/DialogInterface;I)V
    .registers 4

    .line 474
    invoke-interface {p1}, Landroid/content/DialogInterface;->cancel()V

    .line 475
    new-instance p1, Landroid/content/Intent;

    iget-object p2, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity$1;->this$0:Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;

    const-class v0, Lgo/id/absenmobile/nganjukkab/HomeActivity;

    invoke-direct {p1, p2, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 p2, 0x4000000

    .line 476
    invoke-virtual {p1, p2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 477
    iget-object p2, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity$1;->this$0:Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;

    invoke-virtual {p2, p1}, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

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

    .line 489
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity$1;->this$0:Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;

    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public onResponse(Lretrofit2/Call;Lretrofit2/Response;)V
    .registers 15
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

    const-string p1, "log_sebelumnya"

    const-string v0, "[]"

    const-string v1, "log_attendance"

    const-string v2, "log"

    const-string v3, "error"

    .line 416
    :try_start_a
    invoke-virtual {p2}, Lretrofit2/Response;->body()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lokhttp3/ResponseBody;

    invoke-virtual {p2}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object p2

    .line 417
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 418
    invoke-virtual {v4, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p2

    const/4 v5, 0x0

    if-eqz p2, :cond_2e

    .line 419
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity$1;->this$0:Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;

    invoke-virtual {v4, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 422
    :cond_2e
    invoke-virtual {v4, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_14f

    .line 423
    invoke-virtual {v4, v2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    .line 425
    iget-object v2, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity$1;->this$0:Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;

    invoke-virtual {v2}, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "nganjuk_absensi"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity$1;->this$0:Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;

    iget-object v6, v6, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->pegawai_id:Ljava/lang/String;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 426
    invoke-interface {v2, v1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 427
    new-instance v6, Lorg/json/JSONArray;

    invoke-direct {v6, v3}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 429
    invoke-virtual {v4, p1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 430
    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_68
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_68} :catch_14b
    .catch Lorg/json/JSONException; {:try_start_a .. :try_end_68} :catch_149

    const-string v3, "tanggal"

    const/4 v7, 0x1

    if-nez v0, :cond_ab

    .line 431
    :try_start_6d
    invoke-virtual {v4, p1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    .line 432
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-lez v0, :cond_ab

    const/4 v0, 0x0

    .line 433
    :goto_78
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v0, v4, :cond_ab

    .line 434
    invoke-virtual {p1, v0}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    const/4 v8, 0x0

    const/4 v9, 0x0

    .line 436
    :goto_84
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v10

    if-ge v8, v10, :cond_a3

    .line 437
    invoke-virtual {v6, v8}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v10

    .line 438
    invoke-virtual {v4, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_a0

    .line 440
    invoke-virtual {v6, v8, v4}, Lorg/json/JSONArray;->put(ILjava/lang/Object;)Lorg/json/JSONArray;

    const/4 v9, 0x1

    :cond_a0
    add-int/lit8 v8, v8, 0x1

    goto :goto_84

    :cond_a3
    if-nez v9, :cond_a8

    .line 443
    invoke-virtual {v6, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    :cond_a8
    add-int/lit8 v0, v0, 0x1

    goto :goto_78

    .line 449
    :cond_ab
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result p1

    if-lez p1, :cond_d2

    const/4 p1, 0x0

    const/4 v0, 0x0

    .line 450
    :goto_b3
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge p1, v4, :cond_d3

    .line 451
    invoke-virtual {v6, p1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    .line 452
    invoke-virtual {v4, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iget-object v8, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity$1;->this$0:Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;

    iget-object v8, v8, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->tanggal:Ljava/lang/String;

    invoke-virtual {v4, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_cf

    .line 454
    invoke-virtual {v6, p1, p2}, Lorg/json/JSONArray;->put(ILjava/lang/Object;)Lorg/json/JSONArray;

    const/4 v0, 0x1

    :cond_cf
    add-int/lit8 p1, p1, 0x1

    goto :goto_b3

    :cond_d2
    const/4 v0, 0x0

    :cond_d3
    if-nez v0, :cond_d8

    .line 458
    invoke-virtual {v6, p2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 460
    :cond_d8
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 461
    invoke-virtual {v6}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, v1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 462
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 464
    new-instance p1, Landroidx/appcompat/app/AlertDialog$Builder;

    iget-object p2, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity$1;->this$0:Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;

    invoke-direct {p1, p2}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string p2, ""

    .line 467
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity$1;->this$0:Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;

    iget-object v0, v0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->kode:Ljava/lang/String;

    const-string v1, "D"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_fd

    const-string p2, "Datang"

    .line 468
    :cond_fd
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity$1;->this$0:Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;

    iget-object v0, v0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->kode:Ljava/lang/String;

    const-string v1, "P"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10b

    const-string p2, "Pulang"

    .line 469
    :cond_10b
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity$1;->this$0:Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;

    iget-object v0, v0, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;->kode:Ljava/lang/String;

    const-string v1, "A"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_119

    const-string p2, "Apel"

    .line 471
    :cond_119
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Absensi "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " Berhasil"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p2

    .line 472
    invoke-virtual {p2, v5}, Landroidx/appcompat/app/AlertDialog$Builder;->setCancelable(Z)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p2

    const-string v0, "OK"

    new-instance v1, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity$1$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity$1$$ExternalSyntheticLambda0;-><init>(Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity$1;)V

    .line 473
    invoke-virtual {p2, v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 479
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog$Builder;->create()Landroidx/appcompat/app/AlertDialog;

    move-result-object p1

    .line 480
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog;->show()V
    :try_end_148
    .catch Ljava/io/IOException; {:try_start_6d .. :try_end_148} :catch_14b
    .catch Lorg/json/JSONException; {:try_start_6d .. :try_end_148} :catch_149

    goto :goto_14f

    :catch_149
    move-exception p1

    goto :goto_14c

    :catch_14b
    move-exception p1

    .line 483
    :goto_14c
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_14f
    :goto_14f
    return-void
.end method
