.class public Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;
.super Ljava/lang/Object;
.source "PLVideoEncodeSetting.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$VIDEO_ENCODING_SIZE_LEVEL;,
        Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$ProfileMode;,
        Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$BitrateMode;
    }
.end annotation


# static fields
.field private static final BITRATE_MODE:Ljava/lang/String; = "bitrateMode"

.field private static final ENCODING_BITRATE:Ljava/lang/String; = "encodingBitrate"

.field private static final ENCODING_FPS:Ljava/lang/String; = "encodingFps"

.field private static final ENCODING_SIZE_LEVEL:Ljava/lang/String; = "encodingSizeLevel"

.field private static final IS_HW_CODEC_ENABLED:Ljava/lang/String; = "isHWCodecEnabled"

.field private static final I_FRAME_INTERVAL:Ljava/lang/String; = "iFrameInterval"

.field private static final PREFERRED_ENCODING_HEIGHT:Ljava/lang/String; = "preferredEncodingHeight"

.field private static final PREFERRED_ENCODING_WIDTH:Ljava/lang/String; = "preferredEncodingWidth"

.field public static final TAG:Ljava/lang/String; = "PLVideoEncodeSetting"

.field private static final VIDEO_ENCODING_SIZE_ARRAY:[[I


# instance fields
.field private mBitrateMode:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$BitrateMode;

.field private mContext:Landroid/content/Context;

.field private mEncodingBitrateInBps:I

.field private mEncodingFps:I

.field private mEncodingSizeLevel:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$VIDEO_ENCODING_SIZE_LEVEL;

.field private mIFrameInterval:I

.field private mIsConstFrameRateEnabled:Z

.field private mIsHWCodecEnabled:Z

.field private mPreferredEncodingHeight:I

.field private mPreferredEncodingWidth:I

.field private mProfileMode:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$ProfileMode;

.field private mRotationInMetadata:I


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const/16 v0, 0x11

    new-array v0, v0, [[I

    const/4 v1, 0x2

    new-array v2, v1, [I

    fill-array-data v2, :array_0

    const/4 v3, 0x0

    aput-object v2, v0, v3

    new-array v2, v1, [I

    fill-array-data v2, :array_1

    const/4 v3, 0x1

    aput-object v2, v0, v3

    new-array v2, v1, [I

    fill-array-data v2, :array_2

    aput-object v2, v0, v1

    new-array v2, v1, [I

    fill-array-data v2, :array_3

    const/4 v3, 0x3

    aput-object v2, v0, v3

    new-array v2, v1, [I

    fill-array-data v2, :array_4

    const/4 v3, 0x4

    aput-object v2, v0, v3

    new-array v2, v1, [I

    fill-array-data v2, :array_5

    const/4 v3, 0x5

    aput-object v2, v0, v3

    new-array v2, v1, [I

    fill-array-data v2, :array_6

    const/4 v3, 0x6

    aput-object v2, v0, v3

    new-array v2, v1, [I

    fill-array-data v2, :array_7

    const/4 v3, 0x7

    aput-object v2, v0, v3

    new-array v2, v1, [I

    fill-array-data v2, :array_8

    const/16 v3, 0x8

    aput-object v2, v0, v3

    new-array v2, v1, [I

    fill-array-data v2, :array_9

    const/16 v3, 0x9

    aput-object v2, v0, v3

    new-array v2, v1, [I

    fill-array-data v2, :array_a

    const/16 v3, 0xa

    aput-object v2, v0, v3

    new-array v2, v1, [I

    fill-array-data v2, :array_b

    const/16 v3, 0xb

    aput-object v2, v0, v3

    new-array v2, v1, [I

    fill-array-data v2, :array_c

    const/16 v3, 0xc

    aput-object v2, v0, v3

    new-array v2, v1, [I

    fill-array-data v2, :array_d

    const/16 v3, 0xd

    aput-object v2, v0, v3

    new-array v2, v1, [I

    fill-array-data v2, :array_e

    const/16 v3, 0xe

    aput-object v2, v0, v3

    new-array v2, v1, [I

    fill-array-data v2, :array_f

    const/16 v3, 0xf

    aput-object v2, v0, v3

    new-array v1, v1, [I

    fill-array-data v1, :array_10

    const/16 v2, 0x10

    aput-object v1, v0, v2

    sput-object v0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->VIDEO_ENCODING_SIZE_ARRAY:[[I

    return-void

    :array_0
    .array-data 4
        0xf0
        0xf0
    .end array-data

    :array_1
    .array-data 4
        0x140
        0xf0
    .end array-data

    :array_2
    .array-data 4
        0x160
        0x160
    .end array-data

    :array_3
    .array-data 4
        0x280
        0x160
    .end array-data

    :array_4
    .array-data 4
        0x168
        0x168
    .end array-data

    :array_5
    .array-data 4
        0x1e0
        0x168
    .end array-data

    :array_6
    .array-data 4
        0x280
        0x168
    .end array-data

    :array_7
    .array-data 4
        0x1e0
        0x1e0
    .end array-data

    :array_8
    .array-data 4
        0x280
        0x1e0
    .end array-data

    :array_9
    .array-data 4
        0x350
        0x1e0
    .end array-data

    :array_a
    .array-data 4
        0x220
        0x220
    .end array-data

    :array_b
    .array-data 4
        0x2d0
        0x220
    .end array-data

    :array_c
    .array-data 4
        0x2d0
        0x2d0
    .end array-data

    :array_d
    .array-data 4
        0x3c0
        0x2d0
    .end array-data

    :array_e
    .array-data 4
        0x500
        0x2d0
    .end array-data

    :array_f
    .array-data 4
        0x440
        0x440
    .end array-data

    :array_10
    .array-data 4
        0x5a0
        0x440
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->mPreferredEncodingWidth:I

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->mPreferredEncodingHeight:I

    const/16 v1, 0x1e

    iput v1, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->mEncodingFps:I

    const v2, 0xf4240

    iput v2, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->mEncodingBitrateInBps:I

    iput v1, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->mIFrameInterval:I

    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$BitrateMode;->QUALITY_PRIORITY:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$BitrateMode;

    iput-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->mBitrateMode:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$BitrateMode;

    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$ProfileMode;->BASELINE:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$ProfileMode;

    iput-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->mProfileMode:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$ProfileMode;

    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$VIDEO_ENCODING_SIZE_LEVEL;->VIDEO_ENCODING_SIZE_LEVEL_480P_1:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$VIDEO_ENCODING_SIZE_LEVEL;

    iput-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->mEncodingSizeLevel:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$VIDEO_ENCODING_SIZE_LEVEL;

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->mIsHWCodecEnabled:Z

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->mIsConstFrameRateEnabled:Z

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->mContext:Landroid/content/Context;

    return-void
.end method

.method public static fromJSON(Landroid/content/Context;Lorg/json/JSONObject;)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;
    .locals 3

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    invoke-direct {v0, p0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;-><init>(Landroid/content/Context;)V

    const-string p0, "preferredEncodingWidth"

    const/4 v1, 0x0

    invoke-virtual {p1, p0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    const-string v2, "preferredEncodingHeight"

    invoke-virtual {p1, v2, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v0, p0, v1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->setPreferredEncodingSize(II)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    const-string p0, "encodingFps"

    const/16 v1, 0x1e

    invoke-virtual {p1, p0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->setEncodingFps(I)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    const-string p0, "encodingBitrate"

    const v2, 0xf4240

    invoke-virtual {p1, p0, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->setEncodingBitrate(I)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    const-string p0, "iFrameInterval"

    invoke-virtual {p1, p0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->setIFrameInterval(I)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    sget-object p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$BitrateMode;->QUALITY_PRIORITY:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$BitrateMode;

    invoke-virtual {p0}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object p0

    const-string v1, "bitrateMode"

    invoke-virtual {p1, v1, p0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$BitrateMode;->valueOf(Ljava/lang/String;)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$BitrateMode;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->setEncodingBitrateMode(Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$BitrateMode;)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    sget-object p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$VIDEO_ENCODING_SIZE_LEVEL;->VIDEO_ENCODING_SIZE_LEVEL_480P_1:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$VIDEO_ENCODING_SIZE_LEVEL;

    invoke-virtual {p0}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object p0

    const-string v1, "encodingSizeLevel"

    invoke-virtual {p1, v1, p0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$VIDEO_ENCODING_SIZE_LEVEL;->valueOf(Ljava/lang/String;)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$VIDEO_ENCODING_SIZE_LEVEL;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->setEncodingSizeLevel(Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$VIDEO_ENCODING_SIZE_LEVEL;)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    const-string p0, "isHWCodecEnabled"

    const/4 v1, 0x1

    invoke-virtual {p1, p0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p0

    invoke-virtual {v0, p0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->setHWCodecEnabled(Z)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    return-object v0
.end method

.method public static fromSetting(Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;
    .locals 3

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;-><init>(Landroid/content/Context;)V

    iget v1, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->mPreferredEncodingWidth:I

    iget v2, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->mPreferredEncodingHeight:I

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->setPreferredEncodingSize(II)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    iget v1, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->mEncodingFps:I

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->setEncodingFps(I)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    iget v1, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->mEncodingBitrateInBps:I

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->setEncodingBitrate(I)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    iget v1, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->mIFrameInterval:I

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->setIFrameInterval(I)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->mBitrateMode:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$BitrateMode;

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->setEncodingBitrateMode(Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$BitrateMode;)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->mEncodingSizeLevel:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$VIDEO_ENCODING_SIZE_LEVEL;

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->setEncodingSizeLevel(Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$VIDEO_ENCODING_SIZE_LEVEL;)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    iget-boolean v1, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->mIsHWCodecEnabled:Z

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->setHWCodecEnabled(Z)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    iget-boolean v1, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->mIsConstFrameRateEnabled:Z

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->setConstFrameRateEnabled(Z)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    iget v1, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->mRotationInMetadata:I

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->setRotationInMetadata(I)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->mProfileMode:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$ProfileMode;

    invoke-virtual {v0, p0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->setProfileMode(Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$ProfileMode;)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    return-object v0
.end method


# virtual methods
.method public IsConstFrameRateEnabled()Z
    .locals 1

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->mIsConstFrameRateEnabled:Z

    return v0
.end method

.method public getBitrateMode()Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$BitrateMode;
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->mBitrateMode:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$BitrateMode;

    return-object v0
.end method

.method public getEncodingBitrate()I
    .locals 1

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->mEncodingBitrateInBps:I

    return v0
.end method

.method public getIFrameInterval()I
    .locals 1

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->mIFrameInterval:I

    return v0
.end method

.method public getProfileMode()Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$ProfileMode;
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->mProfileMode:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$ProfileMode;

    return-object v0
.end method

.method public getRotationInMetadata()I
    .locals 1

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->mRotationInMetadata:I

    return v0
.end method

.method public getVideoEncodingFps()I
    .locals 1

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->mEncodingFps:I

    return v0
.end method

.method public getVideoEncodingHeight()I
    .locals 3

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->mPreferredEncodingHeight:I

    if-eqz v0, :cond_0

    return v0

    :cond_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->VIDEO_ENCODING_SIZE_ARRAY:[[I

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->mEncodingSizeLevel:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$VIDEO_ENCODING_SIZE_LEVEL;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget-object v0, v0, v1

    const/4 v1, 0x0

    aget v0, v0, v1

    return v0

    :cond_1
    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->VIDEO_ENCODING_SIZE_ARRAY:[[I

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->mEncodingSizeLevel:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$VIDEO_ENCODING_SIZE_LEVEL;

    invoke-virtual {v2}, Ljava/lang/Enum;->ordinal()I

    move-result v2

    aget-object v0, v0, v2

    aget v0, v0, v1

    return v0
.end method

.method public getVideoEncodingWidth()I
    .locals 3

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->mPreferredEncodingWidth:I

    if-eqz v0, :cond_0

    return v0

    :cond_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->VIDEO_ENCODING_SIZE_ARRAY:[[I

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->mEncodingSizeLevel:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$VIDEO_ENCODING_SIZE_LEVEL;

    invoke-virtual {v2}, Ljava/lang/Enum;->ordinal()I

    move-result v2

    aget-object v0, v0, v2

    aget v0, v0, v1

    return v0

    :cond_1
    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->VIDEO_ENCODING_SIZE_ARRAY:[[I

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->mEncodingSizeLevel:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$VIDEO_ENCODING_SIZE_LEVEL;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget-object v0, v0, v1

    const/4 v1, 0x0

    aget v0, v0, v1

    return v0
.end method

.method public isHWCodecEnabled()Z
    .locals 1

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->mIsHWCodecEnabled:Z

    return v0
.end method

.method public setConstFrameRateEnabled(Z)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "setConstFrameRateEnabled: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "PLVideoEncodeSetting"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iput-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->mIsConstFrameRateEnabled:Z

    return-object p0
.end method

.method public setEncodingBitrate(I)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "setEncodingBitrate: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "PLVideoEncodeSetting"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->mEncodingBitrateInBps:I

    return-object p0
.end method

.method public setEncodingBitrateMode(Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$BitrateMode;)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "setEncodingBitrateMode: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "PLVideoEncodeSetting"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->mBitrateMode:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$BitrateMode;

    return-object p0
.end method

.method public setEncodingFps(I)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "setEncodingFps: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "PLVideoEncodeSetting"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->mEncodingFps:I

    return-object p0
.end method

.method public setEncodingSizeLevel(Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$VIDEO_ENCODING_SIZE_LEVEL;)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "setEncodingSizeLevel: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "PLVideoEncodeSetting"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->mEncodingSizeLevel:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$VIDEO_ENCODING_SIZE_LEVEL;

    return-object p0
.end method

.method public setHWCodecEnabled(Z)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "setHWCodecEnabled: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "PLVideoEncodeSetting"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iput-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->mIsHWCodecEnabled:Z

    return-object p0
.end method

.method public setIFrameInterval(I)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "setIFrameInterval: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "PLVideoEncodeSetting"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->mIFrameInterval:I

    return-object p0
.end method

.method public setPreferredEncodingSize(II)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;
    .locals 3

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/u/g;->b(I)I

    move-result p1

    invoke-static {p2}, Lcom/qiniu/droid/shortvideo/u/g;->b(I)I

    move-result p2

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "setPreferredEncodingSize: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string/jumbo v2, "x"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "PLVideoEncodeSetting"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->mPreferredEncodingWidth:I

    iput p2, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->mPreferredEncodingHeight:I

    return-object p0
.end method

.method public setProfileMode(Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$ProfileMode;)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "setProfileMode: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "PLVideoEncodeSetting"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->mProfileMode:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$ProfileMode;

    return-object p0
.end method

.method public setRotationInMetadata(I)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "setRotationInMetadata: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "PLVideoEncodeSetting"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/u/k;->b(I)I

    move-result p1

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->mRotationInMetadata:I

    return-object p0
.end method

.method public toJSON()Lorg/json/JSONObject;
    .locals 3

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "preferredEncodingWidth"

    :try_start_0
    iget v2, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->mPreferredEncodingWidth:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v1, "preferredEncodingHeight"

    :try_start_1
    iget v2, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->mPreferredEncodingHeight:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    const-string v1, "encodingFps"

    :try_start_2
    iget v2, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->mEncodingFps:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_0

    const-string v1, "encodingBitrate"

    :try_start_3
    iget v2, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->mEncodingBitrateInBps:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_3
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_3} :catch_0

    const-string v1, "iFrameInterval"

    :try_start_4
    iget v2, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->mIFrameInterval:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_4
    .catch Lorg/json/JSONException; {:try_start_4 .. :try_end_4} :catch_0

    const-string v1, "bitrateMode"

    :try_start_5
    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->mBitrateMode:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$BitrateMode;

    invoke-virtual {v2}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_5
    .catch Lorg/json/JSONException; {:try_start_5 .. :try_end_5} :catch_0

    const-string v1, "encodingSizeLevel"

    :try_start_6
    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->mEncodingSizeLevel:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$VIDEO_ENCODING_SIZE_LEVEL;

    invoke-virtual {v2}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_6
    .catch Lorg/json/JSONException; {:try_start_6 .. :try_end_6} :catch_0

    const-string v1, "isHWCodecEnabled"

    :try_start_7
    iget-boolean v2, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->mIsHWCodecEnabled:Z

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    :try_end_7
    .catch Lorg/json/JSONException; {:try_start_7 .. :try_end_7} :catch_0

    return-object v0

    :catch_0
    const/4 v0, 0x0

    return-object v0
.end method
