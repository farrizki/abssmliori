# classes.dex

.class public Lgo/id/absenmobile/nganjukkab/LoginActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "LoginActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field protected buttonLogin:Landroid/widget/Button;

.field protected checkSimpanLogin:Landroid/widget/CheckBox;

.field protected editTextPassword:Landroid/widget/EditText;

.field protected editTextUsername:Landroid/widget/EditText;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 31
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    return-void
.end method


# virtual methods
.method protected editValidation(Ljava/lang/String;Landroid/widget/EditText;)V
    .registers 4

    const-string v0, ""

    .line 125
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_10

    const-string p1, "Kolom ini harus dilengkapi"

    .line 126
    invoke-virtual {p2, p1}, Landroid/widget/EditText;->setError(Ljava/lang/CharSequence;)V

    .line 127
    invoke-virtual {p2}, Landroid/widget/EditText;->requestFocus()Z

    :cond_10
    return-void
.end method

.method protected getUniqueId()Ljava/lang/String;
    .registers 5

    .line 133
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ANDROID:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ",MODEL:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ",RELEASE:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ",SDK VERSION:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",UUID:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 135
    invoke-static {}, Ljava/lang/System;->getProperties()Ljava/util/Properties;

    move-result-object v1

    const-string v2, "http.agent"

    invoke-virtual {v1, v2}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [B

    :try_start_46
    const-string v3, "UTF-8"

    .line 139
    invoke-virtual {v0, v3}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v2
    :try_end_4c
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_46 .. :try_end_4c} :catch_4d

    goto :goto_51

    :catch_4d
    move-exception v0

    .line 141
    invoke-virtual {v0}, Ljava/io/UnsupportedEncodingException;->printStackTrace()V

    .line 143
    :goto_51
    invoke-static {v2, v1}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v0

    const-string v1, "\n"

    const-string v2, ""

    .line 144
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "\r"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected initializeComponents()V
    .registers 5

    const v0, 0x7f0800b9

    .line 48
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/LoginActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/LoginActivity;->editTextUsername:Landroid/widget/EditText;

    const v0, 0x7f0800b7

    .line 49
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/LoginActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/LoginActivity;->editTextPassword:Landroid/widget/EditText;

    const v0, 0x7f08006d

    .line 50
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/LoginActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/LoginActivity;->buttonLogin:Landroid/widget/Button;

    const v0, 0x7f08007b

    .line 51
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/LoginActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/LoginActivity;->checkSimpanLogin:Landroid/widget/CheckBox;

    .line 53
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/LoginActivity;->buttonLogin:Landroid/widget/Button;

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 55
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/LoginActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "nganjuk_absensi"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "save_username"

    const/4 v2, 0x0

    .line 56
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "save_password"

    .line 57
    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v1, :cond_5d

    if-eqz v0, :cond_5d

    .line 59
    iget-object v2, p0, Lgo/id/absenmobile/nganjukkab/LoginActivity;->editTextUsername:Landroid/widget/EditText;

    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 60
    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/LoginActivity;->editTextPassword:Landroid/widget/EditText;

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 61
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/LoginActivity;->checkSimpanLogin:Landroid/widget/CheckBox;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    :cond_5d
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 150
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/LoginActivity;->buttonLogin:Landroid/widget/Button;

    if-ne p1, v0, :cond_7

    .line 151
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/LoginActivity;->prosesLogin()V

    :cond_7
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 2

    .line 39
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0b0020

    .line 40
    invoke-virtual {p0, p1}, Lgo/id/absenmobile/nganjukkab/LoginActivity;->setContentView(I)V

    .line 42
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/LoginActivity;->getUniqueId()Ljava/lang/String;

    .line 44
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/LoginActivity;->initializeComponents()V

    return-void
.end method

.method protected prosesLogin()V
    .registers 6

    .line 67
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/LoginActivity;->editTextUsername:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 68
    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/LoginActivity;->editTextPassword:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 69
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/LoginActivity;->getUniqueId()Ljava/lang/String;

    move-result-object v2

    .line 71
    iget-object v3, p0, Lgo/id/absenmobile/nganjukkab/LoginActivity;->editTextUsername:Landroid/widget/EditText;

    invoke-virtual {p0, v0, v3}, Lgo/id/absenmobile/nganjukkab/LoginActivity;->editValidation(Ljava/lang/String;Landroid/widget/EditText;)V

    .line 72
    iget-object v3, p0, Lgo/id/absenmobile/nganjukkab/LoginActivity;->editTextPassword:Landroid/widget/EditText;

    invoke-virtual {p0, v1, v3}, Lgo/id/absenmobile/nganjukkab/LoginActivity;->editValidation(Ljava/lang/String;Landroid/widget/EditText;)V

    .line 74
    iget-object v3, p0, Lgo/id/absenmobile/nganjukkab/LoginActivity;->buttonLogin:Landroid/widget/Button;

    const-string v4, "Loading ..."

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 76
    invoke-static {}, Lgo/id/absenmobile/nganjukkab/RetrofitClient;->getInstance()Lgo/id/absenmobile/nganjukkab/RetrofitClient;

    move-result-object v3

    .line 77
    invoke-virtual {v3}, Lgo/id/absenmobile/nganjukkab/RetrofitClient;->getApi()Lgo/id/absenmobile/nganjukkab/Api;

    move-result-object v3

    .line 78
    invoke-interface {v3, v0, v1, v2}, Lgo/id/absenmobile/nganjukkab/Api;->login(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lretrofit2/Call;

    move-result-object v2

    .line 79
    new-instance v3, Lgo/id/absenmobile/nganjukkab/LoginActivity$1;

    invoke-direct {v3, p0, v0, v1}, Lgo/id/absenmobile/nganjukkab/LoginActivity$1;-><init>(Lgo/id/absenmobile/nganjukkab/LoginActivity;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v2, v3}, Lretrofit2/Call;->enqueue(Lretrofit2/Callback;)V

    return-void
.end method
