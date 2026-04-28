.class public Lcom/bytedance/bae/router/device/KaraokeMediaHelper;
.super Ljava/lang/Object;
.source "KaraokeMediaHelper.java"


# instance fields
.field private final KARAOKE_APP_SUPPORT:Ljava/lang/String;

.field private final KARAOKE_ENABLE:Ljava/lang/String;

.field private final KARAOKE_EQ:Ljava/lang/String;

.field private final KARAOKE_KTVMODE:Ljava/lang/String;

.field private final KARAOKE_REVERB:Ljava/lang/String;

.field private final KARAOKE_SUPPORT:Ljava/lang/String;

.field private final KARAOKE_VOLUME:Ljava/lang/String;

.field private final VOLUME_MAX_APP:I

.field private final VOLUME_MIN_APP:I

.field private mAudioManager:Landroid/media/AudioManager;

.field private mContentResolver:Landroid/content/ContentResolver;

.field private mContext:Landroid/content/Context;

.field private mEnabled:I

.field private mEqMode:I

.field private mInitialized:Z

.field private mReverbMode:I

.field private mSp:Landroid/content/SharedPreferences;

.field private mVolume:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "audio_karaoke_enable"

    iput-object v0, p0, Lcom/bytedance/bae/router/device/KaraokeMediaHelper;->KARAOKE_ENABLE:Ljava/lang/String;

    const-string v0, "audio_karaoke_volume"

    iput-object v0, p0, Lcom/bytedance/bae/router/device/KaraokeMediaHelper;->KARAOKE_VOLUME:Ljava/lang/String;

    const-string v0, "audio_karaoke_EQ"

    iput-object v0, p0, Lcom/bytedance/bae/router/device/KaraokeMediaHelper;->KARAOKE_EQ:Ljava/lang/String;

    const-string v0, "audio_karaoke_Reverb"

    iput-object v0, p0, Lcom/bytedance/bae/router/device/KaraokeMediaHelper;->KARAOKE_REVERB:Ljava/lang/String;

    const-string v0, "audio_karaoke_support"

    iput-object v0, p0, Lcom/bytedance/bae/router/device/KaraokeMediaHelper;->KARAOKE_SUPPORT:Ljava/lang/String;

    const-string v0, "karaoke_app_support"

    iput-object v0, p0, Lcom/bytedance/bae/router/device/KaraokeMediaHelper;->KARAOKE_APP_SUPPORT:Ljava/lang/String;

    const-string v0, "audio_karaoke_ktvmode"

    iput-object v0, p0, Lcom/bytedance/bae/router/device/KaraokeMediaHelper;->KARAOKE_KTVMODE:Ljava/lang/String;

    const/16 v0, 0xf

    iput v0, p0, Lcom/bytedance/bae/router/device/KaraokeMediaHelper;->VOLUME_MAX_APP:I

    const/4 v0, 0x0

    iput v0, p0, Lcom/bytedance/bae/router/device/KaraokeMediaHelper;->VOLUME_MIN_APP:I

    iput-object p1, p0, Lcom/bytedance/bae/router/device/KaraokeMediaHelper;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/bae/router/device/KaraokeMediaHelper;->mContentResolver:Landroid/content/ContentResolver;

    iget-object p1, p0, Lcom/bytedance/bae/router/device/KaraokeMediaHelper;->mContext:Landroid/content/Context;

    const-string v1, "audio"

    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/media/AudioManager;

    iput-object p1, p0, Lcom/bytedance/bae/router/device/KaraokeMediaHelper;->mAudioManager:Landroid/media/AudioManager;

    iget-object p1, p0, Lcom/bytedance/bae/router/device/KaraokeMediaHelper;->mContext:Landroid/content/Context;

    const-string v1, "loopback_mode"

    invoke-virtual {p1, v1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/bae/router/device/KaraokeMediaHelper;->mSp:Landroid/content/SharedPreferences;

    iput-boolean v0, p0, Lcom/bytedance/bae/router/device/KaraokeMediaHelper;->mInitialized:Z

    return-void
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/bytedance/bae/router/device/KaraokeMediaHelper;
    .locals 1

    new-instance v0, Lcom/bytedance/bae/router/device/KaraokeMediaHelper;

    invoke-direct {v0, p0}, Lcom/bytedance/bae/router/device/KaraokeMediaHelper;-><init>(Landroid/content/Context;)V

    return-object v0
.end method


# virtual methods
.method public closeKTVDevice()V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/bae/router/device/KaraokeMediaHelper;->mAudioManager:Landroid/media/AudioManager;

    const-string v1, "audio_karaoke_ktvmode=disable"

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->setParameters(Ljava/lang/String;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/bae/router/device/KaraokeMediaHelper;->mInitialized:Z

    return-void
.end method

.method public getMicVolParam()I
    .locals 1

    iget v0, p0, Lcom/bytedance/bae/router/device/KaraokeMediaHelper;->mVolume:I

    return v0
.end method

.method public getPlayFeedbackParam()I
    .locals 1

    invoke-virtual {p0}, Lcom/bytedance/bae/router/device/KaraokeMediaHelper;->isEnable()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public isAppSupportKaraoke(Ljava/lang/String;)Z
    .locals 3

    iget-object v0, p0, Lcom/bytedance/bae/router/device/KaraokeMediaHelper;->mAudioManager:Landroid/media/AudioManager;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "karaoke_app_support:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/media/AudioManager;->getParameters(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "true"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    return p1
.end method

.method public isDeviceSupportKaraoke()Z
    .locals 2

    iget-object v0, p0, Lcom/bytedance/bae/router/device/KaraokeMediaHelper;->mAudioManager:Landroid/media/AudioManager;

    const-string v1, "audio_karaoke_support"

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->getParameters(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "true"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    return v0
.end method

.method public isEnable()Z
    .locals 2

    iget v0, p0, Lcom/bytedance/bae/router/device/KaraokeMediaHelper;->mEnabled:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public openKTVDevice()V
    .locals 3

    iget-boolean v0, p0, Lcom/bytedance/bae/router/device/KaraokeMediaHelper;->mInitialized:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/bytedance/bae/router/device/KaraokeMediaHelper;->mSp:Landroid/content/SharedPreferences;

    const-string v1, "audio_karaoke_volume"

    const/16 v2, 0x32

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/bytedance/bae/router/device/KaraokeMediaHelper;->mVolume:I

    iget-object v0, p0, Lcom/bytedance/bae/router/device/KaraokeMediaHelper;->mSp:Landroid/content/SharedPreferences;

    const-string v1, "audio_karaoke_EQ"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/bytedance/bae/router/device/KaraokeMediaHelper;->mEqMode:I

    iget-object v0, p0, Lcom/bytedance/bae/router/device/KaraokeMediaHelper;->mSp:Landroid/content/SharedPreferences;

    const-string v1, "audio_karaoke_Reverb"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/bytedance/bae/router/device/KaraokeMediaHelper;->mReverbMode:I

    iget-object v0, p0, Lcom/bytedance/bae/router/device/KaraokeMediaHelper;->mAudioManager:Landroid/media/AudioManager;

    const-string v1, "audio_karaoke_ktvmode=enable"

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->setParameters(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/bytedance/bae/router/device/KaraokeMediaHelper;->mAudioManager:Landroid/media/AudioManager;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "audio_karaoke_volume="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/bytedance/bae/router/device/KaraokeMediaHelper;->mVolume:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->setParameters(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/bytedance/bae/router/device/KaraokeMediaHelper;->mAudioManager:Landroid/media/AudioManager;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "audio_karaoke_EQ="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/bytedance/bae/router/device/KaraokeMediaHelper;->mEqMode:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->setParameters(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/bytedance/bae/router/device/KaraokeMediaHelper;->mAudioManager:Landroid/media/AudioManager;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "audio_karaoke_Reverb="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/bytedance/bae/router/device/KaraokeMediaHelper;->mReverbMode:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->setParameters(Ljava/lang/String;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/bae/router/device/KaraokeMediaHelper;->mInitialized:Z

    return-void
.end method

.method public setFeedbackEffect(I)V
    .locals 3

    if-lez p1, :cond_0

    const/4 v0, 0x3

    if-gt p1, v0, :cond_0

    iget v0, p0, Lcom/bytedance/bae/router/device/KaraokeMediaHelper;->mReverbMode:I

    if-eq v0, p1, :cond_0

    iget-object v0, p0, Lcom/bytedance/bae/router/device/KaraokeMediaHelper;->mAudioManager:Landroid/media/AudioManager;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "audio_karaoke_Reverb="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->setParameters(Ljava/lang/String;)V

    iput p1, p0, Lcom/bytedance/bae/router/device/KaraokeMediaHelper;->mReverbMode:I

    :cond_0
    return-void
.end method

.method public setMicVolParam(I)V
    .locals 3

    const/16 v0, 0xf

    if-le p1, v0, :cond_0

    const/16 p1, 0xf

    :cond_0
    if-gez p1, :cond_1

    const/4 p1, 0x0

    :cond_1
    iget v0, p0, Lcom/bytedance/bae/router/device/KaraokeMediaHelper;->mVolume:I

    if-eq v0, p1, :cond_2

    invoke-virtual {p0}, Lcom/bytedance/bae/router/device/KaraokeMediaHelper;->isEnable()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/bytedance/bae/router/device/KaraokeMediaHelper;->mAudioManager:Landroid/media/AudioManager;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "audio_karaoke_volume="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->setParameters(Ljava/lang/String;)V

    iput p1, p0, Lcom/bytedance/bae/router/device/KaraokeMediaHelper;->mVolume:I

    :cond_2
    return-void
.end method

.method public setPlayFeedbackParam(I)V
    .locals 3

    iget v0, p0, Lcom/bytedance/bae/router/device/KaraokeMediaHelper;->mEnabled:I

    if-ne v0, p1, :cond_0

    return-void

    :cond_0
    iput p1, p0, Lcom/bytedance/bae/router/device/KaraokeMediaHelper;->mEnabled:I

    iget-object v0, p0, Lcom/bytedance/bae/router/device/KaraokeMediaHelper;->mAudioManager:Landroid/media/AudioManager;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "audio_karaoke_enable="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/media/AudioManager;->setParameters(Ljava/lang/String;)V

    return-void
.end method
