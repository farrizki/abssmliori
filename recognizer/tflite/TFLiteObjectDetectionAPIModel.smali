# classes.dex

.class public Lgo/id/absenmobile/nganjukkab/recognizer/tflite/TFLiteObjectDetectionAPIModel;
.super Ljava/lang/Object;
.source "TFLiteObjectDetectionAPIModel.java"

# interfaces
.implements Lgo/id/absenmobile/nganjukkab/recognizer/tflite/SimilarityClassifier;


# static fields
.field private static final IMAGE_MEAN:F = 128.0f

.field private static final IMAGE_STD:F = 128.0f

.field private static final LOGGER:Lgo/id/absenmobile/nganjukkab/recognizer/environment/Logger;

.field private static final NUM_DETECTIONS:I = 0x1

.field private static final NUM_THREADS:I = 0x4

.field private static final OUTPUT_SIZE:I = 0xc0


# instance fields
.field private imgData:Ljava/nio/ByteBuffer;

.field private inputSize:I

.field private intValues:[I

.field private isModelQuantized:Z

.field private final labels:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private numDetections:[F

.field private output:[[F

.field private outputClasses:[[F

.field private outputLocations:[[[F

.field private outputScores:[[F

.field private final registered:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;",
            ">;"
        }
    .end annotation
.end field

.field private tfLite:Lorg/tensorflow/lite/Interpreter;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 32
    new-instance v0, Lgo/id/absenmobile/nganjukkab/recognizer/environment/Logger;

    invoke-direct {v0}, Lgo/id/absenmobile/nganjukkab/recognizer/environment/Logger;-><init>()V

    sput-object v0, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/TFLiteObjectDetectionAPIModel;->LOGGER:Lgo/id/absenmobile/nganjukkab/recognizer/environment/Logger;

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/TFLiteObjectDetectionAPIModel;->labels:Ljava/util/Vector;

    .line 73
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/TFLiteObjectDetectionAPIModel;->registered:Ljava/util/HashMap;

    return-void
.end method

.method public static create(Landroid/content/res/AssetManager;Ljava/lang/String;Ljava/lang/String;IZ)Lgo/id/absenmobile/nganjukkab/recognizer/tflite/SimilarityClassifier;
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 113
    const-class v0, F

    new-instance v1, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/TFLiteObjectDetectionAPIModel;

    invoke-direct {v1}, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/TFLiteObjectDetectionAPIModel;-><init>()V

    const-string v2, "file:///android_asset/"

    .line 115
    invoke-virtual {p2, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p2

    const/4 v2, 0x1

    aget-object p2, p2, v2

    .line 117
    invoke-virtual {p0, p2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p2

    .line 118
    new-instance v3, Ljava/io/BufferedReader;

    new-instance v4, Ljava/io/InputStreamReader;

    invoke-direct {v4, p2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v3, v4}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 120
    :goto_1e
    invoke-virtual {v3}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_32

    .line 121
    sget-object v4, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/TFLiteObjectDetectionAPIModel;->LOGGER:Lgo/id/absenmobile/nganjukkab/recognizer/environment/Logger;

    const/4 v5, 0x0

    new-array v5, v5, [Ljava/lang/Object;

    invoke-virtual {v4, p2, v5}, Lgo/id/absenmobile/nganjukkab/recognizer/environment/Logger;->w(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 122
    iget-object v4, v1, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/TFLiteObjectDetectionAPIModel;->labels:Ljava/util/Vector;

    invoke-virtual {v4, p2}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    goto :goto_1e

    .line 124
    :cond_32
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V

    .line 126
    iput p3, v1, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/TFLiteObjectDetectionAPIModel;->inputSize:I

    .line 129
    :try_start_37
    new-instance p2, Lorg/tensorflow/lite/Interpreter;

    invoke-static {p0, p1}, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/TFLiteObjectDetectionAPIModel;->loadModelFile(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/nio/MappedByteBuffer;

    move-result-object p0

    invoke-direct {p2, p0}, Lorg/tensorflow/lite/Interpreter;-><init>(Ljava/nio/MappedByteBuffer;)V

    iput-object p2, v1, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/TFLiteObjectDetectionAPIModel;->tfLite:Lorg/tensorflow/lite/Interpreter;
    :try_end_42
    .catch Ljava/lang/Exception; {:try_start_37 .. :try_end_42} :catch_9c

    .line 134
    iput-boolean p4, v1, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/TFLiteObjectDetectionAPIModel;->isModelQuantized:Z

    const/4 p0, 0x4

    if-eqz p4, :cond_49

    const/4 p1, 0x1

    goto :goto_4a

    :cond_49
    const/4 p1, 0x4

    .line 142
    :goto_4a
    iget p2, v1, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/TFLiteObjectDetectionAPIModel;->inputSize:I

    mul-int/lit8 p3, p2, 0x1

    mul-int p3, p3, p2

    const/4 p2, 0x3

    mul-int/lit8 p3, p3, 0x3

    mul-int p3, p3, p1

    invoke-static {p3}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    iput-object p1, v1, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/TFLiteObjectDetectionAPIModel;->imgData:Ljava/nio/ByteBuffer;

    .line 143
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 144
    iget p1, v1, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/TFLiteObjectDetectionAPIModel;->inputSize:I

    mul-int p1, p1, p1

    new-array p1, p1, [I

    iput-object p1, v1, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/TFLiteObjectDetectionAPIModel;->intValues:[I

    .line 146
    iget-object p1, v1, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/TFLiteObjectDetectionAPIModel;->tfLite:Lorg/tensorflow/lite/Interpreter;

    invoke-virtual {p1, p0}, Lorg/tensorflow/lite/Interpreter;->setNumThreads(I)V

    new-array p0, p2, [I

    .line 147
    fill-array-data p0, :array_a4

    invoke-static {v0, p0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [[[F

    iput-object p0, v1, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/TFLiteObjectDetectionAPIModel;->outputLocations:[[[F

    const/4 p0, 0x2

    new-array p1, p0, [I

    .line 148
    fill-array-data p1, :array_ae

    invoke-static {v0, p1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [[F

    iput-object p1, v1, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/TFLiteObjectDetectionAPIModel;->outputClasses:[[F

    new-array p0, p0, [I

    .line 149
    fill-array-data p0, :array_b6

    invoke-static {v0, p0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [[F

    iput-object p0, v1, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/TFLiteObjectDetectionAPIModel;->outputScores:[[F

    new-array p0, v2, [F

    .line 150
    iput-object p0, v1, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/TFLiteObjectDetectionAPIModel;->numDetections:[F

    return-object v1

    :catch_9c
    move-exception p0

    .line 131
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    nop

    :array_a4
    .array-data 4
        0x1
        0x1
        0x4
    .end array-data

    :array_ae
    .array-data 4
        0x1
        0x1
    .end array-data

    :array_b6
    .array-data 4
        0x1
        0x1
    .end array-data
.end method

.method private findNearest([F)Landroid/util/Pair;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([F)",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation

    .line 159
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/TFLiteObjectDetectionAPIModel;->registered:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :cond_b
    :goto_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_57

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 160
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 161
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;

    invoke-virtual {v2}, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;->getExtra()[[F

    move-result-object v2

    const/4 v4, 0x0

    aget-object v2, v2, v4

    const/4 v5, 0x0

    .line 164
    :goto_2b
    array-length v6, p1

    if-ge v4, v6, :cond_39

    .line 165
    aget v6, p1, v4

    aget v7, v2, v4

    sub-float/2addr v6, v7

    mul-float v6, v6, v6

    add-float/2addr v5, v6

    add-int/lit8 v4, v4, 0x1

    goto :goto_2b

    :cond_39
    float-to-double v4, v5

    .line 168
    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    double-to-float v2, v4

    if-eqz v1, :cond_4d

    .line 169
    iget-object v4, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Float;

    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    move-result v4

    cmpg-float v4, v2, v4

    if-gez v4, :cond_b

    .line 170
    :cond_4d
    new-instance v1, Landroid/util/Pair;

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-direct {v1, v3, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_b

    :cond_57
    return-object v1
.end method

.method private static loadModelFile(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/nio/MappedByteBuffer;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 88
    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->openFd(Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;

    move-result-object p0

    .line 89
    new-instance p1, Ljava/io/FileInputStream;

    invoke-virtual {p0}, Landroid/content/res/AssetFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/FileDescriptor;)V

    .line 90
    invoke-virtual {p1}, Ljava/io/FileInputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v1

    .line 91
    invoke-virtual {p0}, Landroid/content/res/AssetFileDescriptor;->getStartOffset()J

    move-result-wide v3

    .line 92
    invoke-virtual {p0}, Landroid/content/res/AssetFileDescriptor;->getDeclaredLength()J

    move-result-wide v5

    .line 93
    sget-object v2, Ljava/nio/channels/FileChannel$MapMode;->READ_ONLY:Ljava/nio/channels/FileChannel$MapMode;

    invoke-virtual/range {v1 .. v6}, Ljava/nio/channels/FileChannel;->map(Ljava/nio/channels/FileChannel$MapMode;JJ)Ljava/nio/MappedByteBuffer;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public close()V
    .registers 1

    return-void
.end method

.method public enableStatLogging(Z)V
    .registers 2

    return-void
.end method

.method public getStatString()Ljava/lang/String;
    .registers 2

    const-string v0, ""

    return-object v0
.end method

.method public recognizeImage(Landroid/graphics/Bitmap;Z)Ljava/util/List;
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Bitmap;",
            "Z)",
            "Ljava/util/List<",
            "Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;",
            ">;"
        }
    .end annotation

    const-string v0, "recognizeImage"

    .line 184
    invoke-static {v0}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    const-string v0, "preprocessBitmap"

    .line 186
    invoke-static {v0}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    .line 189
    iget-object v2, p0, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/TFLiteObjectDetectionAPIModel;->intValues:[I

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v1, p1

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 191
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/TFLiteObjectDetectionAPIModel;->imgData:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    const/4 p1, 0x0

    const/4 v0, 0x0

    .line 192
    :goto_26
    iget v1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/TFLiteObjectDetectionAPIModel;->inputSize:I

    if-ge v0, v1, :cond_81

    const/4 v1, 0x0

    .line 193
    :goto_2b
    iget v2, p0, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/TFLiteObjectDetectionAPIModel;->inputSize:I

    if-ge v1, v2, :cond_7e

    .line 194
    iget-object v3, p0, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/TFLiteObjectDetectionAPIModel;->intValues:[I

    mul-int v2, v2, v0

    add-int/2addr v2, v1

    aget v2, v3, v2

    .line 195
    iget-boolean v3, p0, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/TFLiteObjectDetectionAPIModel;->isModelQuantized:Z

    if-eqz v3, :cond_57

    .line 197
    iget-object v3, p0, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/TFLiteObjectDetectionAPIModel;->imgData:Ljava/nio/ByteBuffer;

    shr-int/lit8 v4, v2, 0x10

    and-int/lit16 v4, v4, 0xff

    int-to-byte v4, v4

    invoke-virtual {v3, v4}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 198
    iget-object v3, p0, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/TFLiteObjectDetectionAPIModel;->imgData:Ljava/nio/ByteBuffer;

    shr-int/lit8 v4, v2, 0x8

    and-int/lit16 v4, v4, 0xff

    int-to-byte v4, v4

    invoke-virtual {v3, v4}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 199
    iget-object v3, p0, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/TFLiteObjectDetectionAPIModel;->imgData:Ljava/nio/ByteBuffer;

    and-int/lit16 v2, v2, 0xff

    int-to-byte v2, v2

    invoke-virtual {v3, v2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    goto :goto_7b

    .line 201
    :cond_57
    iget-object v3, p0, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/TFLiteObjectDetectionAPIModel;->imgData:Ljava/nio/ByteBuffer;

    shr-int/lit8 v4, v2, 0x10

    and-int/lit16 v4, v4, 0xff

    int-to-float v4, v4

    const/high16 v5, 0x43000000  # 128.0f

    sub-float/2addr v4, v5

    div-float/2addr v4, v5

    invoke-virtual {v3, v4}, Ljava/nio/ByteBuffer;->putFloat(F)Ljava/nio/ByteBuffer;

    .line 202
    iget-object v3, p0, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/TFLiteObjectDetectionAPIModel;->imgData:Ljava/nio/ByteBuffer;

    shr-int/lit8 v4, v2, 0x8

    and-int/lit16 v4, v4, 0xff

    int-to-float v4, v4

    sub-float/2addr v4, v5

    div-float/2addr v4, v5

    invoke-virtual {v3, v4}, Ljava/nio/ByteBuffer;->putFloat(F)Ljava/nio/ByteBuffer;

    .line 203
    iget-object v3, p0, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/TFLiteObjectDetectionAPIModel;->imgData:Ljava/nio/ByteBuffer;

    and-int/lit16 v2, v2, 0xff

    int-to-float v2, v2

    sub-float/2addr v2, v5

    div-float/2addr v2, v5

    invoke-virtual {v3, v2}, Ljava/nio/ByteBuffer;->putFloat(F)Ljava/nio/ByteBuffer;

    :goto_7b
    add-int/lit8 v1, v1, 0x1

    goto :goto_2b

    :cond_7e
    add-int/lit8 v0, v0, 0x1

    goto :goto_26

    .line 207
    :cond_81
    invoke-static {}, Landroid/os/Trace;->endSection()V

    const-string v0, "feed"

    .line 210
    invoke-static {v0}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    .line 212
    iget-object v2, p0, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/TFLiteObjectDetectionAPIModel;->imgData:Ljava/nio/ByteBuffer;

    aput-object v2, v1, p1

    .line 214
    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 217
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    const/4 v3, 0x2

    new-array v3, v3, [I

    .line 219
    fill-array-data v3, :array_122

    const-class v4, F

    invoke-static {v4, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [[F

    .line 220
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v2, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "run"

    .line 223
    invoke-static {v4}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    .line 224
    iget-object v4, p0, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/TFLiteObjectDetectionAPIModel;->tfLite:Lorg/tensorflow/lite/Interpreter;

    invoke-virtual {v4, v1, v2}, Lorg/tensorflow/lite/Interpreter;->runForMultipleInputsOutputs([Ljava/lang/Object;Ljava/util/Map;)V

    .line 225
    invoke-static {}, Landroid/os/Trace;->endSection()V

    const v1, 0x7f7fffff  # Float.MAX_VALUE

    .line 232
    iget-object v2, p0, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/TFLiteObjectDetectionAPIModel;->registered:Ljava/util/HashMap;

    invoke-virtual {v2}, Ljava/util/HashMap;->size()I

    move-result v2

    if-lez v2, :cond_fa

    .line 233
    aget-object v2, v3, p1

    invoke-direct {p0, v2}, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/TFLiteObjectDetectionAPIModel;->findNearest([F)Landroid/util/Pair;

    move-result-object v2

    if-eqz v2, :cond_fa

    .line 235
    iget-object v1, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    .line 237
    iget-object v2, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Float;

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    .line 238
    sget-object v4, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/TFLiteObjectDetectionAPIModel;->LOGGER:Lgo/id/absenmobile/nganjukkab/recognizer/environment/Logger;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "nearest: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " - distance: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    new-array p1, p1, [Ljava/lang/Object;

    invoke-virtual {v4, v5, p1}, Lgo/id/absenmobile/nganjukkab/recognizer/environment/Logger;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_100

    :cond_fa
    const-string p1, "?"

    move-object v1, p1

    const v2, 0x7f7fffff  # Float.MAX_VALUE

    .line 244
    :goto_100
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 245
    new-instance v0, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;

    .line 248
    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    new-instance v4, Landroid/graphics/RectF;

    invoke-direct {v4}, Landroid/graphics/RectF;-><init>()V

    const-string v5, "0"

    invoke-direct {v0, v5, v1, v2, v4}, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Float;Landroid/graphics/RectF;)V

    .line 251
    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    if-eqz p2, :cond_11d

    .line 254
    invoke-virtual {v0, v3}, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;->setExtra([[F)V

    .line 257
    :cond_11d
    invoke-static {}, Landroid/os/Trace;->endSection()V

    return-object p1

    nop

    :array_122
    .array-data 4
        0x1
        0xc0
    .end array-data
.end method

.method public register(Ljava/lang/String;Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;)V
    .registers 4

    .line 77
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/TFLiteObjectDetectionAPIModel;->registered:Ljava/util/HashMap;

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public setNumThreads(I)V
    .registers 3

    .line 275
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/TFLiteObjectDetectionAPIModel;->tfLite:Lorg/tensorflow/lite/Interpreter;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1}, Lorg/tensorflow/lite/Interpreter;->setNumThreads(I)V

    :cond_7
    return-void
.end method

.method public setUseNNAPI(Z)V
    .registers 3

    .line 280
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/TFLiteObjectDetectionAPIModel;->tfLite:Lorg/tensorflow/lite/Interpreter;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1}, Lorg/tensorflow/lite/Interpreter;->setUseNNAPI(Z)V

    :cond_7
    return-void
.end method
