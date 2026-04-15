# classes.dex

.class Lgo/id/absenmobile/nganjukkab/HomeActivity$1;
.super Ljava/lang/Object;
.source "HomeActivity.java"

# interfaces
.implements Lretrofit2/Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgo/id/absenmobile/nganjukkab/HomeActivity;->versiServer()V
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

    .line 189
    const-class v0, Lgo/id/absenmobile/nganjukkab/HomeActivity;

    return-void
.end method

.method constructor <init>(Lgo/id/absenmobile/nganjukkab/HomeActivity;)V
    .registers 2

    .line 189
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity$1;->this$0:Lgo/id/absenmobile/nganjukkab/HomeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public synthetic lambda$onResponse$0$go-id-absenmobile-nganjukkab-HomeActivity$1(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 208
    new-instance p1, Landroid/content/Intent;

    const-string p2, "android.intent.action.VIEW"

    invoke-direct {p1, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string p2, "https://play.google.com/store/apps/details?id=go.id.absenmobile.nganjukkab"

    .line 209
    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 210
    iget-object p2, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity$1;->this$0:Lgo/id/absenmobile/nganjukkab/HomeActivity;

    invoke-virtual {p2, p1}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public synthetic lambda$onResponse$1$go-id-absenmobile-nganjukkab-HomeActivity$1(Landroid/content/DialogInterface;)V
    .registers 3

    .line 215
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.intent.action.VIEW"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v0, "https://play.google.com/store/apps/details?id=go.id.absenmobile.nganjukkab"

    .line 216
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 217
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity$1;->this$0:Lgo/id/absenmobile/nganjukkab/HomeActivity;

    invoke-virtual {v0, p1}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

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

    return-void
.end method

.method public onResponse(Lretrofit2/Call;Lretrofit2/Response;)V
    .registers 4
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

    .line 195
    :try_start_0
    invoke-virtual {p2}, Lretrofit2/Response;->body()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lokhttp3/ResponseBody;

    invoke-virtual {p1}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object p1

    .line 196
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "version"

    .line 198
    invoke-virtual {p2, p1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p1

    .line 199
    iget-object p2, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity$1;->this$0:Lgo/id/absenmobile/nganjukkab/HomeActivity;

    iget-object p2, p2, Lgo/id/absenmobile/nganjukkab/HomeActivity;->currentVersion:Ljava/lang/String;

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    if-ge p2, p1, :cond_4f

    .line 200
    new-instance p1, Landroidx/appcompat/app/AlertDialog$Builder;

    iget-object p2, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity$1;->this$0:Lgo/id/absenmobile/nganjukkab/HomeActivity;

    invoke-direct {p1, p2}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string p2, "Aplikasi yang Anda gunakan tidak terupdate. Klik OK untuk mengupdate aplikasi"

    .line 203
    invoke-virtual {p1, p2}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    const-string p2, "OK"

    .line 206
    new-instance v0, Lgo/id/absenmobile/nganjukkab/HomeActivity$1$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lgo/id/absenmobile/nganjukkab/HomeActivity$1$$ExternalSyntheticLambda0;-><init>(Lgo/id/absenmobile/nganjukkab/HomeActivity$1;)V

    invoke-virtual {p1, p2, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 213
    new-instance p2, Lgo/id/absenmobile/nganjukkab/HomeActivity$1$$ExternalSyntheticLambda1;

    invoke-direct {p2, p0}, Lgo/id/absenmobile/nganjukkab/HomeActivity$1$$ExternalSyntheticLambda1;-><init>(Lgo/id/absenmobile/nganjukkab/HomeActivity$1;)V

    invoke-virtual {p1, p2}, Landroidx/appcompat/app/AlertDialog$Builder;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 221
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog$Builder;->create()Landroidx/appcompat/app/AlertDialog;

    move-result-object p1

    const/4 p2, 0x0

    .line 222
    invoke-virtual {p1, p2}, Landroidx/appcompat/app/AlertDialog;->setCancelable(Z)V

    .line 223
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog;->show()V
    :try_end_48
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_48} :catch_4b
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_48} :catch_49

    goto :goto_4f

    :catch_49
    move-exception p1

    goto :goto_4c

    :catch_4b
    move-exception p1

    .line 227
    :goto_4c
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_4f
    :goto_4f
    return-void
.end method
