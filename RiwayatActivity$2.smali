# classes.dex

.class Lgo/id/absenmobile/nganjukkab/RiwayatActivity$2;
.super Ljava/lang/Object;
.source "RiwayatActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->initializeComponents()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lgo/id/absenmobile/nganjukkab/RiwayatActivity;

.field final synthetic val$adapterTahun:Landroid/widget/ArrayAdapter;


# direct methods
.method constructor <init>(Lgo/id/absenmobile/nganjukkab/RiwayatActivity;Landroid/widget/ArrayAdapter;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 135
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/RiwayatActivity$2;->this$0:Lgo/id/absenmobile/nganjukkab/RiwayatActivity;

    iput-object p2, p0, Lgo/id/absenmobile/nganjukkab/RiwayatActivity$2;->val$adapterTahun:Landroid/widget/ArrayAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 139
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/RiwayatActivity$2;->this$0:Lgo/id/absenmobile/nganjukkab/RiwayatActivity;

    iget-object p1, p1, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->tahun:Ljava/lang/String;

    iget-object p2, p0, Lgo/id/absenmobile/nganjukkab/RiwayatActivity$2;->val$adapterTahun:Landroid/widget/ArrayAdapter;

    invoke-virtual {p2, p3}, Landroid/widget/ArrayAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1c

    .line 140
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/RiwayatActivity$2;->this$0:Lgo/id/absenmobile/nganjukkab/RiwayatActivity;

    iget-object p2, p0, Lgo/id/absenmobile/nganjukkab/RiwayatActivity$2;->val$adapterTahun:Landroid/widget/ArrayAdapter;

    invoke-virtual {p2, p3}, Landroid/widget/ArrayAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    iput-object p2, p1, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;->tahun:Ljava/lang/String;

    :cond_1c
    return-void
.end method

.method public onNothingSelected(Landroid/widget/AdapterView;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;)V"
        }
    .end annotation

    return-void
.end method
