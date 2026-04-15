# classes.dex

.class public Lgo/id/absenmobile/nganjukkab/recognizer/environment/Dataset;
.super Ljava/lang/Object;
.source "Dataset.java"


# instance fields
.field private final context:Landroid/content/Context;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/environment/Dataset;->context:Landroid/content/Context;

    return-void
.end method

.method public static of(Landroid/content/Context;)Lgo/id/absenmobile/nganjukkab/recognizer/environment/Dataset;
    .registers 2

    .line 24
    new-instance v0, Lgo/id/absenmobile/nganjukkab/recognizer/environment/Dataset;

    invoke-direct {v0, p0}, Lgo/id/absenmobile/nganjukkab/recognizer/environment/Dataset;-><init>(Landroid/content/Context;)V

    return-object v0
.end method


# virtual methods
.method public save(Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 28
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    invoke-virtual {v0, p1}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 30
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/environment/Dataset;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    invoke-direct {v0, v1, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 31
    new-instance p2, Ljava/io/FileWriter;

    invoke-direct {p2, v0}, Ljava/io/FileWriter;-><init>(Ljava/io/File;)V

    .line 33
    new-instance v0, Ljava/io/BufferedWriter;

    invoke-direct {v0, p2}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V

    .line 35
    invoke-virtual {v0, p1}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    .line 36
    invoke-virtual {v0}, Ljava/io/BufferedWriter;->close()V

    return-void
.end method

.method public store(Ljava/lang/String;)Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 40
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    .line 41
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lgo/id/absenmobile/nganjukkab/recognizer/environment/Dataset;->context:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    invoke-direct {v1, v2, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 42
    new-instance p1, Ljava/io/FileReader;

    invoke-direct {p1, v1}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    .line 43
    const-class v1, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;

    invoke-virtual {v0, p1, v1}, Lcom/google/gson/Gson;->fromJson(Ljava/io/Reader;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;

    return-object p1
.end method
