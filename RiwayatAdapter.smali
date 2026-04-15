# classes.dex

.class public Lgo/id/absenmobile/nganjukkab/RiwayatAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "RiwayatAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lgo/id/absenmobile/nganjukkab/RiwayatAdapter$ViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Lgo/id/absenmobile/nganjukkab/RiwayatAdapter$ViewHolder;",
        ">;"
    }
.end annotation


# instance fields
.field protected kode:Ljava/lang/String;

.field protected mContext:Landroid/content/Context;

.field protected riwayatModelList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lgo/id/absenmobile/nganjukkab/RiwayatModel;",
            ">;"
        }
    .end annotation
.end field

.field protected tanggal:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lgo/id/absenmobile/nganjukkab/RiwayatModel;",
            ">;)V"
        }
    .end annotation

    .line 55
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    .line 56
    iput-object p2, p0, Lgo/id/absenmobile/nganjukkab/RiwayatAdapter;->riwayatModelList:Ljava/util/List;

    .line 57
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/RiwayatAdapter;->mContext:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public getItemCount()I
    .registers 2

    .line 157
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/RiwayatAdapter;->riwayatModelList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .registers 3

    .line 22
    check-cast p1, Lgo/id/absenmobile/nganjukkab/RiwayatAdapter$ViewHolder;

    invoke-virtual {p0, p1, p2}, Lgo/id/absenmobile/nganjukkab/RiwayatAdapter;->onBindViewHolder(Lgo/id/absenmobile/nganjukkab/RiwayatAdapter$ViewHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Lgo/id/absenmobile/nganjukkab/RiwayatAdapter$ViewHolder;I)V
    .registers 13

    .line 70
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/RiwayatAdapter;->riwayatModelList:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lgo/id/absenmobile/nganjukkab/RiwayatModel;

    .line 72
    invoke-virtual {p2}, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->getKode()Ljava/lang/String;

    move-result-object v0

    .line 73
    invoke-virtual {p2}, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->getKode_datang()Ljava/lang/String;

    move-result-object v1

    .line 74
    invoke-virtual {p2}, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->getKode_pulang()Ljava/lang/String;

    move-result-object v2

    .line 76
    iget-object v3, p1, Lgo/id/absenmobile/nganjukkab/RiwayatAdapter$ViewHolder;->layoutIzin:Landroid/widget/LinearLayout;

    const/16 v4, 0x8

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    const-string v3, "null"

    .line 78
    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const-string v6, "nama"

    const/4 v7, 0x0

    if-eqz v5, :cond_38

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_38

    .line 80
    iget-object v1, p1, Lgo/id/absenmobile/nganjukkab/RiwayatAdapter$ViewHolder;->layoutDatang:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 81
    iget-object v1, p1, Lgo/id/absenmobile/nganjukkab/RiwayatAdapter$ViewHolder;->layoutPulang:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto/16 :goto_f8

    .line 83
    :cond_38
    iget-object v5, p1, Lgo/id/absenmobile/nganjukkab/RiwayatAdapter$ViewHolder;->layoutDatang:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 84
    iget-object v5, p1, Lgo/id/absenmobile/nganjukkab/RiwayatAdapter$ViewHolder;->layoutPulang:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 89
    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v5, "-"

    if-nez v1, :cond_9d

    .line 90
    iget-object v1, p1, Lgo/id/absenmobile/nganjukkab/RiwayatAdapter$ViewHolder;->layoutDatang:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 91
    iget-object v1, p1, Lgo/id/absenmobile/nganjukkab/RiwayatAdapter$ViewHolder;->textKodeDatang:Landroid/widget/TextView;

    invoke-virtual {p2}, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->getKode_datang()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 92
    invoke-virtual {p2}, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->getWaktu_datang()Ljava/lang/String;

    move-result-object v1

    .line 93
    iget-object v8, p1, Lgo/id/absenmobile/nganjukkab/RiwayatAdapter$ViewHolder;->textWaktuDatang:Landroid/widget/TextView;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_65

    move-object v1, v5

    :cond_65
    invoke-virtual {v8, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 94
    invoke-virtual {p2}, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->getLokasi_datang()Ljava/lang/String;

    move-result-object v1

    .line 95
    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_8d

    .line 97
    :try_start_72
    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 98
    invoke-virtual {v8, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 99
    iget-object v8, p1, Lgo/id/absenmobile/nganjukkab/RiwayatAdapter$ViewHolder;->textLokasiDatang:Landroid/widget/TextView;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_84

    move-object v1, v5

    :cond_84
    invoke-virtual {v8, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_87
    .catch Lorg/json/JSONException; {:try_start_72 .. :try_end_87} :catch_88

    goto :goto_9d

    :catch_88
    move-exception v1

    .line 101
    invoke-virtual {v1}, Lorg/json/JSONException;->printStackTrace()V

    goto :goto_9d

    .line 104
    :cond_8d
    invoke-virtual {p2}, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->getKeterangan_datang()Ljava/lang/String;

    move-result-object v1

    .line 105
    iget-object v8, p1, Lgo/id/absenmobile/nganjukkab/RiwayatAdapter$ViewHolder;->textLokasiPulang:Landroid/widget/TextView;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_9a

    move-object v1, v5

    :cond_9a
    invoke-virtual {v8, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 110
    :cond_9d
    :goto_9d
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f8

    .line 111
    iget-object v1, p1, Lgo/id/absenmobile/nganjukkab/RiwayatAdapter$ViewHolder;->layoutPulang:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 112
    iget-object v1, p1, Lgo/id/absenmobile/nganjukkab/RiwayatAdapter$ViewHolder;->textKodePulang:Landroid/widget/TextView;

    invoke-virtual {p2}, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->getKode_pulang()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 113
    invoke-virtual {p2}, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->getWaktu_pulang()Ljava/lang/String;

    move-result-object v1

    .line 114
    iget-object v2, p1, Lgo/id/absenmobile/nganjukkab/RiwayatAdapter$ViewHolder;->textWaktuPulang:Landroid/widget/TextView;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_be

    move-object v1, v5

    :cond_be
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 115
    invoke-virtual {p2}, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->getLokasi_pulang()Ljava/lang/String;

    move-result-object v1

    .line 116
    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_e7

    .line 118
    :try_start_cb
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 119
    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 120
    iget-object v2, p1, Lgo/id/absenmobile/nganjukkab/RiwayatAdapter$ViewHolder;->textLokasiPulang:Landroid/widget/TextView;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_dd

    goto :goto_de

    :cond_dd
    move-object v5, v1

    :goto_de
    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_e1
    .catch Lorg/json/JSONException; {:try_start_cb .. :try_end_e1} :catch_e2

    goto :goto_f8

    :catch_e2
    move-exception v1

    .line 122
    invoke-virtual {v1}, Lorg/json/JSONException;->printStackTrace()V

    goto :goto_f8

    .line 125
    :cond_e7
    invoke-virtual {p2}, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->getKeterangan_pulang()Ljava/lang/String;

    move-result-object v1

    .line 126
    iget-object v2, p1, Lgo/id/absenmobile/nganjukkab/RiwayatAdapter$ViewHolder;->textLokasiPulang:Landroid/widget/TextView;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_f4

    goto :goto_f5

    :cond_f4
    move-object v5, v1

    :goto_f5
    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 132
    :cond_f8
    :goto_f8
    invoke-virtual {p2}, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->getWaktu_apel()Ljava/lang/String;

    move-result-object v1

    .line 133
    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_108

    .line 134
    iget-object v1, p1, Lgo/id/absenmobile/nganjukkab/RiwayatAdapter$ViewHolder;->layoutApel:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_12f

    .line 136
    :cond_108
    iget-object v2, p1, Lgo/id/absenmobile/nganjukkab/RiwayatAdapter$ViewHolder;->layoutApel:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 137
    iget-object v2, p1, Lgo/id/absenmobile/nganjukkab/RiwayatAdapter$ViewHolder;->textWaktuApel:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 138
    invoke-virtual {p2}, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->getLokasi_apel()Ljava/lang/String;

    move-result-object v1

    .line 139
    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_12f

    .line 141
    :try_start_11c
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 142
    iget-object v1, p1, Lgo/id/absenmobile/nganjukkab/RiwayatAdapter$ViewHolder;->textLokasiApel:Landroid/widget/TextView;

    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_12a
    .catch Lorg/json/JSONException; {:try_start_11c .. :try_end_12a} :catch_12b

    goto :goto_12f

    :catch_12b
    move-exception v1

    .line 144
    invoke-virtual {v1}, Lorg/json/JSONException;->printStackTrace()V

    .line 149
    :cond_12f
    :goto_12f
    iget-object v1, p1, Lgo/id/absenmobile/nganjukkab/RiwayatAdapter$ViewHolder;->textKode:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 150
    iget-object v0, p1, Lgo/id/absenmobile/nganjukkab/RiwayatAdapter$ViewHolder;->textKeterangan:Landroid/widget/TextView;

    invoke-virtual {p2}, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->getKeterangan()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 151
    iget-object v0, p1, Lgo/id/absenmobile/nganjukkab/RiwayatAdapter$ViewHolder;->layoutIzin:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 152
    iget-object p1, p1, Lgo/id/absenmobile/nganjukkab/RiwayatAdapter$ViewHolder;->textTanggal:Landroid/widget/TextView;

    invoke-virtual {p2}, Lgo/id/absenmobile/nganjukkab/RiwayatModel;->getTanggal()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .registers 3

    .line 22
    invoke-virtual {p0, p1, p2}, Lgo/id/absenmobile/nganjukkab/RiwayatAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lgo/id/absenmobile/nganjukkab/RiwayatAdapter$ViewHolder;

    move-result-object p1

    return-object p1
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lgo/id/absenmobile/nganjukkab/RiwayatAdapter$ViewHolder;
    .registers 5

    .line 63
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const v0, 0x7f0b0045

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 64
    new-instance p2, Lgo/id/absenmobile/nganjukkab/RiwayatAdapter$ViewHolder;

    invoke-direct {p2, p1}, Lgo/id/absenmobile/nganjukkab/RiwayatAdapter$ViewHolder;-><init>(Landroid/view/View;)V

    return-object p2
.end method
