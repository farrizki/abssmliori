# classes.dex

.class final enum Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$DetectorMode;
.super Ljava/lang/Enum;
.source "FaceRecognizerActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "DetectorMode"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$DetectorMode;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$DetectorMode;

.field public static final enum TF_OD_API:Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$DetectorMode;


# direct methods
.method private static synthetic $values()[Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$DetectorMode;
    .registers 3

    const/4 v0, 0x1

    new-array v0, v0, [Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$DetectorMode;

    .line 483
    sget-object v1, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$DetectorMode;->TF_OD_API:Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$DetectorMode;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 484
    new-instance v0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$DetectorMode;

    const-string v1, "TF_OD_API"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$DetectorMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$DetectorMode;->TF_OD_API:Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$DetectorMode;

    .line 483
    invoke-static {}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$DetectorMode;->$values()[Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$DetectorMode;

    move-result-object v0

    sput-object v0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$DetectorMode;->$VALUES:[Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$DetectorMode;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 483
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$DetectorMode;
    .registers 2

    .line 483
    const-class v0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$DetectorMode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$DetectorMode;

    return-object p0
.end method

.method public static values()[Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$DetectorMode;
    .registers 1

    .line 483
    sget-object v0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$DetectorMode;->$VALUES:[Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$DetectorMode;

    invoke-virtual {v0}, [Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$DetectorMode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$DetectorMode;

    return-object v0
.end method
