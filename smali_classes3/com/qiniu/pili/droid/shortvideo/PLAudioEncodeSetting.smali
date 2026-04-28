.class public Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;
.super Ljava/lang/Object;
.source "PLAudioEncodeSetting.java"


# static fields
.field private static final BITRATE:Ljava/lang/String; = "bitrate"

.field private static final CHANNELS:Ljava/lang/String; = "channels"

.field private static final IS_HW_CODEC_ENABLED:Ljava/lang/String; = "isHWCodecEnabled"

.field private static final SAMPLE_RATE:Ljava/lang/String; = "sampleRate"

.field public static final TAG:Ljava/lang/String; = "PLAudioEncodeSetting"


# instance fields
.field private mBitrate:I

.field private mChannels:I

.field private mIsHWCodecEnabled:Z

.field private mSamplerate:I


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const v0, 0xac44

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;->mSamplerate:I

    const/4 v1, 0x1

    iput v1, p0, Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;->mChannels:I

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;->mBitrate:I

    iput-boolean v1, p0, Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;->mIsHWCodecEnabled:Z

    return-void
.end method

.method public static fromJSON(Lorg/json/JSONObject;)Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;
    .locals 4

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;

    invoke-direct {v0}, Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;-><init>()V

    const-string/jumbo v1, "sampleRate"

    const v2, 0xac44

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;->setSampleRate(I)Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;

    const-string v1, "channels"

    const/4 v3, 0x1

    invoke-virtual {p0, v1, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;->setChannels(I)Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;

    const-string v1, "bitrate"

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;->setBitrate(I)Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;

    const-string v1, "isHWCodecEnabled"

    invoke-virtual {p0, v1, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p0

    invoke-virtual {v0, p0}, Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;->setHWCodecEnabled(Z)Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;

    return-object v0
.end method


# virtual methods
.method public getBitrate()I
    .locals 1

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;->mBitrate:I

    return v0
.end method

.method public getChannels()I
    .locals 1

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;->mChannels:I

    return v0
.end method

.method public getSamplerate()I
    .locals 1

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;->mSamplerate:I

    return v0
.end method

.method public isHWCodecEnabled()Z
    .locals 1

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;->mIsHWCodecEnabled:Z

    return v0
.end method

.method public setBitrate(I)Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "setBitrate: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "PLAudioEncodeSetting"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;->mBitrate:I

    return-object p0
.end method

.method public setChannels(I)Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "setChannels: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "PLAudioEncodeSetting"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;->mChannels:I

    return-object p0
.end method

.method public setHWCodecEnabled(Z)Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "setIFrameInterval: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "PLAudioEncodeSetting"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iput-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;->mIsHWCodecEnabled:Z

    return-object p0
.end method

.method public setSampleRate(I)Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "setSampleRate: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "PLAudioEncodeSetting"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;->mSamplerate:I

    return-object p0
.end method

.method public toJSON()Lorg/json/JSONObject;
    .locals 3

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string/jumbo v1, "sampleRate"

    :try_start_0
    iget v2, p0, Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;->mSamplerate:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v1, "channels"

    :try_start_1
    iget v2, p0, Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;->mChannels:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    const-string v1, "bitrate"

    :try_start_2
    iget v2, p0, Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;->mBitrate:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_0

    const-string v1, "isHWCodecEnabled"

    :try_start_3
    iget-boolean v2, p0, Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;->mIsHWCodecEnabled:Z

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    :try_end_3
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_3} :catch_0

    return-object v0

    :catch_0
    const/4 v0, 0x0

    return-object v0
.end method
