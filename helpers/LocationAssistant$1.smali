# classes.dex

.class Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$1;
.super Ljava/lang/Object;
.source "LocationAssistant.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->acquireLocation()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;


# direct methods
.method constructor <init>(Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;)V
    .registers 2

    .line 457
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$1;->this$0:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 460
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$1;->this$0:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;

    invoke-virtual {v0}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->acquireLocation()V

    return-void
.end method
