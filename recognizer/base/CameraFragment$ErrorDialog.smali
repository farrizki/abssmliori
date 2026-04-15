# classes.dex

.class public Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment$ErrorDialog;
.super Landroidx/fragment/app/DialogFragment;
.source "CameraFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ErrorDialog"
.end annotation


# static fields
.field private static final ARG_MESSAGE:Ljava/lang/String; = "message"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 565
    invoke-direct {p0}, Landroidx/fragment/app/DialogFragment;-><init>()V

    return-void
.end method

.method static synthetic lambda$onCreateDialog$0(Landroid/app/Activity;Landroid/content/DialogInterface;I)V
    .registers 3

    .line 584
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void
.end method

.method public static newInstance(Ljava/lang/String;)Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment$ErrorDialog;
    .registers 4

    .line 569
    new-instance v0, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment$ErrorDialog;

    invoke-direct {v0}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment$ErrorDialog;-><init>()V

    .line 570
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const-string v2, "message"

    .line 571
    invoke-virtual {v1, v2, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 572
    invoke-virtual {v0, v1}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment$ErrorDialog;->setArguments(Landroid/os/Bundle;)V

    return-object v0
.end method


# virtual methods
.method public onCreateDialog(Landroid/os/Bundle;)Landroid/app/Dialog;
    .registers 5

    .line 579
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment$ErrorDialog;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    .line 580
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 581
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment$ErrorDialog;->getArguments()Landroid/os/Bundle;

    move-result-object v1

    const-string v2, "message"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment$ErrorDialog$$ExternalSyntheticLambda0;

    invoke-direct {v1, p1}, Lgo/id/absenmobile/nganjukkab/recognizer/base/CameraFragment$ErrorDialog$$ExternalSyntheticLambda0;-><init>(Landroid/app/Activity;)V

    const p1, 0x104000a

    .line 582
    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 585
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    return-object p1
.end method
