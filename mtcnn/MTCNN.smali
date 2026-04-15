# classes.dex

.class public Lgo/id/absenmobile/nganjukkab/mtcnn/MTCNN;
.super Ljava/lang/Object;
.source "MTCNN.java"


# static fields
.field private static final MODEL_FILE_ONET:Ljava/lang/String; = "onet.tflite"

.field private static final MODEL_FILE_PNET:Ljava/lang/String; = "pnet.tflite"

.field private static final MODEL_FILE_RNET:Ljava/lang/String; = "rnet.tflite"


# instance fields
.field private factor:F

.field private oInterpreter:Lorg/tensorflow/lite/Interpreter;

.field private oNetThreshold:F

.field private pInterpreter:Lorg/tensorflow/lite/Interpreter;

.field private pNetThreshold:F

.field private rInterpreter:Lorg/tensorflow/lite/Interpreter;

.field private rNetThreshold:F


# direct methods
.method public constructor <init>(Landroid/content/res/AssetManager;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const v0, 0x3f358106  # 0.709f

    .line 21
    iput v0, p0, Lgo/id/absenmobile/nganjukkab/mtcnn/MTCNN;->factor:F

    const v0, 0x3f19999a  # 0.6f

    .line 22
    iput v0, p0, Lgo/id/absenmobile/nganjukkab/mtcnn/MTCNN;->pNetThreshold:F

    const v0, 0x3f333333  # 0.7f

    .line 23
    iput v0, p0, Lgo/id/absenmobile/nganjukkab/mtcnn/MTCNN;->rNetThreshold:F

    .line 24
    iput v0, p0, Lgo/id/absenmobile/nganjukkab/mtcnn/MTCNN;->oNetThreshold:F

    .line 35
    new-instance v0, Lorg/tensorflow/lite/Interpreter$Options;

    invoke-direct {v0}, Lorg/tensorflow/lite/Interpreter$Options;-><init>()V

    const/4 v1, 0x4

    .line 36
    invoke-virtual {v0, v1}, Lorg/tensorflow/lite/Interpreter$Options;->setNumThreads(I)Lorg/tensorflow/lite/Interpreter$Options;

    .line 37
    new-instance v1, Lorg/tensorflow/lite/Interpreter;

    const-string v2, "pnet.tflite"

    invoke-static {p1, v2}, Lgo/id/absenmobile/nganjukkab/MyUtil;->loadModelFile(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/nio/MappedByteBuffer;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lorg/tensorflow/lite/Interpreter;-><init>(Ljava/nio/ByteBuffer;Lorg/tensorflow/lite/Interpreter$Options;)V

    iput-object v1, p0, Lgo/id/absenmobile/nganjukkab/mtcnn/MTCNN;->pInterpreter:Lorg/tensorflow/lite/Interpreter;

    .line 38
    new-instance v1, Lorg/tensorflow/lite/Interpreter;

    const-string v2, "rnet.tflite"

    invoke-static {p1, v2}, Lgo/id/absenmobile/nganjukkab/MyUtil;->loadModelFile(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/nio/MappedByteBuffer;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lorg/tensorflow/lite/Interpreter;-><init>(Ljava/nio/ByteBuffer;Lorg/tensorflow/lite/Interpreter$Options;)V

    iput-object v1, p0, Lgo/id/absenmobile/nganjukkab/mtcnn/MTCNN;->rInterpreter:Lorg/tensorflow/lite/Interpreter;

    .line 39
    new-instance v1, Lorg/tensorflow/lite/Interpreter;

    const-string v2, "onet.tflite"

    invoke-static {p1, v2}, Lgo/id/absenmobile/nganjukkab/MyUtil;->loadModelFile(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/nio/MappedByteBuffer;

    move-result-object p1

    invoke-direct {v1, p1, v0}, Lorg/tensorflow/lite/Interpreter;-><init>(Ljava/nio/ByteBuffer;Lorg/tensorflow/lite/Interpreter$Options;)V

    iput-object v1, p0, Lgo/id/absenmobile/nganjukkab/mtcnn/MTCNN;->oInterpreter:Lorg/tensorflow/lite/Interpreter;

    return-void
.end method

.method private BoundingBoxReggression(Ljava/util/Vector;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Vector<",
            "Lgo/id/absenmobile/nganjukkab/mtcnn/Box;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 223
    :goto_1
    invoke-virtual {p1}, Ljava/util/Vector;->size()I

    move-result v1

    if-ge v0, v1, :cond_13

    .line 224
    invoke-virtual {p1, v0}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;

    invoke-virtual {v1}, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->calibrate()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_13
    return-void
.end method

.method private generateBoxes([[[[F[[[[FFLjava/util/Vector;)I
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([[[[F[[[[FF",
            "Ljava/util/Vector<",
            "Lgo/id/absenmobile/nganjukkab/mtcnn/Box;",
            ">;)I"
        }
    .end annotation

    const/4 v0, 0x0

    .line 154
    aget-object v1, p1, v0

    array-length v1, v1

    .line 155
    aget-object v2, p1, v0

    aget-object v2, v2, v0

    array-length v2, v2

    const/4 v3, 0x0

    :goto_a
    if-ge v3, v1, :cond_73

    const/4 v4, 0x0

    :goto_d
    if-ge v4, v2, :cond_70

    .line 159
    aget-object v5, p1, v0

    aget-object v5, v5, v3

    aget-object v5, v5, v4

    const/4 v6, 0x1

    aget v5, v5, v6

    .line 161
    iget v7, p0, Lgo/id/absenmobile/nganjukkab/mtcnn/MTCNN;->pNetThreshold:F

    cmpl-float v7, v5, v7

    if-lez v7, :cond_6d

    .line 162
    new-instance v7, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;

    invoke-direct {v7}, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;-><init>()V

    .line 164
    iput v5, v7, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->score:F

    .line 166
    iget-object v5, v7, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->box:[I

    mul-int/lit8 v8, v4, 0x2

    int-to-float v9, v8

    div-float/2addr v9, p3

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    aput v9, v5, v0

    .line 167
    iget-object v5, v7, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->box:[I

    mul-int/lit8 v9, v3, 0x2

    int-to-float v10, v9

    div-float/2addr v10, p3

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v10

    aput v10, v5, v6

    .line 168
    iget-object v5, v7, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->box:[I

    add-int/lit8 v8, v8, 0xb

    int-to-float v6, v8

    div-float/2addr v6, p3

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    const/4 v8, 0x2

    aput v6, v5, v8

    .line 169
    iget-object v5, v7, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->box:[I

    const/4 v6, 0x3

    add-int/lit8 v9, v9, 0xb

    int-to-float v8, v9

    div-float/2addr v8, p3

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    aput v8, v5, v6

    const/4 v5, 0x0

    :goto_58
    const/4 v6, 0x4

    if-ge v5, v6, :cond_6a

    .line 172
    iget-object v6, v7, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->bbr:[F

    aget-object v8, p2, v0

    aget-object v8, v8, v3

    aget-object v8, v8, v4

    aget v8, v8, v5

    aput v8, v6, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_58

    .line 175
    :cond_6a
    invoke-virtual {p4, v7}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    :cond_6d
    add-int/lit8 v4, v4, 0x1

    goto :goto_d

    :cond_70
    add-int/lit8 v3, v3, 0x1

    goto :goto_a

    :cond_73
    return v0
.end method

.method private nms(Ljava/util/Vector;FLjava/lang/String;)V
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Vector<",
            "Lgo/id/absenmobile/nganjukkab/mtcnn/Box;",
            ">;F",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 192
    :goto_2
    invoke-virtual {p1}, Ljava/util/Vector;->size()I

    move-result v2

    if-ge v1, v2, :cond_ae

    .line 193
    invoke-virtual {p1, v1}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;

    .line 194
    iget-boolean v3, v2, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->deleted:Z

    if-nez v3, :cond_aa

    add-int/lit8 v3, v1, 0x1

    .line 196
    :goto_14
    invoke-virtual {p1}, Ljava/util/Vector;->size()I

    move-result v4

    if-ge v3, v4, :cond_aa

    .line 197
    invoke-virtual {p1, v3}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;

    .line 198
    iget-boolean v5, v4, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->deleted:Z

    if-nez v5, :cond_a6

    .line 199
    iget-object v5, v2, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->box:[I

    aget v5, v5, v0

    iget-object v6, v4, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->box:[I

    aget v6, v6, v0

    invoke-static {v5, v6}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 200
    iget-object v6, v2, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->box:[I

    const/4 v7, 0x1

    aget v6, v6, v7

    iget-object v8, v4, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->box:[I

    aget v8, v8, v7

    invoke-static {v6, v8}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 201
    iget-object v8, v2, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->box:[I

    const/4 v9, 0x2

    aget v8, v8, v9

    iget-object v10, v4, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->box:[I

    aget v9, v10, v9

    invoke-static {v8, v9}, Ljava/lang/Math;->min(II)I

    move-result v8

    .line 202
    iget-object v9, v2, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->box:[I

    const/4 v10, 0x3

    aget v9, v9, v10

    iget-object v11, v4, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->box:[I

    aget v10, v11, v10

    invoke-static {v9, v10}, Ljava/lang/Math;->min(II)I

    move-result v9

    if-lt v8, v5, :cond_a6

    if-ge v9, v6, :cond_5c

    goto :goto_a6

    :cond_5c
    sub-int/2addr v8, v5

    add-int/2addr v8, v7

    sub-int/2addr v9, v6

    add-int/2addr v9, v7

    mul-int v8, v8, v9

    const/4 v5, 0x0

    const-string v6, "Union"

    .line 206
    invoke-virtual {p3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    const/high16 v9, 0x3f800000  # 1.0f

    if-eqz v6, :cond_7d

    int-to-float v5, v8

    mul-float v5, v5, v9

    .line 207
    invoke-virtual {v2}, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->area()I

    move-result v6

    invoke-virtual {v4}, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->area()I

    move-result v9

    add-int/2addr v6, v9

    sub-int/2addr v6, v8

    :goto_7a
    int-to-float v6, v6

    div-float/2addr v5, v6

    goto :goto_95

    :cond_7d
    const-string v6, "Min"

    .line 208
    invoke-virtual {p3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_95

    int-to-float v5, v8

    mul-float v5, v5, v9

    .line 209
    invoke-virtual {v2}, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->area()I

    move-result v6

    invoke-virtual {v4}, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->area()I

    move-result v8

    invoke-static {v6, v8}, Ljava/lang/Math;->min(II)I

    move-result v6

    goto :goto_7a

    :cond_95
    :goto_95
    cmpl-float v5, v5, p2

    if-ltz v5, :cond_a6

    .line 211
    iget v5, v2, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->score:F

    iget v6, v4, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->score:F

    cmpl-float v5, v5, v6

    if-lez v5, :cond_a4

    .line 212
    iput-boolean v7, v4, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->deleted:Z

    goto :goto_a6

    .line 214
    :cond_a4
    iput-boolean v7, v2, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->deleted:Z

    :cond_a6
    :goto_a6
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_14

    :cond_aa
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_2

    :cond_ae
    return-void
.end method

.method private oNet(Landroid/graphics/Bitmap;Ljava/util/Vector;)Ljava/util/Vector;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Bitmap;",
            "Ljava/util/Vector<",
            "Lgo/id/absenmobile/nganjukkab/mtcnn/Box;",
            ">;)",
            "Ljava/util/Vector<",
            "Lgo/id/absenmobile/nganjukkab/mtcnn/Box;",
            ">;"
        }
    .end annotation

    .line 291
    invoke-virtual {p2}, Ljava/util/Vector;->size()I

    move-result v0

    const/4 v1, 0x4

    new-array v1, v1, [I

    const/4 v2, 0x3

    aput v2, v1, v2

    const/4 v2, 0x2

    const/16 v3, 0x30

    aput v3, v1, v2

    const/4 v2, 0x1

    aput v3, v1, v2

    const/4 v4, 0x0

    aput v0, v1, v4

    .line 292
    const-class v5, F

    invoke-static {v5, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[[[F

    const/4 v5, 0x0

    :goto_1e
    if-ge v5, v0, :cond_33

    .line 294
    invoke-virtual {p2, v5}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;

    invoke-static {p1, v6, v3}, Lgo/id/absenmobile/nganjukkab/MyUtil;->cropAndResize(Landroid/graphics/Bitmap;Lgo/id/absenmobile/nganjukkab/mtcnn/Box;I)[[[F

    move-result-object v6

    .line 295
    invoke-static {v6}, Lgo/id/absenmobile/nganjukkab/MyUtil;->transposeImage([[[F)[[[F

    move-result-object v6

    .line 296
    aput-object v6, v1, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_1e

    .line 300
    :cond_33
    invoke-direct {p0, v1, p2}, Lgo/id/absenmobile/nganjukkab/mtcnn/MTCNN;->oNetForward([[[[FLjava/util/Vector;)V

    :goto_36
    if-ge v4, v0, :cond_51

    .line 303
    invoke-virtual {p2, v4}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;

    iget p1, p1, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->score:F

    iget v1, p0, Lgo/id/absenmobile/nganjukkab/mtcnn/MTCNN;->oNetThreshold:F

    cmpg-float p1, p1, v1

    if-gez p1, :cond_4e

    .line 304
    invoke-virtual {p2, v4}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;

    iput-boolean v2, p1, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->deleted:Z

    :cond_4e
    add-int/lit8 v4, v4, 0x1

    goto :goto_36

    .line 307
    :cond_51
    invoke-direct {p0, p2}, Lgo/id/absenmobile/nganjukkab/mtcnn/MTCNN;->BoundingBoxReggression(Ljava/util/Vector;)V

    const p1, 0x3f333333  # 0.7f

    const-string v0, "Min"

    .line 309
    invoke-direct {p0, p2, p1, v0}, Lgo/id/absenmobile/nganjukkab/mtcnn/MTCNN;->nms(Ljava/util/Vector;FLjava/lang/String;)V

    .line 310
    invoke-static {p2}, Lgo/id/absenmobile/nganjukkab/mtcnn/MTCNN;->updateBoxes(Ljava/util/Vector;)Ljava/util/Vector;

    move-result-object p1

    return-object p1
.end method

.method private oNetForward([[[[FLjava/util/Vector;)V
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([[[[F",
            "Ljava/util/Vector<",
            "Lgo/id/absenmobile/nganjukkab/mtcnn/Box;",
            ">;)V"
        }
    .end annotation

    .line 319
    const-class v0, F

    array-length v1, p1

    const/4 v2, 0x2

    new-array v3, v2, [I

    const/4 v4, 0x1

    aput v2, v3, v4

    const/4 v5, 0x0

    aput v1, v3, v5

    .line 320
    invoke-static {v0, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [[F

    new-array v6, v2, [I

    const/4 v7, 0x4

    aput v7, v6, v4

    aput v1, v6, v5

    .line 321
    invoke-static {v0, v6}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [[F

    new-array v2, v2, [I

    const/16 v8, 0xa

    aput v8, v2, v4

    aput v1, v2, v5

    .line 322
    invoke-static {v0, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[F

    .line 324
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 325
    iget-object v8, p0, Lgo/id/absenmobile/nganjukkab/mtcnn/MTCNN;->oInterpreter:Lorg/tensorflow/lite/Interpreter;

    const-string v9, "onet/prob1"

    invoke-virtual {v8, v9}, Lorg/tensorflow/lite/Interpreter;->getOutputIndex(Ljava/lang/String;)I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v2, v8, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 326
    iget-object v8, p0, Lgo/id/absenmobile/nganjukkab/mtcnn/MTCNN;->oInterpreter:Lorg/tensorflow/lite/Interpreter;

    const-string v9, "onet/conv6-2/conv6-2"

    invoke-virtual {v8, v9}, Lorg/tensorflow/lite/Interpreter;->getOutputIndex(Ljava/lang/String;)I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v2, v8, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 327
    iget-object v8, p0, Lgo/id/absenmobile/nganjukkab/mtcnn/MTCNN;->oInterpreter:Lorg/tensorflow/lite/Interpreter;

    const-string v9, "onet/conv6-3/conv6-3"

    invoke-virtual {v8, v9}, Lorg/tensorflow/lite/Interpreter;->getOutputIndex(Ljava/lang/String;)I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v2, v8, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 328
    iget-object v8, p0, Lgo/id/absenmobile/nganjukkab/mtcnn/MTCNN;->oInterpreter:Lorg/tensorflow/lite/Interpreter;

    new-array v9, v4, [Ljava/lang/Object;

    aput-object p1, v9, v5

    invoke-virtual {v8, v9, v2}, Lorg/tensorflow/lite/Interpreter;->runForMultipleInputsOutputs([Ljava/lang/Object;Ljava/util/Map;)V

    const/4 p1, 0x0

    :goto_69
    if-ge p1, v1, :cond_e8

    .line 333
    invoke-virtual {p2, p1}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;

    aget-object v8, v3, p1

    aget v8, v8, v4

    iput v8, v2, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->score:F

    const/4 v2, 0x0

    :goto_78
    if-ge v2, v7, :cond_8b

    .line 336
    invoke-virtual {p2, p1}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;

    iget-object v8, v8, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->bbr:[F

    aget-object v9, v6, p1

    aget v9, v9, v2

    aput v9, v8, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_78

    :cond_8b
    const/4 v2, 0x0

    :goto_8c
    const/4 v8, 0x5

    if-ge v2, v8, :cond_e5

    .line 340
    invoke-virtual {p2, p1}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;

    invoke-virtual {v8}, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->left()I

    move-result v8

    int-to-float v8, v8

    aget-object v9, v0, p1

    aget v9, v9, v2

    invoke-virtual {p2, p1}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;

    invoke-virtual {v10}, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->width()I

    move-result v10

    int-to-float v10, v10

    mul-float v9, v9, v10

    add-float/2addr v8, v9

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    .line 341
    invoke-virtual {p2, p1}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;

    invoke-virtual {v9}, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->top()I

    move-result v9

    int-to-float v9, v9

    aget-object v10, v0, p1

    add-int/lit8 v11, v2, 0x5

    aget v10, v10, v11

    invoke-virtual {p2, p1}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;

    invoke-virtual {v11}, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->height()I

    move-result v11

    int-to-float v11, v11

    mul-float v10, v10, v11

    add-float/2addr v9, v10

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    .line 342
    invoke-virtual {p2, p1}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;

    iget-object v10, v10, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->landmark:[Landroid/graphics/Point;

    new-instance v11, Landroid/graphics/Point;

    invoke-direct {v11, v8, v9}, Landroid/graphics/Point;-><init>(II)V

    aput-object v11, v10, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_8c

    :cond_e5
    add-int/lit8 p1, p1, 0x1

    goto :goto_69

    :cond_e8
    return-void
.end method

.method private pNet(Landroid/graphics/Bitmap;I)Ljava/util/Vector;
    .registers 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Bitmap;",
            "I)",
            "Ljava/util/Vector<",
            "Lgo/id/absenmobile/nganjukkab/mtcnn/Box;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p0

    .line 86
    const-class v1, F

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    move/from16 v3, p2

    int-to-float v3, v3

    .line 88
    new-instance v4, Ljava/util/Vector;

    invoke-direct {v4}, Ljava/util/Vector;-><init>()V

    :goto_18
    int-to-float v5, v2

    const-string v6, "Union"

    cmpg-float v5, v3, v5

    if-gtz v5, :cond_a9

    const/high16 v5, 0x41400000  # 12.0f

    div-float/2addr v5, v3

    move-object/from16 v7, p1

    .line 94
    invoke-static {v7, v5}, Lgo/id/absenmobile/nganjukkab/MyUtil;->bitmapResize(Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;

    move-result-object v8

    .line 95
    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v9

    .line 96
    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v10

    int-to-double v11, v9

    const-wide/high16 v13, 0x3fe0000000000000L  # 0.5

    mul-double v11, v11, v13

    const-wide/high16 v15, 0x4014000000000000L  # 5.0

    sub-double/2addr v11, v15

    .line 99
    invoke-static {v11, v12}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v11

    add-double/2addr v11, v13

    double-to-int v9, v11

    int-to-double v10, v10

    mul-double v10, v10, v13

    sub-double/2addr v10, v15

    .line 100
    invoke-static {v10, v11}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v10

    add-double/2addr v10, v13

    double-to-int v10, v10

    const/4 v11, 0x4

    new-array v12, v11, [I

    const/4 v13, 0x3

    const/4 v14, 0x2

    aput v14, v12, v13

    aput v10, v12, v14

    const/4 v15, 0x1

    aput v9, v12, v15

    const/16 v16, 0x0

    aput v15, v12, v16

    .line 101
    invoke-static {v1, v12}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, [[[[F

    new-array v15, v11, [I

    aput v11, v15, v13

    aput v10, v15, v14

    const/4 v10, 0x1

    aput v9, v15, v10

    aput v10, v15, v16

    .line 102
    invoke-static {v1, v15}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [[[[F

    .line 103
    invoke-direct {v0, v8, v12, v9}, Lgo/id/absenmobile/nganjukkab/mtcnn/MTCNN;->pNetForward(Landroid/graphics/Bitmap;[[[[F[[[[F)V

    .line 104
    invoke-static {v12}, Lgo/id/absenmobile/nganjukkab/MyUtil;->transposeBatch([[[[F)[[[[F

    move-result-object v8

    .line 105
    invoke-static {v9}, Lgo/id/absenmobile/nganjukkab/MyUtil;->transposeBatch([[[[F)[[[[F

    move-result-object v9

    .line 108
    new-instance v10, Ljava/util/Vector;

    invoke-direct {v10}, Ljava/util/Vector;-><init>()V

    .line 109
    invoke-direct {v0, v8, v9, v5, v10}, Lgo/id/absenmobile/nganjukkab/mtcnn/MTCNN;->generateBoxes([[[[F[[[[FFLjava/util/Vector;)I

    const/high16 v5, 0x3f000000  # 0.5f

    .line 112
    invoke-direct {v0, v10, v5, v6}, Lgo/id/absenmobile/nganjukkab/mtcnn/MTCNN;->nms(Ljava/util/Vector;FLjava/lang/String;)V

    const/4 v5, 0x0

    .line 115
    :goto_88
    invoke-virtual {v10}, Ljava/util/Vector;->size()I

    move-result v6

    if-ge v5, v6, :cond_a4

    .line 116
    invoke-virtual {v10, v5}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;

    iget-boolean v6, v6, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->deleted:Z

    if-nez v6, :cond_a1

    .line 117
    invoke-virtual {v10, v5}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;

    invoke-virtual {v4, v6}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    :cond_a1
    add-int/lit8 v5, v5, 0x1

    goto :goto_88

    .line 120
    :cond_a4
    iget v5, v0, Lgo/id/absenmobile/nganjukkab/mtcnn/MTCNN;->factor:F

    div-float/2addr v3, v5

    goto/16 :goto_18

    :cond_a9
    const v1, 0x3f333333  # 0.7f

    .line 124
    invoke-direct {v0, v4, v1, v6}, Lgo/id/absenmobile/nganjukkab/mtcnn/MTCNN;->nms(Ljava/util/Vector;FLjava/lang/String;)V

    .line 127
    invoke-direct {v0, v4}, Lgo/id/absenmobile/nganjukkab/mtcnn/MTCNN;->BoundingBoxReggression(Ljava/util/Vector;)V

    .line 129
    invoke-static {v4}, Lgo/id/absenmobile/nganjukkab/mtcnn/MTCNN;->updateBoxes(Ljava/util/Vector;)Ljava/util/Vector;

    move-result-object v1

    return-object v1
.end method

.method private pNetForward(Landroid/graphics/Bitmap;[[[[F[[[[F)V
    .registers 9

    .line 141
    invoke-static {p1}, Lgo/id/absenmobile/nganjukkab/MyUtil;->normalizeImage(Landroid/graphics/Bitmap;)[[[F

    move-result-object p1

    const/4 v0, 0x1

    new-array v1, v0, [[[[F

    const/4 v2, 0x0

    aput-object p1, v1, v2

    .line 144
    invoke-static {v1}, Lgo/id/absenmobile/nganjukkab/MyUtil;->transposeBatch([[[[F)[[[[F

    move-result-object p1

    .line 146
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 147
    iget-object v3, p0, Lgo/id/absenmobile/nganjukkab/mtcnn/MTCNN;->pInterpreter:Lorg/tensorflow/lite/Interpreter;

    const-string v4, "pnet/prob1"

    invoke-virtual {v3, v4}, Lorg/tensorflow/lite/Interpreter;->getOutputIndex(Ljava/lang/String;)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 148
    iget-object p2, p0, Lgo/id/absenmobile/nganjukkab/mtcnn/MTCNN;->pInterpreter:Lorg/tensorflow/lite/Interpreter;

    const-string v3, "pnet/conv4-2/BiasAdd"

    invoke-virtual {p2, v3}, Lorg/tensorflow/lite/Interpreter;->getOutputIndex(Ljava/lang/String;)I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {v1, p2, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 150
    iget-object p2, p0, Lgo/id/absenmobile/nganjukkab/mtcnn/MTCNN;->pInterpreter:Lorg/tensorflow/lite/Interpreter;

    new-array p3, v0, [Ljava/lang/Object;

    aput-object p1, p3, v2

    invoke-virtual {p2, p3, v1}, Lorg/tensorflow/lite/Interpreter;->runForMultipleInputsOutputs([Ljava/lang/Object;Ljava/util/Map;)V

    return-void
.end method

.method private rNet(Landroid/graphics/Bitmap;Ljava/util/Vector;)Ljava/util/Vector;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Bitmap;",
            "Ljava/util/Vector<",
            "Lgo/id/absenmobile/nganjukkab/mtcnn/Box;",
            ">;)",
            "Ljava/util/Vector<",
            "Lgo/id/absenmobile/nganjukkab/mtcnn/Box;",
            ">;"
        }
    .end annotation

    .line 235
    invoke-virtual {p2}, Ljava/util/Vector;->size()I

    move-result v0

    const/4 v1, 0x4

    new-array v1, v1, [I

    const/4 v2, 0x3

    aput v2, v1, v2

    const/4 v2, 0x2

    const/16 v3, 0x18

    aput v3, v1, v2

    const/4 v2, 0x1

    aput v3, v1, v2

    const/4 v4, 0x0

    aput v0, v1, v4

    .line 236
    const-class v5, F

    invoke-static {v5, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[[[F

    const/4 v5, 0x0

    :goto_1e
    if-ge v5, v0, :cond_33

    .line 238
    invoke-virtual {p2, v5}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;

    invoke-static {p1, v6, v3}, Lgo/id/absenmobile/nganjukkab/MyUtil;->cropAndResize(Landroid/graphics/Bitmap;Lgo/id/absenmobile/nganjukkab/mtcnn/Box;I)[[[F

    move-result-object v6

    .line 239
    invoke-static {v6}, Lgo/id/absenmobile/nganjukkab/MyUtil;->transposeImage([[[F)[[[F

    move-result-object v6

    .line 240
    aput-object v6, v1, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_1e

    .line 244
    :cond_33
    invoke-direct {p0, v1, p2}, Lgo/id/absenmobile/nganjukkab/mtcnn/MTCNN;->rNetForward([[[[FLjava/util/Vector;)V

    :goto_36
    if-ge v4, v0, :cond_51

    .line 248
    invoke-virtual {p2, v4}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;

    iget p1, p1, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->score:F

    iget v1, p0, Lgo/id/absenmobile/nganjukkab/mtcnn/MTCNN;->rNetThreshold:F

    cmpg-float p1, p1, v1

    if-gez p1, :cond_4e

    .line 249
    invoke-virtual {p2, v4}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;

    iput-boolean v2, p1, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->deleted:Z

    :cond_4e
    add-int/lit8 v4, v4, 0x1

    goto :goto_36

    :cond_51
    const p1, 0x3f333333  # 0.7f

    const-string v0, "Union"

    .line 254
    invoke-direct {p0, p2, p1, v0}, Lgo/id/absenmobile/nganjukkab/mtcnn/MTCNN;->nms(Ljava/util/Vector;FLjava/lang/String;)V

    .line 255
    invoke-direct {p0, p2}, Lgo/id/absenmobile/nganjukkab/mtcnn/MTCNN;->BoundingBoxReggression(Ljava/util/Vector;)V

    .line 256
    invoke-static {p2}, Lgo/id/absenmobile/nganjukkab/mtcnn/MTCNN;->updateBoxes(Ljava/util/Vector;)Ljava/util/Vector;

    move-result-object p1

    return-object p1
.end method

.method private rNetForward([[[[FLjava/util/Vector;)V
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([[[[F",
            "Ljava/util/Vector<",
            "Lgo/id/absenmobile/nganjukkab/mtcnn/Box;",
            ">;)V"
        }
    .end annotation

    .line 265
    const-class v0, F

    array-length v1, p1

    const/4 v2, 0x2

    new-array v3, v2, [I

    const/4 v4, 0x1

    aput v2, v3, v4

    const/4 v5, 0x0

    aput v1, v3, v5

    .line 266
    invoke-static {v0, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [[F

    new-array v2, v2, [I

    const/4 v6, 0x4

    aput v6, v2, v4

    aput v1, v2, v5

    .line 267
    invoke-static {v0, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[F

    .line 269
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 270
    iget-object v7, p0, Lgo/id/absenmobile/nganjukkab/mtcnn/MTCNN;->rInterpreter:Lorg/tensorflow/lite/Interpreter;

    const-string v8, "rnet/prob1"

    invoke-virtual {v7, v8}, Lorg/tensorflow/lite/Interpreter;->getOutputIndex(Ljava/lang/String;)I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v2, v7, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 271
    iget-object v7, p0, Lgo/id/absenmobile/nganjukkab/mtcnn/MTCNN;->rInterpreter:Lorg/tensorflow/lite/Interpreter;

    const-string v8, "rnet/conv5-2/conv5-2"

    invoke-virtual {v7, v8}, Lorg/tensorflow/lite/Interpreter;->getOutputIndex(Ljava/lang/String;)I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v2, v7, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 272
    iget-object v7, p0, Lgo/id/absenmobile/nganjukkab/mtcnn/MTCNN;->rInterpreter:Lorg/tensorflow/lite/Interpreter;

    new-array v8, v4, [Ljava/lang/Object;

    aput-object p1, v8, v5

    invoke-virtual {v7, v8, v2}, Lorg/tensorflow/lite/Interpreter;->runForMultipleInputsOutputs([Ljava/lang/Object;Ljava/util/Map;)V

    const/4 p1, 0x0

    :goto_4c
    if-ge p1, v1, :cond_71

    .line 276
    invoke-virtual {p2, p1}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;

    aget-object v7, v3, p1

    aget v7, v7, v4

    iput v7, v2, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->score:F

    const/4 v2, 0x0

    :goto_5b
    if-ge v2, v6, :cond_6e

    .line 278
    invoke-virtual {p2, p1}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;

    iget-object v7, v7, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->bbr:[F

    aget-object v8, v0, p1

    aget v8, v8, v2

    aput v8, v7, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_5b

    :cond_6e
    add-int/lit8 p1, p1, 0x1

    goto :goto_4c

    :cond_71
    return-void
.end method

.method private square_limit(Ljava/util/Vector;II)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Vector<",
            "Lgo/id/absenmobile/nganjukkab/mtcnn/Box;",
            ">;II)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 69
    :goto_1
    invoke-virtual {p1}, Ljava/util/Vector;->size()I

    move-result v1

    if-ge v0, v1, :cond_1c

    .line 70
    invoke-virtual {p1, v0}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;

    invoke-virtual {v1}, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->toSquareShape()V

    .line 71
    invoke-virtual {p1, v0}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;

    invoke-virtual {v1, p2, p3}, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->limitSquare(II)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1c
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

    .line 353
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    const/4 v1, 0x0

    .line 354
    :goto_6
    invoke-virtual {p0}, Ljava/util/Vector;->size()I

    move-result v2

    if-ge v1, v2, :cond_22

    .line 355
    invoke-virtual {p0, v1}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;

    iget-boolean v2, v2, Lgo/id/absenmobile/nganjukkab/mtcnn/Box;->deleted:Z

    if-nez v2, :cond_1f

    .line 356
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


# virtual methods
.method public detectFaces(Landroid/graphics/Bitmap;I)Ljava/util/Vector;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Bitmap;",
            "I)",
            "Ljava/util/Vector<",
            "Lgo/id/absenmobile/nganjukkab/mtcnn/Box;",
            ">;"
        }
    .end annotation

    .line 51
    :try_start_0
    invoke-direct {p0, p1, p2}, Lgo/id/absenmobile/nganjukkab/mtcnn/MTCNN;->pNet(Landroid/graphics/Bitmap;I)Ljava/util/Vector;

    move-result-object p2

    .line 52
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    invoke-direct {p0, p2, v0, v1}, Lgo/id/absenmobile/nganjukkab/mtcnn/MTCNN;->square_limit(Ljava/util/Vector;II)V

    .line 55
    invoke-direct {p0, p1, p2}, Lgo/id/absenmobile/nganjukkab/mtcnn/MTCNN;->rNet(Landroid/graphics/Bitmap;Ljava/util/Vector;)Ljava/util/Vector;

    move-result-object p2

    .line 56
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    invoke-direct {p0, p2, v0, v1}, Lgo/id/absenmobile/nganjukkab/mtcnn/MTCNN;->square_limit(Ljava/util/Vector;II)V

    .line 59
    invoke-direct {p0, p1, p2}, Lgo/id/absenmobile/nganjukkab/mtcnn/MTCNN;->oNet(Landroid/graphics/Bitmap;Ljava/util/Vector;)Ljava/util/Vector;

    move-result-object p1
    :try_end_22
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_22} :catch_23

    goto :goto_2c

    :catch_23
    move-exception p1

    .line 61
    invoke-virtual {p1}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    .line 62
    new-instance p1, Ljava/util/Vector;

    invoke-direct {p1}, Ljava/util/Vector;-><init>()V

    :goto_2c
    return-object p1
.end method
