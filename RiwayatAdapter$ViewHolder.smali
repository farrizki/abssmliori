# classes.dex

.class Lgo/id/absenmobile/nganjukkab/RiwayatAdapter$ViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "RiwayatAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lgo/id/absenmobile/nganjukkab/RiwayatAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "ViewHolder"
.end annotation


# instance fields
.field layoutApel:Landroid/widget/LinearLayout;

.field layoutDatang:Landroid/widget/LinearLayout;

.field layoutIzin:Landroid/widget/LinearLayout;

.field layoutPulang:Landroid/widget/LinearLayout;

.field textKeterangan:Landroid/widget/TextView;

.field textKode:Landroid/widget/TextView;

.field textKodeDatang:Landroid/widget/TextView;

.field textKodePulang:Landroid/widget/TextView;

.field textLokasiApel:Landroid/widget/TextView;

.field textLokasiDatang:Landroid/widget/TextView;

.field textLokasiPulang:Landroid/widget/TextView;

.field textTanggal:Landroid/widget/TextView;

.field textWaktuApel:Landroid/widget/TextView;

.field textWaktuDatang:Landroid/widget/TextView;

.field textWaktuPulang:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/view/View;)V
    .registers 3

    .line 36
    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    const v0, 0x7f08020f

    .line 37
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/RiwayatAdapter$ViewHolder;->textTanggal:Landroid/widget/TextView;

    const v0, 0x7f0801fd

    .line 38
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/RiwayatAdapter$ViewHolder;->textKode:Landroid/widget/TextView;

    const v0, 0x7f0801fb

    .line 39
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/RiwayatAdapter$ViewHolder;->textKeterangan:Landroid/widget/TextView;

    const v0, 0x7f080212

    .line 40
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/RiwayatAdapter$ViewHolder;->textWaktuApel:Landroid/widget/TextView;

    const v0, 0x7f080200

    .line 41
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/RiwayatAdapter$ViewHolder;->textLokasiApel:Landroid/widget/TextView;

    const v0, 0x7f0801fe

    .line 42
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/RiwayatAdapter$ViewHolder;->textKodeDatang:Landroid/widget/TextView;

    const v0, 0x7f080213

    .line 43
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/RiwayatAdapter$ViewHolder;->textWaktuDatang:Landroid/widget/TextView;

    const v0, 0x7f080201

    .line 44
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/RiwayatAdapter$ViewHolder;->textLokasiDatang:Landroid/widget/TextView;

    const v0, 0x7f0801ff

    .line 45
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/RiwayatAdapter$ViewHolder;->textKodePulang:Landroid/widget/TextView;

    const v0, 0x7f080214

    .line 46
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/RiwayatAdapter$ViewHolder;->textWaktuPulang:Landroid/widget/TextView;

    const v0, 0x7f080202

    .line 47
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/RiwayatAdapter$ViewHolder;->textLokasiPulang:Landroid/widget/TextView;

    const v0, 0x7f08010d

    .line 48
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/RiwayatAdapter$ViewHolder;->layoutIzin:Landroid/widget/LinearLayout;

    const v0, 0x7f080109

    .line 49
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/RiwayatAdapter$ViewHolder;->layoutApel:Landroid/widget/LinearLayout;

    const v0, 0x7f08010a

    .line 50
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/RiwayatAdapter$ViewHolder;->layoutDatang:Landroid/widget/LinearLayout;

    const v0, 0x7f080110

    .line 51
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/RiwayatAdapter$ViewHolder;->layoutPulang:Landroid/widget/LinearLayout;

    return-void
.end method
