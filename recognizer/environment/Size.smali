# classes.dex

.class public Lgo/id/absenmobile/nganjukkab/recognizer/environment/Size;
.super Ljava/lang/Object;
.source "Size.java"

# interfaces
.implements Ljava/lang/Comparable;
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Lgo/id/absenmobile/nganjukkab/recognizer/environment/Size;",
        ">;",
        "Ljava/io/Serializable;"
    }
.end annotation


# static fields
.field public static final serialVersionUID:J = 0x6ab7b04cf27fbe29L


# instance fields
.field public final height:I

.field public final width:I


# direct methods
.method public constructor <init>(II)V
    .registers 3

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    iput p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/environment/Size;->width:I

    .line 24
    iput p2, p0, Lgo/id/absenmobile/nganjukkab/recognizer/environment/Size;->height:I

    return-void
.end method

.method public constructor <init>(Landroid/graphics/Bitmap;)V
    .registers 3

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    iput v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/environment/Size;->width:I

    .line 29
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p1

    iput p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/environment/Size;->height:I

    return-void
.end method

.method public static final dimensionsAsString(II)Ljava/lang/String;
    .registers 3

    .line 95
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "x"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getRotatedSize(Lgo/id/absenmobile/nganjukkab/recognizer/environment/Size;I)Lgo/id/absenmobile/nganjukkab/recognizer/environment/Size;
    .registers 3

    .line 40
    rem-int/lit16 p1, p1, 0xb4

    if-eqz p1, :cond_e

    .line 42
    new-instance p1, Lgo/id/absenmobile/nganjukkab/recognizer/environment/Size;

    iget v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/environment/Size;->height:I

    iget p0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/environment/Size;->width:I

    invoke-direct {p1, v0, p0}, Lgo/id/absenmobile/nganjukkab/recognizer/environment/Size;-><init>(II)V

    return-object p1

    :cond_e
    return-object p0
.end method

.method public static parseFromString(Ljava/lang/String;)Lgo/id/absenmobile/nganjukkab/recognizer/environment/Size;
    .registers 4

    .line 48
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return-object v1

    .line 52
    :cond_8
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v0, "x"

    .line 55
    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 56
    array-length v0, p0

    const/4 v2, 0x2

    if-ne v0, v2, :cond_2a

    const/4 v0, 0x0

    .line 58
    :try_start_17
    aget-object v0, p0, v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    const/4 v2, 0x1

    .line 59
    aget-object p0, p0, v2

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    .line 60
    new-instance v2, Lgo/id/absenmobile/nganjukkab/recognizer/environment/Size;

    invoke-direct {v2, v0, p0}, Lgo/id/absenmobile/nganjukkab/recognizer/environment/Size;-><init>(II)V
    :try_end_29
    .catch Ljava/lang/NumberFormatException; {:try_start_17 .. :try_end_29} :catch_2a

    return-object v2

    :catch_2a
    :cond_2a
    return-object v1
.end method

.method public static sizeListToString(Ljava/util/List;)Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lgo/id/absenmobile/nganjukkab/recognizer/environment/Size;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    if-eqz p0, :cond_3b

    .line 85
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_3b

    const/4 v0, 0x0

    .line 86
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lgo/id/absenmobile/nganjukkab/recognizer/environment/Size;

    invoke-virtual {v0}, Lgo/id/absenmobile/nganjukkab/recognizer/environment/Size;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    .line 87
    :goto_14
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_3d

    .line 88
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ","

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lgo/id/absenmobile/nganjukkab/recognizer/environment/Size;

    invoke-virtual {v0}, Lgo/id/absenmobile/nganjukkab/recognizer/environment/Size;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    add-int/lit8 v1, v1, 0x1

    goto :goto_14

    :cond_3b
    const-string v0, ""

    :cond_3d
    return-object v0
.end method

.method public static sizeStringToList(Ljava/lang/String;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lgo/id/absenmobile/nganjukkab/recognizer/environment/Size;",
            ">;"
        }
    .end annotation

    .line 70
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-eqz p0, :cond_1f

    const-string v1, ","

    .line 72
    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 73
    array-length v1, p0

    const/4 v2, 0x0

    :goto_f
    if-ge v2, v1, :cond_1f

    aget-object v3, p0, v2

    .line 74
    invoke-static {v3}, Lgo/id/absenmobile/nganjukkab/recognizer/environment/Size;->parseFromString(Ljava/lang/String;)Lgo/id/absenmobile/nganjukkab/recognizer/environment/Size;

    move-result-object v3

    if-eqz v3, :cond_1c

    .line 76
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1c
    add-int/lit8 v2, v2, 0x1

    goto :goto_f

    :cond_1f
    return-object v0
.end method


# virtual methods
.method public final aspectRatio()F
    .registers 3

    .line 99
    iget v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/environment/Size;->width:I

    int-to-float v0, v0

    iget v1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/environment/Size;->height:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    return v0
.end method

.method public compareTo(Lgo/id/absenmobile/nganjukkab/recognizer/environment/Size;)I
    .registers 4

    .line 104
    iget v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/environment/Size;->width:I

    iget v1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/environment/Size;->height:I

    mul-int v0, v0, v1

    iget v1, p1, Lgo/id/absenmobile/nganjukkab/recognizer/environment/Size;->width:I

    iget p1, p1, Lgo/id/absenmobile/nganjukkab/recognizer/environment/Size;->height:I

    mul-int v1, v1, p1

    sub-int/2addr v0, v1

    return v0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .registers 2

    .line 13
    check-cast p1, Lgo/id/absenmobile/nganjukkab/recognizer/environment/Size;

    invoke-virtual {p0, p1}, Lgo/id/absenmobile/nganjukkab/recognizer/environment/Size;->compareTo(Lgo/id/absenmobile/nganjukkab/recognizer/environment/Size;)I

    move-result p1

    return p1
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 113
    :cond_4
    instance-of v1, p1, Lgo/id/absenmobile/nganjukkab/recognizer/environment/Size;

    if-nez v1, :cond_9

    return v0

    .line 117
    :cond_9
    check-cast p1, Lgo/id/absenmobile/nganjukkab/recognizer/environment/Size;

    .line 118
    iget v1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/environment/Size;->width:I

    iget v2, p1, Lgo/id/absenmobile/nganjukkab/recognizer/environment/Size;->width:I

    if-ne v1, v2, :cond_18

    iget v1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/environment/Size;->height:I

    iget p1, p1, Lgo/id/absenmobile/nganjukkab/recognizer/environment/Size;->height:I

    if-ne v1, p1, :cond_18

    const/4 v0, 0x1

    :cond_18
    return v0
.end method

.method public hashCode()I
    .registers 3

    .line 123
    iget v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/environment/Size;->width:I

    mul-int/lit16 v0, v0, 0x7fc9

    iget v1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/environment/Size;->height:I

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 128
    iget v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/environment/Size;->width:I

    iget v1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/environment/Size;->height:I

    invoke-static {v0, v1}, Lgo/id/absenmobile/nganjukkab/recognizer/environment/Size;->dimensionsAsString(II)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
