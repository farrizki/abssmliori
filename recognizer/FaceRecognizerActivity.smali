# classes.dex

.class public Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;
.super Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;
.source "FaceRecognizerActivity.java"

# interfaces
.implements Landroid/media/ImageReader$OnImageAvailableListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$DetectorMode;
    }
.end annotation


# static fields
.field private static final DESIRED_PREVIEW_SIZE:Landroid/util/Size;

.field public static final FACE_RECOG:I = 0x2

.field public static final FACE_RECORD:I = 0x1

.field private static final FACE_TAG:Ljava/lang/String; = "face_tag"

.field public static final INPUT_IMAGE_SIZE:I = 0x100

.field private static final LOGGER:Lgo/id/absenmobile/nganjukkab/recognizer/environment/Logger;

.field private static final MAINTAIN_ASPECT:Z = false

.field private static final MINIMUM_CONFIDENCE_TF_OD_API:F = 0.5f

.field private static final MODE:Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$DetectorMode;

.field private static final SAVE_PREVIEW_BITMAP:Z = false

.field private static final STROKE:Ljava/lang/String; = "stroke"

.field private static final TEXT_SIZE_DIP:F = 10.0f

.field private static final TF_OD_API_INPUT_SIZE:I = 0x70

.field private static final TF_OD_API_IS_QUANTIZED:Z = false

.field private static final TF_OD_API_LABELS_FILE:Ljava/lang/String; = "file:///android_asset/labelmap.txt"

.field private static final TF_OD_API_MODEL_FILE:Ljava/lang/String; = "mobile_face_net.tflite"


# instance fields
.field private TOKEN:Ljava/lang/String;

.field private addPending:Z

.field protected btnAdd:Landroid/widget/Button;

.field checkPoint:Z

.field private computingDetection:Z

.field private conf2:F

.field protected countScore:I

.field private counter:I

.field private cropToFrameTransform:Landroid/graphics/Matrix;

.field private croppedBitmap:Landroid/graphics/Bitmap;

.field private detector:Lgo/id/absenmobile/nganjukkab/recognizer/tflite/SimilarityClassifier;

