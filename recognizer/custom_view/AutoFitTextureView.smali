# classes.dex

.class public Lgo/id/absenmobile/nganjukkab/recognizer/custom_view/AutoFitTextureView;
.super Landroid/view/TextureView;
.source "AutoFitTextureView.java"


# instance fields
.field private ratioHeight:I

.field private ratioWidth:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    const/4 v0, 0x0

    .line 15
    invoke-direct {p0, p1, v0}, Lgo/id/absenmobile/nganjukkab/recognizer/custom_view/AutoFitTextureView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    const/4 v0, 0x0

    .line 19
    invoke-direct {p0, p1, p2, v0}, Lgo/id/absenmobile/nganjukkab/recognizer/custom_view/AutoFitTextureView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    .line 23
    invoke-direct {p0, p1, p2, p3}, Landroid/view/TextureView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x0

    .line 11
    iput p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/custom_view/AutoFitTextureView;->ratioWidth:I

    .line 12
    iput p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/custom_view/AutoFitTextureView;->ratioHeight:I

    return-void
.end method


# virtual methods
.method protected onMeasure(II)V
    .registers 6

    .line 45
    invoke-super {p0, p1, p2}, Landroid/view/TextureView;->onMeasure(II)V

    .line 46
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    .line 47
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    .line 48
    iget v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/custom_view/AutoFitTextureView;->ratioWidth:I

    if-eqz v0, :cond_27

    iget v1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/custom_view/AutoFitTextureView;->ratioHeight:I

    if-nez v1, :cond_14

    goto :goto_27

    :cond_14
    mul-int v2, p2, v0

    .line 51
    div-int/2addr v2, v1

    if-ge p1, v2, :cond_20

    mul-int v1, v1, p1

    .line 52
    div-int/2addr v1, v0

    invoke-virtual {p0, p1, v1}, Lgo/id/absenmobile/nganjukkab/recognizer/custom_view/AutoFitTextureView;->setMeasuredDimension(II)V

    goto :goto_2a

    :cond_20
    mul-int v0, v0, p2

    .line 54
    div-int/2addr v0, v1

    invoke-virtual {p0, v0, p2}, Lgo/id/absenmobile/nganjukkab/recognizer/custom_view/AutoFitTextureView;->setMeasuredDimension(II)V

    goto :goto_2a

    .line 49
    :cond_27
    :goto_27
    invoke-virtual {p0, p1, p2}, Lgo/id/absenmobile/nganjukkab/recognizer/custom_view/AutoFitTextureView;->setMeasuredDimension(II)V

    :goto_2a
    return-void
.end method

.method public setAspectRatio(II)V
    .registers 3

    if-ltz p1, :cond_c

    if-ltz p2, :cond_c

    .line 38
    iput p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/custom_view/AutoFitTextureView;->ratioWidth:I

    .line 39
    iput p2, p0, Lgo/id/absenmobile/nganjukkab/recognizer/custom_view/AutoFitTextureView;->ratioHeight:I

    .line 40
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/custom_view/AutoFitTextureView;->requestLayout()V

    return-void

    .line 36
    :cond_c
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Size cannot be negative."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
