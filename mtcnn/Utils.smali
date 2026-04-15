# classes.dex

.class public Lgo/id/absenmobile/nganjukkab/mtcnn/Utils;
.super Ljava/lang/Object;
.source "Utils.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static boxes2rects(Ljava/util/Vector;)[Landroid/graphics/Rect;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Vector<",
            "Lgo/id/absenmobile/nganjukkab/mtcnn/Box;",
            ">;)[",
            "Landroid/graphics/Rect;"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 93
    :goto_3
    invoke-virtual {p0}, Ljava/util/Vector;->size()I

    move-result v3

    if-ge v1, v3, :cond_18

    invoke-virtual {p0, v1}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;

    iget-boolean v3, v3, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->deleted:Z

    if-nez v3, :cond_15

    add-int/lit8 v2, v2, 0x1

    :cond_15
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 94
    :cond_18
    new-array v1, v2, [Landroid/graphics/Rect;

    const/4 v2, 0x0

    .line 96
    :goto_1b
    invoke-virtual {p0}, Ljava/util/Vector;->size()I

    move-result v3

    if-ge v0, v3, :cond_3d

    .line 97
    invoke-virtual {p0, v0}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;

    iget-boolean v3, v3, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->deleted:Z

    if-nez v3, :cond_3a

    add-int/lit8 v3, v2, 0x1

    .line 98
    invoke-virtual {p0, v0}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;

    invoke-virtual {v4}, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->transform2Rect()Landroid/graphics/Rect;

    move-result-object v4

    aput-object v4, v1, v2

    move v2, v3

    :cond_3a
    add-int/lit8 v0, v0, 0x1

    goto :goto_1b

    :cond_3d
    return-object v1
.end method

.method public static copyBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .registers 3

    .line 24
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static crop(Landroid/graphics/Bitmap;Landroid/graphics/Rect;)Landroid/graphics/Bitmap;
    .registers 6

    .line 111
    iget v0, p1, Landroid/graphics/Rect;->left:I

    iget v1, p1, Landroid/graphics/Rect;->top:I

    iget v2, p1, Landroid/graphics/Rect;->right:I

    iget v3, p1, Landroid/graphics/Rect;->left:I

    sub-int/2addr v2, v3

    iget v3, p1, Landroid/graphics/Rect;->bottom:I

    iget p1, p1, Landroid/graphics/Rect;->top:I

    sub-int/2addr v3, p1

    invoke-static {p0, v0, v1, v2, v3}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static drawBox(Landroid/graphics/Bitmap;Lgo/id/absenmobile/nganjukkab/mtcnn/Box;I)V
    .registers 4

    .line 53
    invoke-virtual {p1}, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->transform2Rect()Landroid/graphics/Rect;

    move-result-object v0

    invoke-static {p0, v0, p2}, Lgo/id/absenmobile/nganjukkab/mtcnn/Utils;->drawRect(Landroid/graphics/Bitmap;Landroid/graphics/Rect;I)V

    .line 54
    iget-object p1, p1, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->landmark:[Landroid/graphics/Point;

    invoke-static {p0, p1, p2}, Lgo/id/absenmobile/nganjukkab/mtcnn/Utils;->drawPoints(Landroid/graphics/Bitmap;[Landroid/graphics/Point;I)V

    return-void
.end method

.method public static drawPoints(Landroid/graphics/Bitmap;[Landroid/graphics/Point;I)V
    .registers 9

    const/4 v0, 0x0

    .line 45
    :goto_1
    array-length v1, p1

    if-ge v0, v1, :cond_1f

    .line 46
    aget-object v1, p1, v0

    iget v1, v1, Landroid/graphics/Point;->x:I

    .line 47
    aget-object v2, p1, v0

    iget v2, v2, Landroid/graphics/Point;->y:I

    .line 49
    new-instance v3, Landroid/graphics/Rect;

    add-int/lit8 v4, v1, -0x1

    add-int/lit8 v5, v2, -0x1

    add-int/lit8 v1, v1, 0x1

    add-int/lit8 v2, v2, 0x1

    invoke-direct {v3, v4, v5, v1, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-static {p0, v3, p2}, Lgo/id/absenmobile/nganjukkab/mtcnn/Utils;->drawRect(Landroid/graphics/Bitmap;Landroid/graphics/Rect;I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1f
    return-void
.end method

.method public static drawRect(Landroid/graphics/Bitmap;Landroid/graphics/Rect;I)V
    .registers 6

    .line 29
    :try_start_0
    new-instance v0, Landroid/graphics/Canvas;

    invoke-direct {v0, p0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 30
    new-instance p0, Landroid/graphics/Paint;

    invoke-direct {p0}, Landroid/graphics/Paint;-><init>()V

    const/16 v1, 0xff

    const/4 v2, 0x0

    .line 34
    invoke-static {v1, v2, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {p0, v1}, Landroid/graphics/Paint;->setColor(I)V

    int-to-float p2, p2

    .line 35
    invoke-virtual {p0, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 36
    sget-object p2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p0, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 37
    invoke-virtual {v0, p1, p0}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V
    :try_end_20
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_20} :catch_21

    goto :goto_38

    :catch_21
    move-exception p0

    .line 40
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "[*] error"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "Utils"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_38
    return-void
.end method

.method public static expand([F[[F)V
    .registers 8

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 70
    :goto_3
    array-length v3, p1

    if-ge v1, v3, :cond_1b

    const/4 v3, 0x0

    .line 71
    :goto_7
    aget-object v4, p1, v0

    array-length v4, v4

    if-ge v3, v4, :cond_18

    .line 72
    aget-object v4, p1, v1

    add-int/lit8 v5, v2, 0x1

    aget v2, p0, v2

    aput v2, v4, v3

    add-int/lit8 v3, v3, 0x1

    move v2, v5

    goto :goto_7

    :cond_18
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_1b
    return-void
.end method

.method public static expand([F[[[F)V
    .registers 9

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 77
    :goto_3
    array-length v3, p1

    if-ge v1, v3, :cond_28

    const/4 v3, 0x0

    .line 78
    :goto_7
    aget-object v4, p1, v0

    array-length v4, v4

    if-ge v3, v4, :cond_25

    const/4 v4, 0x0

    .line 79
    :goto_d
    aget-object v5, p1, v0

    aget-object v5, v5, v0

    array-length v5, v5

    if-ge v4, v5, :cond_22

    .line 80
    aget-object v5, p1, v1

    aget-object v5, v5, v3

    add-int/lit8 v6, v2, 0x1

    aget v2, p0, v2

    aput v2, v5, v4

    add-int/lit8 v4, v4, 0x1

    move v2, v6

    goto :goto_d

    :cond_22
    add-int/lit8 v3, v3, 0x1

    goto :goto_7

    :cond_25
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_28
    return-void
.end method

.method public static expandProb([F[[F)V
    .registers 8

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 86
    :goto_3
    array-length v3, p1

    if-ge v1, v3, :cond_1f

    const/4 v3, 0x0

    .line 87
    :goto_7
    aget-object v4, p1, v0

    array-length v4, v4

    if-ge v3, v4, :cond_1c

    .line 88
    aget-object v4, p1, v1

    add-int/lit8 v5, v2, 0x1

    mul-int/lit8 v2, v2, 0x2

    add-int/lit8 v2, v2, 0x1

    aget v2, p0, v2

    aput v2, v4, v3

    add-int/lit8 v3, v3, 0x1

    move v2, v5

    goto :goto_7

    :cond_1c
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_1f
    return-void
.end method

.method public static flip_diag([FIII)V
    .registers 11

    mul-int v0, p2, p1

    mul-int v0, v0, p3

    .line 59
    new-array v1, v0, [F

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_8
    if-ge v3, v0, :cond_11

    .line 60
    aget v4, p0, v3

    aput v4, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_8

    :cond_11
    const/4 v0, 0x0

    :goto_12
    if-ge v0, p1, :cond_33

    const/4 v3, 0x0

    :goto_15
    if-ge v3, p2, :cond_30

    const/4 v4, 0x0

    :goto_18
    if-ge v4, p3, :cond_2d

    mul-int v5, v3, p1

    add-int/2addr v5, v0

    mul-int v5, v5, p3

    add-int/2addr v5, v4

    mul-int v6, v0, p2

    add-int/2addr v6, v3

    mul-int v6, v6, p3

    add-int/2addr v6, v4

    .line 64
    aget v6, v1, v6

    aput v6, p0, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_18

    :cond_2d
    add-int/lit8 v3, v3, 0x1

    goto :goto_15

    :cond_30
    add-int/lit8 v0, v0, 0x1

    goto :goto_12

    :cond_33
    return-void
.end method

.method public static rectExtend(Landroid/graphics/Bitmap;Landroid/graphics/Rect;I)V
    .registers 6

    .line 116
    iget v0, p1, Landroid/graphics/Rect;->left:I

    sub-int/2addr v0, p2

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p1, Landroid/graphics/Rect;->left:I

    .line 117
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    iget v2, p1, Landroid/graphics/Rect;->right:I

    add-int/2addr v2, p2

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p1, Landroid/graphics/Rect;->right:I

    .line 118
    iget v0, p1, Landroid/graphics/Rect;->top:I

    sub-int/2addr v0, p2

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p1, Landroid/graphics/Rect;->top:I

    .line 119
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    iget v0, p1, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v0, p2

    invoke-static {p0, v0}, Ljava/lang/Math;->min(II)I

    move-result p0

    iput p0, p1, Landroid/graphics/Rect;->bottom:I

    return-void
.end method

.method public static resize(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;
    .registers 9

    int-to-float p1, p1

    .line 126
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr p1, v0

    .line 127
    new-instance v5, Landroid/graphics/Matrix;

    invoke-direct {v5}, Landroid/graphics/Matrix;-><init>()V

    .line 128
    invoke-virtual {v5, p1, p1}, Landroid/graphics/Matrix;->postScale(FF)Z

    .line 129
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v6, 0x1

    move-object v0, p0

    invoke-static/range {v0 .. v6}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static showPixel(I)V
    .registers 3

    .line 123
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[*]Pixel:R"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    shr-int/lit8 v1, p0, 0x10

    and-int/lit16 v1, v1, 0xff

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "G:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    shr-int/lit8 v1, p0, 0x8

    and-int/lit16 v1, v1, 0xff

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " B:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    and-int/lit16 p0, p0, 0xff

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "MainActivity"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static updateBoxes(Ljava/util/Vector;)Ljava/util/Vector;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Vector<",
            "Lgo/id/absenmobile/nganjukkab/mtcnn/Box;",
            ">;)",
            "Ljava/util/Vector<",
            "Lgo/id/absenmobile/nganjukkab/mtcnn/Box;",
            ">;"
        }
    .end annotation

    .line 103
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    const/4 v1, 0x0

    .line 104
    :goto_6
    invoke-virtual {p0}, Ljava/util/Vector;->size()I

    move-result v2

    if-ge v1, v2, :cond_22

    .line 105
    invoke-virtual {p0, v1}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;

    iget-boolean v2, v2, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->deleted:Z

    if-nez v2, :cond_1f

    .line 106
    invoke-virtual {p0, v1}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;

    invoke-virtual {v0, v2}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    :cond_1f
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_22
    return-object v0
.end method
