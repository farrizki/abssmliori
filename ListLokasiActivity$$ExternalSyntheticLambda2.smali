# classes.dex

.class public final synthetic Lgo/id/absenmobile/nganjukkab/ListLokasiActivity$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# instance fields
.field public final synthetic f$0:Lgo/id/absenmobile/nganjukkab/ListLokasiActivity;


# direct methods
.method public synthetic constructor <init>(Lgo/id/absenmobile/nganjukkab/ListLokasiActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/ListLokasiActivity$$ExternalSyntheticLambda2;->f$0:Lgo/id/absenmobile/nganjukkab/ListLokasiActivity;

    return-void
.end method


# virtual methods
.method public final onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .registers 12

    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/ListLokasiActivity$$ExternalSyntheticLambda2;->f$0:Lgo/id/absenmobile/nganjukkab/ListLokasiActivity;

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lgo/id/absenmobile/nganjukkab/ListLokasiActivity;->lambda$initializeComponents$1$go-id-absenmobile-nganjukkab-ListLokasiActivity(Landroid/widget/AdapterView;Landroid/view/View;IJ)V

    return-void
.end method
