.class public Lcom/ss/bytertc/engine/RTCAudioDumpSampleConfig;
.super Ljava/lang/Object;
.source "RTCAudioDumpSampleConfig.java"


# instance fields
.field public aec_far_in_enable:Z

.field public aec_far_in_ref_enable:Z

.field public aec_near_in_enable:Z

.field public aec_out_enable:Z

.field public agc_out_enable:Z

.field public ainr_out_enable:Z

.field public audio_share_in_enable:Z

.field public audio_share_out_enable:Z

.field public audio_share_win_ref_enable:Z

.field public decoder_out_enable:Z

.field public external_audio_in_enable:Z

.field public mix_out_enable:Z

.field public ns_out_enable:Z

.field public pitchfilter_out_enable:Z

.field public send2encoder_enable:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/RTCAudioDumpSampleConfig;->aec_near_in_enable:Z

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/RTCAudioDumpSampleConfig;->aec_far_in_enable:Z

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/RTCAudioDumpSampleConfig;->aec_far_in_ref_enable:Z

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/RTCAudioDumpSampleConfig;->aec_out_enable:Z

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/RTCAudioDumpSampleConfig;->agc_out_enable:Z

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/RTCAudioDumpSampleConfig;->ns_out_enable:Z

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/RTCAudioDumpSampleConfig;->ainr_out_enable:Z

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/RTCAudioDumpSampleConfig;->mix_out_enable:Z

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/RTCAudioDumpSampleConfig;->send2encoder_enable:Z

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/RTCAudioDumpSampleConfig;->audio_share_in_enable:Z

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/RTCAudioDumpSampleConfig;->audio_share_win_ref_enable:Z

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/RTCAudioDumpSampleConfig;->audio_share_out_enable:Z

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/RTCAudioDumpSampleConfig;->external_audio_in_enable:Z

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/RTCAudioDumpSampleConfig;->pitchfilter_out_enable:Z

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/RTCAudioDumpSampleConfig;->decoder_out_enable:Z

    invoke-direct {p0}, Lcom/ss/bytertc/engine/RTCAudioDumpSampleConfig;->reset()V

    return-void
.end method

.method private reset()V
    .locals 1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/RTCAudioDumpSampleConfig;->aec_near_in_enable:Z

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/RTCAudioDumpSampleConfig;->aec_far_in_enable:Z

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/RTCAudioDumpSampleConfig;->aec_far_in_ref_enable:Z

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/RTCAudioDumpSampleConfig;->aec_out_enable:Z

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/RTCAudioDumpSampleConfig;->agc_out_enable:Z

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/RTCAudioDumpSampleConfig;->ns_out_enable:Z

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/RTCAudioDumpSampleConfig;->ainr_out_enable:Z

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/RTCAudioDumpSampleConfig;->mix_out_enable:Z

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/RTCAudioDumpSampleConfig;->send2encoder_enable:Z

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/RTCAudioDumpSampleConfig;->audio_share_in_enable:Z

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/RTCAudioDumpSampleConfig;->audio_share_win_ref_enable:Z

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/RTCAudioDumpSampleConfig;->audio_share_out_enable:Z

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/RTCAudioDumpSampleConfig;->external_audio_in_enable:Z

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/RTCAudioDumpSampleConfig;->pitchfilter_out_enable:Z

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/RTCAudioDumpSampleConfig;->decoder_out_enable:Z

    return-void
.end method


# virtual methods
.method public AllMode()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/RTCAudioDumpSampleConfig;->aec_near_in_enable:Z

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/RTCAudioDumpSampleConfig;->aec_far_in_enable:Z

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/RTCAudioDumpSampleConfig;->aec_far_in_ref_enable:Z

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/RTCAudioDumpSampleConfig;->aec_out_enable:Z

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/RTCAudioDumpSampleConfig;->agc_out_enable:Z

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/RTCAudioDumpSampleConfig;->ns_out_enable:Z

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/RTCAudioDumpSampleConfig;->ainr_out_enable:Z

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/RTCAudioDumpSampleConfig;->mix_out_enable:Z

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/RTCAudioDumpSampleConfig;->send2encoder_enable:Z

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/RTCAudioDumpSampleConfig;->audio_share_in_enable:Z

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/RTCAudioDumpSampleConfig;->audio_share_win_ref_enable:Z

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/RTCAudioDumpSampleConfig;->audio_share_out_enable:Z

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/RTCAudioDumpSampleConfig;->external_audio_in_enable:Z

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/RTCAudioDumpSampleConfig;->pitchfilter_out_enable:Z

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/RTCAudioDumpSampleConfig;->decoder_out_enable:Z

    return-void
