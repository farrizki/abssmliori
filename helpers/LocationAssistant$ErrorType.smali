# classes.dex

.class public final enum Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$ErrorType;
.super Ljava/lang/Enum;
.source "LocationAssistant.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ErrorType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$ErrorType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$ErrorType;

.field public static final enum RETRIEVAL:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$ErrorType;

.field public static final enum SETTINGS:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$ErrorType;


# direct methods
.method private static synthetic $values()[Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$ErrorType;
    .registers 3

    const/4 v0, 0x2

    new-array v0, v0, [Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$ErrorType;

    .line 147
    sget-object v1, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$ErrorType;->SETTINGS:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$ErrorType;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$ErrorType;->RETRIEVAL:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$ErrorType;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 151
    new-instance v0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$ErrorType;

    const-string v1, "SETTINGS"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$ErrorType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$ErrorType;->SETTINGS:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$ErrorType;

    .line 155
    new-instance v0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$ErrorType;

    const-string v1, "RETRIEVAL"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$ErrorType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$ErrorType;->RETRIEVAL:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$ErrorType;

    .line 147
    invoke-static {}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$ErrorType;->$values()[Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$ErrorType;

    move-result-object v0

    sput-object v0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$ErrorType;->$VALUES:[Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$ErrorType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 147
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$ErrorType;
    .registers 2

    .line 147
    const-class v0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$ErrorType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$ErrorType;

    return-object p0
.end method

.method public static values()[Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$ErrorType;
    .registers 1

    .line 147
    sget-object v0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$ErrorType;->$VALUES:[Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$ErrorType;

    invoke-virtual {v0}, [Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$ErrorType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$ErrorType;

    return-object v0
.end method
