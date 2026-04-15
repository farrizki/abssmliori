# classes.dex

.class public Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker;
.super Ljava/lang/Object;
.source "MultiBoxTracker.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker$TrackedRecognition;
    }
.end annotation


# static fields
.field private static final COLORS:[I

.field private static final MIN_SIZE:F = 16.0f

.field private static final TEXT_SIZE_DIP:F = 18.0f


# instance fields
.field private final availableColors:Ljava/util/Queue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Queue<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final borderedText:Lgo/id/absenmobile/nganjukkab/recognizer/environment/BorderedText;

.field private final boxPaint:Landroid/graphics/Paint;

.field private frameHeight:I

.field private frameToCanvasMatrix:Landroid/graphics/Matrix;

.field private frameWidth:I

.field private final logger:Lgo/id/absenmobile/nganjukkab/recognizer/environment/Logger;

.field final screenRects:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/util/Pair<",
            "Ljava/lang/Float;",
            "Landroid/graphics/RectF;",
            ">;>;"
        }
    .end annotation
.end field

.field private sensorOrientation:I

.field private final textSizePx:F

.field private final trackedObjects:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker$TrackedRecognition;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const/16 v0, 0xf

    new-array v0, v0, [I

    const/4 v1, 0x0

    const v2, -0xffff01

    aput v2, v0, v1

    const/4 v1, 0x1

    const/high16 v2, -0x10000

    aput v2, v0, v1

    const/4 v1, 0x2

    const v2, -0xff0100

    aput v2, v0, v1

    const/4 v1, 0x3

    const/16 v2, -0x100

    aput v2, v0, v1

    const/4 v1, 0x4

    const v2, -0xff0001

    aput v2, v0, v1

    const/4 v1, 0x5

    const v2, -0xff01

    aput v2, v0, v1

    const/4 v1, 0x6

    const/4 v2, -0x1

    aput v2, v0, v1

    const-string v1, "#55FF55"

    .line 40
    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x7

    aput v1, v0, v2

    const-string v1, "#FFA500"

    .line 41
    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    const/16 v2, 0x8

    aput v1, v0, v2

    const-string v1, "#FF8888"

    .line 42
    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    const/16 v2, 0x9

    aput v1, v0, v2

    const-string v1, "#AAAAFF"

    .line 43
    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    const/16 v2, 0xa

    aput v1, v0, v2

    const-string v1, "#FFFFAA"

    .line 44
    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    const/16 v2, 0xb

    aput v1, v0, v2

    const-string v1, "#55AAAA"

    .line 45
    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    const/16 v2, 0xc

    aput v1, v0, v2

    const-string v1, "#AA33AA"

    .line 46
    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    const/16 v2, 0xd

    aput v1, v0, v2

    const-string v1, "#0D0068"

    .line 47
    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    const/16 v2, 0xe

    aput v1, v0, v2

    sput-object v0, Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker;->COLORS:[I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 7

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker;->screenRects:Ljava/util/List;

    .line 50
    new-instance v0, Lgo/id/absenmobile/nganjukkab/recognizer/environment/Logger;

    invoke-direct {v0}, Lgo/id/absenmobile/nganjukkab/recognizer/environment/Logger;-><init>()V

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker;->logger:Lgo/id/absenmobile/nganjukkab/recognizer/environment/Logger;

    .line 51
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker;->availableColors:Ljava/util/Queue;

    .line 52
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker;->trackedObjects:Ljava/util/List;

    .line 53
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker;->boxPaint:Landroid/graphics/Paint;

    .line 62
    sget-object v0, Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker;->COLORS:[I

    array-length v1, v0

    const/4 v2, 0x0

    :goto_2a
    if-ge v2, v1, :cond_3a

    aget v3, v0, v2

    .line 63
    iget-object v4, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker;->availableColors:Ljava/util/Queue;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v4, v3}, Ljava/util/Queue;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_2a

    .line 66
    :cond_3a
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker;->boxPaint:Landroid/graphics/Paint;

    const/high16 v1, -0x10000

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 67
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker;->boxPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 68
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker;->boxPaint:Landroid/graphics/Paint;

    const/high16 v1, 0x41200000  # 10.0f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 69
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker;->boxPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 70
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker;->boxPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 71
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker;->boxPaint:Landroid/graphics/Paint;

    const/high16 v1, 0x42c80000  # 100.0f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeMiter(F)V

    const/high16 v0, 0x41900000  # 18.0f

    .line 75
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    const/4 v1, 0x1

    .line 74
    invoke-static {v1, v0, p1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    iput p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker;->textSizePx:F

    .line 76
    new-instance v0, Lgo/id/absenmobile/nganjukkab/recognizer/environment/BorderedText;

    invoke-direct {v0, p1}, Lgo/id/absenmobile/nganjukkab/recognizer/environment/BorderedText;-><init>(F)V

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker;->borderedText:Lgo/id/absenmobile/nganjukkab/recognizer/environment/BorderedText;

    return-void
.end method

.method private getFrameToCanvasMatrix()Landroid/graphics/Matrix;
    .registers 2

    .line 110
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker;->frameToCanvasMatrix:Landroid/graphics/Matrix;

    return-object v0
.end method

.method private processResults(Ljava/util/List;)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;",
            ">;)V"
        }
    .end annotation

    .line 153
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    .line 155
    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker;->screenRects:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 156
    new-instance v1, Landroid/graphics/Matrix;

    invoke-direct {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker;->getFrameToCanvasMatrix()Landroid/graphics/Matrix;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/graphics/Matrix;-><init>(Landroid/graphics/Matrix;)V

    .line 158
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_17
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_a8

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;

    .line 159
    invoke-virtual {v2}, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;->getLocation()Landroid/graphics/RectF;

    move-result-object v4

    if-nez v4, :cond_2b

    goto :goto_17

    .line 162
    :cond_2b
    new-instance v4, Landroid/graphics/RectF;

    invoke-virtual {v2}, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;->getLocation()Landroid/graphics/RectF;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    .line 164
    new-instance v5, Landroid/graphics/RectF;

    invoke-direct {v5}, Landroid/graphics/RectF;-><init>()V

    .line 165
    invoke-virtual {v1, v5, v4}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    .line 167
    iget-object v6, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker;->logger:Lgo/id/absenmobile/nganjukkab/recognizer/environment/Logger;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Result! Frame: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 168
    invoke-virtual {v2}, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;->getLocation()Landroid/graphics/RectF;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v8, " mapped to screen:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    new-array v8, v3, [Ljava/lang/Object;

    .line 167
    invoke-virtual {v6, v7, v8}, Lgo/id/absenmobile/nganjukkab/recognizer/environment/Logger;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 170
    iget-object v6, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker;->screenRects:Ljava/util/List;

    new-instance v7, Landroid/util/Pair;

    invoke-virtual {v2}, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;->getDistance()Ljava/lang/Float;

    move-result-object v8

    invoke-direct {v7, v8, v5}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v6, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 172
    invoke-virtual {v4}, Landroid/graphics/RectF;->width()F

    move-result v5

    const/high16 v6, 0x41800000  # 16.0f

    cmpg-float v5, v5, v6

    if-ltz v5, :cond_8e

    invoke-virtual {v4}, Landroid/graphics/RectF;->height()F

    move-result v5

    cmpg-float v5, v5, v6

    if-gez v5, :cond_81

    goto :goto_8e

    .line 177
    :cond_81
    new-instance v3, Landroid/util/Pair;

    invoke-virtual {v2}, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;->getDistance()Ljava/lang/Float;

    move-result-object v4

    invoke-direct {v3, v4, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_17

    .line 173
    :cond_8e
    :goto_8e
    iget-object v2, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker;->logger:Lgo/id/absenmobile/nganjukkab/recognizer/environment/Logger;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Degenerate rectangle! "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {v2, v4, v3}, Lgo/id/absenmobile/nganjukkab/recognizer/environment/Logger;->w(Ljava/lang/String;[Ljava/lang/Object;)V

    goto/16 :goto_17

    .line 180
    :cond_a8
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker;->trackedObjects:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 181
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_bd

    .line 182
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker;->logger:Lgo/id/absenmobile/nganjukkab/recognizer/environment/Logger;

    new-array v0, v3, [Ljava/lang/Object;

    const-string v1, "Nothing to track, aborting."

    invoke-virtual {p1, v1, v0}, Lgo/id/absenmobile/nganjukkab/recognizer/environment/Logger;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 186
    :cond_bd
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_c1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_12b

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Pair;

    .line 187
    new-instance v1, Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker$TrackedRecognition;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker$TrackedRecognition;-><init>(Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker$1;)V

    .line 188
    iget-object v2, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Float;

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    iput v2, v1, Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker$TrackedRecognition;->detectionConfidence:F

    .line 189
    new-instance v2, Landroid/graphics/RectF;

    iget-object v3, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v3, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;

    invoke-virtual {v3}, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;->getLocation()Landroid/graphics/RectF;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    iput-object v2, v1, Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker$TrackedRecognition;->location:Landroid/graphics/RectF;

    .line 190
    iget-object v2, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v2, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;

    invoke-virtual {v2}, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;->getTitle()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker$TrackedRecognition;->title:Ljava/lang/String;

    .line 191
    iget-object v2, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v2, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;

    invoke-virtual {v2}, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;->getColor()Ljava/lang/Integer;

    move-result-object v2

    if-eqz v2, :cond_10f

    .line 192
    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;

    invoke-virtual {v0}, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;->getColor()Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, v1, Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker$TrackedRecognition;->color:I

    goto :goto_11b

    .line 194
    :cond_10f
    sget-object v0, Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker;->COLORS:[I

    iget-object v2, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker;->trackedObjects:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    aget v0, v0, v2

    iput v0, v1, Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker$TrackedRecognition;->color:I

    .line 197
    :goto_11b
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker;->trackedObjects:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 199
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker;->trackedObjects:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    sget-object v1, Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker;->COLORS:[I

    array-length v1, v1

    if-lt v0, v1, :cond_c1

    :cond_12b
    return-void
.end method


# virtual methods
.method public declared-synchronized draw(Landroid/graphics/Canvas;)V
    .registers 12

    monitor-enter p0

    .line 114
    :try_start_1
    iget v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker;->sensorOrientation:I

    rem-int/lit16 v0, v0, 0xb4

    const/16 v1, 0x5a

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v0, v1, :cond_d

    const/4 v0, 0x1

    goto :goto_e

    :cond_d
    const/4 v0, 0x0

    .line 117
    :goto_e
    invoke-virtual {p1}, Landroid/graphics/Canvas;->getHeight()I

    move-result v1

    int-to-float v1, v1

    if-eqz v0, :cond_18

    iget v4, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker;->frameWidth:I

    goto :goto_1a

    :cond_18
    iget v4, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker;->frameHeight:I

    :goto_1a
    int-to-float v4, v4

    div-float/2addr v1, v4

    .line 118
    invoke-virtual {p1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v4

    int-to-float v4, v4

    if-eqz v0, :cond_26

    iget v5, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker;->frameHeight:I

    goto :goto_28

    :cond_26
    iget v5, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker;->frameWidth:I

    :goto_28
    int-to-float v5, v5

    div-float/2addr v4, v5

    .line 116
    invoke-static {v1, v4}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 119
    iget v4, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker;->frameWidth:I

    iget v5, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker;->frameHeight:I

    if-eqz v0, :cond_36

    move v6, v5

    goto :goto_37

    :cond_36
    move v6, v4

    :goto_37
    int-to-float v6, v6

    mul-float v6, v6, v1

    float-to-int v6, v6

    if-eqz v0, :cond_3f

    move v0, v4

    goto :goto_40

    :cond_3f
    move v0, v5

    :goto_40
    int-to-float v0, v0

    mul-float v1, v1, v0

    float-to-int v7, v1

    .line 124
    iget v8, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker;->sensorOrientation:I

    const/4 v9, 0x0

    .line 120
    invoke-static/range {v4 .. v9}, Lgo/id/absenmobile/nganjukkab/recognizer/environment/ImageUtils;->getTransformationMatrix(IIIIIZ)Landroid/graphics/Matrix;

    move-result-object v0

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker;->frameToCanvasMatrix:Landroid/graphics/Matrix;

    .line 127
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker;->trackedObjects:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_53
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_db

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker$TrackedRecognition;

    .line 128
    new-instance v4, Landroid/graphics/RectF;

    iget-object v5, v1, Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker$TrackedRecognition;->location:Landroid/graphics/RectF;

    invoke-direct {v4, v5}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    .line 130
    invoke-direct {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker;->getFrameToCanvasMatrix()Landroid/graphics/Matrix;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    .line 131
    iget-object v5, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker;->boxPaint:Landroid/graphics/Paint;

    iget v6, v1, Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker$TrackedRecognition;->color:I

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 133
    invoke-virtual {v4}, Landroid/graphics/RectF;->width()F

    move-result v5

    invoke-virtual {v4}, Landroid/graphics/RectF;->height()F

    move-result v6

    invoke-static {v5, v6}, Ljava/lang/Math;->min(FF)F

    move-result v5

    const/high16 v6, 0x41000000  # 8.0f

    div-float/2addr v5, v6

    .line 134
    iget-object v6, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker;->boxPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v5, v5, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 138
    iget v6, v1, Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker$TrackedRecognition;->detectionConfidence:F

    const/4 v7, 0x0

    cmpg-float v6, v6, v7

    if-gez v6, :cond_92

    const-string v6, ""

    goto :goto_b3

    .line 140
    :cond_92
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "%.2f"

    new-array v8, v2, [Ljava/lang/Object;

    iget v9, v1, Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker$TrackedRecognition;->detectionConfidence:F

    invoke-static {v9}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    aput-object v9, v8, v3

    invoke-static {v7, v8}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ""

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 143
    :goto_b3
    iget-object v7, v1, Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker$TrackedRecognition;->title:Ljava/lang/String;

    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_ca

    const-string v7, "%s %s"

    const/4 v8, 0x2

    new-array v8, v8, [Ljava/lang/Object;

    .line 144
    iget-object v1, v1, Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker$TrackedRecognition;->title:Ljava/lang/String;

    aput-object v1, v8, v3

    aput-object v6, v8, v2

    invoke-static {v7, v8}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    :cond_ca
    move-object v8, v6

    .line 147
    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker;->borderedText:Lgo/id/absenmobile/nganjukkab/recognizer/environment/BorderedText;

    iget v6, v4, Landroid/graphics/RectF;->left:F

    add-float/2addr v6, v5

    iget v7, v4, Landroid/graphics/RectF;->top:F

    iget-object v9, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker;->boxPaint:Landroid/graphics/Paint;

    move-object v4, v1

    move-object v5, p1

    invoke-virtual/range {v4 .. v9}, Lgo/id/absenmobile/nganjukkab/recognizer/environment/BorderedText;->drawText(Landroid/graphics/Canvas;FFLjava/lang/String;Landroid/graphics/Paint;)V
    :try_end_d9
    .catchall {:try_start_1 .. :try_end_d9} :catchall_dd

    goto/16 :goto_53

    .line 150
    :cond_db
    monitor-exit p0

    return-void

    :catchall_dd
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized drawDebug(Landroid/graphics/Canvas;)V
    .registers 11

    monitor-enter p0

    .line 87
    :try_start_1
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    const/4 v1, -0x1

    .line 88
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v1, 0x42700000  # 60.0f

    .line 89
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 91
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    const/high16 v2, -0x10000

    .line 92
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    const/16 v2, 0xc8

    .line 93
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 94
    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 96
    iget-object v2, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker;->screenRects:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_29
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_77

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/util/Pair;

    .line 97
    iget-object v4, v3, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v4, Landroid/graphics/RectF;

    .line 98
    invoke-virtual {p1, v4, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 99
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, ""

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v3, Landroid/util/Pair;->first:Ljava/lang/Object;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    iget v6, v4, Landroid/graphics/RectF;->left:F

    iget v7, v4, Landroid/graphics/RectF;->top:F

    invoke-virtual {p1, v5, v6, v7, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 100
    iget-object v5, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker;->borderedText:Lgo/id/absenmobile/nganjukkab/recognizer/environment/BorderedText;

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerX()F

    move-result v6

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, ""

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v3, Landroid/util/Pair;->first:Ljava/lang/Object;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, p1, v6, v4, v3}, Lgo/id/absenmobile/nganjukkab/recognizer/environment/BorderedText;->drawText(Landroid/graphics/Canvas;FFLjava/lang/String;)V
    :try_end_76
    .catchall {:try_start_1 .. :try_end_76} :catchall_79

    goto :goto_29

    .line 102
    :cond_77
    monitor-exit p0

    return-void

    :catchall_79
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized setFrameConfiguration(III)V
    .registers 4

    monitor-enter p0

    .line 81
    :try_start_1
    iput p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker;->frameWidth:I

    .line 82
    iput p2, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker;->frameHeight:I

    .line 83
    iput p3, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker;->sensorOrientation:I
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_9

    .line 84
    monitor-exit p0

    return-void

    :catchall_9
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized trackResults(Ljava/util/List;J)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;",
            ">;J)V"
        }
    .end annotation

    monitor-enter p0

    .line 105
    :try_start_1
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker;->logger:Lgo/id/absenmobile/nganjukkab/recognizer/environment/Logger;

    const-string v1, "Processing %d results from %d"

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    const/4 v3, 0x1

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    aput-object p2, v2, v3

    invoke-virtual {v0, v1, v2}, Lgo/id/absenmobile/nganjukkab/recognizer/environment/Logger;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 106
    invoke-direct {p0, p1}, Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker;->processResults(Ljava/util/List;)V
    :try_end_20
    .catchall {:try_start_1 .. :try_end_20} :catchall_22

    .line 107
    monitor-exit p0

    return-void

    :catchall_22
    move-exception p1

    monitor-exit p0

    throw p1
.end method
