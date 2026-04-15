# classes.dex

.class public Lgo/id/absenmobile/nganjukkab/mtcnn/Box;
.super Ljava/lang/Object;
.source "Box.java"


# instance fields
.field public bbr:[F

.field public box:[I

.field public deleted:Z

.field public landmark:[Landroid/graphics/Point;

.field public score:F


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x4

    new-array v1, v0, [I

    .line 19
    iput-object v1, p0, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->box:[I

    new-array v0, v0, [F

    .line 20
    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->bbr:[F

    const/4 v0, 0x0

    .line 21
    iput-boolean v0, p0, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->deleted:Z

    const/4 v0, 0x5

    new-array v0, v0, [Landroid/graphics/Point;

    .line 22
    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->landmark:[Landroid/graphics/Point;

    return-void
.end method


# virtual methods
.method public area()I
    .registers 3

    .line 61
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->width()I

    move-result v0

    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->height()I

    move-result v1

    mul-int v0, v0, v1

    return v0
.end method

.method public bottom()I
    .registers 3

    .line 38
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->box:[I

    const/4 v1, 0x2

    aget v0, v0, v1

    return v0
.end method

.method public calibrate()V
    .registers 11

    .line 66
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->box:[I

    const/4 v1, 0x2

    aget v2, v0, v1

    const/4 v3, 0x0

    aget v4, v0, v3

    sub-int/2addr v2, v4

    const/4 v4, 0x1

    add-int/2addr v2, v4

    const/4 v5, 0x3

    .line 67
    aget v6, v0, v5

    aget v7, v0, v4

    sub-int/2addr v6, v7

    add-int/2addr v6, v4

    .line 68
    aget v7, v0, v3

    int-to-float v7, v7

    int-to-float v2, v2

    iget-object v8, p0, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->bbr:[F

    aget v9, v8, v3

    mul-float v9, v9, v2

    add-float/2addr v7, v9

    float-to-int v7, v7

    aput v7, v0, v3

    .line 69
    aget v7, v0, v4

    int-to-float v7, v7

    int-to-float v6, v6

    aget v9, v8, v4

    mul-float v9, v9, v6

    add-float/2addr v7, v9

    float-to-int v7, v7

    aput v7, v0, v4

    .line 70
    aget v4, v0, v1

    int-to-float v4, v4

    aget v7, v8, v1

    mul-float v2, v2, v7

    add-float/2addr v4, v2

    float-to-int v2, v4

    aput v2, v0, v1

    .line 71
    aget v1, v0, v5

    int-to-float v1, v1

    aget v2, v8, v5

    mul-float v6, v6, v2

    add-float/2addr v1, v6

    float-to-int v1, v1

    aput v1, v0, v5

    :goto_42
    const/4 v0, 0x4

    if-ge v3, v0, :cond_4d

    .line 72
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->bbr:[F

    const/4 v1, 0x0

    aput v1, v0, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_42

    :cond_4d
    return-void
.end method

.method public height()I
    .registers 4

    .line 46
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->box:[I

    const/4 v1, 0x3

    aget v1, v0, v1

    const/4 v2, 0x1

    aget v0, v0, v2

    sub-int/2addr v1, v0

    add-int/2addr v1, v2

    return v1
.end method

.method public left()I
    .registers 3

    .line 26
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->box:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    return v0
.end method

.method public limitSquare(II)V
    .registers 8

    .line 90
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->box:[I

    const/4 v1, 0x0

    aget v2, v0, v1

    const/4 v3, 0x1

    if-ltz v2, :cond_c

    aget v2, v0, v3

    if-gez v2, :cond_22

    .line 91
    :cond_c
    aget v2, v0, v1

    neg-int v2, v2

    aget v0, v0, v3

    neg-int v0, v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 92
    iget-object v2, p0, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->box:[I

    aget v4, v2, v1

    add-int/2addr v4, v0

    aput v4, v2, v1

    .line 93
    aget v1, v2, v3

    add-int/2addr v1, v0

    aput v1, v2, v3

    .line 95
    :cond_22
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->box:[I

    const/4 v1, 0x2

    aget v2, v0, v1

    const/4 v4, 0x3

    if-ge v2, p1, :cond_2e

    aget v2, v0, v4

    if-lt v2, p2, :cond_46

    .line 96
    :cond_2e
    aget v2, v0, v1

    sub-int/2addr v2, p1

    add-int/2addr v2, v3

    aget p1, v0, v4

    sub-int/2addr p1, p2

    add-int/2addr p1, v3

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 97
    iget-object p2, p0, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->box:[I

    aget v0, p2, v1

    sub-int/2addr v0, p1

    aput v0, p2, v1

    .line 98
    aget v0, p2, v4

    sub-int/2addr v0, p1

    aput v0, p2, v4

    :cond_46
    return-void
.end method

.method public right()I
    .registers 3

    .line 30
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->box:[I

    const/4 v1, 0x2

    aget v0, v0, v1

    return v0
.end method

.method public toSquareShape()V
    .registers 8

    .line 77
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->width()I

    move-result v0

    .line 78
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->height()I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x2

    if-le v0, v1, :cond_1f

    .line 80
    iget-object v4, p0, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->box:[I

    aget v5, v4, v2

    sub-int/2addr v0, v1

    div-int/lit8 v1, v0, 0x2

    sub-int/2addr v5, v1

    aput v5, v4, v2

    const/4 v1, 0x3

    .line 81
    aget v5, v4, v1

    add-int/2addr v0, v2

    div-int/2addr v0, v3

    add-int/2addr v5, v0

    aput v5, v4, v1

    goto :goto_31

    .line 83
    :cond_1f
    iget-object v4, p0, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->box:[I

    const/4 v5, 0x0

    aget v6, v4, v5

    sub-int/2addr v1, v0

    div-int/lit8 v0, v1, 0x2

    sub-int/2addr v6, v0

    aput v6, v4, v5

    .line 84
    aget v0, v4, v3

    add-int/2addr v1, v2

    div-int/2addr v1, v3

    add-int/2addr v0, v1

    aput v0, v4, v3

    :goto_31
    return-void
.end method

.method public top()I
    .registers 3

    .line 34
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->box:[I

    const/4 v1, 0x1

    aget v0, v0, v1

    return v0
.end method

.method public transbound(II)Z
    .registers 7

    .line 104
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->box:[I

    const/4 v1, 0x0

    aget v2, v0, v1

    const/4 v3, 0x1

    if-ltz v2, :cond_19

    aget v2, v0, v3

    if-gez v2, :cond_d

    goto :goto_19

    :cond_d
    const/4 v2, 0x2

    .line 106
    aget v2, v0, v2

    if-ge v2, p1, :cond_19

    const/4 p1, 0x3

    aget p1, v0, p1

    if-lt p1, p2, :cond_18

    goto :goto_19

    :cond_18
    return v1

    :cond_19
    :goto_19
    return v3
.end method

.method public transform2Rect()Landroid/graphics/Rect;
    .registers 4

    .line 51
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 52
    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->box:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    iput v1, v0, Landroid/graphics/Rect;->left:I

    .line 53
    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->box:[I

    const/4 v2, 0x1

    aget v1, v1, v2

    iput v1, v0, Landroid/graphics/Rect;->top:I

    .line 54
    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->box:[I

    const/4 v2, 0x2

    aget v1, v1, v2

    iput v1, v0, Landroid/graphics/Rect;->right:I

    .line 55
    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->box:[I

    const/4 v2, 0x3

    aget v1, v1, v2

    iput v1, v0, Landroid/graphics/Rect;->bottom:I

    return-object v0
.end method

.method public width()I
    .registers 4

    .line 42
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->box:[I

    const/4 v1, 0x2

    aget v1, v0, v1

    const/4 v2, 0x0

    aget v0, v0, v2

    sub-int/2addr v1, v0

    add-int/lit8 v1, v1, 0x1

    return v1
.end method
