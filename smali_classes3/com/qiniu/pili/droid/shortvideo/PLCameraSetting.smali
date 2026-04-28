.class public Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting;
.super Ljava/lang/Object;
.source "PLCameraSetting.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting$CAMERA_PREVIEW_SIZE_LEVEL;,
        Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting$CAMERA_PREVIEW_SIZE_RATIO;,
        Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting$CAMERA_FACING_ID;
    }
.end annotation


# static fields
.field private static final CAM_FACING_ID:Ljava/lang/String; = "cameraFacingId"

.field private static final CAM_PREVIEW_SIZE_LEVEL:Ljava/lang/String; = "cameraPreviewSizeLevel"

.field private static final CAM_PREVIEW_SIZE_RATIO:Ljava/lang/String; = "cameraPreviewSizeRatio"

.field private static final PREVIEW_SIZE_LEVEL_ARRAY:[I

.field public static final TAG:Ljava/lang/String; = "PLCameraSetting"


# instance fields
.field private mCameraFacingId:Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting$CAMERA_FACING_ID;

.field private mPreviewSizeLevel:Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting$CAMERA_PREVIEW_SIZE_LEVEL;

.field private mPreviewSizeRatio:Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting$CAMERA_PREVIEW_SIZE_RATIO;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x8

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting;->PREVIEW_SIZE_LEVEL_ARRAY:[I

    return-void

    :array_0
    .array-data 4
        0x78
        0xf0
        0x168
        0x1e0
        0x2d0
        0x3c0
        0x438
        0x4b0
    .end array-data
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting$CAMERA_FACING_ID;->CAMERA_FACING_BACK:Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting$CAMERA_FACING_ID;

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting;->mCameraFacingId:Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting$CAMERA_FACING_ID;

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting$CAMERA_PREVIEW_SIZE_RATIO;->RATIO_16_9:Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting$CAMERA_PREVIEW_SIZE_RATIO;

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting;->mPreviewSizeRatio:Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting$CAMERA_PREVIEW_SIZE_RATIO;

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting$CAMERA_PREVIEW_SIZE_LEVEL;->PREVIEW_SIZE_LEVEL_480P:Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting$CAMERA_PREVIEW_SIZE_LEVEL;

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting;->mPreviewSizeLevel:Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting$CAMERA_PREVIEW_SIZE_LEVEL;

    return-void
.end method

.method public static calcCameraPreviewSizeLevel(Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting$CAMERA_PREVIEW_SIZE_LEVEL;)I
    .locals 1

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting;->PREVIEW_SIZE_LEVEL_ARRAY:[I

    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    move-result p0

    aget p0, v0, p0

    return p0
.end method

.method public static calcCameraPreviewSizeRatio(Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting$CAMERA_PREVIEW_SIZE_RATIO;)D
    .locals 3

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting$a;->a:[I

    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const-wide v0, 0x3ffc71c71c71c71cL    # 1.7777777777777777

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "cannot support ratio:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    const-wide v0, 0x3ff5555555555555L    # 1.3333333333333333

    :goto_0
    return-wide v0
.end method

.method public static fromJSON(Lorg/json/JSONObject;)Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting;
    .locals 3

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting;

    invoke-direct {v0}, Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting;-><init>()V

    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting$CAMERA_FACING_ID;->CAMERA_FACING_BACK:Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting$CAMERA_FACING_ID;

    invoke-virtual {v1}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v1

    const-string v2, "cameraFacingId"

    invoke-virtual {p0, v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting$CAMERA_FACING_ID;->valueOf(Ljava/lang/String;)Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting$CAMERA_FACING_ID;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting;->setCameraId(Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting$CAMERA_FACING_ID;)Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting;

    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting$CAMERA_PREVIEW_SIZE_RATIO;->RATIO_16_9:Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting$CAMERA_PREVIEW_SIZE_RATIO;

    invoke-virtual {v1}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v1

    const-string v2, "cameraPreviewSizeRatio"

    invoke-virtual {p0, v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting$CAMERA_PREVIEW_SIZE_RATIO;->valueOf(Ljava/lang/String;)Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting$CAMERA_PREVIEW_SIZE_RATIO;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting;->setCameraPreviewSizeRatio(Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting$CAMERA_PREVIEW_SIZE_RATIO;)Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting;

    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting$CAMERA_PREVIEW_SIZE_LEVEL;->PREVIEW_SIZE_LEVEL_480P:Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting$CAMERA_PREVIEW_SIZE_LEVEL;

    invoke-virtual {v1}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v1

    const-string v2, "cameraPreviewSizeLevel"

    invoke-virtual {p0, v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting$CAMERA_PREVIEW_SIZE_LEVEL;->valueOf(Ljava/lang/String;)Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting$CAMERA_PREVIEW_SIZE_LEVEL;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting;->setCameraPreviewSizeLevel(Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting$CAMERA_PREVIEW_SIZE_LEVEL;)Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting;

    return-object v0
.end method

.method public static hasCameraFacing(Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting$CAMERA_FACING_ID;)Z
    .locals 0

    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    move-result p0

    invoke-static {p0}, Lcom/qiniu/droid/shortvideo/a/a;->e(I)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public getCameraId()Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting$CAMERA_FACING_ID;
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting;->mCameraFacingId:Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting$CAMERA_FACING_ID;

    return-object v0
.end method

.method public getCameraPreviewSizeLevel()Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting$CAMERA_PREVIEW_SIZE_LEVEL;
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting;->mPreviewSizeLevel:Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting$CAMERA_PREVIEW_SIZE_LEVEL;

    return-object v0
.end method

.method public getCameraPreviewSizeRatio()Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting$CAMERA_PREVIEW_SIZE_RATIO;
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting;->mPreviewSizeRatio:Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting$CAMERA_PREVIEW_SIZE_RATIO;

    return-object v0
.end method

.method public setCameraId(Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting$CAMERA_FACING_ID;)Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting;->mCameraFacingId:Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting$CAMERA_FACING_ID;

    return-object p0
.end method

.method public setCameraPreviewSizeLevel(Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting$CAMERA_PREVIEW_SIZE_LEVEL;)Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting;->mPreviewSizeLevel:Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting$CAMERA_PREVIEW_SIZE_LEVEL;

    return-object p0
.end method

.method public setCameraPreviewSizeRatio(Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting$CAMERA_PREVIEW_SIZE_RATIO;)Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting;->mPreviewSizeRatio:Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting$CAMERA_PREVIEW_SIZE_RATIO;

    return-object p0
.end method

.method public toJSON()Lorg/json/JSONObject;
    .locals 3

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "cameraFacingId"

    :try_start_0
    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting;->mCameraFacingId:Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting$CAMERA_FACING_ID;

    invoke-virtual {v2}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v1, "cameraPreviewSizeRatio"

    :try_start_1
    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting;->mPreviewSizeRatio:Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting$CAMERA_PREVIEW_SIZE_RATIO;

    invoke-virtual {v2}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    const-string v1, "cameraPreviewSizeLevel"

    :try_start_2
    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting;->mPreviewSizeLevel:Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting$CAMERA_PREVIEW_SIZE_LEVEL;

    invoke-virtual {v2}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_0

    return-object v0

    :catch_0
    const/4 v0, 0x0

    return-object v0
.end method
