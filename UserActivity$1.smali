# classes.dex

.class Lgo/id/absenmobile/nganjukkab/UserActivity$1;
.super Ljava/lang/Object;
.source "UserActivity.java"

# interfaces
.implements Lretrofit2/Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgo/id/absenmobile/nganjukkab/UserActivity;->logout()V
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
.field final synthetic this$0:Lgo/id/absenmobile/nganjukkab/UserActivity;


# direct methods
.method constructor <init>(Lgo/id/absenmobile/nganjukkab/UserActivity;)V
    .registers 2

    .line 137
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/UserActivity$1;->this$0:Lgo/id/absenmobile/nganjukkab/UserActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Lretrofit2/Call;Ljava/lang/Throwable;)V
    .registers 5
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

    .line 147
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/UserActivity$1;->this$0:Lgo/id/absenmobile/nganjukkab/UserActivity;

    invoke-virtual {p1}, Lgo/id/absenmobile/nganjukkab/UserActivity;->hapus_session()V

    .line 148
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/UserActivity$1;->this$0:Lgo/id/absenmobile/nganjukkab/UserActivity;

    invoke-virtual {p1}, Lgo/id/absenmobile/nganjukkab/UserActivity;->finish()V

    .line 149
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/UserActivity$1;->this$0:Lgo/id/absenmobile/nganjukkab/UserActivity;

    new-instance p2, Landroid/content/Intent;

    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/UserActivity$1;->this$0:Lgo/id/absenmobile/nganjukkab/UserActivity;

    const-class v1, Lgo/id/absenmobile/nganjukkab/LoginActivity;

    invoke-direct {p2, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p1, p2}, Lgo/id/absenmobile/nganjukkab/UserActivity;->startActivity(Landroid/content/Intent;)V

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

    .line 140
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/UserActivity$1;->this$0:Lgo/id/absenmobile/nganjukkab/UserActivity;

    invoke-virtual {p1}, Lgo/id/absenmobile/nganjukkab/UserActivity;->hapus_session()V

    .line 141
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/UserActivity$1;->this$0:Lgo/id/absenmobile/nganjukkab/UserActivity;

    invoke-virtual {p1}, Lgo/id/absenmobile/nganjukkab/UserActivity;->finish()V

    .line 142
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/UserActivity$1;->this$0:Lgo/id/absenmobile/nganjukkab/UserActivity;

    new-instance p2, Landroid/content/Intent;

    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/UserActivity$1;->this$0:Lgo/id/absenmobile/nganjukkab/UserActivity;

    const-class v1, Lgo/id/absenmobile/nganjukkab/LoginActivity;

    invoke-direct {p2, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p1, p2}, Lgo/id/absenmobile/nganjukkab/UserActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
