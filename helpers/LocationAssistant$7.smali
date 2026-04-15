# classes.dex

.class Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$7;
.super Ljava/lang/Object;
.source "LocationAssistant.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 632
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$7;->this$0:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .line 635
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$7;->this$0:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;

    invoke-static {p1}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->access$000(Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;)Landroid/app/Activity;

    move-result-object p1

    if-eqz p1, :cond_30

    .line 636
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    const-string v0, "android.settings.APPLICATION_DETAILS_SETTINGS"

    .line 637
    invoke-virtual {p1, v0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 638
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$7;->this$0:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;

    invoke-static {v0}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->access$000(Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;)Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "package"

    invoke-static {v2, v0, v1}, Landroid/net/Uri;->fromParts(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 639
    invoke-virtual {p1, v0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 640
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$7;->this$0:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;

    invoke-static {v0}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->access$000(Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;)Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    goto :goto_61

    .line 641
    :cond_30
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$7;->this$0:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;

    invoke-static {p1}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->access$100(Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;)Z

    move-result p1

    if-nez p1, :cond_61

    .line 642
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Need to launch an intent, but no activity is registered! Specify a valid activity when constructing "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 643
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " or register it explicitly with register()."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 642
    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_61
    :goto_61
    return-void
.end method