.field private final faceActions:[Ljava/lang/String;

.field private faceBmp:Landroid/graphics/Bitmap;

.field private faceDetector:Lcom/google/mlkit/vision/face/FaceDetector;

.field private final faceMovements:[Ljava/lang/String;

.field protected faceTag:I

.field private frameToCropTransform:Landroid/graphics/Matrix;

.field private isOpenDialog:Z

.field isRekam:Z

.field private isStroke:Ljava/lang/String;

.field protected kode:Ljava/lang/String;

.field protected minScore:I

.field protected minScore2:I

.field protected namaPegawai:Ljava/lang/String;

.field private nip:Ljava/lang/String;

.field protected pegawaiId:Ljava/lang/String;

.field private portraitBmp:Landroid/graphics/Bitmap;

.field progres1:Landroid/widget/RelativeLayout;

.field progres2:Landroid/widget/RelativeLayout;

.field progres3:Landroid/widget/RelativeLayout;

.field progres4:Landroid/widget/RelativeLayout;

.field progres5:Landroid/widget/RelativeLayout;

.field private progressDialog:Landroid/app/ProgressDialog;

.field private recognizeDialog:Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerDialog;

.field private rgbFrameBitmap:Landroid/graphics/Bitmap;

.field protected score:I

.field private sensorOrientation:Ljava/lang/Integer;

.field protected textKeterangan:Landroid/widget/TextView;

.field protected textKeterangan2:Landroid/widget/TextView;

.field private timestamp:J

.field private tracker:Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker;

.field trackingOverlay:Lgo/id/absenmobile/nganjukkab/recognizer/custom_view/OverlayView;

.field protected txtTitle:Landroid/widget/TextView;

.field wajahBenar:Z

.field private wajahHorizontal2:F

.field private wajahVertical2:F


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 90
    new-instance v0, Lgo/id/absenmobile/nganjukkab/recognizer/environment/Logger;

    invoke-direct {v0}, Lgo/id/absenmobile/nganjukkab/recognizer/environment/Logger;-><init>()V

    sput-object v0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->LOGGER:Lgo/id/absenmobile/nganjukkab/recognizer/environment/Logger;

    .line 101
    sget-object v0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$DetectorMode;->TF_OD_API:Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$DetectorMode;

    sput-object v0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->MODE:Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$DetectorMode;

    .line 106
    new-instance v0, Landroid/util/Size;

    const/16 v1, 0x400

    const/16 v2, 0x2d0

    invoke-direct {v0, v1, v2}, Landroid/util/Size;-><init>(II)V

    sput-object v0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->DESIRED_PREVIEW_SIZE:Landroid/util/Size;

    return-void
.end method

.method public constructor <init>()V
    .registers 5

    .line 74
    invoke-direct {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;-><init>()V

    const/4 v0, 0x0

    .line 79
    iput-boolean v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->isRekam:Z

    iput-boolean v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->wajahBenar:Z

    iput-boolean v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->checkPoint:Z

    const-string v1, ""

    .line 80
    iput-object v1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->namaPegawai:Ljava/lang/String;

    iput-object v1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->pegawaiId:Ljava/lang/String;

    const/16 v1, 0x4b0

    .line 81
    iput v1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->minScore:I

    iput v1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->minScore2:I

    iput v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->faceTag:I

    iput v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->score:I

    iput v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->countScore:I

    const/4 v1, 0x0

    .line 120
    iput-object v1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->rgbFrameBitmap:Landroid/graphics/Bitmap;

    .line 121
    iput-object v1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->croppedBitmap:Landroid/graphics/Bitmap;

    .line 123
    iput-boolean v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->computingDetection:Z

    .line 124
    iput-boolean v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->addPending:Z

    .line 125
    iput-boolean v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->isOpenDialog:Z

    const-wide/16 v2, 0x0

    .line 127
    iput-wide v2, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->timestamp:J

    .line 138
    iput-object v1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->portraitBmp:Landroid/graphics/Bitmap;

    .line 140
    iput-object v1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->faceBmp:Landroid/graphics/Bitmap;

    const-string v1, "0"

    .line 144
    iput-object v1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->isStroke:Ljava/lang/String;

    const/4 v1, 0x5

    new-array v1, v1, [Ljava/lang/String;

    .line 145
    iput-object v1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->faceMovements:[Ljava/lang/String;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    .line 146
    iput-object v1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->faceActions:[Ljava/lang/String;

    .line 193
    iput v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->counter:I

    return-void
.end method

.method static synthetic access$000(Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;)Landroid/app/ProgressDialog;
    .registers 1

    .line 74
    iget-object p0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->progressDialog:Landroid/app/ProgressDialog;

    return-object p0
.end method

.method static synthetic access$100(Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;)V
    .registers 1

    .line 74
    invoke-direct {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->onSuccessSave()V

    return-void
.end method

.method static synthetic access$200(Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;Ljava/lang/Runnable;)V
    .registers 2

    .line 74
    invoke-virtual {p0, p1}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->runInBackground(Ljava/lang/Runnable;)V

    return-void
.end method

.method private actionSaveRecognition(Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;)V
    .registers 11

    .line 530
    new-instance v0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$$ExternalSyntheticLambda8;

    invoke-direct {v0, p0}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$$ExternalSyntheticLambda8;-><init>(Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;)V

    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 534
    invoke-virtual {p1}, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;->getCrop()Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-direct {p0, v0}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->histogramPhoto(Landroid/graphics/Bitmap;)Z

    move-result v0

    if-nez v0, :cond_de

    .line 536
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "nganjuk_absensi"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->pegawaiId:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 537
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 538
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "pegawai"

    const/4 v3, 0x0

    .line 540
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 543
    :try_start_41
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v2, "nama"

    .line 544
    invoke-virtual {v4, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2
    :try_end_4c
    .catch Lorg/json/JSONException; {:try_start_41 .. :try_end_4c} :catch_4d

    goto :goto_53

    :catch_4d
    move-exception v2

    .line 546
    invoke-virtual {v2}, Lorg/json/JSONException;->printStackTrace()V

    const-string v2, ""

    .line 549
    :goto_53
    new-instance v4, Lcom/google/gson/Gson;

    invoke-direct {v4}, Lcom/google/gson/Gson;-><init>()V

    invoke-virtual {p1}, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;->getExtra()[[F

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 553
    :try_start_60
    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5, v4}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V
    :try_end_65
    .catch Lorg/json/JSONException; {:try_start_60 .. :try_end_65} :catch_66

    goto :goto_6b

    :catch_66
    move-exception v4

    .line 555
    invoke-virtual {v4}, Lorg/json/JSONException;->printStackTrace()V

    move-object v5, v3

    .line 558
    :goto_6b
    new-instance v4, Lcom/google/gson/Gson;

    invoke-direct {v4}, Lcom/google/gson/Gson;-><init>()V

    invoke-virtual {p1}, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;->getLocation()Landroid/graphics/RectF;

    move-result-object v6

    invoke-virtual {v4, v6}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 561
    :try_start_78
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_7d
    .catch Lorg/json/JSONException; {:try_start_78 .. :try_end_7d} :catch_7e

    goto :goto_83

    :catch_7e
    move-exception v4

    .line 563
    invoke-virtual {v4}, Lorg/json/JSONException;->printStackTrace()V

    move-object v6, v3

    .line 566
    :goto_83
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    :try_start_88
    const-string v7, "color"

    .line 568
    invoke-virtual {p1}, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;->getColor()Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v4, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v7, "distance"

    .line 569
    invoke-virtual {p1}, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;->getDistance()Ljava/lang/Float;

    move-result-object v8

    invoke-virtual {v4, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v7, "extra"

    .line 570
    invoke-virtual {v4, v7, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v5, "id"

    .line 571
    invoke-virtual {p1}, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;->getId()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v5, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v5, "location"

    .line 572
    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v5, "title"

    .line 573
    invoke-virtual {v4, v5, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_b2
    .catch Lorg/json/JSONException; {:try_start_88 .. :try_end_b2} :catch_b3

    goto :goto_b7

    :catch_b3
    move-exception v2

    .line 575
    invoke-virtual {v2}, Lorg/json/JSONException;->printStackTrace()V

    :goto_b7
    const-string v2, "access_token"

    .line 578
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 579
    invoke-virtual {p1}, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;->getCrop()Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-static {p1}, Lgo/id/absenmobile/nganjukkab/recognizer/environment/ImageUtils;->convertBase64(Landroid/graphics/Bitmap;)Ljava/lang/String;

    move-result-object p1

    .line 582
    invoke-static {}, Lgo/id/absenmobile/nganjukkab/RetrofitClient;->getInstance()Lgo/id/absenmobile/nganjukkab/RetrofitClient;

    move-result-object v2

    .line 583
    invoke-virtual {v2}, Lgo/id/absenmobile/nganjukkab/RetrofitClient;->getApi()Lgo/id/absenmobile/nganjukkab/Api;

    move-result-object v2

    .line 584
    invoke-virtual {v4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v1, p1, v3}, Lgo/id/absenmobile/nganjukkab/Api;->rekam(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lretrofit2/Call;

    move-result-object p1

    .line 585
    new-instance v1, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$2;

    invoke-direct {v1, p0, v0, v4}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$2;-><init>(Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;Landroid/content/SharedPreferences$Editor;Lorg/json/JSONObject;)V

    invoke-interface {p1, v1}, Lretrofit2/Call;->enqueue(Lretrofit2/Callback;)V

    goto :goto_e6

    .line 618
    :cond_de
    new-instance p1, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$$ExternalSyntheticLambda9;

    invoke-direct {p1, p0}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$$ExternalSyntheticLambda9;-><init>(Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;)V

    invoke-virtual {p0, p1}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :goto_e6
    return-void
.end method

.method private createTransform(IIIII)Landroid/graphics/Matrix;
    .registers 12

    .line 506
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    const/high16 v1, 0x40000000  # 2.0f

    if-eqz p5, :cond_2b

    .line 508
    rem-int/lit8 v2, p5, 0x5a

    if-eqz v2, :cond_1e

    .line 509
    sget-object v2, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->LOGGER:Lgo/id/absenmobile/nganjukkab/recognizer/environment/Logger;

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    const-string v4, "Rotation of %d % 90 != 0"

    invoke-virtual {v2, v4, v3}, Lgo/id/absenmobile/nganjukkab/recognizer/environment/Logger;->w(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_1e
    neg-int p1, p1

    int-to-float p1, p1

    div-float/2addr p1, v1

    neg-int p2, p2

    int-to-float p2, p2

    div-float/2addr p2, v1

    .line 512
    invoke-virtual {v0, p1, p2}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    int-to-float p1, p5

    .line 515
    invoke-virtual {v0, p1}, Landroid/graphics/Matrix;->postRotate(F)Z

    :cond_2b
    if-eqz p5, :cond_34

    int-to-float p1, p3

    div-float/2addr p1, v1

    int-to-float p2, p4

    div-float/2addr p2, v1

    .line 519
    invoke-virtual {v0, p1, p2}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    :cond_34
    return-object v0
.end method

.method private histogramPhoto(Landroid/graphics/Bitmap;)Z
    .registers 14

    const/16 v0, 0x100

    new-array v1, v0, [I

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_6
    if-ge v3, v0, :cond_d

    .line 449
    aput v2, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_6

    :cond_d
    const/4 v0, 0x0

    .line 452
    :goto_e
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    const/4 v4, 0x1

    if-ge v0, v3, :cond_5a

    const/4 v3, 0x0

    .line 453
    :goto_16
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    if-ge v3, v5, :cond_57

    .line 454
    invoke-virtual {p1, v0, v3}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v5

    invoke-static {v5}, Landroid/graphics/Color;->red(I)I

    move-result v5

    .line 455
    invoke-virtual {p1, v0, v3}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v6

    invoke-static {v6}, Landroid/graphics/Color;->green(I)I

    move-result v6

    .line 456
    invoke-virtual {p1, v0, v3}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v7

    invoke-static {v7}, Landroid/graphics/Color;->blue(I)I

    move-result v7

    const-wide v8, 0x3fcb367a0f9096bcL  # 0.2126

    int-to-double v10, v5

    mul-double v10, v10, v8

    const-wide v8, 0x3fe6e2eb1c432ca5L  # 0.7152

    int-to-double v5, v6

    mul-double v5, v5, v8

    add-double/2addr v10, v5

    const-wide v5, 0x3fb27bb2fec56d5dL  # 0.0722

    int-to-double v7, v7

    mul-double v7, v7, v5

    add-double/2addr v10, v7

    double-to-int v5, v10

    .line 458
    aget v6, v1, v5

    add-int/2addr v6, v4

    aput v6, v1, v5

    add-int/lit8 v3, v3, 0x1

    goto :goto_16

    :cond_57
    add-int/lit8 v0, v0, 0x1

    goto :goto_e

    .line 462
    :cond_5a
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p1

    mul-int v0, v0, p1

    const/4 p1, 0x0

    const/4 v3, 0x0

    :goto_66
    const/16 v5, 0xa

    if-ge p1, v5, :cond_70

    .line 467
    aget v5, v1, p1

    add-int/2addr v3, v5

    add-int/lit8 p1, p1, 0x1

    goto :goto_66

    :cond_70
    int-to-double v5, v3

    int-to-double v0, v0

    const-wide v7, 0x3fc3333333333333L  # 0.15

    mul-double v0, v0, v7

    cmpl-double p1, v5, v0

    if-lez p1, :cond_7e

    const/4 v2, 0x1

    :cond_7e
    return v2
.end method

.method private onAddClick()V
    .registers 2

    .line 280
    new-instance v0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$$ExternalSyntheticLambda11;

    invoke-direct {v0, p0}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$$ExternalSyntheticLambda11;-><init>(Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;)V

    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->runInBackground(Ljava/lang/Runnable;)V

    return-void
.end method

.method private onSuccessSave()V
    .registers 2

    const/4 v0, -0x1

    .line 658
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->setResult(I)V

    .line 659
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->finish()V

    return-void
.end method

.method private showAddFaceDialog(Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;)V
    .registers 7

    .line 626
    invoke-virtual {p1}, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;->getCrop()Landroid/graphics/Bitmap;

    move-result-object v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    const/4 v0, 0x1

    .line 628
    iput-boolean v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->isOpenDialog:Z

    const-string v1, ""

    .line 629
    invoke-virtual {p1, v1}, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;->setTitle(Ljava/lang/String;)V

    .line 631
    new-instance v1, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 632
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v2

    const v3, 0x7f0b003d

    const/4 v4, 0x0

    .line 633
    invoke-virtual {v2, v3, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    const v3, 0x7f0800aa

    .line 634
    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ImageView;

    .line 636
    invoke-virtual {p1}, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;->getCrop()Landroid/graphics/Bitmap;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 638
    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 639
    invoke-virtual {v1}, Landroidx/appcompat/app/AlertDialog$Builder;->create()Landroidx/appcompat/app/AlertDialog;

    move-result-object v1

    .line 641
    iget v3, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->faceTag:I

    if-ne v3, v0, :cond_3c

    goto :goto_3d

    :cond_3c
    const/4 v0, 0x0

    :goto_3d
    invoke-virtual {v1, v0}, Landroidx/appcompat/app/AlertDialog;->setCancelable(Z)V

    const v0, 0x7f0800ab

    .line 643
    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v2, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$$ExternalSyntheticLambda5;

    invoke-direct {v2, p0, v1, p1}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$$ExternalSyntheticLambda5;-><init>(Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;Landroidx/appcompat/app/AlertDialog;Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 652
    new-instance p1, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$$ExternalSyntheticLambda0;-><init>(Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;)V

    invoke-virtual {v1, p1}, Landroidx/appcompat/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 654
    invoke-virtual {v1}, Landroidx/appcompat/app/AlertDialog;->show()V

    return-void
.end method

.method public static start(Landroid/app/Activity;IIILjava/lang/String;Ljava/lang/String;)V
    .registers 8

    .line 150
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "stroke"

    .line 151
    invoke-virtual {v0, v1, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p4, "kode"

    .line 152
    invoke-virtual {v0, p4, p5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p4, "face_tag"

    .line 153
    invoke-virtual {v0, p4, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string p1, "use_facing"

    .line 154
    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 155
    invoke-virtual {p0, v0, p3}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method private updateResults(JLjava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/util/List<",
            "Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;",
            ">;)V"
        }
    .end annotation

    .line 670
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->tracker:Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker;

    invoke-virtual {v0, p3, p1, p2}, Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker;->trackResults(Ljava/util/List;J)V

    .line 671
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->trackingOverlay:Lgo/id/absenmobile/nganjukkab/recognizer/custom_view/OverlayView;

    invoke-virtual {p1}, Lgo/id/absenmobile/nganjukkab/recognizer/custom_view/OverlayView;->postInvalidate()V

    const/4 p1, 0x0

    .line 672
    iput-boolean p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->computingDetection:Z

    .line 674
    iget p2, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->faceTag:I

    const/4 v0, 0x1

    if-ne p2, v0, :cond_2b

    iget-boolean p2, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->isOpenDialog:Z

    if-nez p2, :cond_2b

    .line 675
    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p2

    if-lez p2, :cond_2b

    .line 676
    invoke-interface {p3, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;

    .line 677
    invoke-virtual {p1}, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;->getExtra()[[F

    move-result-object p2

    if-eqz p2, :cond_2b

    .line 678
    invoke-direct {p0, p1}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->showAddFaceDialog(Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;)V

    :cond_2b
    return-void
.end method


# virtual methods
.method protected checkMode()V
    .registers 5

    .line 235
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "face_tag"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->faceTag:I

    .line 236
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "kode"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->kode:Ljava/lang/String;

    .line 237
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "stroke"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->isStroke:Ljava/lang/String;

    .line 238
    iget v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->faceTag:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_2c

    iput-boolean v1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->isRekam:Z

    :cond_2c
    const/4 v3, 0x2

    if-ne v0, v3, :cond_31

    .line 239
    iput-boolean v2, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->isRekam:Z

    :cond_31
    if-eq v0, v1, :cond_50

    if-eq v0, v3, :cond_3c

    .line 253
    invoke-virtual {p0, v2}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->setResult(I)V

    .line 254
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->finish()V

    goto :goto_57

    .line 243
    :cond_3c
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->txtTitle:Landroid/widget/TextView;

    const-string v1, "Deteksi Wajah"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 244
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->textKeterangan:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 245
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->btnAdd:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    goto :goto_57

    .line 249
    :cond_50
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->txtTitle:Landroid/widget/TextView;

    const-string v1, "Rekam Wajah"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_57
    return-void
.end method

.method protected countUp()V
    .registers 5

    .line 195
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$$ExternalSyntheticLambda10;

    invoke-direct {v1, p0}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$$ExternalSyntheticLambda10;-><init>(Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;)V

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method protected getDesiredPreviewFrameSize()Landroid/util/Size;
    .registers 2

    .line 480
    sget-object v0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->DESIRED_PREVIEW_SIZE:Landroid/util/Size;

    return-object v0
.end method

.method protected getViewCamera()I
    .registers 2

    const v0, 0x7f0b003c

    return v0
.end method

.method protected informasiPegawai()V
    .registers 4

    .line 203
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "nganjuk_absensi"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "pegawai"

    const/4 v2, 0x0

    .line 204
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 207
    :try_start_12
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v0, "id_auto"

    .line 208
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->pegawaiId:Ljava/lang/String;

    const-string v0, "nama"

    .line 209
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->namaPegawai:Ljava/lang/String;
    :try_end_27
    .catch Lorg/json/JSONException; {:try_start_12 .. :try_end_27} :catch_28

    goto :goto_2c

    :catch_28
    move-exception v0

    .line 211
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    :goto_2c
    return-void
.end method

.method protected initFaceDetector()V
    .registers 3

    .line 261
    new-instance v0, Lcom/google/mlkit/vision/face/FaceDetectorOptions$Builder;

    invoke-direct {v0}, Lcom/google/mlkit/vision/face/FaceDetectorOptions$Builder;-><init>()V

    const/4 v1, 0x2

    .line 263
    invoke-virtual {v0, v1}, Lcom/google/mlkit/vision/face/FaceDetectorOptions$Builder;->setPerformanceMode(I)Lcom/google/mlkit/vision/face/FaceDetectorOptions$Builder;

    move-result-object v0

    .line 264
    invoke-virtual {v0, v1}, Lcom/google/mlkit/vision/face/FaceDetectorOptions$Builder;->setContourMode(I)Lcom/google/mlkit/vision/face/FaceDetectorOptions$Builder;

    move-result-object v0

    .line 265
    invoke-virtual {v0, v1}, Lcom/google/mlkit/vision/face/FaceDetectorOptions$Builder;->setClassificationMode(I)Lcom/google/mlkit/vision/face/FaceDetectorOptions$Builder;

    move-result-object v0

    .line 266
    invoke-virtual {v0}, Lcom/google/mlkit/vision/face/FaceDetectorOptions$Builder;->build()Lcom/google/mlkit/vision/face/FaceDetectorOptions;

    move-result-object v0

    .line 267
    invoke-static {v0}, Lcom/google/mlkit/vision/face/FaceDetection;->getClient(Lcom/google/mlkit/vision/face/FaceDetectorOptions;)Lcom/google/mlkit/vision/face/FaceDetector;

    move-result-object v0

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->faceDetector:Lcom/google/mlkit/vision/face/FaceDetector;

    return-void
.end method

.method protected initializeComponents()V
    .registers 3

    const v0, 0x7f0800c5

    .line 216
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->txtTitle:Landroid/widget/TextView;

    const v0, 0x7f080070

    .line 218
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->btnAdd:Landroid/widget/Button;

    .line 219
    new-instance v1, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$$ExternalSyntheticLambda4;-><init>(Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0801fb

    .line 221
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->textKeterangan:Landroid/widget/TextView;

    const v0, 0x7f0801fc

    .line 222
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->textKeterangan2:Landroid/widget/TextView;

    const v0, 0x7f080183

    .line 227
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->progres1:Landroid/widget/RelativeLayout;

    const v0, 0x7f080184

    .line 228
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->progres2:Landroid/widget/RelativeLayout;

    const v0, 0x7f080185

    .line 229
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->progres3:Landroid/widget/RelativeLayout;

    const v0, 0x7f080186

    .line 230
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->progres4:Landroid/widget/RelativeLayout;

    const v0, 0x7f080187

    .line 231
    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->progres5:Landroid/widget/RelativeLayout;

    return-void
.end method

.method public synthetic lambda$actionSaveRecognition$7$go-id-absenmobile-nganjukkab-recognizer-FaceRecognizerActivity()V
    .registers 3

    .line 531
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->progressDialog:Landroid/app/ProgressDialog;

    const-string v1, "Tunggu sebentar, jangan bergerak dulu.."

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 532
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->progressDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    return-void
.end method

.method public synthetic lambda$actionSaveRecognition$8$go-id-absenmobile-nganjukkab-recognizer-FaceRecognizerActivity()V
    .registers 3

    .line 619
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->progressDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    const-string v0, "Gunakan Pencahayaan yang baik"

    const/4 v1, 0x1

    .line 620
    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public synthetic lambda$countUp$0$go-id-absenmobile-nganjukkab-recognizer-FaceRecognizerActivity()V
    .registers 3

    .line 196
    iget v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->counter:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->counter:I

    const/16 v1, 0xf0

    if-le v0, v1, :cond_d

    .line 197
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->finish()V

    .line 198
    :cond_d
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->countUp()V

    return-void
.end method

.method public synthetic lambda$initializeComponents$1$go-id-absenmobile-nganjukkab-recognizer-FaceRecognizerActivity(Landroid/view/View;)V
    .registers 2

    .line 219
    invoke-direct {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->onAddClick()V

    return-void
.end method

.method public synthetic lambda$onAddClick$2$go-id-absenmobile-nganjukkab-recognizer-FaceRecognizerActivity()V
    .registers 2

    const/4 v0, 0x1

    .line 280
    iput-boolean v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->addPending:Z

    return-void
.end method

.method public synthetic lambda$onDestroy$12$go-id-absenmobile-nganjukkab-recognizer-FaceRecognizerActivity()V
    .registers 2

    .line 900
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->progressDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    return-void
.end method

.method public synthetic lambda$onFacesDetected$11$go-id-absenmobile-nganjukkab-recognizer-FaceRecognizerActivity()V
    .registers 2

    const/4 v0, 0x1

    .line 851
    iput-boolean v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->addPending:Z

    return-void
.end method

.method public synthetic lambda$onPreviewSizeChosen$3$go-id-absenmobile-nganjukkab-recognizer-FaceRecognizerActivity(Landroid/graphics/Canvas;)V
    .registers 3

    .line 358
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->tracker:Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker;

    invoke-virtual {v0, p1}, Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker;->draw(Landroid/graphics/Canvas;)V

    .line 359
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_10

    .line 360
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->tracker:Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker;

    invoke-virtual {v0, p1}, Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker;->drawDebug(Landroid/graphics/Canvas;)V

    :cond_10
    return-void
.end method

.method public synthetic lambda$processImage$4$go-id-absenmobile-nganjukkab-recognizer-FaceRecognizerActivity(JLjava/util/List;)V
    .registers 6

    .line 397
    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_f

    .line 398
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    invoke-direct {p0, p1, p2, p3}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->updateResults(JLjava/util/List;)V

    return-void

    .line 401
    :cond_f
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    .line 402
    new-instance v1, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$1;

    invoke-direct {v1, p0, p1, p2, p3}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$1;-><init>(Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;JLjava/util/List;)V

    .line 407
    iget-boolean p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->checkPoint:Z

    const/4 p2, 0x1

    if-ne p1, p2, :cond_21

    const-wide/16 p1, 0x5dc

    goto :goto_23

    :cond_21
    const-wide/16 p1, 0x1f4

    .line 402
    :goto_23
    invoke-virtual {v0, v1, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public synthetic lambda$setNumThreads$6$go-id-absenmobile-nganjukkab-recognizer-FaceRecognizerActivity(I)V
    .registers 3

    .line 494
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->detector:Lgo/id/absenmobile/nganjukkab/recognizer/tflite/SimilarityClassifier;

    invoke-interface {v0, p1}, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/SimilarityClassifier;->setNumThreads(I)V

    return-void
.end method

.method public synthetic lambda$setUseNNAPI$5$go-id-absenmobile-nganjukkab-recognizer-FaceRecognizerActivity(Z)V
    .registers 3

    .line 489
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->detector:Lgo/id/absenmobile/nganjukkab/recognizer/tflite/SimilarityClassifier;

    invoke-interface {v0, p1}, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/SimilarityClassifier;->setUseNNAPI(Z)V

    return-void
.end method

.method public synthetic lambda$showAddFaceDialog$10$go-id-absenmobile-nganjukkab-recognizer-FaceRecognizerActivity(Landroid/content/DialogInterface;)V
    .registers 2

    const/4 p1, 0x0

    .line 652
    iput-boolean p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->isOpenDialog:Z

    return-void
.end method

.method public synthetic lambda$showAddFaceDialog$9$go-id-absenmobile-nganjukkab-recognizer-FaceRecognizerActivity(Landroidx/appcompat/app/AlertDialog;Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;Landroid/view/View;)V
    .registers 4

    .line 644
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    .line 645
    iget p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->faceTag:I

    const/4 p3, 0x1

    if-ne p1, p3, :cond_c

    .line 646
    invoke-direct {p0, p2}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->actionSaveRecognition(Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;)V

    goto :goto_f

    .line 648
    :cond_c
    invoke-direct {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->onSuccessSave()V

    :goto_f
    return-void
.end method

.method public laplacian(Landroid/graphics/Bitmap;)I
    .registers 16

    const/16 v0, 0x100

    const/4 v1, 0x1

    .line 863
    invoke-static {p1, v0, v0, v1}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p1

    const/4 v0, 0x3

    new-array v2, v0, [[I

    new-array v3, v0, [I

    .line 865
    fill-array-data v3, :array_62

    const/4 v4, 0x0

    aput-object v3, v2, v4

    new-array v3, v0, [I

    fill-array-data v3, :array_6c

    aput-object v3, v2, v1

    new-array v3, v0, [I

    fill-array-data v3, :array_76

    const/4 v5, 0x2

    aput-object v3, v2, v5

    .line 867
    invoke-static {p1}, Lgo/id/absenmobile/nganjukkab/MyUtil;->convertGreyImg(Landroid/graphics/Bitmap;)[[I

    move-result-object p1

    .line 868
    array-length v3, p1

    .line 869
    aget-object v5, p1, v4

    array-length v5, v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_2b
    add-int/lit8 v8, v3, -0x3

    add-int/2addr v8, v1

    if-ge v6, v8, :cond_60

    const/4 v8, 0x0

    :goto_31
    add-int/lit8 v9, v5, -0x3

    add-int/2addr v9, v1

    if-ge v8, v9, :cond_5d

    const/4 v9, 0x0

    const/4 v10, 0x0

    :goto_38
    if-ge v9, v0, :cond_54

    const/4 v11, 0x0

    :goto_3b
    if-ge v11, v0, :cond_51

    add-int v12, v6, v9

    .line 877
    aget-object v12, p1, v12

    add-int v13, v8, v11

    aget v12, v12, v13

    and-int/lit16 v12, v12, 0xff

    aget-object v13, v2, v9

    aget v13, v13, v11

    mul-int v12, v12, v13

    add-int/2addr v10, v12

    add-int/lit8 v11, v11, 0x1

    goto :goto_3b

    :cond_51
    add-int/lit8 v9, v9, 0x1

    goto :goto_38

    :cond_54
    const/16 v9, 0x32

    if-le v10, v9, :cond_5a

    add-int/lit8 v7, v7, 0x1

    :cond_5a
    add-int/lit8 v8, v8, 0x1

    goto :goto_31

    :cond_5d
    add-int/lit8 v6, v6, 0x1

    goto :goto_2b

    :cond_60
    return v7

    nop

    :array_62
    .array-data 4
        0x0
        0x1
        0x0
    .end array-data

    :array_6c
    .array-data 4
        0x1
        -0x4
        0x1
    .end array-data

    :array_76
    .array-data 4
        0x0
        0x1
        0x0
    .end array-data
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 7

    .line 160
    invoke-super {p0, p1}, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 162
    new-instance p1, Landroid/app/ProgressDialog;

    invoke-direct {p1, p0}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->progressDialog:Landroid/app/ProgressDialog;

    const/4 v0, 0x0

    .line 163
    invoke-virtual {p1, v0}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 165
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->isStroke:Ljava/lang/String;

    const-string v1, "1"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1e

    const/16 p1, 0x3e8

    .line 166
    iput p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->minScore:I

    .line 167
    iput p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->minScore2:I

    .line 170
    :cond_1e
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->faceMovements:[Ljava/lang/String;

    const-string v1, "Senyum"

    aput-object v1, p1, v0

    const-string v1, "Tengok Kanan"

    const/4 v2, 0x1

    .line 171
    aput-object v1, p1, v2

    const/4 v1, 0x2

    const-string v3, "Tengok Kiri"

    .line 172
    aput-object v3, p1, v1

    const/4 v1, 0x3

    const-string v3, "Tengok Atas"

    .line 173
    aput-object v3, p1, v1

    const/4 v1, 0x4

    const-string v3, "Tengok Bawah"

    .line 174
    aput-object v3, p1, v1

    .line 176
    new-instance p1, Ljava/util/Random;

    invoke-direct {p1}, Ljava/util/Random;-><init>()V

    .line 179
    :cond_3d
    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->faceMovements:[Ljava/lang/String;

    array-length v1, v1

    invoke-virtual {p1, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v1

    .line 180
    iget-object v3, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->faceMovements:[Ljava/lang/String;

    array-length v3, v3

    invoke-virtual {p1, v3}, Ljava/util/Random;->nextInt(I)I

    move-result v3

    if-eq v1, v3, :cond_3d

    .line 183
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->faceActions:[Ljava/lang/String;

    iget-object v4, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->faceMovements:[Ljava/lang/String;

    aget-object v1, v4, v1

    aput-object v1, p1, v0

    .line 184
    aget-object v0, v4, v3

    aput-object v0, p1, v2

    .line 186
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->initializeComponents()V

    .line 187
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->informasiPegawai()V

    .line 188
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->initFaceDetector()V

    .line 189
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->checkMode()V

    .line 190
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->countUp()V

    return-void
.end method

.method public declared-synchronized onDestroy()V
    .registers 2

    monitor-enter p0

    .line 890
    :try_start_1
    invoke-super {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/base/BaseActivity;->onDestroy()V

    .line 891
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->recognizeDialog:Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerDialog;
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_15

    if-eqz v0, :cond_b

    .line 893
    :try_start_8
    invoke-virtual {v0}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerDialog;->dismiss()V
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_b} :catch_b
    .catchall {:try_start_8 .. :try_end_b} :catchall_15

    .line 899
    :catch_b
    :cond_b
    :try_start_b
    new-instance v0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$$ExternalSyntheticLambda12;

    invoke-direct {v0, p0}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$$ExternalSyntheticLambda12;-><init>(Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;)V

    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_13
    .catchall {:try_start_b .. :try_end_13} :catchall_15

    .line 902
    monitor-exit p0

    return-void

    :catchall_15
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method protected onFacesDetected(JLjava/util/List;)V
    .registers 32
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/util/List<",
            "Lcom/google/mlkit/vision/face/Face;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v7, p0

    .line 687
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    const/high16 v8, -0x10000

    .line 688
    invoke-virtual {v0, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 689
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 v9, 0x3f800000  # 1.0f

    .line 690
    invoke-virtual {v0, v9}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 692
    new-instance v10, Ljava/util/LinkedList;

    invoke-direct {v10}, Ljava/util/LinkedList;-><init>()V

    .line 695
    iget-object v0, v7, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->rgbFrameBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    .line 696
    iget-object v0, v7, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->rgbFrameBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    .line 697
    iget-object v0, v7, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->portraitBmp:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    .line 698
    iget-object v0, v7, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->portraitBmp:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    .line 699
    iget-object v0, v7, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->sensorOrientation:Ljava/lang/Integer;

    .line 704
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v6

    move-object/from16 v1, p0

    .line 699
    invoke-direct/range {v1 .. v6}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->createTransform(IIIII)Landroid/graphics/Matrix;

    move-result-object v1

    .line 705
    new-instance v0, Landroid/graphics/Canvas;

    iget-object v2, v7, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->portraitBmp:Landroid/graphics/Bitmap;

    invoke-direct {v0, v2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 708
    iget-object v2, v7, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->rgbFrameBitmap:Landroid/graphics/Bitmap;

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v1, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 710
    new-instance v2, Landroid/graphics/Canvas;

    iget-object v0, v7, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->faceBmp:Landroid/graphics/Bitmap;

    invoke-direct {v2, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 712
    invoke-interface/range {p3 .. p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    const/4 v0, 0x0

    const/4 v6, 0x0

    :goto_59
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_390

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/google/mlkit/vision/face/Face;

    .line 714
    new-instance v12, Landroid/graphics/RectF;

    invoke-virtual {v11}, Lcom/google/mlkit/vision/face/Face;->getBoundingBox()Landroid/graphics/Rect;

    move-result-object v13

    invoke-direct {v12, v13}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    .line 717
    iget-object v13, v7, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->cropToFrameTransform:Landroid/graphics/Matrix;

    invoke-virtual {v13, v12}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    .line 720
    new-instance v13, Landroid/graphics/RectF;

    invoke-direct {v13, v12}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    .line 721
    invoke-virtual {v1, v13}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    .line 724
    invoke-virtual {v13}, Landroid/graphics/RectF;->width()F

    move-result v14

    const/high16 v15, 0x42e00000  # 112.0f

    div-float v14, v15, v14

    .line 725
    invoke-virtual {v13}, Landroid/graphics/RectF;->height()F

    move-result v16

    div-float v15, v15, v16

    .line 726
    new-instance v8, Landroid/graphics/Matrix;

    invoke-direct {v8}, Landroid/graphics/Matrix;-><init>()V

    .line 727
    iget v9, v13, Landroid/graphics/RectF;->left:F

    neg-float v9, v9

    iget v5, v13, Landroid/graphics/RectF;->top:F

    neg-float v5, v5

    invoke-virtual {v8, v9, v5}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 728
    invoke-virtual {v8, v14, v15}, Landroid/graphics/Matrix;->postScale(FF)Z

    .line 730
    iget-object v5, v7, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->portraitBmp:Landroid/graphics/Bitmap;

    invoke-virtual {v2, v5, v8, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 738
    iget-object v5, v7, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->detector:Lgo/id/absenmobile/nganjukkab/recognizer/tflite/SimilarityClassifier;

    iget-object v8, v7, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->faceBmp:Landroid/graphics/Bitmap;

    iget-boolean v9, v7, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->addPending:Z

    invoke-interface {v5, v8, v9}, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/SimilarityClassifier;->recognizeImage(Landroid/graphics/Bitmap;Z)Ljava/util/List;

    move-result-object v5

    .line 739
    iget-object v8, v7, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->portraitBmp:Landroid/graphics/Bitmap;

    invoke-virtual {v7, v8}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->laplacian(Landroid/graphics/Bitmap;)I

    move-result v8

    .line 741
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v9

    const-string v14, "0"

    const-string v17, ""

    if-lez v9, :cond_290

    const/4 v9, 0x0

    .line 742
    invoke-interface {v5, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;

    .line 743
    invoke-virtual {v5}, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;->getExtra()[[F

    move-result-object v9

    .line 744
    invoke-virtual {v5}, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;->getDistance()Ljava/lang/Float;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Float;->floatValue()F

    move-result v5

    .line 745
    invoke-virtual {v11}, Lcom/google/mlkit/vision/face/Face;->getHeadEulerAngleY()F

    move-result v18

    .line 746
    invoke-virtual {v11}, Lcom/google/mlkit/vision/face/Face;->getHeadEulerAngleX()F

    move-result v19

    .line 747
    invoke-virtual {v11}, Lcom/google/mlkit/vision/face/Face;->getSmilingProbability()Ljava/lang/Float;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/Float;->floatValue()F

    move-result v11

    .line 752
    iget-object v3, v7, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->isStroke:Ljava/lang/String;

    invoke-virtual {v3, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-string v15, "A"

    if-eqz v3, :cond_21b

    iget-object v3, v7, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->kode:Ljava/lang/String;

    invoke-virtual {v3, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_21b

    .line 753
    iget v3, v7, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->score:I

    move-object/from16 v21, v1

    const/4 v1, 0x3

    if-ge v3, v1, :cond_100

    iget-object v1, v7, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->faceActions:[Ljava/lang/String;

    move-object/from16 v22, v2

    const/4 v2, 0x0

    aget-object v1, v1, v2

    move-object/from16 v23, v4

    const/4 v2, 0x1

    goto :goto_10a

    :cond_100
    move-object/from16 v22, v2

    const/4 v2, 0x0

    iget-object v1, v7, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->faceActions:[Ljava/lang/String;

    const/4 v2, 0x1

    aget-object v1, v1, v2

    move-object/from16 v23, v4

    :goto_10a
    const/4 v4, 0x2

    if-ne v3, v4, :cond_110

    .line 754
    iput-boolean v2, v7, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->checkPoint:Z

    goto :goto_113

    :cond_110
    const/4 v3, 0x0

    .line 755
    iput-boolean v3, v7, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->checkPoint:Z

    .line 756
    :goto_113
    iget-boolean v3, v7, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->wajahBenar:Z

    if-ne v3, v2, :cond_221

    iget-object v2, v7, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->kode:Ljava/lang/String;

    invoke-virtual {v2, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_221

    iget v2, v7, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->score:I

    const/4 v3, 0x6

    if-ge v2, v3, :cond_221

    .line 758
    invoke-static/range {v18 .. v18}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v2

    .line 759
    invoke-static/range {v19 .. v19}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v3

    const-string v4, "Senyum"

    .line 761
    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v24

    if-eqz v24, :cond_149

    move-object/from16 v24, v2

    move-object/from16 v25, v3

    float-to-double v2, v11

    const-wide v26, 0x3fe3333333333333L  # 0.6

    cmpl-double v11, v2, v26

    if-lez v11, :cond_14d

    iget v2, v7, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->score:I

    const/4 v3, 0x1

    add-int/2addr v2, v3

    iput v2, v7, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->score:I

    goto :goto_14d

    :cond_149
    move-object/from16 v24, v2

    move-object/from16 v25, v3

    .line 762
    :cond_14d
    :goto_14d
    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/high16 v3, 0x41c80000  # 25.0f

    const/high16 v4, -0x3e380000  # -25.0f

    const/high16 v11, -0x3ec00000  # -12.0f

    const/high16 v26, 0x41400000  # 12.0f

    if-eqz v2, :cond_16e

    cmpg-float v2, v18, v4

    if-ltz v2, :cond_16b

    cmpl-float v2, v18, v3

    if-gtz v2, :cond_16b

    cmpl-float v2, v19, v26

    if-gtz v2, :cond_16b

    cmpg-float v2, v19, v11

    if-gez v2, :cond_16e

    .line 763
    :cond_16b
    invoke-virtual/range {p0 .. p0}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->finish()V

    :cond_16e
    const-string v2, "Tengok Kanan"

    .line 765
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v27

    if-eqz v27, :cond_182

    cmpg-float v27, v18, v4

    if-gez v27, :cond_182

    iget v4, v7, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->score:I

    const/16 v20, 0x1

    add-int/lit8 v4, v4, 0x1

    iput v4, v7, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->score:I

    .line 766
    :cond_182
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_197

    cmpl-float v2, v18, v3

    if-gtz v2, :cond_194

    cmpl-float v2, v19, v26

    if-gtz v2, :cond_194

    cmpg-float v2, v19, v11

    if-gez v2, :cond_197

    .line 767
    :cond_194
    invoke-virtual/range {p0 .. p0}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->finish()V

    :cond_197
    const-string v2, "Tengok Kiri"

    .line 769
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1a9

    cmpl-float v3, v18, v3

    if-lez v3, :cond_1a9

    iget v3, v7, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->score:I

    const/4 v4, 0x1

    add-int/2addr v3, v4

    iput v3, v7, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->score:I

    .line 770
    :cond_1a9
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1c0

    const/high16 v2, -0x3e380000  # -25.0f

    cmpg-float v2, v18, v2

    if-ltz v2, :cond_1bd

    cmpl-float v2, v19, v26

    if-gtz v2, :cond_1bd

    cmpg-float v2, v19, v11

    if-gez v2, :cond_1c0

    .line 771
    :cond_1bd
    invoke-virtual/range {p0 .. p0}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->finish()V

    :cond_1c0
    const-string v2, "Tengok Atas"

    .line 773
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1d2

    cmpl-float v3, v19, v26

    if-lez v3, :cond_1d2

    iget v3, v7, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->score:I

    const/4 v4, 0x1

    add-int/2addr v3, v4

    iput v3, v7, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->score:I

    .line 774
    :cond_1d2
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1eb

    cmpg-float v2, v19, v11

    if-ltz v2, :cond_1e8

    const/high16 v2, 0x420c0000  # 35.0f

    cmpl-float v2, v18, v2

    if-gtz v2, :cond_1e8

    const/high16 v2, -0x3df40000  # -35.0f

    cmpg-float v2, v18, v2

    if-gez v2, :cond_1eb

    .line 775
    :cond_1e8
    invoke-virtual/range {p0 .. p0}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->finish()V

    :cond_1eb
    const-string v2, "Tengok Bawah"

    .line 777
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1fd

    cmpg-float v3, v19, v11

    if-gez v3, :cond_1fd

    iget v3, v7, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->score:I

    const/4 v4, 0x1

    add-int/2addr v3, v4

    iput v3, v7, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->score:I

    .line 778
    :cond_1fd
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_216

    cmpl-float v1, v19, v26

    if-gtz v1, :cond_213

    const/high16 v1, 0x41a00000  # 20.0f

    cmpl-float v1, v18, v1

    if-gtz v1, :cond_213

    const/high16 v1, -0x3e600000  # -20.0f

    cmpg-float v1, v18, v1

    if-gez v1, :cond_216

    .line 779
    :cond_213
    invoke-virtual/range {p0 .. p0}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->finish()V

    :cond_216
    move-object/from16 v2, v24

    move-object/from16 v3, v25

    goto :goto_224

    :cond_21b
    move-object/from16 v21, v1

    move-object/from16 v22, v2

    move-object/from16 v23, v4

    :cond_221
    move-object/from16 v2, v17

    move-object v3, v2

    .line 790
    :goto_224
    iget-object v1, v7, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->txtTitle:Landroid/widget/TextView;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "M: "

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v5}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, " |H: "

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " |V: "

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v1, 0x3f3ae148  # 0.73f

    cmpg-float v1, v5, v1

    if-gez v1, :cond_288

    .line 793
    iget v1, v7, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->minScore:I

    if-le v8, v1, :cond_288

    const v1, -0xff0100

    .line 796
    iget-object v2, v7, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->namaPegawai:Ljava/lang/String;

    const/4 v3, 0x1

    .line 798
    iput-boolean v3, v7, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->wajahBenar:Z

    .line 800
    iget-object v3, v7, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->isStroke:Ljava/lang/String;

    const-string v4, "1"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_273

    iget-object v3, v7, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->kode:Ljava/lang/String;

    invoke-virtual {v3, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_27c

    .line 801
    :cond_273
    iget v3, v7, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->score:I

    const/4 v4, 0x1

    add-int/2addr v3, v4

    iput v3, v7, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->score:I

    .line 802
    invoke-virtual/range {p0 .. p0}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->showProgres()V

    :cond_27c
    if-nez v0, :cond_281

    move-object v3, v2

    const/4 v1, 0x1

    goto :goto_283

    :cond_281
    move v1, v0

    move-object v3, v2

    :goto_283
    const v2, -0xff0100

    const/4 v6, 0x1

    goto :goto_29e

    :cond_288
    move v1, v0

    move-object/from16 v3, v17

    const/high16 v2, -0x10000

    const/high16 v5, -0x40800000  # -1.0f

    goto :goto_29e

    :cond_290
    move-object/from16 v21, v1

    move-object/from16 v22, v2

    move-object/from16 v23, v4

    move v1, v0

    move-object/from16 v3, v17

    const/high16 v2, -0x10000

    const/high16 v5, -0x40800000  # -1.0f

    const/4 v9, 0x0

    .line 809
    :goto_29e
    iget-boolean v0, v7, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->addPending:Z

    if-nez v0, :cond_2ae

    iget v0, v7, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->faceTag:I

    const/4 v4, 0x2

    if-ne v0, v4, :cond_2e2

    iget-boolean v0, v7, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->isOpenDialog:Z

    if-nez v0, :cond_2e2

    if-eqz v6, :cond_2e2

    goto :goto_2af

    :cond_2ae
    const/4 v4, 0x2

    .line 811
    :goto_2af
    :try_start_2af
    iget v0, v7, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->faceTag:I

    if-ne v0, v4, :cond_2ca

    iget-object v0, v7, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->portraitBmp:Landroid/graphics/Bitmap;

    iget v4, v13, Landroid/graphics/RectF;->left:F

    float-to-int v4, v4

    iget v8, v13, Landroid/graphics/RectF;->top:F

    float-to-int v8, v8

    .line 814
    invoke-virtual {v13}, Landroid/graphics/RectF;->width()F

    move-result v11

    float-to-int v11, v11

    .line 815
    invoke-virtual {v13}, Landroid/graphics/RectF;->height()F

    move-result v13

    float-to-int v13, v13

    .line 811
    invoke-static {v0, v4, v8, v11, v13}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_2e3

    .line 815
    :cond_2ca
    iget-object v0, v7, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->portraitBmp:Landroid/graphics/Bitmap;
    :try_end_2cc
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2af .. :try_end_2cc} :catch_2cd

    goto :goto_2e3

    :catch_2cd
    move-exception v0

    const-string v4, "Posisi wajah terlalu dekat, pastikan bingkai berada di tengah layar"

    const/4 v8, 0x1

    .line 817
    invoke-static {v7, v4, v8}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v4

    invoke-virtual {v4}, Landroid/widget/Toast;->show()V

    .line 818
    sget-object v4, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->LOGGER:Lgo/id/absenmobile/nganjukkab/recognizer/environment/Logger;

    const/4 v8, 0x0

    new-array v11, v8, [Ljava/lang/Object;

    const-string v8, "IllegalArgumentException face not croped inner canvas"

    invoke-virtual {v4, v0, v8, v11}, Lgo/id/absenmobile/nganjukkab/recognizer/environment/Logger;->i(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_2e2
    const/4 v0, 0x0

    .line 822
    :goto_2e3
    invoke-virtual/range {p0 .. p0}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->getCameraFacing()Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-nez v4, :cond_32e

    .line 825
    new-instance v4, Landroid/graphics/Matrix;

    invoke-direct {v4}, Landroid/graphics/Matrix;-><init>()V

    .line 826
    iget-object v8, v7, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->sensorOrientation:Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    const/16 v11, 0x5a

    const/high16 v13, 0x40000000  # 2.0f

    if-eq v8, v11, :cond_319

    iget-object v8, v7, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->sensorOrientation:Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    const/16 v11, 0x10e

    if-ne v8, v11, :cond_309

    goto :goto_319

    .line 829
    :cond_309
    iget v8, v7, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->previewWidth:I

    int-to-float v8, v8

    div-float/2addr v8, v13

    iget v11, v7, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->previewHeight:I

    int-to-float v11, v11

    div-float/2addr v11, v13

    const/high16 v13, 0x3f800000  # 1.0f

    const/high16 v15, -0x40800000  # -1.0f

    invoke-virtual {v4, v15, v13, v8, v11}, Landroid/graphics/Matrix;->postScale(FFFF)Z

    goto :goto_32a

    :cond_319
    :goto_319
    const/high16 v8, 0x3f800000  # 1.0f

    const/high16 v15, -0x40800000  # -1.0f

    .line 827
    iget v11, v7, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->previewWidth:I

    int-to-float v11, v11

    div-float/2addr v11, v13

    iget v8, v7, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->previewHeight:I

    int-to-float v8, v8

    div-float/2addr v8, v13

    const/high16 v13, 0x3f800000  # 1.0f

    invoke-virtual {v4, v13, v15, v11, v8}, Landroid/graphics/Matrix;->postScale(FFFF)Z

    .line 832
    :goto_32a
    invoke-virtual {v4, v12}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    goto :goto_330

    :cond_32e
    const/high16 v13, 0x3f800000  # 1.0f

    .line 836
    :goto_330
    new-instance v4, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    invoke-direct {v4, v14, v3, v5, v12}, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Float;Landroid/graphics/RectF;)V

    .line 838
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v4, v2}, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;->setColor(Ljava/lang/Integer;)V

    .line 839
    invoke-virtual {v4, v12}, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;->setLocation(Landroid/graphics/RectF;)V

    .line 840
    invoke-virtual {v4, v9}, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;->setExtra([[F)V

    .line 841
    invoke-virtual {v4, v0}, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;->setCrop(Landroid/graphics/Bitmap;)V

    .line 843
    iget v0, v7, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->faceTag:I

    const/4 v2, 0x2

    if-ne v0, v2, :cond_36d

    iget-boolean v0, v7, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->isOpenDialog:Z

    if-nez v0, :cond_36d

    if-eqz v6, :cond_36d

    if-eqz v1, :cond_36d

    iget v0, v7, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->score:I

    const/4 v3, 0x5

    if-lt v0, v3, :cond_36d

    .line 844
    invoke-static {v2}, Landroid/media/RingtoneManager;->getDefaultUri(I)Landroid/net/Uri;

    move-result-object v0

    .line 845
    invoke-virtual/range {p0 .. p0}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, v0}, Landroid/media/RingtoneManager;->getRingtone(Landroid/content/Context;Landroid/net/Uri;)Landroid/media/Ringtone;

    move-result-object v0

    .line 846
    invoke-virtual {v0}, Landroid/media/Ringtone;->play()V

    .line 847
    invoke-direct {v7, v4}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->showAddFaceDialog(Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;)V

    .line 850
    :cond_36d
    iget v0, v7, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->faceTag:I

    const/4 v2, 0x1

    if-ne v0, v2, :cond_37f

    iget v0, v7, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->score:I

    const/4 v2, 0x2

    if-ne v0, v2, :cond_37f

    .line 851
    new-instance v0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$$ExternalSyntheticLambda1;

    invoke-direct {v0, v7}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$$ExternalSyntheticLambda1;-><init>(Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;)V

    invoke-virtual {v7, v0}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->runInBackground(Ljava/lang/Runnable;)V

    .line 854
    :cond_37f
    invoke-interface {v10, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v0, v1

    move-object/from16 v1, v21

    move-object/from16 v2, v22

    move-object/from16 v4, v23

    const/4 v3, 0x0

    const/high16 v8, -0x10000

    const/high16 v9, 0x3f800000  # 1.0f

    goto/16 :goto_59

    :cond_390
    move-wide/from16 v1, p1

    .line 857
    invoke-direct {v7, v1, v2, v10}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->updateResults(JLjava/util/List;)V

    const/4 v1, 0x0

    .line 859
    iput-boolean v1, v7, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->addPending:Z

    return-void
.end method

.method public onPreviewSizeChosen(Landroid/util/Size;I)V
    .registers 14

    .line 285
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v1, 0x1

    const/high16 v2, 0x41200000  # 10.0f

    invoke-static {v1, v2, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v0

    .line 286
    new-instance v1, Lgo/id/absenmobile/nganjukkab/recognizer/environment/BorderedText;

    invoke-direct {v1, v0}, Lgo/id/absenmobile/nganjukkab/recognizer/environment/BorderedText;-><init>(F)V

    .line 287
    sget-object v0, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v1, v0}, Lgo/id/absenmobile/nganjukkab/recognizer/environment/BorderedText;->setTypeface(Landroid/graphics/Typeface;)V

    .line 289
    new-instance v0, Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker;

    invoke-direct {v0, p0}, Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->tracker:Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker;

    const/16 v0, 0x70

    const/4 v1, 0x0

    .line 292
    :try_start_23
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    const-string v3, "mobile_face_net.tflite"

    const-string v4, "file:///android_asset/labelmap.txt"

    invoke-static {v2, v3, v4, v0, v1}, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/TFLiteObjectDetectionAPIModel;->create(Landroid/content/res/AssetManager;Ljava/lang/String;Ljava/lang/String;IZ)Lgo/id/absenmobile/nganjukkab/recognizer/tflite/SimilarityClassifier;

    move-result-object v2

    iput-object v2, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->detector:Lgo/id/absenmobile/nganjukkab/recognizer/tflite/SimilarityClassifier;

    .line 299
    iget v2, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->faceTag:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_91

    .line 300
    new-instance v2, Lcom/google/gson/Gson;

    invoke-direct {v2}, Lcom/google/gson/Gson;-><init>()V

    .line 302
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "nganjuk_absensi"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->pegawaiId:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    const-string v4, "dataset"

    const/4 v5, 0x0

    .line 303
    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3
    :try_end_5d
    .catch Ljava/io/IOException; {:try_start_23 .. :try_end_5d} :catch_7d

    .line 306
    :try_start_5d
    const-class v4, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;

    invoke-virtual {v2, v3, v4}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;

    if-eqz v2, :cond_91

    .line 307
    iget-object v3, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->detector:Lgo/id/absenmobile/nganjukkab/recognizer/tflite/SimilarityClassifier;

    const-string v4, ""

    invoke-interface {v3, v4, v2}, Lgo/id/absenmobile/nganjukkab/recognizer/tflite/SimilarityClassifier;->register(Ljava/lang/String;Lgo/id/absenmobile/nganjukkab/recognizer/tflite/Recognition;)V
    :try_end_6e
    .catch Ljava/lang/Exception; {:try_start_5d .. :try_end_6e} :catch_6f
    .catch Ljava/io/IOException; {:try_start_5d .. :try_end_6e} :catch_7d

    goto :goto_91

    .line 309
    :catch_6f
    :try_start_6f
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "Data Wajah Di Server Corrupt, harap lapor BKPP untuk rekam wajah ulang !"

    invoke-static {v2, v3, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/Toast;->show()V
    :try_end_7c
    .catch Ljava/io/IOException; {:try_start_6f .. :try_end_7c} :catch_7d

    goto :goto_91

    :catch_7d
    move-exception v2

    .line 314
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    .line 315
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "Classifier could not be initialized"

    invoke-static {v2, v3, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .line 316
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->finish()V

    .line 319
    :cond_91
    :goto_91
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x15

    if-lt v1, v2, :cond_a3

    .line 320
    invoke-virtual {p1}, Landroid/util/Size;->getWidth()I

    move-result v1

    iput v1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->previewWidth:I

    .line 321
    invoke-virtual {p1}, Landroid/util/Size;->getHeight()I

    move-result p1

    iput p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->previewHeight:I

    .line 324
    :cond_a3
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->getScreenOrientation()I

    move-result p1

    sub-int/2addr p2, p1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->sensorOrientation:Ljava/lang/Integer;

    .line 325
    iget p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->previewWidth:I

    iget p2, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->previewHeight:I

    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p1, p2, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->rgbFrameBitmap:Landroid/graphics/Bitmap;

    .line 329
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->sensorOrientation:Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    const/16 p2, 0x5a

    if-eq p1, p2, :cond_d4

    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->sensorOrientation:Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    const/16 p2, 0x10e

    if-ne p1, p2, :cond_cf

    goto :goto_d4

    .line 333
    :cond_cf
    iget p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->previewWidth:I

    .line 334
    iget p2, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->previewHeight:I

    goto :goto_d8

    .line 330
    :cond_d4
    :goto_d4
    iget p2, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->previewWidth:I

    .line 331
    iget p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->previewHeight:I

    :goto_d8
    int-to-double v1, p1

    const-wide/high16 v3, 0x4000000000000000L  # 2.0

    div-double/2addr v1, v3

    double-to-int v7, v1

    int-to-double v1, p2

    div-double/2addr v1, v3

    double-to-int v8, v1

    .line 339
    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v7, v8, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->croppedBitmap:Landroid/graphics/Bitmap;

    .line 341
    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p1, p2, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->portraitBmp:Landroid/graphics/Bitmap;

    .line 342
    sget-object p1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v0, p1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->faceBmp:Landroid/graphics/Bitmap;

    .line 344
    iget v5, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->previewWidth:I

    iget v6, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->previewHeight:I

    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->sensorOrientation:Ljava/lang/Integer;

    .line 348
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v9

    const/4 v10, 0x0

    .line 345
    invoke-static/range {v5 .. v10}, Lgo/id/absenmobile/nganjukkab/recognizer/environment/ImageUtils;->getTransformationMatrix(IIIIIZ)Landroid/graphics/Matrix;

    move-result-object p1

    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->frameToCropTransform:Landroid/graphics/Matrix;

    .line 351
    new-instance p1, Landroid/graphics/Matrix;

    invoke-direct {p1}, Landroid/graphics/Matrix;-><init>()V

    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->cropToFrameTransform:Landroid/graphics/Matrix;

    .line 352
    iget-object p2, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->frameToCropTransform:Landroid/graphics/Matrix;

    invoke-virtual {p2, p1}, Landroid/graphics/Matrix;->invert(Landroid/graphics/Matrix;)Z

    const p1, 0x7f080226

    .line 355
    invoke-virtual {p0, p1}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lgo/id/absenmobile/nganjukkab/recognizer/custom_view/OverlayView;

    iput-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->trackingOverlay:Lgo/id/absenmobile/nganjukkab/recognizer/custom_view/OverlayView;

    .line 356
    new-instance p2, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$$ExternalSyntheticLambda7;

    invoke-direct {p2, p0}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$$ExternalSyntheticLambda7;-><init>(Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;)V

    invoke-virtual {p1, p2}, Lgo/id/absenmobile/nganjukkab/recognizer/custom_view/OverlayView;->addCallback(Lgo/id/absenmobile/nganjukkab/recognizer/custom_view/OverlayView$DrawCallback;)V

    .line 364
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->tracker:Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker;

    iget p2, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->previewWidth:I

    iget v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->previewHeight:I

    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->sensorOrientation:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {p1, p2, v0, v1}, Lgo/id/absenmobile/nganjukkab/recognizer/base/MultiBoxTracker;->setFrameConfiguration(III)V

    return-void
.end method

.method protected onValidateFace(Lcom/google/mlkit/vision/face/Face;)Z
    .registers 3

    .line 665
    iget-object p1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->isStroke:Ljava/lang/String;

    const-string v0, "1"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method protected processImage()V
    .registers 12

    .line 371
    iget-wide v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->timestamp:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->timestamp:J

    .line 373
    iget-object v2, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->trackingOverlay:Lgo/id/absenmobile/nganjukkab/recognizer/custom_view/OverlayView;

    invoke-virtual {v2}, Lgo/id/absenmobile/nganjukkab/recognizer/custom_view/OverlayView;->postInvalidate()V

    .line 376
    iget-boolean v2, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->computingDetection:Z

    if-eqz v2, :cond_14

    .line 377
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->readyForNextImage()V

    return-void

    :cond_14
    const/4 v2, 0x1

    .line 381
    iput-boolean v2, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->computingDetection:Z

    .line 383
    iget-object v3, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->rgbFrameBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->getRgbBytes()[I

    move-result-object v4

    const/4 v5, 0x0

    iget v6, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->previewWidth:I

    const/4 v7, 0x0

    const/4 v8, 0x0

    iget v9, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->previewWidth:I

    iget v10, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->previewHeight:I

    invoke-virtual/range {v3 .. v10}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 385
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->readyForNextImage()V

    .line 387
    new-instance v3, Landroid/graphics/Canvas;

    iget-object v4, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->croppedBitmap:Landroid/graphics/Bitmap;

    invoke-direct {v3, v4}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 388
    iget-object v4, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->rgbFrameBitmap:Landroid/graphics/Bitmap;

    iget-object v5, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->frameToCropTransform:Landroid/graphics/Matrix;

    const/4 v6, 0x0

    invoke-virtual {v3, v4, v5, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 395
    iget-object v3, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->croppedBitmap:Landroid/graphics/Bitmap;

    const/4 v4, 0x0

    invoke-static {v3, v4}, Lcom/google/mlkit/vision/common/InputImage;->fromBitmap(Landroid/graphics/Bitmap;I)Lcom/google/mlkit/vision/common/InputImage;

    move-result-object v3

    .line 396
    iget-object v5, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->faceDetector:Lcom/google/mlkit/vision/face/FaceDetector;

    invoke-interface {v5, v3}, Lcom/google/mlkit/vision/face/FaceDetector;->process(Lcom/google/mlkit/vision/common/InputImage;)Lcom/google/android/gms/tasks/Task;

    move-result-object v3

    new-instance v5, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$$ExternalSyntheticLambda6;

    invoke-direct {v5, p0, v0, v1}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$$ExternalSyntheticLambda6;-><init>(Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;J)V

    invoke-virtual {v3, v5}, Lcom/google/android/gms/tasks/Task;->addOnSuccessListener(Lcom/google/android/gms/tasks/OnSuccessListener;)Lcom/google/android/gms/tasks/Task;

    .line 410
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "face_tag"

    invoke-virtual {v0, v1, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->faceTag:I

    if-ne v0, v2, :cond_73

    .line 412
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->croppedBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->laplacian(Landroid/graphics/Bitmap;)I

    move-result v0

    .line 413
    iget v1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->minScore:I

    if-le v0, v1, :cond_76

    .line 414
    iget v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->score:I

    if-gt v0, v2, :cond_76

    add-int/2addr v0, v2

    .line 415
    iput v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->score:I

    .line 416
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->showProgres()V

    goto :goto_76

    .line 420
    :cond_73
    invoke-virtual {p0}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->showProgres()V

    .line 423
    :cond_76
    :goto_76
    iget v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->faceTag:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_e3

    .line 424
    iget v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->score:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_92

    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->textKeterangan2:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    iget-object v3, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->faceActions:[Ljava/lang/String;

    aget-object v3, v3, v4

    invoke-virtual {v0, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_92

    iput-boolean v4, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->wajahBenar:Z

    .line 425
    :cond_92
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->isStroke:Ljava/lang/String;

    const-string v3, "1"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v3, "Posisi HP Sejajar dengan wajah & Lihat Kamera, tunggu frame menjadi hijau"

    if-eqz v0, :cond_a4

    .line 426
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->textKeterangan2:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_c0

    .line 428
    :cond_a4
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->kode:Ljava/lang/String;

    const-string v5, "A"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c0

    .line 429
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->textKeterangan2:Landroid/widget/TextView;

    iget v5, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->score:I

    if-ge v5, v1, :cond_b9

    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->faceActions:[Ljava/lang/String;

    aget-object v1, v1, v4

    goto :goto_bd

    :cond_b9
    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->faceActions:[Ljava/lang/String;

    aget-object v1, v1, v2

    :goto_bd
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 433
    :cond_c0
    :goto_c0
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->textKeterangan2:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    iget-object v1, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->faceActions:[Ljava/lang/String;

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_da

    iget v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->score:I

    const/4 v1, 0x5

    if-lt v0, v1, :cond_da

    .line 434
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->textKeterangan2:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 437
    :cond_da
    iget-boolean v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->wajahBenar:Z

    if-nez v0, :cond_e3

    .line 438
    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->textKeterangan2:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_e3
    return-void
.end method

.method protected setNumThreads(I)V
    .registers 3

    .line 494
    new-instance v0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p1}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$$ExternalSyntheticLambda2;-><init>(Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;I)V

    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->runInBackground(Ljava/lang/Runnable;)V

    return-void
.end method

.method protected setUseNNAPI(Z)V
    .registers 3

    .line 489
    new-instance v0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0, p1}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity$$ExternalSyntheticLambda3;-><init>(Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;Z)V

    invoke-virtual {p0, v0}, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->runInBackground(Ljava/lang/Runnable;)V

    return-void
.end method

.method protected showProgres()V
    .registers 4

    .line 271
    iget v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->score:I

    const v1, -0xff0100

    const/4 v2, 0x1

    if-ne v0, v2, :cond_d

    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->progres1:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setBackgroundColor(I)V

    .line 272
    :cond_d
    iget v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->score:I

    const/4 v2, 0x2

    if-ne v0, v2, :cond_17

    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->progres2:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setBackgroundColor(I)V

    .line 273
    :cond_17
    iget v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->score:I

    const/4 v2, 0x3

    if-ne v0, v2, :cond_21

    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->progres3:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setBackgroundColor(I)V

    .line 274
    :cond_21
    iget v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->score:I

    const/4 v2, 0x4

    if-ne v0, v2, :cond_2b

    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->progres4:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setBackgroundColor(I)V

    .line 275
    :cond_2b
    iget v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->score:I

    const/4 v2, 0x5

    if-ne v0, v2, :cond_35

    iget-object v0, p0, Lgo/id/absenmobile/nganjukkab/recognizer/FaceRecognizerActivity;->progres5:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setBackgroundColor(I)V

    :cond_35
    return-void
.end method
