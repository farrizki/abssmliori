# classes.dex

.class Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker$TrackedRecognition;
.super Ljava/lang/Object;
.source "MultiBoxTracker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "TrackedRecognition"
.end annotation


# instance fields
.field color:I

.field detectionConfidence:F

.field location:Landroid/graphics/RectF;

.field title:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 205
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker$1;)V
    .registers 2

    .line 205
    invoke-direct {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker$TrackedRecognition;-><init>()V

    return-void
.end method
