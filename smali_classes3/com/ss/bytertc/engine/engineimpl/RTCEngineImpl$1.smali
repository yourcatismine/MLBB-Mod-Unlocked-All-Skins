.class synthetic Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$1;
.super Ljava/lang/Object;
.source "RTCEngineImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$com$ss$bytertc$engine$RTCEngine$AudioScenarioType:[I

.field static final synthetic $SwitchMap$com$ss$bytertc$engine$RTCEngine$ChannelProfile:[I

.field static final synthetic $SwitchMap$com$ss$bytertc$engine$RTCEngine$ClientRole:[I

.field static final synthetic $SwitchMap$com$ss$bytertc$engine$RTCEngine$Env:[I

.field static final synthetic $SwitchMap$com$ss$bytertc$engine$RTCEngine$PauseResumeControlMediaType:[I

.field static final synthetic $SwitchMap$com$ss$bytertc$engine$RTCEngine$SubscribeMediaType:[I

.field static final synthetic $SwitchMap$com$ss$bytertc$engine$RTCEngine$VoiceChangerType:[I

.field static final synthetic $SwitchMap$com$ss$bytertc$engine$RTCEngine$VoiceReverbType:[I


# direct methods
.method static constructor <clinit>()V
    .locals 8

    invoke-static {}, Lcom/ss/bytertc/engine/RTCEngine$SubscribeMediaType;->values()[Lcom/ss/bytertc/engine/RTCEngine$SubscribeMediaType;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$1;->$SwitchMap$com$ss$bytertc$engine$RTCEngine$SubscribeMediaType:[I

    const/4 v1, 0x1

    :try_start_0
    sget-object v2, Lcom/ss/bytertc/engine/RTCEngine$SubscribeMediaType;->RTC_SUBSCRIBE_MEDIA_TYPE_NONE:Lcom/ss/bytertc/engine/RTCEngine$SubscribeMediaType;

    invoke-virtual {v2}, Lcom/ss/bytertc/engine/RTCEngine$SubscribeMediaType;->ordinal()I

    move-result v2

    aput v1, v0, v2
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const/4 v0, 0x2

    :try_start_1
    sget-object v2, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$1;->$SwitchMap$com$ss$bytertc$engine$RTCEngine$SubscribeMediaType:[I

    sget-object v3, Lcom/ss/bytertc/engine/RTCEngine$SubscribeMediaType;->RTC_SUBSCRIBE_MEDIA_TYPE_AUDIO_ONLY:Lcom/ss/bytertc/engine/RTCEngine$SubscribeMediaType;

    invoke-virtual {v3}, Lcom/ss/bytertc/engine/RTCEngine$SubscribeMediaType;->ordinal()I

    move-result v3

    aput v0, v2, v3
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    const/4 v2, 0x3

    :try_start_2
    sget-object v3, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$1;->$SwitchMap$com$ss$bytertc$engine$RTCEngine$SubscribeMediaType:[I

    sget-object v4, Lcom/ss/bytertc/engine/RTCEngine$SubscribeMediaType;->RTC_SUBSCRIBE_MEDIA_TYPE_VIDEO_ONLY:Lcom/ss/bytertc/engine/RTCEngine$SubscribeMediaType;

    invoke-virtual {v4}, Lcom/ss/bytertc/engine/RTCEngine$SubscribeMediaType;->ordinal()I

    move-result v4

    aput v2, v3, v4
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    const/4 v3, 0x4

    :try_start_3
    sget-object v4, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$1;->$SwitchMap$com$ss$bytertc$engine$RTCEngine$SubscribeMediaType:[I

    sget-object v5, Lcom/ss/bytertc/engine/RTCEngine$SubscribeMediaType;->RTC_SUBSCRIBE_MEDIA_TYPE_AUDIO_AND_VIDEO:Lcom/ss/bytertc/engine/RTCEngine$SubscribeMediaType;

    invoke-virtual {v5}, Lcom/ss/bytertc/engine/RTCEngine$SubscribeMediaType;->ordinal()I

    move-result v5

    aput v3, v4, v5
    :try_end_3
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3 .. :try_end_3} :catch_3

    :catch_3
    invoke-static {}, Lcom/ss/bytertc/engine/RTCEngine$PauseResumeControlMediaType;->values()[Lcom/ss/bytertc/engine/RTCEngine$PauseResumeControlMediaType;

    move-result-object v4

    array-length v4, v4

    new-array v4, v4, [I

    sput-object v4, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$1;->$SwitchMap$com$ss$bytertc$engine$RTCEngine$PauseResumeControlMediaType:[I

    :try_start_4
    sget-object v5, Lcom/ss/bytertc/engine/RTCEngine$PauseResumeControlMediaType;->RTC_PAUSE_RESUME_CONTROL_AUDIO:Lcom/ss/bytertc/engine/RTCEngine$PauseResumeControlMediaType;

    invoke-virtual {v5}, Lcom/ss/bytertc/engine/RTCEngine$PauseResumeControlMediaType;->ordinal()I

    move-result v5

    aput v1, v4, v5
    :try_end_4
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4 .. :try_end_4} :catch_4

    :catch_4
    :try_start_5
    sget-object v4, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$1;->$SwitchMap$com$ss$bytertc$engine$RTCEngine$PauseResumeControlMediaType:[I

    sget-object v5, Lcom/ss/bytertc/engine/RTCEngine$PauseResumeControlMediaType;->RTC_PAUSE_RESUME_CONTROL_VIDEO:Lcom/ss/bytertc/engine/RTCEngine$PauseResumeControlMediaType;

    invoke-virtual {v5}, Lcom/ss/bytertc/engine/RTCEngine$PauseResumeControlMediaType;->ordinal()I

    move-result v5

    aput v0, v4, v5
    :try_end_5
    .catch Ljava/lang/NoSuchFieldError; {:try_start_5 .. :try_end_5} :catch_5

    :catch_5
    :try_start_6
    sget-object v4, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$1;->$SwitchMap$com$ss$bytertc$engine$RTCEngine$PauseResumeControlMediaType:[I

    sget-object v5, Lcom/ss/bytertc/engine/RTCEngine$PauseResumeControlMediaType;->RTC_PAUSE_RESUME_CONTROL_AUDIO_AND_VIDEO:Lcom/ss/bytertc/engine/RTCEngine$PauseResumeControlMediaType;

    invoke-virtual {v5}, Lcom/ss/bytertc/engine/RTCEngine$PauseResumeControlMediaType;->ordinal()I

    move-result v5

    aput v2, v4, v5
    :try_end_6
    .catch Ljava/lang/NoSuchFieldError; {:try_start_6 .. :try_end_6} :catch_6

    :catch_6
    invoke-static {}, Lcom/ss/bytertc/engine/RTCEngine$ChannelProfile;->values()[Lcom/ss/bytertc/engine/RTCEngine$ChannelProfile;

    move-result-object v4

    array-length v4, v4

    new-array v4, v4, [I

    sput-object v4, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$1;->$SwitchMap$com$ss$bytertc$engine$RTCEngine$ChannelProfile:[I

    :try_start_7
    sget-object v5, Lcom/ss/bytertc/engine/RTCEngine$ChannelProfile;->CHANNEL_PROFILE_GAME:Lcom/ss/bytertc/engine/RTCEngine$ChannelProfile;

    invoke-virtual {v5}, Lcom/ss/bytertc/engine/RTCEngine$ChannelProfile;->ordinal()I

    move-result v5

    aput v1, v4, v5
    :try_end_7
    .catch Ljava/lang/NoSuchFieldError; {:try_start_7 .. :try_end_7} :catch_7

    :catch_7
    :try_start_8
    sget-object v4, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$1;->$SwitchMap$com$ss$bytertc$engine$RTCEngine$ChannelProfile:[I

    sget-object v5, Lcom/ss/bytertc/engine/RTCEngine$ChannelProfile;->CHANNEL_PROFILE_CLOUD_GAME:Lcom/ss/bytertc/engine/RTCEngine$ChannelProfile;

    invoke-virtual {v5}, Lcom/ss/bytertc/engine/RTCEngine$ChannelProfile;->ordinal()I

    move-result v5

    aput v0, v4, v5
    :try_end_8
    .catch Ljava/lang/NoSuchFieldError; {:try_start_8 .. :try_end_8} :catch_8

    :catch_8
    :try_start_9
    sget-object v4, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$1;->$SwitchMap$com$ss$bytertc$engine$RTCEngine$ChannelProfile:[I

    sget-object v5, Lcom/ss/bytertc/engine/RTCEngine$ChannelProfile;->CHANNEL_PROFILE_COMMUNICATION:Lcom/ss/bytertc/engine/RTCEngine$ChannelProfile;

    invoke-virtual {v5}, Lcom/ss/bytertc/engine/RTCEngine$ChannelProfile;->ordinal()I

    move-result v5

    aput v2, v4, v5
    :try_end_9
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_9} :catch_9

    :catch_9
    :try_start_a
    sget-object v4, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$1;->$SwitchMap$com$ss$bytertc$engine$RTCEngine$ChannelProfile:[I

    sget-object v5, Lcom/ss/bytertc/engine/RTCEngine$ChannelProfile;->CHANNEL_PROFILE_LIVE_BROADCASTING:Lcom/ss/bytertc/engine/RTCEngine$ChannelProfile;

    invoke-virtual {v5}, Lcom/ss/bytertc/engine/RTCEngine$ChannelProfile;->ordinal()I

    move-result v5

    aput v3, v4, v5
    :try_end_a
    .catch Ljava/lang/NoSuchFieldError; {:try_start_a .. :try_end_a} :catch_a

    :catch_a
    const/4 v4, 0x5

    :try_start_b
    sget-object v5, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$1;->$SwitchMap$com$ss$bytertc$engine$RTCEngine$ChannelProfile:[I

    sget-object v6, Lcom/ss/bytertc/engine/RTCEngine$ChannelProfile;->CHANNEL_PROFILE_LOW_LATENCY:Lcom/ss/bytertc/engine/RTCEngine$ChannelProfile;

    invoke-virtual {v6}, Lcom/ss/bytertc/engine/RTCEngine$ChannelProfile;->ordinal()I

    move-result v6

    aput v4, v5, v6
    :try_end_b
    .catch Ljava/lang/NoSuchFieldError; {:try_start_b .. :try_end_b} :catch_b

    :catch_b
    invoke-static {}, Lcom/ss/bytertc/engine/RTCEngine$ClientRole;->values()[Lcom/ss/bytertc/engine/RTCEngine$ClientRole;

    move-result-object v5

    array-length v5, v5

    new-array v5, v5, [I

    sput-object v5, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$1;->$SwitchMap$com$ss$bytertc$engine$RTCEngine$ClientRole:[I

    :try_start_c
    sget-object v6, Lcom/ss/bytertc/engine/RTCEngine$ClientRole;->CLIENT_ROLE_BROADCASTER:Lcom/ss/bytertc/engine/RTCEngine$ClientRole;

    invoke-virtual {v6}, Lcom/ss/bytertc/engine/RTCEngine$ClientRole;->ordinal()I

    move-result v6

    aput v1, v5, v6
    :try_end_c
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_c} :catch_c

    :catch_c
    :try_start_d
    sget-object v5, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$1;->$SwitchMap$com$ss$bytertc$engine$RTCEngine$ClientRole:[I

    sget-object v6, Lcom/ss/bytertc/engine/RTCEngine$ClientRole;->CLIENT_ROLE_SILENT_AUDIENCE:Lcom/ss/bytertc/engine/RTCEngine$ClientRole;

    invoke-virtual {v6}, Lcom/ss/bytertc/engine/RTCEngine$ClientRole;->ordinal()I

    move-result v6

    aput v0, v5, v6
    :try_end_d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_d .. :try_end_d} :catch_d

    :catch_d
    invoke-static {}, Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;->values()[Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;

    move-result-object v5

    array-length v5, v5

    new-array v5, v5, [I

    sput-object v5, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$1;->$SwitchMap$com$ss$bytertc$engine$RTCEngine$VoiceReverbType:[I

    :try_start_e
    sget-object v6, Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;->VOICE_REVERB_ORIGINAL:Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;

    invoke-virtual {v6}, Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;->ordinal()I

    move-result v6

    aput v1, v5, v6
    :try_end_e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_e .. :try_end_e} :catch_e

    :catch_e
    :try_start_f
    sget-object v5, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$1;->$SwitchMap$com$ss$bytertc$engine$RTCEngine$VoiceReverbType:[I

    sget-object v6, Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;->VOICE_REVERB_ECHO:Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;

    invoke-virtual {v6}, Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;->ordinal()I

    move-result v6

    aput v0, v5, v6
    :try_end_f
    .catch Ljava/lang/NoSuchFieldError; {:try_start_f .. :try_end_f} :catch_f

    :catch_f
    :try_start_10
    sget-object v5, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$1;->$SwitchMap$com$ss$bytertc$engine$RTCEngine$VoiceReverbType:[I

    sget-object v6, Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;->VOICE_REVERB_CONCERT:Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;

    invoke-virtual {v6}, Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;->ordinal()I

    move-result v6

    aput v2, v5, v6
    :try_end_10
    .catch Ljava/lang/NoSuchFieldError; {:try_start_10 .. :try_end_10} :catch_10

    :catch_10
    :try_start_11
    sget-object v5, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$1;->$SwitchMap$com$ss$bytertc$engine$RTCEngine$VoiceReverbType:[I

    sget-object v6, Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;->VOICE_REVERB_ETHEREAL:Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;

    invoke-virtual {v6}, Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;->ordinal()I

    move-result v6

    aput v3, v5, v6
    :try_end_11
    .catch Ljava/lang/NoSuchFieldError; {:try_start_11 .. :try_end_11} :catch_11

    :catch_11
    :try_start_12
    sget-object v5, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$1;->$SwitchMap$com$ss$bytertc$engine$RTCEngine$VoiceReverbType:[I

    sget-object v6, Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;->VOICE_REVERB_KTV:Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;

    invoke-virtual {v6}, Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;->ordinal()I

    move-result v6

    aput v4, v5, v6
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_12} :catch_12

    :catch_12
    const/4 v5, 0x6

    :try_start_13
    sget-object v6, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$1;->$SwitchMap$com$ss$bytertc$engine$RTCEngine$VoiceReverbType:[I

    sget-object v7, Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;->VOICE_REVERB_STUDIO:Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;

    invoke-virtual {v7}, Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;->ordinal()I

    move-result v7

    aput v5, v6, v7
    :try_end_13
    .catch Ljava/lang/NoSuchFieldError; {:try_start_13 .. :try_end_13} :catch_13

    :catch_13
    invoke-static {}, Lcom/ss/bytertc/engine/RTCEngine$VoiceChangerType;->values()[Lcom/ss/bytertc/engine/RTCEngine$VoiceChangerType;

    move-result-object v6

    array-length v6, v6

    new-array v6, v6, [I

    sput-object v6, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$1;->$SwitchMap$com$ss$bytertc$engine$RTCEngine$VoiceChangerType:[I

    :try_start_14
    sget-object v7, Lcom/ss/bytertc/engine/RTCEngine$VoiceChangerType;->VOICE_CHANGER_ORIGINAL:Lcom/ss/bytertc/engine/RTCEngine$VoiceChangerType;

    invoke-virtual {v7}, Lcom/ss/bytertc/engine/RTCEngine$VoiceChangerType;->ordinal()I

    move-result v7

    aput v1, v6, v7
    :try_end_14
    .catch Ljava/lang/NoSuchFieldError; {:try_start_14 .. :try_end_14} :catch_14

    :catch_14
    :try_start_15
    sget-object v6, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$1;->$SwitchMap$com$ss$bytertc$engine$RTCEngine$VoiceChangerType:[I

    sget-object v7, Lcom/ss/bytertc/engine/RTCEngine$VoiceChangerType;->VOICE_CHANGER_GIANT:Lcom/ss/bytertc/engine/RTCEngine$VoiceChangerType;

    invoke-virtual {v7}, Lcom/ss/bytertc/engine/RTCEngine$VoiceChangerType;->ordinal()I

    move-result v7

    aput v0, v6, v7
    :try_end_15
    .catch Ljava/lang/NoSuchFieldError; {:try_start_15 .. :try_end_15} :catch_15

    :catch_15
    :try_start_16
    sget-object v6, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$1;->$SwitchMap$com$ss$bytertc$engine$RTCEngine$VoiceChangerType:[I

    sget-object v7, Lcom/ss/bytertc/engine/RTCEngine$VoiceChangerType;->VOICE_CHANGER_CHIPMUNK:Lcom/ss/bytertc/engine/RTCEngine$VoiceChangerType;

    invoke-virtual {v7}, Lcom/ss/bytertc/engine/RTCEngine$VoiceChangerType;->ordinal()I

    move-result v7

    aput v2, v6, v7
    :try_end_16
    .catch Ljava/lang/NoSuchFieldError; {:try_start_16 .. :try_end_16} :catch_16

    :catch_16
    :try_start_17
    sget-object v6, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$1;->$SwitchMap$com$ss$bytertc$engine$RTCEngine$VoiceChangerType:[I

    sget-object v7, Lcom/ss/bytertc/engine/RTCEngine$VoiceChangerType;->VOICE_CHANGER_MINIONST:Lcom/ss/bytertc/engine/RTCEngine$VoiceChangerType;

    invoke-virtual {v7}, Lcom/ss/bytertc/engine/RTCEngine$VoiceChangerType;->ordinal()I

    move-result v7

    aput v3, v6, v7
    :try_end_17
    .catch Ljava/lang/NoSuchFieldError; {:try_start_17 .. :try_end_17} :catch_17

    :catch_17
    :try_start_18
    sget-object v6, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$1;->$SwitchMap$com$ss$bytertc$engine$RTCEngine$VoiceChangerType:[I

    sget-object v7, Lcom/ss/bytertc/engine/RTCEngine$VoiceChangerType;->VOICE_CHANGER_VIBRATO:Lcom/ss/bytertc/engine/RTCEngine$VoiceChangerType;

    invoke-virtual {v7}, Lcom/ss/bytertc/engine/RTCEngine$VoiceChangerType;->ordinal()I

    move-result v7

    aput v4, v6, v7
    :try_end_18
    .catch Ljava/lang/NoSuchFieldError; {:try_start_18 .. :try_end_18} :catch_18

    :catch_18
    :try_start_19
    sget-object v6, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$1;->$SwitchMap$com$ss$bytertc$engine$RTCEngine$VoiceChangerType:[I

    sget-object v7, Lcom/ss/bytertc/engine/RTCEngine$VoiceChangerType;->VOICE_CHANGER_ROBOT:Lcom/ss/bytertc/engine/RTCEngine$VoiceChangerType;

    invoke-virtual {v7}, Lcom/ss/bytertc/engine/RTCEngine$VoiceChangerType;->ordinal()I

    move-result v7

    aput v5, v6, v7
    :try_end_19
    .catch Ljava/lang/NoSuchFieldError; {:try_start_19 .. :try_end_19} :catch_19

    :catch_19
    invoke-static {}, Lcom/ss/bytertc/engine/RTCEngine$AudioScenarioType;->values()[Lcom/ss/bytertc/engine/RTCEngine$AudioScenarioType;

    move-result-object v5

    array-length v5, v5

    new-array v5, v5, [I

    sput-object v5, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$1;->$SwitchMap$com$ss$bytertc$engine$RTCEngine$AudioScenarioType:[I

    :try_start_1a
    sget-object v6, Lcom/ss/bytertc/engine/RTCEngine$AudioScenarioType;->AUDIO_SCENARIO_MUSIC:Lcom/ss/bytertc/engine/RTCEngine$AudioScenarioType;

    invoke-virtual {v6}, Lcom/ss/bytertc/engine/RTCEngine$AudioScenarioType;->ordinal()I

    move-result v6

    aput v1, v5, v6
    :try_end_1a
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1a .. :try_end_1a} :catch_1a

    :catch_1a
    :try_start_1b
    sget-object v5, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$1;->$SwitchMap$com$ss$bytertc$engine$RTCEngine$AudioScenarioType:[I

    sget-object v6, Lcom/ss/bytertc/engine/RTCEngine$AudioScenarioType;->AUDIO_SCENARIO_HIGHQUALITY_COMMUNICATION:Lcom/ss/bytertc/engine/RTCEngine$AudioScenarioType;

    invoke-virtual {v6}, Lcom/ss/bytertc/engine/RTCEngine$AudioScenarioType;->ordinal()I

    move-result v6

    aput v0, v5, v6
    :try_end_1b
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1b .. :try_end_1b} :catch_1b

    :catch_1b
    :try_start_1c
    sget-object v5, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$1;->$SwitchMap$com$ss$bytertc$engine$RTCEngine$AudioScenarioType:[I

    sget-object v6, Lcom/ss/bytertc/engine/RTCEngine$AudioScenarioType;->AUDIO_SCENARIO_COMMUNICATION:Lcom/ss/bytertc/engine/RTCEngine$AudioScenarioType;

    invoke-virtual {v6}, Lcom/ss/bytertc/engine/RTCEngine$AudioScenarioType;->ordinal()I

    move-result v6

    aput v2, v5, v6
    :try_end_1c
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1c .. :try_end_1c} :catch_1c

    :catch_1c
    :try_start_1d
    sget-object v5, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$1;->$SwitchMap$com$ss$bytertc$engine$RTCEngine$AudioScenarioType:[I

    sget-object v6, Lcom/ss/bytertc/engine/RTCEngine$AudioScenarioType;->AUDIO_SCENARIO_MEDIA:Lcom/ss/bytertc/engine/RTCEngine$AudioScenarioType;

    invoke-virtual {v6}, Lcom/ss/bytertc/engine/RTCEngine$AudioScenarioType;->ordinal()I

    move-result v6

    aput v3, v5, v6
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1d .. :try_end_1d} :catch_1d

    :catch_1d
    :try_start_1e
    sget-object v3, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$1;->$SwitchMap$com$ss$bytertc$engine$RTCEngine$AudioScenarioType:[I

    sget-object v5, Lcom/ss/bytertc/engine/RTCEngine$AudioScenarioType;->AUDIO_SCENARIO_GAME_STREAMING:Lcom/ss/bytertc/engine/RTCEngine$AudioScenarioType;

    invoke-virtual {v5}, Lcom/ss/bytertc/engine/RTCEngine$AudioScenarioType;->ordinal()I

    move-result v5

    aput v4, v3, v5
    :try_end_1e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1e .. :try_end_1e} :catch_1e

    :catch_1e
    invoke-static {}, Lcom/ss/bytertc/engine/RTCEngine$Env;->values()[Lcom/ss/bytertc/engine/RTCEngine$Env;

    move-result-object v3

    array-length v3, v3

    new-array v3, v3, [I

    sput-object v3, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$1;->$SwitchMap$com$ss$bytertc$engine$RTCEngine$Env:[I

    :try_start_1f
    sget-object v4, Lcom/ss/bytertc/engine/RTCEngine$Env;->ENV_PRODUCT:Lcom/ss/bytertc/engine/RTCEngine$Env;

    invoke-virtual {v4}, Lcom/ss/bytertc/engine/RTCEngine$Env;->ordinal()I

    move-result v4

    aput v1, v3, v4
    :try_end_1f
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1f .. :try_end_1f} :catch_1f

    :catch_1f
    :try_start_20
    sget-object v1, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$1;->$SwitchMap$com$ss$bytertc$engine$RTCEngine$Env:[I

    sget-object v3, Lcom/ss/bytertc/engine/RTCEngine$Env;->ENV_BOE:Lcom/ss/bytertc/engine/RTCEngine$Env;

    invoke-virtual {v3}, Lcom/ss/bytertc/engine/RTCEngine$Env;->ordinal()I

    move-result v3

    aput v0, v1, v3
    :try_end_20
    .catch Ljava/lang/NoSuchFieldError; {:try_start_20 .. :try_end_20} :catch_20

    :catch_20
    :try_start_21
    sget-object v0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$1;->$SwitchMap$com$ss$bytertc$engine$RTCEngine$Env:[I

    sget-object v1, Lcom/ss/bytertc/engine/RTCEngine$Env;->ENV_TEST:Lcom/ss/bytertc/engine/RTCEngine$Env;

    invoke-virtual {v1}, Lcom/ss/bytertc/engine/RTCEngine$Env;->ordinal()I

    move-result v1

    aput v2, v0, v1
    :try_end_21
    .catch Ljava/lang/NoSuchFieldError; {:try_start_21 .. :try_end_21} :catch_21

    :catch_21
    return-void
.end method
