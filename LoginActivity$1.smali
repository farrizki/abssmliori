# classes.dex

.class Lgo/id/absenmobile/nganjukkab/LoginActivity$1;
.super Ljava/lang/Object;
.source "LoginActivity.java"

# interfaces
.implements Lretrofit2/Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgo/id/absenmobile/nganjukkab/LoginActivity;->prosesLogin()V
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


# instance fields
.field final synthetic this$0:Lgo/id/absenmobile/nganjukkab/LoginActivity;

.field final synthetic val$password:Ljava/lang/String;

.field final synthetic val$username:Ljava/lang/String;


# direct methods
.method constructor <init>(Lgo/id/absenmobile/nganjukkab/LoginActivity;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 79
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/LoginActivity$1;->this$0:Lgo/id/absenmobile/nganjukkab/LoginActivity;

    iput-object p2, p0, Lgo/id/absenmobile/nganjukkab/LoginActivity$1;->val$username:Ljava/lang/String;

    iput-object p3, p0, Lgo/id/absenmobile/nganjukkab/LoginActivity$1;->val$password:Ljava/lang/String;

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

    .line 118
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/LoginActivity$1;->this$0:Lgo/id/absenmobile/nganjukkab/LoginActivity;

    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 119
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/LoginActivity$1;->this$0:Lgo/id/absenmobile/nganjukkab/LoginActivity;

    iget-object p1, p1, Lgo/id/absenmobile/nganjukkab/LoginActivity;->buttonLogin:Landroid/widget/Button;

    const-string p2, "Login"

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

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

    const-string p1, "error"

    const-string v0, "pegawai"

    .line 82
    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/LoginActivity$1;->this$0:Lgo/id/absenmobile/nganjukkab/LoginActivity;

    iget-object v1, v1, Lgo/id/absenmobile/nganjukkab/LoginActivity;->buttonLogin:Landroid/widget/Button;

    const-string v2, "Login"

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 83
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onResponse: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Lretrofit2/Response;->body()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "TAG"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 87
    :try_start_27
    invoke-virtual {p2}, Lretrofit2/Response;->body()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lokhttp3/ResponseBody;

    invoke-virtual {p2}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object p2

    .line 88
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 89
    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p2

    const/4 v2, 0x0

    if-eqz p2, :cond_4b

    .line 90
    iget-object p2, p0, Lgo/id/absenmobile/nganjukkab/LoginActivity$1;->this$0:Lgo/id/absenmobile/nganjukkab/LoginActivity;

    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 93
    :cond_4b
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_b7

    .line 94
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    .line 96
    iget-object p2, p0, Lgo/id/absenmobile/nganjukkab/LoginActivity$1;->this$0:Lgo/id/absenmobile/nganjukkab/LoginActivity;

    invoke-virtual {p2}, Lgo/id/absenmobile/nganjukkab/LoginActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    const-string v3, "nganjuk_absensi"

    invoke-virtual {p2, v3, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p2

    .line 97
    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    .line 98
    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string p1, "access_token"

    const-string v0, "token"

    .line 99
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, p1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 101
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/LoginActivity$1;->this$0:Lgo/id/absenmobile/nganjukkab/LoginActivity;

    iget-object p1, p1, Lgo/id/absenmobile/nganjukkab/LoginActivity;->checkSimpanLogin:Landroid/widget/CheckBox;

    invoke-virtual {p1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p1

    if-eqz p1, :cond_8f

    const-string p1, "save_username"

    .line 102
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/LoginActivity$1;->val$username:Ljava/lang/String;

    invoke-interface {p2, p1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string p1, "save_password"

    .line 103
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/LoginActivity$1;->val$password:Ljava/lang/String;

    invoke-interface {p2, p1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 106
    :cond_8f
    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 108
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/LoginActivity$1;->this$0:Lgo/id/absenmobile/nganjukkab/LoginActivity;

    const-string p2, "Login berhasil"

    invoke-static {p1, p2, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 109
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/LoginActivity$1;->this$0:Lgo/id/absenmobile/nganjukkab/LoginActivity;

    new-instance p2, Landroid/content/Intent;

    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/LoginActivity$1;->this$0:Lgo/id/absenmobile/nganjukkab/LoginActivity;

    const-class v1, Lgo/id/absenmobile/nganjukkab/HomeActivity;

    invoke-direct {p2, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p1, p2}, Lgo/id/absenmobile/nganjukkab/LoginActivity;->startActivity(Landroid/content/Intent;)V

    .line 110
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/LoginActivity$1;->this$0:Lgo/id/absenmobile/nganjukkab/LoginActivity;

    invoke-virtual {p1}, Lgo/id/absenmobile/nganjukkab/LoginActivity;->finish()V
    :try_end_b0
    .catch Ljava/io/IOException; {:try_start_27 .. :try_end_b0} :catch_b3
    .catch Lorg/json/JSONException; {:try_start_27 .. :try_end_b0} :catch_b1

    goto :goto_b7

    :catch_b1
    move-exception p1

    goto :goto_b4

    :catch_b3
    move-exception p1

    .line 113
    :goto_b4
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_b7
    :goto_b7
    return-void
.end method
