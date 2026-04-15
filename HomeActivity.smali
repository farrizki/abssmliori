# classes.dex

.class public Lgo/id/absenmobile/nganjukkab/HomeActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "HomeActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Listener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lgo/id/absenmobile/nganjukkab/HomeActivity$DownloadImageTask;
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field protected afterRekam:Z

.field private assistant:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;

.field buttonApel:Landroid/widget/RelativeLayout;

.field buttonDatang:Landroid/widget/RelativeLayout;

.field buttonPulang:Landroid/widget/RelativeLayout;

.field buttonRekam:Landroid/widget/Button;

.field protected currentVersion:Ljava/lang/String;

.field protected dateNow:Ljava/util/Date;

.field dateString:Ljava/lang/String;

.field fotoPegawai:Ljava/lang/String;

.field hariKe:Ljava/lang/String;

.field isLibur:Z

.field isShiftKhusus:Z

.field jamApelAkhir:Ljava/lang/String;

.field jamApelAwal:Ljava/lang/String;

.field jamDatangAkhir:Ljava/lang/String;

.field jamDatangAwal:Ljava/lang/String;

.field jamPulangAkhir:Ljava/lang/String;

.field jamPulangAwal:Ljava/lang/String;

.field layDl:Landroid/widget/LinearLayout;

.field layDownloadWajah:Landroid/widget/LinearLayout;

.field layGps:Landroid/widget/LinearLayout;

.field layLokasi:Landroid/widget/LinearLayout;

.field layShift:Landroid/widget/LinearLayout;

.field layVerifikasi:Landroid/widget/LinearLayout;

.field layWajah:Landroid/widget/LinearLayout;

.field pegawaiId:Ljava/lang/String;

.field shiftKode:Ljava/lang/String;

.field shpStatus:Landroid/widget/RelativeLayout;

.field status:I

.field statusGps:Z

.field statusVerifikasi:Z

.field statusWajah:Z

.field sudahApel:Z

.field textJumlahLokasi:Landroid/widget/TextView;

.field textKeterangan:Landroid/widget/TextView;

.field textKode:Landroid/widget/TextView;

.field textLokasiApel:Landroid/widget/TextView;

.field textLokasiDatang:Landroid/widget/TextView;

.field textLokasiPulang:Landroid/widget/TextView;

.field textMatriksWajah:Landroid/widget/TextView;

.field textNama:Landroid/widget/TextView;

.field textNip:Landroid/widget/TextView;

.field textShift:Landroid/widget/TextView;

.field textShiftApel:Landroid/widget/TextView;

.field textShiftDatang:Landroid/widget/TextView;

.field textShiftPulang:Landroid/widget/TextView;

.field textStatusGps:Landroid/widget/TextView;

.field textTanggal:Landroid/widget/TextView;

.field textVerifikasiWajah:Landroid/widget/TextView;

.field textWaktu:Landroid/widget/TextView;

.field textWaktuApel:Landroid/widget/TextView;

.field textWaktuDatang:Landroid/widget/TextView;

.field textWaktuPulang:Landroid/widget/TextView;

.field token:Ljava/lang/String;

.field protected waktuServer:Ljava/util/Date;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    .line 62
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    const/4 v0, 0x0

    .line 70
    iput v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->status:I

    .line 71
    iput-boolean v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->isLibur:Z

    iput-boolean v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->isShiftKhusus:Z

    iput-boolean v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->sudahApel:Z

    const-string v1, ""

    .line 72
    iput-object v1, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->token:Ljava/lang/String;

    iput-object v1, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->fotoPegawai:Ljava/lang/String;

    iput-object v1, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->dateString:Ljava/lang/String;

    iput-object v1, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->shiftKode:Ljava/lang/String;

    iput-object v1, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->jamApelAwal:Ljava/lang/String;

    iput-object v1, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->jamApelAkhir:Ljava/lang/String;

    iput-object v1, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->jamDatangAwal:Ljava/lang/String;

    iput-object v1, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->jamDatangAkhir:Ljava/lang/String;

    iput-object v1, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->jamPulangAwal:Ljava/lang/String;

    iput-object v1, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->jamPulangAkhir:Ljava/lang/String;

    iput-object v1, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->pegawaiId:Ljava/lang/String;

    .line 77
    iput-boolean v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->afterRekam:Z

    const-string v0, "25"

    .line 78
    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->currentVersion:Ljava/lang/String;

    return-void
.end method

