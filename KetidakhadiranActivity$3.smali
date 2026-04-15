# classes.dex

.class Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity$3;
.super Ljava/lang/Object;
.source "KetidakhadiranActivity.java"

# interfaces
.implements Lretrofit2/Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->simpanAbsen()V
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

    .line 629
    const-class v0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;

    return-void
.end method

.method constructor <init>(Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;)V
    .registers 2

    .line 629
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity$3;->this$0:Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public synthetic lambda$onResponse$0$go-id-absenmobile-nganjukkab-KetidakhadiranActivity$3(Landroid/content/DialogInterface;I)V
    .registers 4

    .line 669
    invoke-interface {p1}, Landroid/content/DialogInterface;->cancel()V

    .line 670
    new-instance p1, Landroid/content/Intent;

    iget-object p2, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity$3;->this$0:Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;

    const-class v0, Lgo/id/absenmobile/nganjukkab/HomeActivity;

    invoke-direct {p1, p2, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 p2, 0x4000000

    .line 671
    invoke-virtual {p1, p2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 672
    iget-object p2, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity$3;->this$0:Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;

    invoke-virtual {p2, p1}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->startActivity(Landroid/content/Intent;)V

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

    .line 686
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity$3;->this$0:Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;

    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 687
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity$3;->this$0:Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;

    iget-object p1, p1, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->buttonSimpan:Landroid/widget/TextView;

    const-string p2, "SIMPAN"

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 688
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity$3;->this$0:Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;

    iget-object p1, p1, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->buttonSimpan:Landroid/widget/TextView;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setEnabled(Z)V

    return-void
.end method

.method public onResponse(Lretrofit2/Call;Lretrofit2/Response;)V
    .registers 9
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

    const-string p1, "log_attendance"

    const-string v0, "log"

    const-string v1, "error"

    .line 636
    :try_start_6
    invoke-virtual {p2}, Lretrofit2/Response;->body()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lokhttp3/ResponseBody;

    invoke-virtual {p2}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object p2

    .line 637
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 638
    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p2

    const/4 v3, 0x0

    if-eqz p2, :cond_2a

    .line 639
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity$3;->this$0:Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;

    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 642
    :cond_2a
    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_d4

    .line 643
    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    .line 645
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity$3;->this$0:Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;

    invoke-virtual {v0}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "nganjuk_absensi"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity$3;->this$0:Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;

    iget-object v2, v2, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->pegawai_id:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const/4 v1, 0x0

    .line 646
    invoke-interface {v0, p1, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 647
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    .line 648
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-lez v4, :cond_89

    .line 649
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2, v1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 650
    :goto_69
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v1, v4, :cond_8c

    .line 651
    invoke-virtual {v2, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    const-string v5, "tanggal"

    .line 652
    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity$3;->this$0:Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;

    iget-object v5, v5, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->dateString:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_86

    .line 653
    invoke-virtual {v2, v1, p2}, Lorg/json/JSONArray;->put(ILjava/lang/Object;)Lorg/json/JSONArray;

    :cond_86
    add-int/lit8 v1, v1, 0x1

    goto :goto_69

    .line 657
    :cond_89
    invoke-virtual {v2, p2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 660
    :cond_8c
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    .line 661
    invoke-virtual {v2}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, p1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 662
    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 664
    new-instance p1, Landroidx/appcompat/app/AlertDialog$Builder;

    iget-object p2, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity$3;->this$0:Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;

    invoke-direct {p1, p2}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 666
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Ketidakhadiran "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity$3;->this$0:Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;

    iget-object v0, v0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->kode:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " Berhasil"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p2

    .line 667
    invoke-virtual {p2, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setCancelable(Z)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p2

    const-string v0, "OK"

    new-instance v1, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity$3$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity$3$$ExternalSyntheticLambda0;-><init>(Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity$3;)V

    .line 668
    invoke-virtual {p2, v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 674
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog$Builder;->create()Landroidx/appcompat/app/AlertDialog;

    move-result-object p1

    .line 675
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog;->show()V

    .line 677
    :cond_d4
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity$3;->this$0:Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;

    iget-object p1, p1, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->buttonSimpan:Landroid/widget/TextView;

    const-string p2, "SIMPAN"

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 678
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity$3;->this$0:Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;

    iget-object p1, p1, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;->buttonSimpan:Landroid/widget/TextView;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setEnabled(Z)V
    :try_end_e5
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_e5} :catch_e8
    .catch Lorg/json/JSONException; {:try_start_6 .. :try_end_e5} :catch_e6

    goto :goto_ec

    :catch_e6
    move-exception p1

    goto :goto_e9

    :catch_e8
    move-exception p1

    .line 680
    :goto_e9
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_ec
    return-void
.end method
