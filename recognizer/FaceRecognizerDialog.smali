# classes.dex

.class public Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerDialog;
.super Landroidx/fragment/app/DialogFragment;
.source "FaceRecognizerDialog.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 16
    invoke-direct {p0}, Landroidx/fragment/app/DialogFragment;-><init>()V

    return-void
.end method


# virtual methods
.method public getTheme()I
    .registers 2

    const v0, 0x7f1100e8

    return v0
.end method

.method public synthetic lambda$onViewCreated$0$go-id-absenmobile-nganjukkab-recognizer-FaceRecognizerDialog(Landroid/view/View;)V
    .registers 2

    .line 33
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerDialog;->dismiss()V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .registers 5

    const p3, 0x7f0b003f

    const/4 v0, 0x0

    .line 22
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .registers 3

    .line 32
    invoke-super {p0, p1, p2}, Landroidx/fragment/app/DialogFragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    const p2, 0x7f080066

    .line 33
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance p2, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerDialog$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerDialog$$ExternalSyntheticLambda0;-><init>(Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerDialog;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
