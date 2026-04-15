# classes.dex

.class public Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;
.super Ljava/lang/Object;
.source "Recognition.java"


# instance fields
.field private color:Ljava/lang/Integer;

.field private crop:Landroid/graphics/Bitmap;

.field private final distance:Ljava/lang/Float;

.field private extra:[[F

.field private final id:Ljava/lang/String;

.field private location:Landroid/graphics/RectF;

.field private title:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Float;Landroid/graphics/RectF;)V
    .registers 5

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;->id:Ljava/lang/String;

    .line 37
    iput-object p2, p0, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;->title:Ljava/lang/String;

    .line 38
    iput-object p3, p0, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;->distance:Ljava/lang/Float;

    .line 39
    iput-object p4, p0, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;->location:Landroid/graphics/RectF;

    const/4 p1, 0x0

    .line 40
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;->color:Ljava/lang/Integer;

    .line 41
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;->extra:[[F

    .line 42
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;->crop:Landroid/graphics/Bitmap;

    return-void
.end method


# virtual methods
.method public getColor()Ljava/lang/Integer;
    .registers 2

    .line 104
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;->color:Ljava/lang/Integer;

    return-object v0
.end method

.method public getCrop()Landroid/graphics/Bitmap;
    .registers 2

    .line 112
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;->crop:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public getDistance()Ljava/lang/Float;
    .registers 2

    .line 70
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;->distance:Ljava/lang/Float;

    return-object v0
.end method

.method public getExtra()[[F
    .registers 2

    .line 54
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;->extra:[[F

    return-object v0
.end method

.method public getId()Ljava/lang/String;
    .registers 2

    .line 62
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;->id:Ljava/lang/String;

    return-object v0
.end method

.method public getLocation()Landroid/graphics/RectF;
    .registers 3

    .line 74
    new-instance v0, Landroid/graphics/RectF;

    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;->location:Landroid/graphics/RectF;

    invoke-direct {v0, v1}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
    .registers 2

    .line 66
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;->title:Ljava/lang/String;

    return-object v0
.end method

.method public setColor(Ljava/lang/Integer;)V
    .registers 2

    .line 58
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;->color:Ljava/lang/Integer;

    return-void
.end method

.method public setCrop(Landroid/graphics/Bitmap;)V
    .registers 2

    .line 108
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;->crop:Landroid/graphics/Bitmap;

    return-void
.end method

.method public setExtra([[F)V
    .registers 2

    .line 50
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;->extra:[[F

    return-void
.end method

.method public setLocation(Landroid/graphics/RectF;)V
    .registers 2

    .line 78
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;->location:Landroid/graphics/RectF;

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .registers 2

    .line 46
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;->title:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 84
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;->id:Ljava/lang/String;

    const-string v1, ""

    if-eqz v0, :cond_21

    .line 85
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "] "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 88
    :cond_21
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;->title:Ljava/lang/String;

    const-string v2, " "

    if-eqz v0, :cond_3b

    .line 89
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;->title:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 96
    :cond_3b
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;->location:Landroid/graphics/RectF;

    if-eqz v0, :cond_53

    .line 97
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;->location:Landroid/graphics/RectF;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 100
    :cond_53
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