.end method

.method public NormalMode()V
    .locals 1

    invoke-direct {p0}, Lcom/ss/bytertc/engine/RTCAudioDumpSampleConfig;->reset()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/RTCAudioDumpSampleConfig;->aec_near_in_enable:Z

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/RTCAudioDumpSampleConfig;->aec_far_in_ref_enable:Z

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/RTCAudioDumpSampleConfig;->mix_out_enable:Z

    return-void
.end method

.method public getAecFarIn()Z
    .locals 1

    iget-boolean v0, p0, Lcom/ss/bytertc/engine/RTCAudioDumpSampleConfig;->aec_far_in_enable:Z

    return v0
.end method

.method public getAecFarInRef()Z
    .locals 1

    iget-boolean v0, p0, Lcom/ss/bytertc/engine/RTCAudioDumpSampleConfig;->aec_far_in_ref_enable:Z

    return v0
.end method

.method public getAecNearIn()Z
    .locals 1

    iget-boolean v0, p0, Lcom/ss/bytertc/engine/RTCAudioDumpSampleConfig;->aec_near_in_enable:Z

    return v0
.end method

.method public getAecOut()Z
    .locals 1

    iget-boolean v0, p0, Lcom/ss/bytertc/engine/RTCAudioDumpSampleConfig;->aec_out_enable:Z

    return v0
.end method

.method public getAgcOut()Z
    .locals 1

    iget-boolean v0, p0, Lcom/ss/bytertc/engine/RTCAudioDumpSampleConfig;->agc_out_enable:Z

    return v0
.end method

.method public getAinrOut()Z
    .locals 1

    iget-boolean v0, p0, Lcom/ss/bytertc/engine/RTCAudioDumpSampleConfig;->ainr_out_enable:Z

    return v0
.end method

.method public getAudioShareIn()Z
    .locals 1

    iget-boolean v0, p0, Lcom/ss/bytertc/engine/RTCAudioDumpSampleConfig;->audio_share_in_enable:Z

    return v0
.end method

.method public getAudioShareOut()Z
    .locals 1

    iget-boolean v0, p0, Lcom/ss/bytertc/engine/RTCAudioDumpSampleConfig;->audio_share_out_enable:Z

    return v0
.end method

.method public getAudioShareWinRef()Z
    .locals 1

    iget-boolean v0, p0, Lcom/ss/bytertc/engine/RTCAudioDumpSampleConfig;->audio_share_win_ref_enable:Z

    return v0
.end method

.method public getDecodeOut()Z
    .locals 1

    iget-boolean v0, p0, Lcom/ss/bytertc/engine/RTCAudioDumpSampleConfig;->decoder_out_enable:Z

    return v0
.end method

.method public getExternalAudioIn()Z
    .locals 1

    iget-boolean v0, p0, Lcom/ss/bytertc/engine/RTCAudioDumpSampleConfig;->external_audio_in_enable:Z

    return v0
.end method

.method public getMixOut()Z
    .locals 1

    iget-boolean v0, p0, Lcom/ss/bytertc/engine/RTCAudioDumpSampleConfig;->mix_out_enable:Z

    return v0
.end method

.method public getNsOut()Z
    .locals 1

    iget-boolean v0, p0, Lcom/ss/bytertc/engine/RTCAudioDumpSampleConfig;->ns_out_enable:Z

    return v0
.end method

.method public getPitchFilterOut()Z
    .locals 1

    iget-boolean v0, p0, Lcom/ss/bytertc/engine/RTCAudioDumpSampleConfig;->pitchfilter_out_enable:Z

    return v0
.end method

.method public getSend2encoder()Z
    .locals 1

    iget-boolean v0, p0, Lcom/ss/bytertc/engine/RTCAudioDumpSampleConfig;->send2encoder_enable:Z

    return v0
.end method
