.class public Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;
.super Ljava/lang/Object;
.source "PLMicrophoneSetting.java"


# static fields
.field private static final AUDIO_FORMAT:Ljava/lang/String; = "audioFormat"

.field private static final AUDIO_PTS_OPTIMIZE_ENABLE:Ljava/lang/String; = "audioPtsOptimizeEnabled"

.field private static final AUDIO_SOURCE:Ljava/lang/String; = "audioSource"

.field private static final BLUETOOTH_SCO_ENABLED:Ljava/lang/String; = "bluetoothSCOEnabled"

.field private static final CHANNEL_CONFIG:Ljava/lang/String; = "channelConfig"

.field private static final SAMPLE_RATE:Ljava/lang/String; = "sampleRate"

.field public static final TAG:Ljava/lang/String; = "PLMicrophoneSetting"


# instance fields
.field private mAudioFormat:I

.field private mAudioPtsOptimizeEnable:Z

.field private mAudioSource:I

.field private mBluetoothSCOEnabled:Z

.field private mChannelConfig:I

.field private mIsAECEnabled:Z

.field private mIsNSEnabled:Z

.field private mSampleRate:I


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;->mAudioSource:I

    const v1, 0xac44

    iput v1, p0, Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;->mSampleRate:I

    const/16 v1, 0x10

    iput v1, p0, Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;->mChannelConfig:I

    const/4 v1, 0x2

    iput v1, p0, Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;->mAudioFormat:I

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;->mBluetoothSCOEnabled:Z

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;->mAudioPtsOptimizeEnable:Z

    iput-boolean v1, p0, Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;->mIsNSEnabled:Z

    iput-boolean v1, p0, Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;->mIsAECEnabled:Z

    return-void
.end method

.method public static fromJSON(Lorg/json/JSONObject;)Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;
    .locals 4

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;

    invoke-direct {v0}, Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;-><init>()V

    const-string v1, "audioSource"

    const/4 v2, 0x1

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;->setAudioSource(I)Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;

    const-string/jumbo v1, "sampleRate"

    const v3, 0xac44

    invoke-virtual {p0, v1, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;->setSampleRate(I)Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;

    const-string v1, "channelConfig"

    const/16 v3, 0x10

    invoke-virtual {p0, v1, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;->setChannelConfig(I)Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;

    const-string v1, "audioFormat"

    const/4 v3, 0x2

    invoke-virtual {p0, v1, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;->setAudioFormat(I)Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;

    const-string v1, "bluetoothSCOEnabled"

    const/4 v3, 0x0

    invoke-virtual {p0, v1, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;->setBluetoothSCOEnabled(Z)Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;

    const-string v1, "audioPtsOptimizeEnabled"

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p0

    invoke-virtual {v0, p0}, Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;->setPtsOptimizeEnabled(Z)Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;

    return-object v0
.end method


# virtual methods
.method public getAudioFormat()I
    .locals 1

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;->mAudioFormat:I

    return v0
.end method

.method public getAudioSource()I
    .locals 1

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;->mAudioSource:I

    return v0
.end method

.method public getChannelConfig()I
    .locals 1

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;->mChannelConfig:I

    return v0
.end method

.method public getSampleRate()I
    .locals 1

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;->mSampleRate:I

    return v0
.end method

.method public isAECEnabled()Z
    .locals 1

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;->mIsAECEnabled:Z

    return v0
.end method

.method public isAudioPtsOptimizeEnabled()Z
    .locals 1

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;->mAudioPtsOptimizeEnable:Z

    return v0
.end method

.method public isBluetoothSCOEnabled()Z
    .locals 1

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;->mBluetoothSCOEnabled:Z

    return v0
.end method

.method public isNSEnabled()Z
    .locals 1

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;->mIsNSEnabled:Z

    return v0
.end method

.method public setAECEnabled(Z)Z
    .locals 4

    invoke-static {}, Landroid/media/audiofx/AcousticEchoCanceler;->isAvailable()Z

    move-result v0

    const-string v1, "PLMicrophoneSetting"

    if-eqz v0, :cond_0

    iput-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;->mIsAECEnabled:Z

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->i:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "setAECEnabled "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1

    :cond_0
    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->i:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v0, "failed to setAECEnabled, AcousticEchoCanceler not available !"

    invoke-virtual {p1, v1, v0}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    return p1
.end method

.method public setAudioFormat(I)Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;
    .locals 0

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;->mAudioFormat:I

    return-object p0
.end method

.method public setAudioSource(I)Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;
    .locals 0

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;->mAudioSource:I

    return-object p0
.end method

.method public setBluetoothSCOEnabled(Z)Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;
    .locals 0

    iput-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;->mBluetoothSCOEnabled:Z

    return-object p0
.end method

.method public setChannelConfig(I)Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;
    .locals 0

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;->mChannelConfig:I

    return-object p0
.end method

.method public setNSEnabled(Z)Z
    .locals 4

    invoke-static {}, Landroid/media/audiofx/NoiseSuppressor;->isAvailable()Z

    move-result v0

    const-string v1, "PLMicrophoneSetting"

    if-eqz v0, :cond_0

    iput-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;->mIsNSEnabled:Z

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->i:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "setNSEnabled "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1

    :cond_0
    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->i:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v0, "failed to setNSEnabled, NoiseSuppressor not available !"

    invoke-virtual {p1, v1, v0}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    return p1
.end method

.method public setPtsOptimizeEnabled(Z)Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;
    .locals 0

    iput-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;->mAudioPtsOptimizeEnable:Z

    return-object p0
.end method

.method public setSampleRate(I)Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;
    .locals 0

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;->mSampleRate:I

    return-object p0
.end method

.method public toJSON()Lorg/json/JSONObject;
    .locals 3

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "audioSource"

    :try_start_0
    iget v2, p0, Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;->mAudioSource:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    const-string/jumbo v1, "sampleRate"

    :try_start_1
    iget v2, p0, Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;->mSampleRate:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    const-string v1, "channelConfig"

    :try_start_2
    iget v2, p0, Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;->mChannelConfig:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_0

    const-string v1, "audioFormat"

    :try_start_3
    iget v2, p0, Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;->mAudioFormat:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_3
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_3} :catch_0

    const-string v1, "bluetoothSCOEnabled"

    :try_start_4
    iget-boolean v2, p0, Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;->mBluetoothSCOEnabled:Z

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    :try_end_4
    .catch Lorg/json/JSONException; {:try_start_4 .. :try_end_4} :catch_0

    const-string v1, "audioPtsOptimizeEnabled"

    :try_start_5
    iget-boolean v2, p0, Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;->mAudioPtsOptimizeEnable:Z

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    :try_end_5
    .catch Lorg/json/JSONException; {:try_start_5 .. :try_end_5} :catch_0

    return-object v0

    :catch_0
    const/4 v0, 0x0

    return-object v0
.end method
