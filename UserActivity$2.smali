# classes.dex

.class Lgo/id/absenmobile/nganjukkab/UserActivity$2;
.super Ljava/lang/Object;
.source "UserActivity.java"

# interfaces
.implements Lretrofit2/Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgo/id/absenmobile/nganjukkab/UserActivity;->simpan_password()V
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


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 201
    const-class v0, Lgo/id/absenmobile/nganjukkab/UserActivity;

    return-void
.end method

.method constructor <init>(Lgo/id/absenmobile/nganjukkab/UserActivity;)V
    .registers 2

    .line 201
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/UserActivity$2;->this$0:Lgo/id/absenmobile/nganjukkab/UserActivity;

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

    .line 224
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/UserActivity$2;->this$0:Lgo/id/absenmobile/nganjukkab/UserActivity;

    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 225
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/UserActivity$2;->this$0:Lgo/id/absenmobile/nganjukkab/UserActivity;

    iget-object p1, p1, Lgo/id/absenmobile/nganjukkab/UserActivity;->buttonSimpan:Landroid/widget/Button;

    const-string p2, "Simpan"

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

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

    const-string p1, "success"

    const-string v0, "error"

    .line 204
    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/UserActivity$2;->this$0:Lgo/id/absenmobile/nganjukkab/UserActivity;

    iget-object v1, v1, Lgo/id/absenmobile/nganjukkab/UserActivity;->buttonSimpan:Landroid/widget/Button;

    const-string v2, "Simpan"

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 209
    :try_start_d
    invoke-virtual {p2}, Lretrofit2/Response;->body()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lokhttp3/ResponseBody;

    invoke-virtual {p2}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object p2

    .line 210
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 211
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p2

    const/4 v2, 0x0

    if-eqz p2, :cond_31

    .line 212
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/UserActivity$2;->this$0:Lgo/id/absenmobile/nganjukkab/UserActivity;

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 215
    :cond_31
    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_4b

    .line 216
    iget-object p2, p0, Lgo/id/absenmobile/nganjukkab/UserActivity$2;->this$0:Lgo/id/absenmobile/nganjukkab/UserActivity;

    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_44
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_44} :catch_47
    .catch Lorg/json/JSONException; {:try_start_d .. :try_end_44} :catch_45

    goto :goto_4b

    :catch_45
    move-exception p1

    goto :goto_48

    :catch_47
    move-exception p1

    .line 219
    :goto_48
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_4b
    :goto_4b
    return-void
.end method
