# classes.dex

.class public final synthetic Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper;

.field public final synthetic f$1:Landroid/content/Intent;


# direct methods
.method public synthetic constructor <init>(Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper;Landroid/content/Intent;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper$$ExternalSyntheticLambda0;->f$0:Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper;

    iput-object p2, p0, Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper$$ExternalSyntheticLambda0;->f$1:Landroid/content/Intent;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper$$ExternalSyntheticLambda0;->f$0:Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper;

    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper$$ExternalSyntheticLambda0;->f$1:Landroid/content/Intent;

    invoke-virtual {v0, v1, p1, p2}, Lgo/id/absenmobile/nganjukkab/helpers/GlobalHelper;->lambda$canAccessAllPermission$1$go-id-absenmobile-nganjukkab-helpers-GlobalHelper(Landroid/content/Intent;Landroid/content/DialogInterface;I)V

    return-void
.end method
