# classes.dex

.class Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$4;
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

    .line 590
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$4;->this$0:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    .line 593
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$4;->this$0:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;

    invoke-static {p1}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->access$000(Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;)Landroid/app/Activity;

    move-result-object p1

    if-eqz p1, :cond_19

    .line 594
    new-instance p1, Landroid/content/Intent;

    const-string p2, "android.settings.APPLICATION_DEVELOPMENT_SETTINGS"

    invoke-direct {p1, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 595
    iget-object p2, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$4;->this$0:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;

    invoke-static {p2}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->access$000(Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;)Landroid/app/Activity;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    goto :goto_4a

    .line 596
    :cond_19
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$4;->this$0:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;

    invoke-static {p1}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->access$100(Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;)Z

    move-result p1

    if-nez p1, :cond_4a

    .line 597
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Need to launch an intent, but no activity is registered! Specify a valid activity when constructing "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 598
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " or register it explicitly with register()."

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 597
    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4a
    :goto_4a
    return-void
.end method
