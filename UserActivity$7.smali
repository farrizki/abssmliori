# classes.dex

.class Lgo/id/absenmobile/nganjukkab/UserActivity$7;
.super Ljava/lang/Object;
.source "UserActivity.java"

# interfaces
.implements Lretrofit2/Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgo/id/absenmobile/nganjukkab/UserActivity;->downloadRiwayat()V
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

    .line 477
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

    .line 477
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/UserActivity$7;->this$0:Lgo/id/absenmobile/nganjukkab/UserActivity;

    iput-object p2, p0, Lgo/id/absenmobile/nganjukkab/UserActivity$7;->val$image:Landroid/widget/ImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$onResponse$0(Landroid/content/DialogInterface;I)V
    .registers 2

    .line 508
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

    .line 515
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/UserActivity$7;->this$0:Lgo/id/absenmobile/nganjukkab/UserActivity;

    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 516
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/UserActivity$7;->val$image:Landroid/widget/ImageView;

    const p2, 0x7f07008b

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void
.end method

.method public onResponse(Lretrofit2/Call;Lretrofit2/Response;)V
    .registers 7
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

    const-string p1, "log_baru"

    const-string v0, "error"

    const/4 v1, 0x0

    .line 483
    :try_start_5
    invoke-virtual {p2}, Lretrofit2/Response;->body()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lokhttp3/ResponseBody;

    invoke-virtual {p2}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object p2

    .line 484
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 485
    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_28

    .line 486
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/UserActivity$7;->this$0:Lgo/id/absenmobile/nganjukkab/UserActivity;

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 490
    :cond_28
    iget-object p2, p0, Lgo/id/absenmobile/nganjukkab/UserActivity$7;->this$0:Lgo/id/absenmobile/nganjukkab/UserActivity;

    invoke-virtual {p2}, Lgo/id/absenmobile/nganjukkab/UserActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "nganjuk_absensi"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lgo/id/absenmobile/nganjukkab/UserActivity$7;->this$0:Lgo/id/absenmobile/nganjukkab/UserActivity;

    iget-object v3, v3, Lgo/id/absenmobile/nganjukkab/UserActivity;->pegawai_id:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p2

    .line 491
    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    .line 493
    invoke-virtual {v2, p1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5e

    .line 494
    invoke-virtual {v2, p1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    const-string v0, "log_attendance"

    .line 495
    invoke-virtual {p1}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 498
    :cond_5e
    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_61
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_61} :catch_64
    .catch Lorg/json/JSONException; {:try_start_5 .. :try_end_61} :catch_62

    goto :goto_68

    :catch_62
    move-exception p1

    goto :goto_65

    :catch_64
    move-exception p1

    .line 501
    :goto_65
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 503
    :goto_68
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/UserActivity$7;->val$image:Landroid/widget/ImageView;

    const p2, 0x7f07008b

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 505
    new-instance p1, Landroidx/appcompat/app/AlertDialog$Builder;

    iget-object p2, p0, Lgo/id/absenmobile/nganjukkab/UserActivity$7;->this$0:Lgo/id/absenmobile/nganjukkab/UserActivity;

    invoke-direct {p1, p2}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string p2, "Download Riwayat Kehadiran Berhasil"

    .line 506
    invoke-virtual {p1, p2}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p2

    .line 507
    invoke-virtual {p2, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setCancelable(Z)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p2

    sget-object v0, Lgo/id/absenmobile/nganjukkab/UserActivity$7$$ExternalSyntheticLambda0;->INSTANCE:Lgo/id/absenmobile/nganjukkab/UserActivity$7$$ExternalSyntheticLambda0;

    const-string v1, "OK"

    .line 508
    invoke-virtual {p2, v1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 509
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog$Builder;->create()Landroidx/appcompat/app/AlertDialog;

    move-result-object p1

    .line 510
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog;->show()V

    return-void
.end method
