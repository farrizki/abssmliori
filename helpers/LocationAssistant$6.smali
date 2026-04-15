# classes.dex

.class Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$6;
.super Ljava/lang/Object;
.source "LocationAssistant.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;


# direct methods
.method constructor <init>(Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;)V
    .registers 2

    .line 616
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$6;->this$0:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    .line 619
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$6;->this$0:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;

    invoke-static {p1}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->access$000(Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;)Landroid/app/Activity;

    move-result-object p1

    if-eqz p1, :cond_30

    .line 620
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    const-string p2, "android.settings.APPLICATION_DETAILS_SETTINGS"

    .line 621
    invoke-virtual {p1, p2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 622
    iget-object p2, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$6;->this$0:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;

    invoke-static {p2}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->access$000(Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;)Landroid/app/Activity;

    move-result-object p2

    invoke-virtual {p2}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    const-string v1, "package"

    invoke-static {v1, p2, v0}, Landroid/net/Uri;->fromParts(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    .line 623
    invoke-virtual {p1, p2}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 624
    iget-object p2, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$6;->this$0:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;

    invoke-static {p2}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->access$000(Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;)Landroid/app/Activity;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    goto :goto_61

    .line 625
    :cond_30
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$6;->this$0:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;

    invoke-static {p1}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->access$100(Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;)Z

    move-result p1

    if-nez p1, :cond_61

    .line 626
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Need to launch an intent, but no activity is registered! Specify a valid activity when constructing "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 627
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " or register it explicitly with register()."

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 626
    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_61
    :goto_61
    return-void
.end method
