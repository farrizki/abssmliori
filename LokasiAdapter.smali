# classes.dex

.class public Lgo/id/absenmobile/nganjukkab/LokasiAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "LokasiAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lgo/id/absenmobile/nganjukkab/LokasiAdapter$ViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Lgo/id/absenmobile/nganjukkab/LokasiAdapter$ViewHolder;",
        ">;"
    }
.end annotation


# instance fields
.field protected akhir:Ljava/lang/String;

.field protected awal:Ljava/lang/String;

.field protected hariKe:Ljava/lang/String;

.field protected kode:Ljava/lang/String;

.field protected lokasiModelList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lgo/id/absenmobile/nganjukkab/LokasiModel;",
            ">;"
        }
    .end annotation
.end field

.field protected mContext:Landroid/content/Context;

.field protected tanggal:Ljava/lang/String;

.field protected waktu:Ljava/lang/String;

.field protected waktuServer:Ljava/util/Date;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lgo/id/absenmobile/nganjukkab/LokasiModel;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 44
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    .line 45
    iput-object p2, p0, Lgo/id/absenmobile/nganjukkab/LokasiAdapter;->lokasiModelList:Ljava/util/List;

    .line 46
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/LokasiAdapter;->mContext:Landroid/content/Context;

    .line 47
    iput-object p3, p0, Lgo/id/absenmobile/nganjukkab/LokasiAdapter;->kode:Ljava/lang/String;

    .line 48
    iput-object p4, p0, Lgo/id/absenmobile/nganjukkab/LokasiAdapter;->waktu:Ljava/lang/String;

    .line 49
    iput-object p5, p0, Lgo/id/absenmobile/nganjukkab/LokasiAdapter;->tanggal:Ljava/lang/String;

    .line 50
    iput-object p6, p0, Lgo/id/absenmobile/nganjukkab/LokasiAdapter;->awal:Ljava/lang/String;

    .line 51
    iput-object p7, p0, Lgo/id/absenmobile/nganjukkab/LokasiAdapter;->akhir:Ljava/lang/String;

    .line 52
    iput-object p8, p0, Lgo/id/absenmobile/nganjukkab/LokasiAdapter;->hariKe:Ljava/lang/String;

    .line 55
    new-instance p1, Ljava/text/SimpleDateFormat;

    const-string p2, "HH:mm:ss"

    invoke-direct {p1, p2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 57
    :try_start_1a
    invoke-virtual {p1, p4}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p1

    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/LokasiAdapter;->waktuServer:Ljava/util/Date;

    .line 58
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/LokasiAdapter;->autoTime()V
    :try_end_23
    .catch Ljava/text/ParseException; {:try_start_1a .. :try_end_23} :catch_24

    goto :goto_28

    :catch_24
    move-exception p1

    .line 60
    invoke-virtual {p1}, Ljava/text/ParseException;->printStackTrace()V

    :goto_28
    return-void
.end method


# virtual methods
.method protected autoTime()V
    .registers 5

    .line 89
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lgo/id/absenmobile/nganjukkab/LokasiAdapter$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lgo/id/absenmobile/nganjukkab/LokasiAdapter$$ExternalSyntheticLambda1;-><init>(Lgo/id/absenmobile/nganjukkab/LokasiAdapter;)V

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public getItemCount()I
    .registers 2

    .line 116
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/LokasiAdapter;->lokasiModelList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public synthetic lambda$autoTime$1$go-id-absenmobile-nganjukkab-LokasiAdapter()V
    .registers 3

    .line 90
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/LokasiAdapter;->waktuServer:Ljava/util/Date;

    invoke-virtual {v0}, Ljava/util/Date;->getSeconds()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/Date;->setSeconds(I)V

    .line 91
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "HH:mm:ss"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 92
    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/LokasiAdapter;->waktuServer:Ljava/util/Date;

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/LokasiAdapter;->waktu:Ljava/lang/String;

    .line 93
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/LokasiAdapter;->autoTime()V

    return-void
.end method

.method public synthetic lambda$onBindViewHolder$0$go-id-absenmobile-nganjukkab-LokasiAdapter(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View;)V
    .registers 7

    .line 85
    invoke-virtual/range {p0 .. p5}, Lgo/id/absenmobile/nganjukkab/LokasiAdapter;->pilihLokasi(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .registers 3

    .line 24
    check-cast p1, Lgo/id/absenmobile/nganjukkab/LokasiAdapter$ViewHolder;

    invoke-virtual {p0, p1, p2}, Lgo/id/absenmobile/nganjukkab/LokasiAdapter;->onBindViewHolder(Lgo/id/absenmobile/nganjukkab/LokasiAdapter$ViewHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Lgo/id/absenmobile/nganjukkab/LokasiAdapter$ViewHolder;I)V
    .registers 10

    .line 74
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/LokasiAdapter;->lokasiModelList:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lgo/id/absenmobile/nganjukkab/LokasiModel;

    .line 76
    invoke-virtual {p2}, Lgo/id/absenmobile/nganjukkab/LokasiModel;->getId()Ljava/lang/String;

    move-result-object v2

    .line 77
    invoke-virtual {p2}, Lgo/id/absenmobile/nganjukkab/LokasiModel;->getNama()Ljava/lang/String;

    move-result-object v3

    .line 78
    invoke-virtual {p2}, Lgo/id/absenmobile/nganjukkab/LokasiModel;->getLat()Ljava/lang/String;

    move-result-object v4

    .line 79
    invoke-virtual {p2}, Lgo/id/absenmobile/nganjukkab/LokasiModel;->getLng()Ljava/lang/String;

    move-result-object v5

    .line 80
    invoke-virtual {p2}, Lgo/id/absenmobile/nganjukkab/LokasiModel;->getRadius()Ljava/lang/String;

    move-result-object v6

    .line 82
    iget-object p2, p1, Lgo/id/absenmobile/nganjukkab/LokasiAdapter$ViewHolder;->textNamaLokasi:Landroid/widget/TextView;

    invoke-virtual {p2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 83
    iget-object p2, p1, Lgo/id/absenmobile/nganjukkab/LokasiAdapter$ViewHolder;->textRadius:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " meter"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 85
    iget-object p1, p1, Lgo/id/absenmobile/nganjukkab/LokasiAdapter$ViewHolder;->layoutPilih:Landroid/widget/LinearLayout;

    new-instance p2, Lgo/id/absenmobile/nganjukkab/LokasiAdapter$$ExternalSyntheticLambda0;

    move-object v0, p2

    move-object v1, p0

    invoke-direct/range {v0 .. v6}, Lgo/id/absenmobile/nganjukkab/LokasiAdapter$$ExternalSyntheticLambda0;-><init>(Lgo/id/absenmobile/nganjukkab/LokasiAdapter;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .registers 3

    .line 24
    invoke-virtual {p0, p1, p2}, Lgo/id/absenmobile/nganjukkab/LokasiAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lgo/id/absenmobile/nganjukkab/LokasiAdapter$ViewHolder;

    move-result-object p1

    return-object p1
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lgo/id/absenmobile/nganjukkab/LokasiAdapter$ViewHolder;
    .registers 5

    .line 67
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const v0, 0x7f0b0043

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 68
    new-instance p2, Lgo/id/absenmobile/nganjukkab/LokasiAdapter$ViewHolder;

    invoke-direct {p2, p1}, Lgo/id/absenmobile/nganjukkab/LokasiAdapter$ViewHolder;-><init>(Landroid/view/View;)V

    return-object p2
.end method

.method protected pilihLokasi(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 10

    .line 98
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/LokasiAdapter;->mContext:Landroid/content/Context;

    new-instance v1, Landroid/content/Intent;

    iget-object v2, p0, Lgo/id/absenmobile/nganjukkab/LokasiAdapter;->mContext:Landroid/content/Context;

    const-class v3, Lgo/id/absenmobile/nganjukkab/PetaLokasiActivity;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "id"

    .line 100
    invoke-virtual {v1, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const-string v1, "nama"

    .line 101
    invoke-virtual {p1, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const-string p2, "lat"

    .line 102
    invoke-virtual {p1, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const-string p2, "lng"

    .line 103
    invoke-virtual {p1, p2, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const-string p2, "radius"

    .line 104
    invoke-virtual {p1, p2, p5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    iget-object p2, p0, Lgo/id/absenmobile/nganjukkab/LokasiAdapter;->kode:Ljava/lang/String;

    const-string p3, "kode"

    .line 105
    invoke-virtual {p1, p3, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    iget-object p2, p0, Lgo/id/absenmobile/nganjukkab/LokasiAdapter;->waktu:Ljava/lang/String;

    const-string p3, "waktu"

    .line 106
    invoke-virtual {p1, p3, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    iget-object p2, p0, Lgo/id/absenmobile/nganjukkab/LokasiAdapter;->tanggal:Ljava/lang/String;

    const-string p3, "tanggal"

    .line 107
    invoke-virtual {p1, p3, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    iget-object p2, p0, Lgo/id/absenmobile/nganjukkab/LokasiAdapter;->awal:Ljava/lang/String;

    const-string p3, "awal"

    .line 108
    invoke-virtual {p1, p3, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    iget-object p2, p0, Lgo/id/absenmobile/nganjukkab/LokasiAdapter;->akhir:Ljava/lang/String;

    const-string p3, "akhir"

    .line 109
    invoke-virtual {p1, p3, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    iget-object p2, p0, Lgo/id/absenmobile/nganjukkab/LokasiAdapter;->hariKe:Ljava/lang/String;

    const-string p3, "hari_ke"

    .line 110
    invoke-virtual {p1, p3, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 98
    invoke-virtual {v0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
