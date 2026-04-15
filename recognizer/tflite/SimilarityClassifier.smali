# classes.dex

.class public interface abstract Lgo/id/absenmobile/nganjukkab/recognizer/tflite/SimilarityClassifier;
.super Ljava/lang/Object;
.source "SimilarityClassifier.java"


# virtual methods
.method public abstract close()V
.end method

.method public abstract enableStatLogging(Z)V
.end method

.method public abstract getStatString()Ljava/lang/String;
.end method

.method public abstract recognizeImage(Landroid/graphics/Bitmap;Z)Ljava/util/List;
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
.end method

.method public abstract register(Ljava/lang/String;Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;)V
.end method

.method public abstract setNumThreads(I)V
.end method

.method public abstract setUseNNAPI(Z)V
.end method
