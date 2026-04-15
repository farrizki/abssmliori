# classes.dex

.class public Lgo/id/absenmobile/nganjukkab/mtcnn/Align;
.super Ljava/lang/Object;
.source "Align.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static face_align(Landroid/graphics/Bitmap;[Landroid/graphics/Point;)Landroid/graphics/Bitmap;
    .registers 9

    const/4 v0, 0x1

    .line 19
    aget-object v1, p1, v0

    iget v1, v1, Landroid/graphics/Point;->x:I

    const/4 v2, 0x0

    aget-object v3, p1, v2

    iget v3, v3, Landroid/graphics/Point;->x:I

    sub-int/2addr v1, v3

    int-to-float v1, v1

    .line 20
    aget-object v0, p1, v0

    iget v0, v0, Landroid/graphics/Point;->y:I

    aget-object p1, p1, v2

    iget p1, p1, Landroid/graphics/Point;->y:I

    sub-int/2addr v0, p1

    int-to-float p1, v0

    .line 23
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v0

    float-to-double v2, v0

    const-wide v4, 0x3e7ad7f29abcaf48L  # 1.0E-7

    cmpg-double v0, v2, v4

    if-gez v0, :cond_26

    const/4 p1, 0x0

    goto :goto_3a

    :cond_26
    div-float/2addr p1, v1

    float-to-double v0, p1

    .line 26
    invoke-static {v0, v1}, Ljava/lang/Math;->atan(D)D

    move-result-wide v0

    const-wide v2, 0x4066800000000000L  # 180.0

    mul-double v0, v0, v2

    const-wide v2, 0x400921fb54442d18L  # Math.PI

    div-double/2addr v0, v2

    double-to-float p1, v0

    .line 28
    :goto_3a
    new-instance v5, Landroid/graphics/Matrix;

    invoke-direct {v5}, Landroid/graphics/Matrix;-><init>()V

    neg-float p1, p1

    .line 29
    invoke-virtual {v5, p1}, Landroid/graphics/Matrix;->setRotate(F)V

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 30
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    const/4 v6, 0x1

    move-object v0, p0

    invoke-static/range {v0 .. v6}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method