.method private checkPermission()V
    .registers 6

    const-string v0, "android.permission.READ_EXTERNAL_STORAGE"

    const-string v1, "android.permission.WRITE_EXTERNAL_STORAGE"

    const-string v2, "android.permission.CAMERA"

    const-string v3, "android.permission.ACCESS_FINE_LOCATION"

    const-string v4, "android.permission.ACCESS_COARSE_LOCATION"

    .line 937
    filled-new-array {v0, v1, v2, v3, v4}, [Ljava/lang/String;

    move-result-object v2

    .line 945
    invoke-static {p0, v2}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->hasPermissions(Landroid/content/Context;[Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_18

    const/4 v3, 0x1

    .line 946
    invoke-static {p0, v2, v3}, Landroidx/core/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V

    .line 949
    :cond_18
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x17

    if-lt v2, v3, :cond_59

    .line 950
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 952
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 953
    invoke-virtual {p0, v3, v0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->addPermission(Ljava/util/List;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_33

    const-string v0, "Read Files."

    .line 954
    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 955
    :cond_33
    invoke-virtual {p0, v3, v1}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->addPermission(Ljava/util/List;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3e

    const-string v0, "Write Files."

    .line 956
    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 958
    :cond_3e
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_59

    .line 959
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_4b

    return-void

    :cond_4b
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    .line 967
    invoke-interface {v3, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    const/16 v1, 0x7c

    invoke-virtual {p0, v0, v1}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->requestPermissions([Ljava/lang/String;I)V

    :cond_59
    return-void
.end method

.method private static checkRootMethod1()Z
    .registers 2

    .line 1078
    sget-object v0, Landroid/os/Build;->TAGS:Ljava/lang/String;

    if-eqz v0, :cond_e

    const-string v1, "test-keys"

    .line 1079
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    return v0
.end method

.method private static checkRootMethod2()Z
    .registers 10

    const-string v0, "/system/app/Superuser.apk"

    const-string v1, "/sbin/su"

    const-string v2, "/system/bin/su"

    const-string v3, "/system/xbin/su"

    const-string v4, "/data/local/xbin/su"

    const-string v5, "/data/local/bin/su"

    const-string v6, "/system/sd/xbin/su"

    const-string v7, "/system/bin/failsafe/su"

    const-string v8, "/data/local/su"

    const-string v9, "/su/bin/su"

    .line 1083
    filled-new-array/range {v0 .. v9}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_1a
    const/16 v3, 0xa

    if-ge v2, v3, :cond_30

    .line 1085
    aget-object v3, v0, v2

    .line 1086
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_2d

    const/4 v0, 0x1

    return v0

    :cond_2d
    add-int/lit8 v2, v2, 0x1

    goto :goto_1a

    :cond_30
    return v1
.end method

.method private static checkRootMethod3()Z
    .registers 5

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 1094
    :try_start_2
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v2

    const-string v3, "/system/xbin/which"

    const-string v4, "su"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Runtime;->exec([Ljava/lang/String;)Ljava/lang/Process;

    move-result-object v1

    .line 1095
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/InputStreamReader;

    invoke-virtual {v1}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 1096
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2
    :try_end_24
    .catchall {:try_start_2 .. :try_end_24} :catchall_2d

    if-eqz v2, :cond_27

    const/4 v0, 0x1

    :cond_27
    if-eqz v1, :cond_2c

    .line 1100
    invoke-virtual {v1}, Ljava/lang/Process;->destroy()V

    :cond_2c
    return v0

    :catchall_2d
    nop

    if-eqz v1, :cond_33

    invoke-virtual {v1}, Ljava/lang/Process;->destroy()V

    :cond_33
    return v0
.end method

.method private static checkRootMethod5()Z
    .registers 3

    .line 1105
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-string v1, "/system/app/Superuser.apk"

    .line 1106
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v1, "/sbin/su"

    .line 1107
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v1, "/system/bin/su"

    .line 1108
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v1, "/system/xbin/su"

    .line 1109
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v1, "/data/local/xbin/su"

    .line 1110
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v1, "/data/local/bin/su"

    .line 1111
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v1, "/system/sd/xbin/su"

    .line 1112
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v1, "/system/bin/failsafe/su"

    .line 1113
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v1, "/data/local/su"

    .line 1114
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1115
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_36
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 1116
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_36

    const/4 v0, 0x1

    return v0

    :cond_4f
    const/4 v0, 0x0

    return v0
.end method

.method private static checkRootMethod6()Z
    .registers 5

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 1126
    :try_start_2
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v2

    const-string v3, "/system/xbin/which"

    const-string v4, "su"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Runtime;->exec([Ljava/lang/String;)Ljava/lang/Process;

    move-result-object v1

    .line 1127
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/InputStreamReader;

    invoke-virtual {v1}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 1128
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2
    :try_end_24
    .catchall {:try_start_2 .. :try_end_24} :catchall_33

    if-eqz v2, :cond_2d

    const/4 v0, 0x1

    if-eqz v1, :cond_2c

    .line 1133
    invoke-virtual {v1}, Ljava/lang/Process;->destroy()V

    :cond_2c
    return v0

    :cond_2d
    if-eqz v1, :cond_32

    invoke-virtual {v1}, Ljava/lang/Process;->destroy()V

    :cond_32
    return v0

    :catchall_33
    nop

    if-eqz v1, :cond_39

    invoke-virtual {v1}, Ljava/lang/Process;->destroy()V

    :cond_39
    return v0
.end method

.method public static varargs hasPermissions(Landroid/content/Context;[Ljava/lang/String;)Z
    .registers 6

    if-eqz p0, :cond_15

    if-eqz p1, :cond_15

    .line 974
    array-length v0, p1

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_7
    if-ge v2, v0, :cond_15

    aget-object v3, p1, v2

    .line 975
    invoke-static {p0, v3}, Landroidx/core/app/ActivityCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v3

    if-eqz v3, :cond_12

    return v1

    :cond_12
    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    :cond_15
    const/4 p0, 0x1

    return p0
.end method

.method public static isDeviceRooted()Z
    .registers 1

    .line 1074
    invoke-static {}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->checkRootMethod1()Z

    move-result v0

    if-nez v0, :cond_21

    invoke-static {}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->checkRootMethod2()Z

    move-result v0

    if-nez v0, :cond_21

    invoke-static {}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->checkRootMethod3()Z

    move-result v0

    if-nez v0, :cond_21

    invoke-static {}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->checkRootMethod5()Z

    move-result v0

    if-nez v0, :cond_21

    invoke-static {}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->checkRootMethod6()Z

    move-result v0

    if-eqz v0, :cond_1f

    goto :goto_21

    :cond_1f
    const/4 v0, 0x0

    goto :goto_22

    :cond_21
    :goto_21
    const/4 v0, 0x1

    :goto_22
    return v0
.end method

.method static synthetic lambda$openListLokasi$1(Landroid/content/DialogInterface;I)V
    .registers 2

    .line 831
    invoke-interface {p0}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method

.method private showMessageOKCancel(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)V
    .registers 4

    .line 994
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 995
    invoke-virtual {v0, p1}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "OK"

    .line 996
    invoke-virtual {p1, v0, p2}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    .line 997
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog$Builder;->create()Landroidx/appcompat/app/AlertDialog;

    move-result-object p1

    .line 998
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog;->show()V

    return-void
.end method


# virtual methods
.method protected addPermission(Ljava/util/List;Ljava/lang/String;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")Z"
        }
    .end annotation

    .line 984
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_16

    .line 985
    invoke-virtual {p0, p2}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_16

    .line 986
    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 987
    invoke-virtual {p0, p2}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->shouldShowRequestPermissionRationale(Ljava/lang/String;)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    return p1

    :cond_16
    const/4 p1, 0x0

    return p1
.end method

.method protected autoTime()V
    .registers 5

    .line 355
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lgo/id/absenmobile/nganjukkab/HomeActivity$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0}, Lgo/id/absenmobile/nganjukkab/HomeActivity$$ExternalSyntheticLambda7;-><init>(Lgo/id/absenmobile/nganjukkab/HomeActivity;)V

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method protected checkKelengkapan()V
    .registers 4

    .line 483
    invoke-static {}, Lgo/id/absenmobile/nganjukkab/RetrofitClient;->getInstance()Lgo/id/absenmobile/nganjukkab/RetrofitClient;

    move-result-object v0

    .line 484
    invoke-virtual {v0}, Lgo/id/absenmobile/nganjukkab/RetrofitClient;->getApi()Lgo/id/absenmobile/nganjukkab/Api;

    move-result-object v0

    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->token:Ljava/lang/String;

    const-string v2, "1"

    .line 485
    invoke-interface {v0, v1, v2}, Lgo/id/absenmobile/nganjukkab/Api;->check_kelengkapan(Ljava/lang/String;Ljava/lang/String;)Lretrofit2/Call;

    move-result-object v0

    .line 486
    new-instance v1, Lgo/id/absenmobile/nganjukkab/HomeActivity$5;

    invoke-direct {v1, p0}, Lgo/id/absenmobile/nganjukkab/HomeActivity$5;-><init>(Lgo/id/absenmobile/nganjukkab/HomeActivity;)V

    invoke-interface {v0, v1}, Lretrofit2/Call;->enqueue(Lretrofit2/Callback;)V

    return-void
.end method

.method protected checkRoot()V
    .registers 4

    .line 1063
    invoke-static {}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->isDeviceRooted()Z

    move-result v0

    if-eqz v0, :cond_24

    .line 1064
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "Android anda sudah di ROOT, anda tidak dapat menggunakan aplikasi ini !"

    .line 1065
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lgo/id/absenmobile/nganjukkab/HomeActivity$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lgo/id/absenmobile/nganjukkab/HomeActivity$$ExternalSyntheticLambda0;-><init>(Lgo/id/absenmobile/nganjukkab/HomeActivity;)V

    const-string v2, "Oke"

    .line 1066
    invoke-virtual {v0, v2, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    const/4 v1, 0x0

    .line 1069
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setCancelable(Z)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    :cond_24
    return-void
.end method

.method protected downloadKelengkapan()V
    .registers 5

    const v0, 0x7f0800ef

    .line 381
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    const v1, 0x7f07008f

    .line 382
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 384
    invoke-static {}, Lgo/id/absenmobile/nganjukkab/RetrofitClient;->getInstance()Lgo/id/absenmobile/nganjukkab/RetrofitClient;

    move-result-object v1

    .line 385
    invoke-virtual {v1}, Lgo/id/absenmobile/nganjukkab/RetrofitClient;->getApi()Lgo/id/absenmobile/nganjukkab/Api;

    move-result-object v1

    iget-object v2, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->token:Ljava/lang/String;

    const-string v3, "1"

    .line 386
    invoke-interface {v1, v2, v3}, Lgo/id/absenmobile/nganjukkab/Api;->check_kelengkapan(Ljava/lang/String;Ljava/lang/String;)Lretrofit2/Call;

    move-result-object v1

    .line 387
    new-instance v2, Lgo/id/absenmobile/nganjukkab/HomeActivity$4;

    invoke-direct {v2, p0, v0}, Lgo/id/absenmobile/nganjukkab/HomeActivity$4;-><init>(Lgo/id/absenmobile/nganjukkab/HomeActivity;Landroid/widget/ImageView;)V

    invoke-interface {v1, v2}, Lretrofit2/Call;->enqueue(Lretrofit2/Callback;)V

    return-void
.end method

.method protected getHariLibur()V
    .registers 9

    .line 586
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "nganjuk_absensi"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->pegawaiId:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "list_libur"

    const-string v3, "[]"

    .line 588
    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 592
    :try_start_25
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x18

    if-lt v3, v4, :cond_32

    .line 593
    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string v3, "yyyy-MM-dd"

    invoke-direct {v1, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 595
    :cond_32
    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3, v0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 596
    :goto_37
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge v2, v0, :cond_90

    .line 597
    invoke-virtual {v3, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    const-string v4, "tanggal_awal"

    .line 598
    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "tanggal_akhir"

    .line 599
    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 601
    invoke-virtual {v1, v4}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v5

    .line 602
    invoke-virtual {v1, v0}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v6

    .line 603
    iget-object v7, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->dateNow:Ljava/util/Date;

    invoke-virtual {v7, v5}, Ljava/util/Date;->after(Ljava/util/Date;)Z

    move-result v5

    if-nez v5, :cond_65

    iget-object v5, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->dateString:Ljava/lang/String;

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_8d

    :cond_65
    iget-object v4, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->dateNow:Ljava/util/Date;

    invoke-virtual {v4, v6}, Ljava/util/Date;->before(Ljava/util/Date;)Z

    move-result v4

    if-nez v4, :cond_75

    iget-object v4, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->dateString:Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8d

    :cond_75
    const/4 v0, 0x1

    .line 604
    iput-boolean v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->isLibur:Z

    .line 605
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textShiftApel:Landroid/widget/TextView;

    const-string v4, "Apel : Libur"

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 606
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textShiftDatang:Landroid/widget/TextView;

    const-string v4, "Datang : Libur"

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 607
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textShiftPulang:Landroid/widget/TextView;

    const-string v4, "Pulang : Libur"

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_8d
    add-int/lit8 v2, v2, 0x1

    goto :goto_37

    .line 614
    :cond_90
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->getShiftKhusus()V

    const-string v0, "07:15:00"

    .line 616
    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->jamApelAwal:Ljava/lang/String;

    const-string v0, "07:45:59"

    .line 617
    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->jamApelAkhir:Ljava/lang/String;

    .line 618
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textShiftApel:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Apel : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->jamApelAwal:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " s/d "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->jamApelAkhir:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_bd
    .catch Lorg/json/JSONException; {:try_start_25 .. :try_end_bd} :catch_c0
    .catch Ljava/text/ParseException; {:try_start_25 .. :try_end_bd} :catch_be

    goto :goto_c4

    :catch_be
    move-exception v0

    goto :goto_c1

    :catch_c0
    move-exception v0

    .line 620
    :goto_c1
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_c4
    return-void
.end method

.method protected getJamApel()V
    .registers 7

    const-string v0, "jam_awal"

    .line 626
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "nganjuk_absensi"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->pegawaiId:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "jam_apel"

    const-string v4, "[]"

    .line 627
    invoke-interface {v1, v2, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 629
    :try_start_26
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2, v1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 630
    :goto_2b
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v3, v1, :cond_8e

    .line 631
    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    const-string v4, "hari_apel"

    .line 632
    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->hariKe:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_87

    .line 633
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "null"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_57

    .line 634
    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textShiftApel:Landroid/widget/TextView;

    const-string v4, "Apel : Libur"

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_87

    .line 636
    :cond_57
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->jamApelAwal:Ljava/lang/String;

    const-string v4, "jam_akhir"

    .line 637
    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->jamApelAkhir:Ljava/lang/String;

    .line 638
    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textShiftApel:Landroid/widget/TextView;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Apel : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->jamApelAwal:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " s/d "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->jamApelAkhir:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_87
    .catch Lorg/json/JSONException; {:try_start_26 .. :try_end_87} :catch_8a

    :cond_87
    :goto_87
    add-int/lit8 v3, v3, 0x1

    goto :goto_2b

    :catch_8a
    move-exception v0

    .line 643
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    :cond_8e
    return-void
.end method

.method protected getKelengkapanLocal()V
    .registers 9

    .line 436
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "nganjuk_absensi"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v3, "pegawai"

    const/4 v4, 0x0

    .line 438
    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "access_token"

    const-string v5, ""

    .line 439
    invoke-interface {v0, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->token:Ljava/lang/String;

    if-nez v3, :cond_2c

    .line 441
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->finish()V

    .line 442
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lgo/id/absenmobile/nganjukkab/LoginActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 447
    :cond_2c
    :try_start_2c
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 448
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "id_auto"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v3, "dataset"

    .line 449
    invoke-interface {v1, v3, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 450
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const/4 v3, 0x1

    if-nez v1, :cond_5d

    const/4 v1, 0x1

    goto :goto_5e

    :cond_5d
    const/4 v1, 0x0

    :goto_5e
    iput-boolean v1, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->statusWajah:Z

    const-string v1, "verifikasi_wajah"

    .line 452
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v4, "1"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    iput-boolean v1, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->statusVerifikasi:Z

    const-string v1, "foto"

    .line 453
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->fotoPegawai:Ljava/lang/String;

    .line 455
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textVerifikasiWajah:Landroid/widget/TextView;

    iget-boolean v1, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->statusVerifikasi:Z

    if-eqz v1, :cond_7f

    const-string v1, "Sudah"

    goto :goto_81

    :cond_7f
    const-string v1, "Belum"

    :goto_81
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f080105

    .line 456
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 457
    iget-boolean v1, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->statusVerifikasi:Z

    const v4, 0x7f07005f

    const v6, 0x7f07005a

    if-eqz v1, :cond_9b

    const v1, 0x7f07005f

    goto :goto_9e

    :cond_9b
    const v1, 0x7f07005a

    :goto_9e
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    .line 459
    iget-boolean v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->statusVerifikasi:Z

    const/16 v1, 0x8

    if-eqz v0, :cond_ad

    .line 460
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->layDownloadWajah:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_b2

    .line 462
    :cond_ad
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->layDownloadWajah:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 464
    :goto_b2
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textMatriksWajah:Landroid/widget/TextView;

    iget-boolean v7, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->statusWajah:Z

    if-eqz v7, :cond_bb

    const-string v7, "Ada"

    goto :goto_bd

    :cond_bb
    const-string v7, "Tidak Ada"

    :goto_bd
    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f080106

    .line 465
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 466
    iget-boolean v7, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->statusWajah:Z

    if-eqz v7, :cond_ce

    goto :goto_d1

    :cond_ce
    const v4, 0x7f07005a

    :goto_d1
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    .line 467
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->buttonRekam:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 469
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->fotoPegawai:Ljava/lang/String;

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const v1, 0x7f0800f0

    if-nez v0, :cond_11b

    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->fotoPegawai:Ljava/lang/String;

    const-string v4, "null"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ef

    goto :goto_11b

    .line 473
    :cond_ef
    new-instance v0, Lgo/id/absenmobile/nganjukkab/HomeActivity$DownloadImageTask;

    invoke-virtual {p0, v1}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    invoke-direct {v0, v1}, Lgo/id/absenmobile/nganjukkab/HomeActivity$DownloadImageTask;-><init>(Landroid/widget/ImageView;)V

    new-array v1, v3, [Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "https://apibaruabsen.nganjukkab.go.id/assets/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->fotoPegawai:Ljava/lang/String;

    const-string v6, "storage"

    .line 474
    invoke-virtual {v4, v6, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    invoke-virtual {v0, v1}, Lgo/id/absenmobile/nganjukkab/HomeActivity$DownloadImageTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    goto :goto_12c

    .line 470
    :cond_11b
    :goto_11b
    invoke-virtual {p0, v1}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    const v1, 0x7f0700a3

    .line 471
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V
    :try_end_127
    .catch Lorg/json/JSONException; {:try_start_2c .. :try_end_127} :catch_128

    goto :goto_12c

    :catch_128
    move-exception v0

    .line 477
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    :goto_12c
    return-void
.end method

.method protected getLogHariIni(Lorg/json/JSONArray;)Lorg/json/JSONArray;
    .registers 7

    .line 917
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    const/4 v1, 0x0

    .line 918
    :goto_6
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_29

    .line 921
    :try_start_c
    invoke-virtual {p1, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "tanggal"

    .line 922
    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 923
    iget-object v4, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->dateString:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_26

    .line 924
    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_21
    .catch Lorg/json/JSONException; {:try_start_c .. :try_end_21} :catch_22

    goto :goto_26

    :catch_22
    move-exception v2

    .line 927
    invoke-virtual {v2}, Lorg/json/JSONException;->printStackTrace()V

    :cond_26
    :goto_26
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_29
    return-object v0
.end method

.method protected getLogLocal()V
    .registers 21

    move-object/from16 v1, p0

    const-string v0, "keterangan_pulang"

    const-string v2, "lokasi_pulang"

    const-string v3, "keterangan_datang"

    const-string v4, "lokasi_datang"

    const-string v5, "waktu_pulang"

    const-string v6, "waktu_datang"

    const-string v7, "kode"

    const-string v8, "null"

    .line 838
    invoke-virtual/range {p0 .. p0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "nganjuk_absensi"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v11, v1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->pegawaiId:Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    const/4 v11, 0x0

    invoke-virtual {v9, v10, v11}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v9

    const-string v10, "log_attendance"

    const-string v12, "[]"

    .line 840
    invoke-interface {v9, v10, v12}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 842
    :try_start_36
    new-instance v10, Lorg/json/JSONArray;

    invoke-direct {v10, v9}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 843
    invoke-virtual {v1, v10}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->getLogHariIni(Lorg/json/JSONArray;)Lorg/json/JSONArray;

    move-result-object v9

    .line 845
    invoke-virtual {v9}, Lorg/json/JSONArray;->length()I

    move-result v10

    if-nez v10, :cond_4f

    .line 846
    iget-object v10, v1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->buttonDatang:Landroid/widget/RelativeLayout;

    invoke-virtual {v10, v11}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 847
    iget-object v10, v1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->buttonPulang:Landroid/widget/RelativeLayout;

    invoke-virtual {v10, v11}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    :cond_4f
    const/4 v10, 0x0

    .line 849
    :goto_50
    invoke-virtual {v9}, Lorg/json/JSONArray;->length()I

    move-result v12

    if-ge v10, v12, :cond_1e2

    .line 850
    invoke-virtual {v9, v10}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v12

    .line 852
    invoke-virtual {v12, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    const-string v13, "kode_datang"

    .line 853
    invoke-virtual {v12, v13}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 854
    invoke-virtual {v12, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 855
    invoke-virtual {v13, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15
    :try_end_6b
    .catch Lorg/json/JSONException; {:try_start_36 .. :try_end_6b} :catch_1de

    const-string v11, ")"

    move-object/from16 v16, v9

    const-string v9, " ("

    move/from16 v17, v10

    const-string v10, "nama"

    move-object/from16 v18, v7

    if-nez v15, :cond_e2

    :try_start_79
    invoke-virtual {v14, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_e2

    .line 856
    iget-object v14, v1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textWaktuDatang:Landroid/widget/TextView;

    const/4 v15, 0x0

    invoke-virtual {v14, v15}, Landroid/widget/TextView;->setVisibility(I)V

    .line 857
    iget-object v14, v1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textWaktuDatang:Landroid/widget/TextView;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v14, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 858
    iget-object v7, v1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->buttonDatang:Landroid/widget/RelativeLayout;

    const/16 v14, 0x8

    invoke-virtual {v7, v14}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 859
    invoke-virtual {v12, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 860
    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7
    :try_end_b2
    .catch Lorg/json/JSONException; {:try_start_79 .. :try_end_b2} :catch_1de

    const-string v14, "DLM"

    if-nez v7, :cond_c9

    .line 861
    :try_start_b6
    invoke-virtual {v12, v4}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    .line 862
    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-nez v15, :cond_c9

    .line 863
    iget-object v15, v1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textLokasiDatang:Landroid/widget/TextView;

    invoke-virtual {v7, v10}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v15, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 865
    :cond_c9
    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_ef

    .line 866
    iget-object v7, v1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textLokasiDatang:Landroid/widget/TextView;

    invoke-virtual {v12, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_dc

    invoke-virtual {v12, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    goto :goto_de

    :cond_dc
    const-string v14, "Dinas Luar Datang"

    :goto_de
    invoke-virtual {v7, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_ef

    .line 868
    :cond_e2
    iget-object v7, v1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->buttonDatang:Landroid/widget/RelativeLayout;

    const/4 v14, 0x0

    invoke-virtual {v7, v14}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 869
    iget-object v7, v1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textWaktuDatang:Landroid/widget/TextView;

    const/16 v14, 0x8

    invoke-virtual {v7, v14}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_ef
    :goto_ef
    const-string v7, "kode_pulang"

    .line 872
    invoke-virtual {v12, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 873
    invoke-virtual {v12, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 874
    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-nez v15, :cond_168

    invoke-virtual {v14, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_168

    .line 875
    iget-object v14, v1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->buttonPulang:Landroid/widget/RelativeLayout;

    const/4 v15, 0x0

    invoke-virtual {v14, v15}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 876
    iget-object v14, v1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textWaktuPulang:Landroid/widget/TextView;

    invoke-virtual {v14, v15}, Landroid/widget/TextView;->setVisibility(I)V

    .line 877
    iget-object v14, v1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textWaktuPulang:Landroid/widget/TextView;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v19, v3

    invoke-virtual {v12, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v14, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 878
    invoke-virtual {v12, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 879
    invoke-virtual {v3, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_138
    .catch Lorg/json/JSONException; {:try_start_b6 .. :try_end_138} :catch_1de

    const-string v9, "DLP"

    if-nez v3, :cond_14f

    .line 880
    :try_start_13c
    invoke-virtual {v12, v2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    .line 881
    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_14f

    .line 882
    iget-object v7, v1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textLokasiPulang:Landroid/widget/TextView;

    invoke-virtual {v3, v10}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v7, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 884
    :cond_14f
    invoke-virtual {v13, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_177

    .line 885
    iget-object v3, v1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textLokasiPulang:Landroid/widget/TextView;

    invoke-virtual {v12, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_162

    invoke-virtual {v12, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    goto :goto_164

    :cond_162
    const-string v7, "Dinas Luar Pulang"

    :goto_164
    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_177

    :cond_168
    move-object/from16 v19, v3

    .line 887
    iget-object v3, v1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->buttonPulang:Landroid/widget/RelativeLayout;

    const/4 v7, 0x0

    invoke-virtual {v3, v7}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 888
    iget-object v3, v1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textWaktuPulang:Landroid/widget/TextView;

    const/16 v7, 0x8

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_177
    :goto_177
    const-string v3, "waktu_apel"

    .line 891
    invoke-virtual {v12, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 892
    invoke-virtual {v3, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_1a0

    const/4 v7, 0x1

    .line 893
    iput-boolean v7, v1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->sudahApel:Z

    .line 894
    iget-object v7, v1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textWaktuApel:Landroid/widget/TextView;

    const/4 v9, 0x0

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setVisibility(I)V

    .line 895
    iget-object v7, v1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textWaktuApel:Landroid/widget/TextView;

    invoke-virtual {v7, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v3, "lokasi_apel"

    .line 896
    invoke-virtual {v12, v3}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    .line 897
    iget-object v7, v1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textLokasiApel:Landroid/widget/TextView;

    invoke-virtual {v3, v10}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v7, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 900
    :cond_1a0
    iget-object v3, v1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->layDl:Landroid/widget/LinearLayout;

    const/16 v7, 0x8

    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 902
    iget-object v3, v1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textKeterangan:Landroid/widget/TextView;

    const-string v7, "keterangan"

    invoke-virtual {v12, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    move-object/from16 v3, v18

    .line 903
    invoke-virtual {v12, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 904
    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9
    :try_end_1bc
    .catch Lorg/json/JSONException; {:try_start_13c .. :try_end_1bc} :catch_1de

    const-string v10, ""

    if-eqz v9, :cond_1c1

    move-object v7, v10

    .line 906
    :cond_1c1
    :try_start_1c1
    invoke-virtual {v7, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_1d3

    .line 907
    iget-object v9, v1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textKode:Landroid/widget/TextView;

    invoke-virtual {v9, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 908
    iget-object v7, v1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->layDl:Landroid/widget/LinearLayout;

    const/4 v9, 0x0

    invoke-virtual {v7, v9}, Landroid/widget/LinearLayout;->setVisibility(I)V
    :try_end_1d2
    .catch Lorg/json/JSONException; {:try_start_1c1 .. :try_end_1d2} :catch_1de

    goto :goto_1d4

    :cond_1d3
    const/4 v9, 0x0

    :goto_1d4
    add-int/lit8 v10, v17, 0x1

    move-object v7, v3

    move-object/from16 v9, v16

    move-object/from16 v3, v19

    const/4 v11, 0x0

    goto/16 :goto_50

    :catch_1de
    move-exception v0

    .line 912
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    :cond_1e2
    return-void
.end method

.method protected getLokasiLocal()V
    .registers 6

    .line 559
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "nganjuk_absensi"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->pegawaiId:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "location"

    const-string v3, "[]"

    .line 561
    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v4, "location_apel"

    .line 562
    invoke-interface {v0, v4, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 564
    :try_start_2a
    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3, v1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 565
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1, v0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 566
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v0

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v1

    add-int/2addr v0, v1

    .line 567
    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textJumlahLokasi:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " Lokasi"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-nez v0, :cond_6e

    .line 569
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textJumlahLokasi:Landroid/widget/TextView;

    const-string v1, "Data Lokasi Kosong. Download terlebih dahulu di menu user!"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 570
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textWaktuApel:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 571
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textWaktuDatang:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 572
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textWaktuPulang:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_82

    .line 574
    :cond_6e
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textWaktuApel:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 575
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textWaktuDatang:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 576
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textWaktuPulang:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V
    :try_end_7d
    .catch Lorg/json/JSONException; {:try_start_2a .. :try_end_7d} :catch_7e

    goto :goto_82

    :catch_7e
    move-exception v0

    .line 580
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    :goto_82
    return-void
.end method

.method protected getShiftKhusus()V
    .registers 13

    const-string v0, " s/d "

    const-string v1, ""

    .line 649
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "nganjuk_absensi"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->pegawaiId:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v3, "shift_khusus"

    const-string v5, "[]"

    .line 650
    invoke-interface {v2, v3, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 654
    :try_start_28
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x18

    const/4 v6, 0x0

    if-lt v3, v5, :cond_37

    .line 655
    new-instance v3, Ljava/text/SimpleDateFormat;

    const-string v7, "yyyy-MM-dd"

    invoke-direct {v3, v7}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    goto :goto_38

    :cond_37
    move-object v3, v6

    .line 658
    :goto_38
    new-instance v7, Lorg/json/JSONArray;

    invoke-direct {v7, v2}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 660
    :goto_3e
    invoke-virtual {v7}, Lorg/json/JSONArray;->length()I

    move-result v8

    const/4 v9, 0x1

    if-ge v2, v8, :cond_c8

    .line 661
    invoke-virtual {v7, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    const-string v10, "tanggal"

    .line 664
    invoke-virtual {v8, v10}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 666
    invoke-virtual {v3, v10}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v10

    .line 667
    iget-object v11, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->dateNow:Ljava/util/Date;

    invoke-virtual {v11, v10}, Ljava/util/Date;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_c4

    .line 668
    iput-boolean v9, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->isShiftKhusus:Z

    .line 669
    iget-object v9, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textShift:Landroid/widget/TextView;

    const-string v10, "Jam Kerja Hari Ini (SHIFT KHUSUS)"

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v9, "jam_datang"

    .line 671
    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    iput-object v9, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->jamDatangAwal:Ljava/lang/String;

    const-string v9, "jam_datang_akhir"

    .line 672
    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    iput-object v9, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->jamDatangAkhir:Ljava/lang/String;

    const-string v9, "jam_pulang"

    .line 673
    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    iput-object v9, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->jamPulangAwal:Ljava/lang/String;

    const-string v9, "jam_pulang_akhir"

    .line 674
    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    iput-object v8, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->jamPulangAkhir:Ljava/lang/String;

    .line 675
    iget-object v8, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textShiftDatang:Landroid/widget/TextView;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Datang : "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v10, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->jamDatangAwal:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v10, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->jamDatangAkhir:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 676
    iget-object v8, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textShiftPulang:Landroid/widget/TextView;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Pulang : "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v10, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->jamPulangAwal:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v10, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->jamPulangAkhir:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_c4
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_3e

    .line 681
    :cond_c8
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v0, v5, :cond_d3

    .line 682
    new-instance v6, Ljava/text/SimpleDateFormat;

    const-string v0, "HH:mm:ss"

    invoke-direct {v6, v0}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 684
    :cond_d3
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->jamDatangAwal:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/16 v2, 0x8

    if-nez v0, :cond_10c

    .line 685
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->jamDatangAwal:Ljava/lang/String;

    invoke-virtual {v6, v0}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v0

    .line 686
    iget-object v3, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->waktuServer:Ljava/util/Date;

    invoke-virtual {v3, v0}, Ljava/util/Date;->before(Ljava/util/Date;)Z

    move-result v0

    if-eqz v0, :cond_102

    .line 687
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textWaktuDatang:Landroid/widget/TextView;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 688
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textWaktuDatang:Landroid/widget/TextView;

    const-string v3, "Belum Waktunya Datang"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 689
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->buttonDatang:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v4}, Landroid/widget/RelativeLayout;->setEnabled(Z)V

    .line 690
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->buttonDatang:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v2}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    goto :goto_10c

    .line 692
    :cond_102
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->buttonDatang:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v4}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 693
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->buttonDatang:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v9}, Landroid/widget/RelativeLayout;->setEnabled(Z)V

    .line 697
    :cond_10c
    :goto_10c
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->jamPulangAkhir:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_143

    .line 698
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->jamPulangAkhir:Ljava/lang/String;

    invoke-virtual {v6, v0}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v0

    .line 699
    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->waktuServer:Ljava/util/Date;

    invoke-virtual {v1, v0}, Ljava/util/Date;->after(Ljava/util/Date;)Z

    move-result v0

    if-eqz v0, :cond_139

    .line 700
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textWaktuPulang:Landroid/widget/TextView;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 701
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textWaktuPulang:Landroid/widget/TextView;

    const-string v1, "Sudah Lewat Waktunya Pulang"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 702
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->buttonPulang:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v4}, Landroid/widget/RelativeLayout;->setEnabled(Z)V

    .line 703
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->buttonPulang:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v2}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    goto :goto_143

    .line 705
    :cond_139
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->buttonPulang:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v4}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 706
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->buttonPulang:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v9}, Landroid/widget/RelativeLayout;->setEnabled(Z)V

    .line 714
    :cond_143
    :goto_143
    iget-boolean v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->isShiftKhusus:Z

    if-nez v0, :cond_151

    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->getShiftUmum()V
    :try_end_14a
    .catch Lorg/json/JSONException; {:try_start_28 .. :try_end_14a} :catch_14d
    .catch Ljava/text/ParseException; {:try_start_28 .. :try_end_14a} :catch_14b

    goto :goto_151

    :catch_14b
    move-exception v0

    goto :goto_14e

    :catch_14d
    move-exception v0

    .line 716
    :goto_14e
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_151
    :goto_151
    return-void
.end method

.method protected getShiftUmum()V
    .registers 17

    move-object/from16 v1, p0

    const-string v0, " s/d "

    .line 722
    invoke-virtual/range {p0 .. p0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "nganjuk_absensi"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->pegawaiId:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v3, "shift_umum"

    const-string v5, "[]"

    .line 723
    invoke-interface {v2, v3, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 727
    :try_start_28
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x18

    const/4 v6, 0x0

    if-lt v3, v5, :cond_3e

    .line 728
    new-instance v6, Ljava/text/SimpleDateFormat;

    const-string v3, "yyyy-MM-dd"

    invoke-direct {v6, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 729
    new-instance v3, Ljava/text/SimpleDateFormat;

    const-string v5, "HH:mm:ss"

    invoke-direct {v3, v5}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    goto :goto_3f

    :cond_3e
    move-object v3, v6

    .line 733
    :goto_3f
    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5, v2}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    const-string v2, "TAG"

    .line 734
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "getShiftUmum: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v2, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v2, 0x0

    const/4 v7, 0x0

    .line 735
    :goto_5c
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v8
    :try_end_60
    .catch Lorg/json/JSONException; {:try_start_28 .. :try_end_60} :catch_1bb
    .catch Ljava/text/ParseException; {:try_start_28 .. :try_end_60} :catch_1b9

    const/16 v9, 0x8

    const-string v10, ""

    if-ge v2, v8, :cond_199

    .line 736
    :try_start_66
    invoke-virtual {v5, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    if-nez v7, :cond_195

    const-string v12, "tanggal_awal"

    .line 740
    invoke-virtual {v8, v12}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    const-string v13, "tanggal_akhir"

    .line 741
    invoke-virtual {v8, v13}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 743
    invoke-virtual {v6, v12}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v14

    .line 744
    invoke-virtual {v6, v13}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v15

    .line 745
    iget-object v11, v1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->dateNow:Ljava/util/Date;

    invoke-virtual {v11, v14}, Ljava/util/Date;->after(Ljava/util/Date;)Z

    move-result v11

    if-nez v11, :cond_90

    iget-object v11, v1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->dateString:Ljava/lang/String;

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_195

    :cond_90
    iget-object v11, v1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->dateNow:Ljava/util/Date;

    invoke-virtual {v11, v15}, Ljava/util/Date;->before(Ljava/util/Date;)Z

    move-result v11

    if-nez v11, :cond_a0

    iget-object v11, v1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->dateString:Ljava/lang/String;

    invoke-virtual {v11, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_195

    :cond_a0
    const-string v7, "jamKerja"

    .line 747
    invoke-virtual {v8, v7}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    const/4 v8, 0x0

    .line 748
    :goto_a7
    invoke-virtual {v7}, Lorg/json/JSONArray;->length()I

    move-result v11

    if-ge v8, v11, :cond_122

    .line 749
    invoke-virtual {v7, v8}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v11

    const-string v12, "kode"

    .line 750
    invoke-virtual {v11, v12}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    iget-object v13, v1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->hariKe:Ljava/lang/String;

    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_11f

    const-string v12, "jam_datang"

    .line 751
    invoke-virtual {v11, v12}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    iput-object v12, v1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->jamDatangAwal:Ljava/lang/String;

    const-string v12, "jam_datang_akhir"

    .line 752
    invoke-virtual {v11, v12}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    iput-object v12, v1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->jamDatangAkhir:Ljava/lang/String;

    const-string v12, "jam_pulang"

    .line 753
    invoke-virtual {v11, v12}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    iput-object v12, v1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->jamPulangAwal:Ljava/lang/String;

    const-string v12, "jam_pulang_akhir"

    .line 754
    invoke-virtual {v11, v12}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    iput-object v11, v1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->jamPulangAkhir:Ljava/lang/String;

    .line 755
    iget-object v11, v1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textShiftDatang:Landroid/widget/TextView;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "Datang : "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v13, v1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->jamDatangAwal:Ljava/lang/String;

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v13, v1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->jamDatangAkhir:Ljava/lang/String;

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 756
    iget-object v11, v1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textShiftPulang:Landroid/widget/TextView;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "Pulang : "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v13, v1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->jamPulangAwal:Ljava/lang/String;

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v13, v1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->jamPulangAkhir:Ljava/lang/String;

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_11f
    add-int/lit8 v8, v8, 0x1

    goto :goto_a7

    .line 760
    :cond_122
    iget-object v7, v1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->jamDatangAwal:Ljava/lang/String;

    invoke-virtual {v7, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_15a

    .line 761
    iget-object v7, v1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->jamDatangAwal:Ljava/lang/String;

    invoke-virtual {v3, v7}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v7

    .line 762
    iget-object v8, v1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->waktuServer:Ljava/util/Date;

    invoke-virtual {v8, v7}, Ljava/util/Date;->before(Ljava/util/Date;)Z

    move-result v7

    if-eqz v7, :cond_14f

    .line 763
    iget-object v7, v1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textWaktuDatang:Landroid/widget/TextView;

    invoke-virtual {v7, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 764
    iget-object v7, v1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textWaktuDatang:Landroid/widget/TextView;

    const-string v8, "Belum Waktunya Datang"

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 765
    iget-object v7, v1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->buttonDatang:Landroid/widget/RelativeLayout;

    invoke-virtual {v7, v4}, Landroid/widget/RelativeLayout;->setEnabled(Z)V

    .line 766
    iget-object v7, v1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->buttonDatang:Landroid/widget/RelativeLayout;

    invoke-virtual {v7, v9}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    goto :goto_15a

    .line 768
    :cond_14f
    iget-object v7, v1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->buttonDatang:Landroid/widget/RelativeLayout;

    const/4 v8, 0x1

    invoke-virtual {v7, v8}, Landroid/widget/RelativeLayout;->setEnabled(Z)V

    .line 769
    iget-object v7, v1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->buttonDatang:Landroid/widget/RelativeLayout;

    invoke-virtual {v7, v4}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 773
    :cond_15a
    :goto_15a
    iget-object v7, v1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->jamPulangAkhir:Ljava/lang/String;

    invoke-virtual {v7, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_193

    .line 774
    iget-object v7, v1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->jamPulangAkhir:Ljava/lang/String;

    invoke-virtual {v3, v7}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v7

    .line 775
    iget-object v8, v1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->waktuServer:Ljava/util/Date;

    invoke-virtual {v8, v7}, Ljava/util/Date;->after(Ljava/util/Date;)Z

    move-result v7

    if-eqz v7, :cond_187

    .line 776
    iget-object v7, v1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textWaktuPulang:Landroid/widget/TextView;

    invoke-virtual {v7, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 777
    iget-object v7, v1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textWaktuPulang:Landroid/widget/TextView;

    const-string v8, "Sudah Lewat Waktunya Pulang"

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 778
    iget-object v7, v1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->buttonPulang:Landroid/widget/RelativeLayout;

    invoke-virtual {v7, v4}, Landroid/widget/RelativeLayout;->setEnabled(Z)V

    .line 779
    iget-object v7, v1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->buttonPulang:Landroid/widget/RelativeLayout;

    invoke-virtual {v7, v9}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    goto :goto_193

    .line 781
    :cond_187
    iget-object v7, v1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->buttonPulang:Landroid/widget/RelativeLayout;

    const/4 v8, 0x1

    invoke-virtual {v7, v8}, Landroid/widget/RelativeLayout;->setEnabled(Z)V

    .line 782
    iget-object v7, v1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->buttonPulang:Landroid/widget/RelativeLayout;

    invoke-virtual {v7, v4}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    goto :goto_194

    :cond_193
    :goto_193
    const/4 v8, 0x1

    :goto_194
    const/4 v7, 0x1

    :cond_195
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_5c

    .line 791
    :cond_199
    iget-object v0, v1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->jamDatangAwal:Ljava/lang/String;

    invoke-virtual {v0, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1ae

    .line 792
    iget-object v0, v1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textShift:Landroid/widget/TextView;

    const-string v2, "Shift dan Jam Kerja masih kosong !"

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 793
    iget-object v0, v1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->buttonApel:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v9}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    goto :goto_1bf

    .line 795
    :cond_1ae
    iget-object v0, v1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->buttonDatang:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v4}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 796
    iget-object v0, v1, Lgo/id/absenmobile/nganjukkab/HomeActivity;->buttonPulang:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v4}, Landroid/widget/RelativeLayout;->setVisibility(I)V
    :try_end_1b8
    .catch Lorg/json/JSONException; {:try_start_66 .. :try_end_1b8} :catch_1bb
    .catch Ljava/text/ParseException; {:try_start_66 .. :try_end_1b8} :catch_1b9

    goto :goto_1bf

    :catch_1b9
    move-exception v0

    goto :goto_1bc

    :catch_1bb
    move-exception v0

    .line 799
    :goto_1bc
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_1bf
    return-void
.end method

.method protected getTimeAgain()V
    .registers 5

    const/4 v0, 0x2

    .line 349
    iput v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->status:I

    .line 350
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->shpStatus:Landroid/widget/RelativeLayout;

    const v1, 0x7f0700e2

    invoke-static {p0, v1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 351
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lgo/id/absenmobile/nganjukkab/HomeActivity$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0}, Lgo/id/absenmobile/nganjukkab/HomeActivity$$ExternalSyntheticLambda8;-><init>(Lgo/id/absenmobile/nganjukkab/HomeActivity;)V

    const-wide/16 v2, 0xbb8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method protected informasiPegawai()V
    .registers 5

    .line 162
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "nganjuk_absensi"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "pegawai"

    const/4 v2, 0x0

    .line 163
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "access_token"

    const-string v3, ""

    .line 164
    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->token:Ljava/lang/String;

    if-nez v1, :cond_2c

    .line 166
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->finish()V

    .line 167
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lgo/id/absenmobile/nganjukkab/LoginActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 172
    :cond_2c
    :try_start_2c
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v1, "id_auto"

    .line 173
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->pegawaiId:Ljava/lang/String;

    .line 174
    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textNip:Landroid/widget/TextView;

    const-string v2, "nip_baru"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 175
    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textNama:Landroid/widget/TextView;

    const-string v2, "nama"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v1, "shift_kelompok"

    .line 176
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->shiftKode:Ljava/lang/String;

    .line 177
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textShift:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Jam Kerja Hari Ini ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->shiftKode:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_74
    .catch Lorg/json/JSONException; {:try_start_2c .. :try_end_74} :catch_75

    goto :goto_79

    :catch_75
    move-exception v0

    .line 179
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    :goto_79
    return-void
.end method

.method protected initLocation()V
    .registers 9

    .line 1004
    new-instance v7, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;

    sget-object v3, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Accuracy;->HIGH:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Accuracy;

    const-wide/16 v4, 0x3e8

    const/4 v6, 0x0

    move-object v0, v7

    move-object v1, p0

    move-object v2, p0

    invoke-direct/range {v0 .. v6}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;-><init>(Landroid/content/Context;Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Listener;Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$Accuracy;JZ)V

    iput-object v7, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->assistant:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;

    const/4 v0, 0x1

    .line 1005
    invoke-virtual {v7, v0}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->setVerbose(Z)V

    const-string v0, "location"

    .line 1007
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/location/LocationManager;

    const-string v1, "gps"

    .line 1008
    invoke-virtual {v0, v1}, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->statusGps:Z

    .line 1009
    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textStatusGps:Landroid/widget/TextView;

    if-eqz v0, :cond_2a

    const-string v0, "Aktif"

    goto :goto_2c

    :cond_2a
    const-string v0, "Tidak Aktif"

    :goto_2c
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f080101

    .line 1010
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 1011
    iget-boolean v1, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->statusGps:Z

    if-eqz v1, :cond_40

    const v1, 0x7f07005f

    goto :goto_43

    :cond_40
    const v1, 0x7f07005a

    :goto_43
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    return-void
.end method

.method protected initializeComponents()V
    .registers 3

    const v0, 0x7f08020f

    .line 108
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textTanggal:Landroid/widget/TextView;

    const v0, 0x7f080211

    .line 109
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textWaktu:Landroid/widget/TextView;

    const v0, 0x7f080204

    .line 110
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textNama:Landroid/widget/TextView;

    const v0, 0x7f080206

    .line 111
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textNip:Landroid/widget/TextView;

    const v0, 0x7f08020a

    .line 112
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textShift:Landroid/widget/TextView;

    const v0, 0x7f0801fa

    .line 113
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textJumlahLokasi:Landroid/widget/TextView;

    const v0, 0x7f08020b

    .line 114
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textShiftApel:Landroid/widget/TextView;

    const v0, 0x7f08020c

    .line 115
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textShiftDatang:Landroid/widget/TextView;

    const v0, 0x7f08020d

    .line 116
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textShiftPulang:Landroid/widget/TextView;

    const v0, 0x7f080213

    .line 117
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textWaktuDatang:Landroid/widget/TextView;

    const v0, 0x7f080201

    .line 118
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textLokasiDatang:Landroid/widget/TextView;

    const v0, 0x7f080214

    .line 119
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textWaktuPulang:Landroid/widget/TextView;

    const v0, 0x7f080202

    .line 120
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textLokasiPulang:Landroid/widget/TextView;

    const v0, 0x7f080212

    .line 121
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textWaktuApel:Landroid/widget/TextView;

    const v0, 0x7f080200

    .line 122
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textLokasiApel:Landroid/widget/TextView;

    const v0, 0x7f080203

    .line 124
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textMatriksWajah:Landroid/widget/TextView;

    const v0, 0x7f080210

    .line 125
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textVerifikasiWajah:Landroid/widget/TextView;

    const v0, 0x7f08020e

    .line 126
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textStatusGps:Landroid/widget/TextView;

    const v0, 0x7f0801fb

    .line 127
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textKeterangan:Landroid/widget/TextView;

    const v0, 0x7f0801fd

    .line 128
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textKode:Landroid/widget/TextView;

    const v0, 0x7f080070

    .line 130
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->buttonRekam:Landroid/widget/Button;

    .line 131
    invoke-virtual {v0, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f080069

    .line 132
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->buttonApel:Landroid/widget/RelativeLayout;

    .line 133
    invoke-virtual {v0, p0}, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f08006b

    .line 134
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->buttonDatang:Landroid/widget/RelativeLayout;

    .line 135
    invoke-virtual {v0, p0}, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f08006f

    .line 136
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->buttonPulang:Landroid/widget/RelativeLayout;

    .line 137
    invoke-virtual {v0, p0}, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 139
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->buttonDatang:Landroid/widget/RelativeLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 140
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->buttonPulang:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    const v0, 0x7f080106

    .line 142
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->layWajah:Landroid/widget/LinearLayout;

    const v0, 0x7f080105

    .line 143
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->layVerifikasi:Landroid/widget/LinearLayout;

    const v0, 0x7f080101

    .line 144
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->layGps:Landroid/widget/LinearLayout;

    const v0, 0x7f0800fb

    .line 145
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->layDl:Landroid/widget/LinearLayout;

    .line 146
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    const v0, 0x7f080102

    .line 148
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->layLokasi:Landroid/widget/LinearLayout;

    .line 149
    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f080100

    .line 151
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->layDownloadWajah:Landroid/widget/LinearLayout;

    .line 152
    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f080103

    .line 154
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->layShift:Landroid/widget/LinearLayout;

    .line 155
    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0801b0

    .line 157
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->shpStatus:Landroid/widget/RelativeLayout;

    return-void
.end method

.method public synthetic lambda$autoTime$0$go-id-absenmobile-nganjukkab-HomeActivity()V
    .registers 4

    .line 356
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->waktuServer:Ljava/util/Date;

    invoke-virtual {v0}, Ljava/util/Date;->getSeconds()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/Date;->setSeconds(I)V

    .line 357
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "HH:mm:ss"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 358
    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->waktuServer:Ljava/util/Date;

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    .line 359
    iget-object v2, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textWaktu:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 361
    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->jamApelAwal:Ljava/lang/String;

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5a

    .line 364
    :try_start_27
    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->jamApelAwal:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v1

    .line 365
    iget-object v2, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->jamApelAkhir:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v0

    .line 366
    iget-object v2, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->waktuServer:Ljava/util/Date;

    invoke-virtual {v2, v1}, Ljava/util/Date;->after(Ljava/util/Date;)Z

    move-result v1

    if-eqz v1, :cond_4e

    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->waktuServer:Ljava/util/Date;

    invoke-virtual {v1, v0}, Ljava/util/Date;->before(Ljava/util/Date;)Z

    move-result v0

    if-eqz v0, :cond_4e

    .line 367
    iget-boolean v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->sudahApel:Z

    if-nez v0, :cond_5a

    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->buttonApel:Landroid/widget/RelativeLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    goto :goto_5a

    .line 369
    :cond_4e
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->buttonApel:Landroid/widget/RelativeLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V
    :try_end_55
    .catch Ljava/text/ParseException; {:try_start_27 .. :try_end_55} :catch_56

    goto :goto_5a

    :catch_56
    move-exception v0

    .line 372
    invoke-virtual {v0}, Ljava/text/ParseException;->printStackTrace()V

    .line 376
    :cond_5a
    :goto_5a
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->autoTime()V

    return-void
.end method

.method public synthetic lambda$checkRoot$3$go-id-absenmobile-nganjukkab-HomeActivity(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 1067
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 1068
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->finish()V

    return-void
.end method

.method public synthetic lambda$menuBottom$4$go-id-absenmobile-nganjukkab-HomeActivity(Landroid/view/View;)V
    .registers 4

    .line 1163
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->finish()V

    .line 1164
    new-instance p1, Landroid/content/Intent;

    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Lgo/id/absenmobile/nganjukkab/HomeActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public synthetic lambda$menuBottom$5$go-id-absenmobile-nganjukkab-HomeActivity(Landroid/view/View;)V
    .registers 4

    .line 1167
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->finish()V

    .line 1168
    new-instance p1, Landroid/content/Intent;

    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Lgo/id/absenmobile/nganjukkab/KetidakhadiranActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public synthetic lambda$menuBottom$6$go-id-absenmobile-nganjukkab-HomeActivity(Landroid/view/View;)V
    .registers 4

    .line 1171
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->finish()V

    .line 1172
    new-instance p1, Landroid/content/Intent;

    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Lgo/id/absenmobile/nganjukkab/UserActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public synthetic lambda$menuBottom$7$go-id-absenmobile-nganjukkab-HomeActivity(Landroid/view/View;)V
    .registers 4

    .line 1175
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->finish()V

    .line 1176
    new-instance p1, Landroid/content/Intent;

    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Lgo/id/absenmobile/nganjukkab/RiwayatActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public synthetic lambda$onMockLocationsDetected$2$go-id-absenmobile-nganjukkab-HomeActivity(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 1050
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->finish()V

    return-void
.end method

.method protected menuBottom()V
    .registers 6

    const v0, 0x7f08010c

    .line 1157
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    const v1, 0x7f08010b

    .line 1158
    invoke-virtual {p0, v1}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    const v2, 0x7f080111

    .line 1159
    invoke-virtual {p0, v2}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    const v3, 0x7f080112

    .line 1160
    invoke-virtual {p0, v3}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout;

    .line 1162
    new-instance v4, Lgo/id/absenmobile/nganjukkab/HomeActivity$$ExternalSyntheticLambda3;

    invoke-direct {v4, p0}, Lgo/id/absenmobile/nganjukkab/HomeActivity$$ExternalSyntheticLambda3;-><init>(Lgo/id/absenmobile/nganjukkab/HomeActivity;)V

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1166
    new-instance v0, Lgo/id/absenmobile/nganjukkab/HomeActivity$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Lgo/id/absenmobile/nganjukkab/HomeActivity$$ExternalSyntheticLambda4;-><init>(Lgo/id/absenmobile/nganjukkab/HomeActivity;)V

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1170
    new-instance v0, Lgo/id/absenmobile/nganjukkab/HomeActivity$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0}, Lgo/id/absenmobile/nganjukkab/HomeActivity$$ExternalSyntheticLambda5;-><init>(Lgo/id/absenmobile/nganjukkab/HomeActivity;)V

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1174
    new-instance v0, Lgo/id/absenmobile/nganjukkab/HomeActivity$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0}, Lgo/id/absenmobile/nganjukkab/HomeActivity$$ExternalSyntheticLambda6;-><init>(Lgo/id/absenmobile/nganjukkab/HomeActivity;)V

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .registers 4

    .line 1150
    invoke-super {p0, p1, p2, p3}, Landroidx/appcompat/app/AppCompatActivity;->onActivityResult(IILandroid/content/Intent;)V

    .line 1151
    iget-object p3, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->assistant:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;

    invoke-virtual {p3, p1, p2}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->onActivityResult(II)V

    const/16 p2, 0xc8

    if-ne p1, p2, :cond_f

    .line 1152
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->checkKelengkapan()V

    :cond_f
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 5

    .line 1139
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->buttonRekam:Landroid/widget/Button;

    if-ne p1, v0, :cond_7

    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->openRekamWajah()V

    .line 1140
    :cond_7
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->buttonApel:Landroid/widget/RelativeLayout;

    if-ne p1, v0, :cond_10

    const-string v0, "A"

    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->openListLokasi(Ljava/lang/String;)V

    .line 1141
    :cond_10
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->buttonDatang:Landroid/widget/RelativeLayout;

    if-ne p1, v0, :cond_19

    const-string v0, "D"

    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->openListLokasi(Ljava/lang/String;)V

    .line 1142
    :cond_19
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->buttonPulang:Landroid/widget/RelativeLayout;

    if-ne p1, v0, :cond_22

    const-string v0, "P"

    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->openListLokasi(Ljava/lang/String;)V

    .line 1143
    :cond_22
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->layDownloadWajah:Landroid/widget/LinearLayout;

    if-ne p1, v0, :cond_29

    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->downloadKelengkapan()V

    .line 1144
    :cond_29
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->layLokasi:Landroid/widget/LinearLayout;

    if-ne p1, v0, :cond_3b

    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-class v2, Lgo/id/absenmobile/nganjukkab/ListLokasiActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->startActivity(Landroid/content/Intent;)V

    .line 1145
    :cond_3b
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->layShift:Landroid/widget/LinearLayout;

    if-ne p1, v0, :cond_55

    new-instance p1, Landroid/content/Intent;

    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Lgo/id/absenmobile/nganjukkab/ShiftActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->dateString:Ljava/lang/String;

    const-string v1, "tanggal"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->startActivity(Landroid/content/Intent;)V

    :cond_55
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 2

    .line 82
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0b001d

    .line 83
    invoke-virtual {p0, p1}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->setContentView(I)V

    .line 85
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->checkRoot()V

    .line 86
    invoke-direct {p0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->checkPermission()V

    .line 87
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->initializeComponents()V

    .line 88
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->informasiPegawai()V

    .line 89
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->waktuServer()V

    .line 90
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->versiServer()V

    .line 91
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->initLocation()V

    .line 92
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->menuBottom()V

    .line 94
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->getKelengkapanLocal()V

    .line 95
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->getLokasiLocal()V

    return-void
.end method

.method public onError(Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant$ErrorType;Ljava/lang/String;)V
    .registers 3

    return-void
.end method

.method public onExplainLocationPermission()V
    .registers 1

    return-void
.end method

.method public onFallBackToSystemSettings(Landroid/view/View$OnClickListener;Landroid/content/DialogInterface$OnClickListener;)V
    .registers 3

    return-void
.end method

.method public onLocationPermissionPermanentlyDeclined(Landroid/view/View$OnClickListener;Landroid/content/DialogInterface$OnClickListener;)V
    .registers 3

    return-void
.end method

.method public onMockLocationsDetected(Landroid/view/View$OnClickListener;Landroid/content/DialogInterface$OnClickListener;)V
    .registers 5

    .line 1046
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->assistant:Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;

    invoke-virtual {p1}, Lgo/id/absenmobile/nganjukkab/helpers/LocationAssistant;->stop()V

    .line 1047
    new-instance p1, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {p1, p0}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const p2, 0x7f1000a0

    .line 1048
    invoke-virtual {p1, p2}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p2

    const/4 v0, 0x0

    .line 1049
    invoke-virtual {p2, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setCancelable(Z)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p2

    new-instance v0, Lgo/id/absenmobile/nganjukkab/HomeActivity$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lgo/id/absenmobile/nganjukkab/HomeActivity$$ExternalSyntheticLambda1;-><init>(Lgo/id/absenmobile/nganjukkab/HomeActivity;)V

    const-string v1, "OK"

    .line 1050
    invoke-virtual {p2, v1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 1051
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog$Builder;->create()Landroidx/appcompat/app/AlertDialog;

    move-result-object p1

    .line 1052
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog;->show()V

    return-void
.end method

.method public onNeedLocationPermission()V
    .registers 1

    return-void
.end method

.method public onNeedLocationSettingsChange()V
    .registers 1

    return-void
.end method

.method public onNewLocationAvailable(Landroid/location/Location;)V
    .registers 2

    return-void
.end method

.method protected onResume()V
    .registers 2

    .line 100
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V

    .line 101
    iget-boolean v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->afterRekam:Z

    if-eqz v0, :cond_d

    .line 102
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->downloadKelengkapan()V

    const/4 v0, 0x0

    .line 103
    iput-boolean v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->afterRekam:Z

    :cond_d
    return-void
.end method

.method protected openListLokasi(Ljava/lang/String;)V
    .registers 6

    .line 804
    iget-boolean v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->statusVerifikasi:Z

    if-eqz v0, :cond_65

    const-string v0, "D"

    .line 806
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, ""

    if-eqz v0, :cond_13

    .line 807
    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->jamDatangAwal:Ljava/lang/String;

    .line 808
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->jamDatangAkhir:Ljava/lang/String;

    goto :goto_14

    :cond_13
    move-object v0, v1

    :goto_14
    const-string v2, "P"

    .line 810
    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_20

    .line 811
    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->jamPulangAwal:Ljava/lang/String;

    .line 812
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->jamPulangAkhir:Ljava/lang/String;

    :cond_20
    const-string v2, "A"

    .line 814
    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2c

    .line 815
    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->jamApelAwal:Ljava/lang/String;

    .line 816
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->jamApelAkhir:Ljava/lang/String;

    .line 818
    :cond_2c
    new-instance v2, Landroid/content/Intent;

    const-class v3, Lgo/id/absenmobile/nganjukkab/LokasiActivity;

    invoke-direct {v2, p0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v3, "kode"

    .line 820
    invoke-virtual {v2, v3, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    iget-object v2, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->textWaktu:Landroid/widget/TextView;

    .line 821
    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    const-string v3, "waktu"

    invoke-virtual {p1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p1

    iget-object v2, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->dateString:Ljava/lang/String;

    const-string v3, "tanggal"

    .line 822
    invoke-virtual {p1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    iget-object v2, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->hariKe:Ljava/lang/String;

    const-string v3, "hari_ke"

    .line 823
    invoke-virtual {p1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const-string v2, "awal"

    .line 824
    invoke-virtual {p1, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const-string v1, "akhir"

    .line 825
    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 818
    invoke-virtual {p0, p1}, Lgo/id/absenmobile/nganjukkab/HomeActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_7b

    .line 828
    :cond_65
    new-instance p1, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {p1, p0}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v0, "Wajah belum diverifikasi, tidak dapat absen !"

    .line 829
    invoke-virtual {p1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    sget-object v0, Lgo/id/absenmobile/nganjukkab/HomeActivity$$ExternalSyntheticLambda2;->INSTANCE:Lgo/id/absenmobile/nganjukkab/HomeActivity$$ExternalSyntheticLambda2;

    const-string v1, "Oke"

    .line 830
    invoke-virtual {p1, v1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    .line 832
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    :goto_7b
    return-void
.end method

.method protected openRekamWajah()V
    .registers 8

    const/4 v0, 0x1

    .line 553
    iput-boolean v0, p0, Lgo/id/absenmobile/nganjukkab/HomeActivity;->afterRekam:Z

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/16 v4, 0xc8

    const-string v5, "0"

    const-string v6, ""

    move-object v1, p0

    .line 554
    invoke-static/range {v1 .. v6}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->start(Landroid/app/Activity;IIILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected versiServer()V
    .registers 3

    .line 185
    invoke-static {}, Lgo/id/absenmobile/nganjukkab/RetrofitClient;->getInstance()Lgo/id/absenmobile/nganjukkab/RetrofitClient;

    move-result-object v0

    .line 186
    invoke-virtual {v0}, Lgo/id/absenmobile/nganjukkab/RetrofitClient;->getApi()Lgo/id/absenmobile/nganjukkab/Api;

    move-result-object v0

    .line 187
    invoke-interface {v0}, Lgo/id/absenmobile/nganjukkab/Api;->version()Lretrofit2/Call;

    move-result-object v0

    .line 189
    new-instance v1, Lgo/id/absenmobile/nganjukkab/HomeActivity$1;

    invoke-direct {v1, p0}, Lgo/id/absenmobile/nganjukkab/HomeActivity$1;-><init>(Lgo/id/absenmobile/nganjukkab/HomeActivity;)V

    invoke-interface {v0, v1}, Lretrofit2/Call;->enqueue(Lretrofit2/Callback;)V

    return-void
.end method

.method protected waktuServer()V
    .registers 3

    .line 240
    invoke-static {}, Lgo/id/absenmobile/nganjukkab/RetrofitClient2;->getInstance()Lgo/id/absenmobile/nganjukkab/RetrofitClient2;

    move-result-object v0

    .line 241
    invoke-virtual {v0}, Lgo/id/absenmobile/nganjukkab/RetrofitClient2;->getApi()Lgo/id/absenmobile/nganjukkab/Api2;

    move-result-object v0

    .line 242
    invoke-interface {v0}, Lgo/id/absenmobile/nganjukkab/Api2;->current_time()Lretrofit2/Call;

    move-result-object v0

    .line 244
    new-instance v1, Lgo/id/absenmobile/nganjukkab/HomeActivity$2;

    invoke-direct {v1, p0}, Lgo/id/absenmobile/nganjukkab/HomeActivity$2;-><init>(Lgo/id/absenmobile/nganjukkab/HomeActivity;)V

    invoke-interface {v0, v1}, Lretrofit2/Call;->enqueue(Lretrofit2/Callback;)V

    return-void
.end method

.method protected waktuServer2()V
    .registers 3

    .line 295
    invoke-static {}, Lgo/id/absenmobile/nganjukkab/RetrofitClient3;->getInstance()Lgo/id/absenmobile/nganjukkab/RetrofitClient3;

    move-result-object v0

    .line 296
    invoke-virtual {v0}, Lgo/id/absenmobile/nganjukkab/RetrofitClient3;->getApi()Lgo/id/absenmobile/nganjukkab/Api3;

    move-result-object v0

    .line 297
    invoke-interface {v0}, Lgo/id/absenmobile/nganjukkab/Api3;->current_time()Lretrofit2/Call;

    move-result-object v0

    .line 299
    new-instance v1, Lgo/id/absenmobile/nganjukkab/HomeActivity$3;

    invoke-direct {v1, p0}, Lgo/id/absenmobile/nganjukkab/HomeActivity$3;-><init>(Lgo/id/absenmobile/nganjukkab/HomeActivity;)V

    invoke-interface {v0, v1}, Lretrofit2/Call;->enqueue(Lretrofit2/Callback;)V

    return-void
.end method
