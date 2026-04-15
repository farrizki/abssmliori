# classes.dex

.class public final enum Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Accuracy;
.super Ljava/lang/Enum;
.source "LocationAssistant.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Accuracy"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Accuracy;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Accuracy;

.field public static final enum HIGH:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Accuracy;

.field public static final enum LOW:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Accuracy;

.field public static final enum MEDIUM:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Accuracy;

.field public static final enum PASSIVE:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Accuracy;


# direct methods
.method private static synthetic $values()[Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Accuracy;
    .registers 3

    const/4 v0, 0x4

    new-array v0, v0, [Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Accuracy;

    .line 128
    sget-object v1, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Accuracy;->HIGH:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Accuracy;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Accuracy;->MEDIUM:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Accuracy;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sget-object v1, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Accuracy;->LOW:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Accuracy;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    sget-object v1, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Accuracy;->PASSIVE:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Accuracy;

    const/4 v2, 0x3

    aput-object v1, v0, v2

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 132
    new-instance v0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Accuracy;

    const-string v1, "HIGH"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Accuracy;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Accuracy;->HIGH:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Accuracy;

    .line 136
    new-instance v0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Accuracy;

    const-string v1, "MEDIUM"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Accuracy;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Accuracy;->MEDIUM:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Accuracy;

    .line 140
    new-instance v0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Accuracy;

    const-string v1, "LOW"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Accuracy;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Accuracy;->LOW:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Accuracy;

    .line 144
    new-instance v0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Accuracy;

    const-string v1, "PASSIVE"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Accuracy;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Accuracy;->PASSIVE:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Accuracy;

    .line 128
    invoke-static {}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Accuracy;->$values()[Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Accuracy;

    move-result-object v0

    sput-object v0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Accuracy;->$VALUES:[Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Accuracy;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 128
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Accuracy;
    .registers 2

    .line 128
    const-class v0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Accuracy;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Accuracy;

    return-object p0
.end method

.method public static values()[Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Accuracy;
    .registers 1

    .line 128
    sget-object v0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Accuracy;->$VALUES:[Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Accuracy;

    invoke-virtual {v0}, [Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Accuracy;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Accuracy;

    return-object v0
.end method
