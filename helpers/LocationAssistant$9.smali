# classes.dex

.class synthetic Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$9;
.super Ljava/lang/Object;
.source "LocationAssistant.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$go$id$absenmobile$nganjukkab$helpers$LocationAssistant$Accuracy:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 203
    invoke-static {}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Accuracy;->values()[Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Accuracy;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$9;->$SwitchMap$go$id$absenmobile$nganjukkab$helpers$LocationAssistant$Accuracy:[I

    :try_start_9
    sget-object v1, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Accuracy;->HIGH:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Accuracy;

    invoke-virtual {v1}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Accuracy;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_12} :catch_12

    :catch_12
    :try_start_12
    sget-object v0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$9;->$SwitchMap$go$id$absenmobile$nganjukkab$helpers$LocationAssistant$Accuracy:[I

    sget-object v1, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Accuracy;->MEDIUM:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Accuracy;

    invoke-virtual {v1}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Accuracy;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_1d} :catch_1d

    :catch_1d
    :try_start_1d
    sget-object v0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$9;->$SwitchMap$go$id$absenmobile$nganjukkab$helpers$LocationAssistant$Accuracy:[I

    sget-object v1, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Accuracy;->LOW:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Accuracy;

    invoke-virtual {v1}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Accuracy;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_28
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1d .. :try_end_28} :catch_28

    :catch_28
    :try_start_28
    sget-object v0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$9;->$SwitchMap$go$id$absenmobile$nganjukkab$helpers$LocationAssistant$Accuracy:[I

    sget-object v1, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Accuracy;->PASSIVE:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Accuracy;

    invoke-virtual {v1}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Accuracy;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_33
    .catch Ljava/lang/NoSuchFieldError; {:try_start_28 .. :try_end_33} :catch_33

    :catch_33
    return-void
.end method
