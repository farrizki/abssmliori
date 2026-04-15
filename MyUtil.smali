# classes.dex

.class public Lgo/id/absenmobile/nganjukkab/MyUtil;
.super Ljava/lang/Object;
.source "MyUtil.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static bitmapResize(Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;
    .registers 9

    .line 123
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    .line 124
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    .line 125
    new-instance v5, Landroid/graphics/Matrix;

    invoke-direct {v5}, Landroid/graphics/Matrix;-><init>()V

    .line 126
    invoke-virtual {v5, p1, p1}, Landroid/graphics/Matrix;->postScale(FF)Z

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v6, 0x1

    move-object v0, p0

    .line 127
    invoke-static/range {v0 .. v6}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static convertGreyImg(Landroid/graphics/Bitmap;)[[I
    .registers 14

    .line 226
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    .line 227
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    mul-int v0, v9, v8

    .line 229
    new-array v10, v0, [I

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, v10

    move v3, v8

    move v6, v8

    move v7, v9

    .line 230
    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    const/4 p0, 0x2

    new-array p0, p0, [I

    const/4 v0, 0x1

    aput v8, p0, v0

    const/4 v0, 0x0

    aput v9, p0, v0

    .line 232
    const-class v1, I

    invoke-static {v1, p0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [[I

    const/4 v1, 0x0

    :goto_29
    if-ge v1, v9, :cond_6e

    const/4 v2, 0x0

    :goto_2c
    if-ge v2, v8, :cond_6b

    mul-int v3, v8, v1

    add-int/2addr v3, v2

    .line 236
    aget v3, v10, v3

    shr-int/lit8 v4, v3, 0x10

    and-int/lit16 v4, v4, 0xff

    shr-int/lit8 v5, v3, 0x8

    and-int/lit16 v5, v5, 0xff

    and-int/lit16 v3, v3, 0xff

    int-to-float v4, v4

    float-to-double v6, v4

    const-wide v11, 0x3fd3333333333333L  # 0.3

    mul-double v6, v6, v11

    int-to-float v4, v5

    float-to-double v4, v4

    const-wide v11, 0x3fe2e147ae147ae1L  # 0.59

    mul-double v4, v4, v11

    add-double/2addr v6, v4

    int-to-float v3, v3

    float-to-double v3, v3

    const-wide v11, 0x3fbc28f5c28f5c29L  # 0.11

    mul-double v3, v3, v11

    add-double/2addr v6, v3

    double-to-int v3, v6

    shl-int/lit8 v4, v3, 0x10

    const/high16 v5, -0x1000000

    or-int/2addr v4, v5

    shl-int/lit8 v5, v3, 0x8

    or-int/2addr v4, v5

    or-int/2addr v3, v4

    .line 244
    aget-object v4, p0, v1

    aput v3, v4, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_2c

    :cond_6b
    add-int/lit8 v1, v1, 0x1

    goto :goto_29

    :cond_6e
    return-object p0
.end method

.method public static crop(Landroid/graphics/Bitmap;Landroid/graphics/Rect;)Landroid/graphics/Bitmap;
    .registers 6

    .line 197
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

.method public static cropAndResize(Landroid/graphics/Bitmap;Lgo/id/absenmobile/nganjukkab/mtcnn/Box;I)[[[F
    .registers 10

    .line 179
    new-instance v5, Landroid/graphics/Matrix;

    invoke-direct {v5}, Landroid/graphics/Matrix;-><init>()V

    int-to-float p2, p2

    const/high16 v0, 0x3f800000  # 1.0f

    mul-float p2, p2, v0

    .line 180
    invoke-virtual {p1}, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->width()I

    move-result v0

    int-to-float v0, v0

    div-float v0, p2, v0

    .line 181
    invoke-virtual {p1}, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->height()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr p2, v1

    .line 182
    invoke-virtual {v5, v0, p2}, Landroid/graphics/Matrix;->postScale(FF)Z

    .line 183
    invoke-virtual {p1}, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->transform2Rect()Landroid/graphics/Rect;

    move-result-object p2

    .line 184
    iget v1, p2, Landroid/graphics/Rect;->left:I

    iget v2, p2, Landroid/graphics/Rect;->top:I

    .line 185
    invoke-virtual {p1}, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->width()I

    move-result v3

    invoke-virtual {p1}, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->height()I

    move-result v4

    const/4 v6, 0x1

    move-object v0, p0

    .line 184
    invoke-static/range {v0 .. v6}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object p0

    .line 187
    invoke-static {p0}, Lgo/id/absenmobile/nganjukkab/MyUtil;->normalizeImage(Landroid/graphics/Bitmap;)[[[F

    move-result-object p0

    return-object p0
.end method

.method public static l2Normalize([[FD)V
    .registers 13

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 208
    :goto_2
    array-length v2, p0

    if-ge v1, v2, :cond_3c

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 210
    :goto_7
    aget-object v4, p0, v1

    array-length v4, v4

    if-ge v3, v4, :cond_1d

    float-to-double v4, v2

    .line 211
    aget-object v2, p0, v1

    aget v2, v2, v3

    float-to-double v6, v2

    const-wide/high16 v8, 0x4000000000000000L  # 2.0

    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v6

    add-double/2addr v4, v6

    double-to-float v2, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_7

    :cond_1d
    float-to-double v2, v2

    .line 213
    invoke-static {v2, v3, p1, p2}, Ljava/lang/Math;->max(DD)D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    double-to-float v2, v2

    const/4 v3, 0x0

    .line 214
    :goto_28
    aget-object v4, p0, v1

    array-length v4, v4

    if-ge v3, v4, :cond_39

    .line 215
    aget-object v4, p0, v1

    aget-object v5, p0, v1

    aget v5, v5, v3

    div-float/2addr v5, v2

    aput v5, v4, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_28

    :cond_39
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_3c
    return-void
.end method

.method public static loadModelFile(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/nio/MappedByteBuffer;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 80
    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->openFd(Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;

    move-result-object p0

    .line 81
    new-instance p1, Ljava/io/FileInputStream;

    invoke-virtual {p0}, Landroid/content/res/AssetFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/FileDescriptor;)V

    .line 82
    invoke-virtual {p1}, Ljava/io/FileInputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v1

    .line 83
    invoke-virtual {p0}, Landroid/content/res/AssetFileDescriptor;->getStartOffset()J

    move-result-wide v3

    .line 84
    invoke-virtual {p0}, Landroid/content/res/AssetFileDescriptor;->getDeclaredLength()J

    move-result-wide v5

    .line 85
    sget-object v2, Ljava/nio/channels/FileChannel$MapMode;->READ_ONLY:Ljava/nio/channels/FileChannel$MapMode;

    invoke-virtual/range {v1 .. v6}, Ljava/nio/channels/FileChannel;->map(Ljava/nio/channels/FileChannel$MapMode;JJ)Ljava/nio/MappedByteBuffer;

    move-result-object p0

    return-object p0
.end method

.method public static normalizeImage(Landroid/graphics/Bitmap;)[[[F
    .registers 17

    .line 94
    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    .line 95
    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v9

    const/4 v10, 0x3

    new-array v0, v10, [I

    const/4 v11, 0x2

    aput v10, v0, v11

    const/4 v12, 0x1

    aput v9, v0, v12

    const/4 v13, 0x0

    aput v8, v0, v13

    .line 96
    const-class v1, F

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    move-object v14, v0

    check-cast v14, [[[F

    mul-int v0, v8, v9

    .line 101
    new-array v15, v0, [I

    .line 102
    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object/from16 v0, p0

    move-object v1, v15

    move v6, v9

    move v7, v8

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    const/4 v0, 0x0

    :goto_31
    if-ge v0, v8, :cond_64

    const/4 v1, 0x0

    :goto_34
    if-ge v1, v9, :cond_61

    mul-int v2, v0, v9

    add-int/2addr v2, v1

    .line 105
    aget v2, v15, v2

    shr-int/lit8 v3, v2, 0x10

    and-int/lit16 v3, v3, 0xff

    int-to-float v3, v3

    const/high16 v4, 0x42ff0000  # 127.5f

    sub-float/2addr v3, v4

    const/high16 v5, 0x43000000  # 128.0f

    div-float/2addr v3, v5

    shr-int/lit8 v6, v2, 0x8

    and-int/lit16 v6, v6, 0xff

    int-to-float v6, v6

    sub-float/2addr v6, v4

    div-float/2addr v6, v5

    and-int/lit16 v2, v2, 0xff

    int-to-float v2, v2

    sub-float/2addr v2, v4

    div-float/2addr v2, v5

    new-array v4, v10, [F

    aput v3, v4, v13

    aput v6, v4, v12

    aput v2, v4, v11

    .line 110
    aget-object v2, v14, v0

    aput-object v4, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_34

    :cond_61
    add-int/lit8 v0, v0, 0x1

    goto :goto_31

    :cond_64
    return-object v14
.end method

.method public static readFromAssets(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .registers 2

    .line 32
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    .line 34
    :try_start_4
    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    .line 35
    invoke-static {p0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 36
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_f
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_f} :catch_10

    return-object p1

    :catch_10
    move-exception p0

    .line 38
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    const/4 p0, 0x0

    return-object p0
.end method

.method public static rectExtend(Landroid/graphics/Bitmap;Landroid/graphics/Rect;)V
    .registers 5

    .line 65
    iget v0, p1, Landroid/graphics/Rect;->right:I

    iget v1, p1, Landroid/graphics/Rect;->left:I

    sub-int/2addr v0, v1

    .line 66
    iget v1, p1, Landroid/graphics/Rect;->bottom:I

    iget v2, p1, Landroid/graphics/Rect;->top:I

    sub-int/2addr v1, v2

    sub-int/2addr v1, v0

    .line 67
    div-int/lit8 v1, v1, 0x2

    .line 68
    iget v0, p1, Landroid/graphics/Rect;->left:I

    sub-int/2addr v0, v1

    const/4 v2, 0x0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p1, Landroid/graphics/Rect;->left:I

    .line 69
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    iget v0, p1, Landroid/graphics/Rect;->right:I

    add-int/2addr v0, v1

    invoke-static {p0, v0}, Ljava/lang/Math;->min(II)I

    move-result p0

    iput p0, p1, Landroid/graphics/Rect;->right:I

    return-void
.end method

.method public static rectExtend(Landroid/graphics/Bitmap;Landroid/graphics/Rect;II)V
    .registers 7

    .line 52
    iget v0, p1, Landroid/graphics/Rect;->left:I

    div-int/lit8 p2, p2, 0x2

    sub-int/2addr v0, p2

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p1, Landroid/graphics/Rect;->left:I

    .line 53
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    iget v2, p1, Landroid/graphics/Rect;->right:I

    add-int/2addr v2, p2

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result p2

    iput p2, p1, Landroid/graphics/Rect;->right:I

    .line 54
    iget p2, p1, Landroid/graphics/Rect;->top:I

    div-int/lit8 p3, p3, 0x2

    sub-int/2addr p2, p3

    invoke-static {v1, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    iput p2, p1, Landroid/graphics/Rect;->top:I

    .line 55
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    iget p2, p1, Landroid/graphics/Rect;->bottom:I

    add-int/2addr p2, p3

    invoke-static {p0, p2}, Ljava/lang/Math;->min(II)I

    move-result p0

    iput p0, p1, Landroid/graphics/Rect;->bottom:I

    return-void
.end method

.method public static transposeBatch([[[[F)[[[[F
    .registers 11

    .line 155
    array-length v0, p0

    const/4 v1, 0x0

    .line 156
    aget-object v2, p0, v1

    array-length v2, v2

    .line 157
    aget-object v3, p0, v1

    aget-object v3, v3, v1

    array-length v3, v3

    .line 158
    aget-object v4, p0, v1

    aget-object v4, v4, v1

    aget-object v4, v4, v1

    array-length v4, v4

    const/4 v5, 0x4

    new-array v5, v5, [I

    const/4 v6, 0x3

    aput v4, v5, v6

    const/4 v4, 0x2

    aput v2, v5, v4

    const/4 v4, 0x1

    aput v3, v5, v4

    aput v0, v5, v1

    .line 159
    const-class v4, F

    invoke-static {v4, v5}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [[[[F

    const/4 v5, 0x0

    :goto_28
    if-ge v5, v0, :cond_45

    const/4 v6, 0x0

    :goto_2b
    if-ge v6, v2, :cond_42

    const/4 v7, 0x0

    :goto_2e
    if-ge v7, v3, :cond_3f

    .line 163
    aget-object v8, v4, v5

    aget-object v8, v8, v7

    aget-object v9, p0, v5

    aget-object v9, v9, v6

    aget-object v9, v9, v7

    aput-object v9, v8, v6

    add-int/lit8 v7, v7, 0x1

    goto :goto_2e

    :cond_3f
    add-int/lit8 v6, v6, 0x1

    goto :goto_2b

    :cond_42
    add-int/lit8 v5, v5, 0x1

    goto :goto_28

    :cond_45
    return-object v4
.end method

.method public static transposeImage([[[F)[[[F
    .registers 9

    .line 137
    array-length v0, p0

    const/4 v1, 0x0

    .line 138
    aget-object v2, p0, v1

    array-length v2, v2

    .line 139
    aget-object v3, p0, v1

    aget-object v3, v3, v1

    array-length v3, v3

    const/4 v4, 0x3

    new-array v4, v4, [I

    const/4 v5, 0x2

    aput v3, v4, v5

    const/4 v3, 0x1

    aput v0, v4, v3

    aput v2, v4, v1

    .line 140
    const-class v3, F

    invoke-static {v3, v4}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [[[F

    const/4 v4, 0x0

    :goto_1e
    if-ge v4, v0, :cond_31

    const/4 v5, 0x0

    :goto_21
    if-ge v5, v2, :cond_2e

    .line 143
    aget-object v6, v3, v5

    aget-object v7, p0, v4

    aget-object v7, v7, v5

    aput-object v7, v6, v4

    add-int/lit8 v5, v5, 0x1

    goto :goto_21

    :cond_2e
    add-int/lit8 v4, v4, 0x1

    goto :goto_1e

    :cond_31
    return-object v3
.end method
