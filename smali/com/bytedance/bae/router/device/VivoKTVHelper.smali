.class public Lcom/bytedance/bae/router/device/VivoKTVHelper;
.super Ljava/lang/Object;
.source "VivoKTVHelper.java"


# static fields
.field private static final EQCustomGain:[[I

.field private static final EchoCustomParams:[[I

.field private static final KEY_EXT_SPKR:Ljava/lang/String; = "vivo_ktv_ext_speaker"

.field private static final KEY_KTV_MODE:Ljava/lang/String; = "vivo_ktv_mode"

.field private static final KEY_MIC_SRC:Ljava/lang/String; = "vivo_ktv_rec_source"

.field private static final KEY_MIC_TYPE:Ljava/lang/String; = "vivo_ktv_mic_type"

.field private static final KEY_PLAY_SRC:Ljava/lang/String; = "vivo_ktv_play_source"

.field private static final KEY_PRESET:Ljava/lang/String; = "vivo_ktv_preset_effect"

.field private static final KEY_VOL_MIC:Ljava/lang/String; = "vivo_ktv_volume_mic"

.field public static final MODE_CUSTOM_3DDRAEMY:I = 0x6

.field public static final MODE_CUSTOM_AIRY:I = 0x4

.field public static final MODE_CUSTOM_ATTRACTIVE:I = 0x3

.field public static final MODE_CUSTOM_DISTANT:I = 0x5

.field public static final MODE_CUSTOM_GRAMOPHONE:I = 0x7

.field public static final MODE_CUSTOM_KTV:I = 0x1

.field public static final MODE_CUSTOM_NOEFFECT:I = 0x8

.field public static final MODE_CUSTOM_RECSTUDIO:I = 0x0

.field public static final MODE_CUSTOM_WARM:I = 0x2

.field private static final ReverbCustomParams:[[I

.field private static final TAG:Ljava/lang/String; = "VivoKTVHelper"

.field private static final TAG_ECHO_DELAY:Ljava/lang/String; = "vivo_ktv_echo_delay"

.field private static final TAG_ECHO_DRY:Ljava/lang/String; = "vivo_ktv_echo_dry"

.field private static final TAG_ECHO_ENABLE:Ljava/lang/String; = "vivo_ktv_echo_enable"

.field private static final TAG_ECHO_GAIN:Ljava/lang/String; = "vivo_ktv_echo_feedback"

.field private static final TAG_ECHO_WET:Ljava/lang/String; = "vivo_ktv_echo_wet"

.field private static final TAG_MEQ_BAND_1:Ljava/lang/String; = "vivo_ktv_miceq_band1"

.field private static final TAG_MEQ_BAND_2:Ljava/lang/String; = "vivo_ktv_miceq_band2"

.field private static final TAG_MEQ_BAND_3:Ljava/lang/String; = "vivo_ktv_miceq_band3"

.field private static final TAG_MEQ_BAND_4:Ljava/lang/String; = "vivo_ktv_miceq_band4"

.field private static final TAG_MEQ_BAND_5:Ljava/lang/String; = "vivo_ktv_miceq_band5"

.field private static final TAG_RB_DAMP:Ljava/lang/String; = "vivo_ktv_rb_damp"

.field private static final TAG_RB_DRY:Ljava/lang/String; = "vivo_ktv_rb_dry"

.field private static final TAG_RB_GAIN:Ljava/lang/String; = "vivo_ktv_rb_gain"

.field private static final TAG_RB_ROOMSIZE:Ljava/lang/String; = "vivo_ktv_rb_roomsize"

.field private static final TAG_RB_WET:Ljava/lang/String; = "vivo_ktv_rb_wet"

.field private static final TAG_RB_WIDTH:Ljava/lang/String; = "vivo_ktv_rb_width"

.field private static final TAG_REVERB:Ljava/lang/String; = "vivo_ktv_reverb_preset"

.field private static final effect_size:I

.field private static mVivoKTVHelper:Lcom/bytedance/bae/router/device/VivoKTVHelper;


# instance fields
.field private mAudioManager:Landroid/media/AudioManager;

.field private mContext:Landroid/content/Context;

.field private final mParamLock:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 12

    const/16 v0, 0x9

    new-array v1, v0, [[I

    const/4 v2, 0x6

    new-array v3, v2, [I

    fill-array-data v3, :array_0

    const/4 v4, 0x0

    aput-object v3, v1, v4

    new-array v3, v2, [I

    fill-array-data v3, :array_1

    const/4 v5, 0x1

    aput-object v3, v1, v5

    new-array v3, v2, [I

    fill-array-data v3, :array_2

    const/4 v6, 0x2

    aput-object v3, v1, v6

    new-array v3, v2, [I

    fill-array-data v3, :array_3

    const/4 v7, 0x3

    aput-object v3, v1, v7

    new-array v3, v2, [I

    fill-array-data v3, :array_4

    const/4 v8, 0x4

    aput-object v3, v1, v8

    new-array v3, v2, [I

    fill-array-data v3, :array_5

    const/4 v9, 0x5

    aput-object v3, v1, v9

    new-array v3, v2, [I

    fill-array-data v3, :array_6

    aput-object v3, v1, v2

    new-array v3, v2, [I

    fill-array-data v3, :array_7

    const/4 v10, 0x7

    aput-object v3, v1, v10

    new-array v3, v2, [I

    fill-array-data v3, :array_8

    const/16 v11, 0x8

    aput-object v3, v1, v11

    sput-object v1, Lcom/bytedance/bae/router/device/VivoKTVHelper;->ReverbCustomParams:[[I

    array-length v1, v1

    sput v1, Lcom/bytedance/bae/router/device/VivoKTVHelper;->effect_size:I

    new-array v0, v0, [[I

    new-array v1, v9, [I

    fill-array-data v1, :array_9

    aput-object v1, v0, v4

    new-array v1, v9, [I

    fill-array-data v1, :array_a

    aput-object v1, v0, v5

    new-array v1, v9, [I

    fill-array-data v1, :array_b

    aput-object v1, v0, v6

    new-array v1, v9, [I

    fill-array-data v1, :array_c

    aput-object v1, v0, v7

    new-array v1, v9, [I

    fill-array-data v1, :array_d

    aput-object v1, v0, v8

    new-array v1, v9, [I

    fill-array-data v1, :array_e

    aput-object v1, v0, v9

    new-array v1, v9, [I

    fill-array-data v1, :array_f

    aput-object v1, v0, v2

    new-array v1, v9, [I

    fill-array-data v1, :array_10

    aput-object v1, v0, v10

    new-array v1, v9, [I

    fill-array-data v1, :array_11

    aput-object v1, v0, v11

    sput-object v0, Lcom/bytedance/bae/router/device/VivoKTVHelper;->EQCustomGain:[[I

    new-array v0, v5, [[I

    new-array v1, v8, [I

    fill-array-data v1, :array_12

    aput-object v1, v0, v4

    sput-object v0, Lcom/bytedance/bae/router/device/VivoKTVHelper;->EchoCustomParams:[[I

    return-void

    nop

    :array_0
    .array-data 4
        0xc8
        0x3e8
        0x1f4
        0x1194
        0x3e8
        0x5dc
    .end array-data

    :array_1
    .array-data 4
        0x1388
        0x1194
        0x4b0
        0x1194
        0x1964
        0x4b0
    .end array-data

    :array_2
    .array-data 4
        0x1194
        0x1f40
        0x3e8
        0xfa0
        0x1964
        0x5dc
    .end array-data

    :array_3
    .array-data 4
        0x9c4
        0xbb8
        0x5dc
        0xfa0
        0x1388
        0x5dc
    .end array-data

    :array_4
    .array-data 4
        0xdac
        0x157c
        0x5dc
        0x1388
        0x157c
        0x5dc
    .end array-data

    :array_5
    .array-data 4
        0xfa0
        0xbb8
        0x3e8
        0x9c4
        0x157c
        0x4b0
    .end array-data

    :array_6
    .array-data 4
        0x1f4
        0x1388
        0x320
        0x1194
        0xbb8
        0x4b0
    .end array-data

    :array_7
    .array-data 4
        0x14
        0x1f4
        0x3c
        0x1194
        0x1388
        0x5dc
    .end array-data

    :array_8
    .array-data 4
        0x0
        0x0
        0x0
        0xfa0
        0x0
        0x4b0
    .end array-data

    :array_9
    .array-data 4
        0x0
        0x0
        0x0
        0x2
        0x2
    .end array-data

    :array_a
    .array-data 4
        0x0
        0x0
        0x0
        0x0
        0x0
    .end array-data

    :array_b
    .array-data 4
        0x3
        0x4
        0x2
        0x0
        -0x3
    .end array-data

    :array_c
    .array-data 4
        0x3
        0x2
        0x0
        0x0
        0x2
    .end array-data

    :array_d
    .array-data 4
        0x3
        0x2
        0x0
        -0x1
        -0x3
    .end array-data

    :array_e
    .array-data 4
        0x2
        0x2
        0x2
        0x0
        0x0
    .end array-data

    :array_f
    .array-data 4
        0x5
        0x2
        -0x2
        0x1
        0x3
    .end array-data

    :array_10
    .array-data 4
        -0x2
        0x0
        0x1
        0x2
        0x1
    .end array-data

    :array_11
    .array-data 4
        0x0
        0x0
        0x0
        0x0
        0x0
    .end array-data

    :array_12
    .array-data 4
        0xc80
        0x96
        0x5dc
        0x7d0
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/bytedance/bae/router/device/VivoKTVHelper;->mParamLock:Ljava/lang/Object;

    iput-object p1, p0, Lcom/bytedance/bae/router/device/VivoKTVHelper;->mContext:Landroid/content/Context;

    const-string v0, "audio"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/media/AudioManager;

    iput-object p1, p0, Lcom/bytedance/bae/router/device/VivoKTVHelper;->mAudioManager:Landroid/media/AudioManager;

    return-void
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/bytedance/bae/router/device/VivoKTVHelper;
    .locals 1

    sget-object v0, Lcom/bytedance/bae/router/device/VivoKTVHelper;->mVivoKTVHelper:Lcom/bytedance/bae/router/device/VivoKTVHelper;

    if-nez v0, :cond_0

    new-instance v0, Lcom/bytedance/bae/router/device/VivoKTVHelper;

    invoke-direct {v0, p0}, Lcom/bytedance/bae/router/device/VivoKTVHelper;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/bytedance/bae/router/device/VivoKTVHelper;->mVivoKTVHelper:Lcom/bytedance/bae/router/device/VivoKTVHelper;

    :cond_0
    sget-object p0, Lcom/bytedance/bae/router/device/VivoKTVHelper;->mVivoKTVHelper:Lcom/bytedance/bae/router/device/VivoKTVHelper;

    return-object p0
.end method

.method private getKTVParam(Ljava/lang/String;)I
    .locals 5

    sget-object v0, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "vivo"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/bae/router/device/VivoKTVHelper;->mAudioManager:Landroid/media/AudioManager;

    invoke-virtual {v0, p1}, Landroid/media/AudioManager;->getParameters(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "getKTVParam: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "VivoKTVHelper"

    invoke-static {v2, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v1, Ljava/util/StringTokenizer;

    const-string v3, "="

    invoke-direct {v1, v0, v3}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/util/StringTokenizer;->countTokens()I

    move-result v3

    const/4 v4, 0x2

    if-eq v3, v4, :cond_0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "getKTVParam: malformated string "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-virtual {v1}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method private setEQParams(I)V
    .locals 5

    iget-object v0, p0, Lcom/bytedance/bae/router/device/VivoKTVHelper;->mAudioManager:Landroid/media/AudioManager;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "vivo_ktv_miceq_band1="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Lcom/bytedance/bae/router/device/VivoKTVHelper;->EQCustomGain:[[I

    aget-object v3, v2, p1

    const/4 v4, 0x0

    aget v3, v3, v4

    add-int/lit8 v3, v3, 0x8

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->setParameters(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/bytedance/bae/router/device/VivoKTVHelper;->mAudioManager:Landroid/media/AudioManager;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "vivo_ktv_miceq_band2="

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v3, v2, p1

    const/4 v4, 0x1

    aget v3, v3, v4

    add-int/lit8 v3, v3, 0x8

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->setParameters(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/bytedance/bae/router/device/VivoKTVHelper;->mAudioManager:Landroid/media/AudioManager;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "vivo_ktv_miceq_band3="

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v3, v2, p1

    const/4 v4, 0x2

    aget v3, v3, v4

    add-int/lit8 v3, v3, 0x8

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->setParameters(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/bytedance/bae/router/device/VivoKTVHelper;->mAudioManager:Landroid/media/AudioManager;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "vivo_ktv_miceq_band4="

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v3, v2, p1

    const/4 v4, 0x3

    aget v3, v3, v4

    add-int/lit8 v3, v3, 0x8

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->setParameters(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/bytedance/bae/router/device/VivoKTVHelper;->mAudioManager:Landroid/media/AudioManager;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "vivo_ktv_miceq_band5="

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object p1, v2, p1

    const/4 v2, 0x4

    aget p1, p1, v2

    add-int/lit8 p1, p1, 0x8

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/media/AudioManager;->setParameters(Ljava/lang/String;)V

    return-void
.end method

.method private setEchoParams(I)V
    .locals 5

    const/4 v0, 0x4

    if-ne p1, v0, :cond_0

    iget-object p1, p0, Lcom/bytedance/bae/router/device/VivoKTVHelper;->mAudioManager:Landroid/media/AudioManager;

    const-string/jumbo v0, "vivo_ktv_echo_enable=1"

    invoke-virtual {p1, v0}, Landroid/media/AudioManager;->setParameters(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/bytedance/bae/router/device/VivoKTVHelper;->mAudioManager:Landroid/media/AudioManager;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "vivo_ktv_echo_feedback="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/bytedance/bae/router/device/VivoKTVHelper;->EchoCustomParams:[[I

    const/4 v2, 0x0

    aget-object v3, v1, v2

    aget v3, v3, v2

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/media/AudioManager;->setParameters(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/bytedance/bae/router/device/VivoKTVHelper;->mAudioManager:Landroid/media/AudioManager;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "vivo_ktv_echo_delay="

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v3, v1, v2

    const/4 v4, 0x1

    aget v3, v3, v4

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/media/AudioManager;->setParameters(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/bytedance/bae/router/device/VivoKTVHelper;->mAudioManager:Landroid/media/AudioManager;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "vivo_ktv_echo_wet="

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v3, v1, v2

    const/4 v4, 0x2

    aget v3, v3, v4

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/media/AudioManager;->setParameters(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/bytedance/bae/router/device/VivoKTVHelper;->mAudioManager:Landroid/media/AudioManager;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "vivo_ktv_echo_dry="

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v1, v1, v2

    const/4 v2, 0x3

    aget v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/media/AudioManager;->setParameters(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private setGramophoneParams(I)V
    .locals 1

    const/4 v0, 0x7

    if-ne p1, v0, :cond_0

    iget-object p1, p0, Lcom/bytedance/bae/router/device/VivoKTVHelper;->mAudioManager:Landroid/media/AudioManager;

    const-string/jumbo v0, "vivo_ktv_reverb_preset=4"

    invoke-virtual {p1, v0}, Landroid/media/AudioManager;->setParameters(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/bytedance/bae/router/device/VivoKTVHelper;->mAudioManager:Landroid/media/AudioManager;

    const-string/jumbo v0, "vivo_ktv_reverb_preset=0"

    invoke-virtual {p1, v0}, Landroid/media/AudioManager;->setParameters(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private setReverbParams(I)V
    .locals 5

    iget-object v0, p0, Lcom/bytedance/bae/router/device/VivoKTVHelper;->mAudioManager:Landroid/media/AudioManager;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "vivo_ktv_rb_roomsize="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Lcom/bytedance/bae/router/device/VivoKTVHelper;->ReverbCustomParams:[[I

    aget-object v3, v2, p1

    const/4 v4, 0x0

    aget v3, v3, v4

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->setParameters(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/bytedance/bae/router/device/VivoKTVHelper;->mAudioManager:Landroid/media/AudioManager;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "vivo_ktv_rb_damp="

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v3, v2, p1

    const/4 v4, 0x1

    aget v3, v3, v4

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->setParameters(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/bytedance/bae/router/device/VivoKTVHelper;->mAudioManager:Landroid/media/AudioManager;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "vivo_ktv_rb_wet="

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v3, v2, p1

    const/4 v4, 0x2

    aget v3, v3, v4

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->setParameters(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/bytedance/bae/router/device/VivoKTVHelper;->mAudioManager:Landroid/media/AudioManager;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "vivo_ktv_rb_dry="

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v3, v2, p1

    const/4 v4, 0x3

    aget v3, v3, v4

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->setParameters(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/bytedance/bae/router/device/VivoKTVHelper;->mAudioManager:Landroid/media/AudioManager;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "vivo_ktv_rb_width="

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v3, v2, p1

    const/4 v4, 0x4

    aget v3, v3, v4

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->setParameters(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/bytedance/bae/router/device/VivoKTVHelper;->mAudioManager:Landroid/media/AudioManager;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "vivo_ktv_rb_gain="

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object p1, v2, p1

    const/4 v2, 0x5

    aget p1, p1, v2

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/media/AudioManager;->setParameters(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/bytedance/bae/router/device/VivoKTVHelper;->mAudioManager:Landroid/media/AudioManager;

    const-string/jumbo v0, "vivo_ktv_echo_enable=0"

    invoke-virtual {p1, v0}, Landroid/media/AudioManager;->setParameters(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public closeKTVDevice()V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/bae/router/device/VivoKTVHelper;->mAudioManager:Landroid/media/AudioManager;

    const-string/jumbo v1, "vivo_ktv_mode=0"

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->setParameters(Ljava/lang/String;)V

    return-void
.end method

.method public getEffectSize()I
    .locals 1

    sget v0, Lcom/bytedance/bae/router/device/VivoKTVHelper;->effect_size:I

    return v0
.end method

.method public getExtSpeakerParam()I
    .locals 1

    const-string/jumbo v0, "vivo_ktv_ext_speaker"

    invoke-direct {p0, v0}, Lcom/bytedance/bae/router/device/VivoKTVHelper;->getKTVParam(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public getMicTypeParam()I
    .locals 1

    const-string/jumbo v0, "vivo_ktv_mic_type"

    invoke-direct {p0, v0}, Lcom/bytedance/bae/router/device/VivoKTVHelper;->getKTVParam(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public getMicVolParam()I
    .locals 1

    const-string/jumbo v0, "vivo_ktv_volume_mic"

    invoke-direct {p0, v0}, Lcom/bytedance/bae/router/device/VivoKTVHelper;->getKTVParam(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public getPlayFeedbackParam()I
    .locals 1

    const-string/jumbo v0, "vivo_ktv_play_source"

    invoke-direct {p0, v0}, Lcom/bytedance/bae/router/device/VivoKTVHelper;->getKTVParam(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public getPreModeParam()I
    .locals 1

    const-string/jumbo v0, "vivo_ktv_preset_effect"

    invoke-direct {p0, v0}, Lcom/bytedance/bae/router/device/VivoKTVHelper;->getKTVParam(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public getVoiceOutParam()I
    .locals 1

    const-string/jumbo v0, "vivo_ktv_rec_source"

    invoke-direct {p0, v0}, Lcom/bytedance/bae/router/device/VivoKTVHelper;->getKTVParam(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public isDeviceSupportKaraoke()Z
    .locals 5

    sget-object v0, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "vivo"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/bytedance/bae/router/device/VivoKTVHelper;->mAudioManager:Landroid/media/AudioManager;

    const-string/jumbo v2, "vivo_ktv_mic_type"

    invoke-virtual {v0, v2}, Landroid/media/AudioManager;->getParameters(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/util/StringTokenizer;

    const-string v4, "="

    invoke-direct {v3, v0, v4}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/util/StringTokenizer;->countTokens()I

    move-result v0

    const/4 v4, 0x2

    if-eq v0, v4, :cond_0

    return v1

    :cond_0
    invoke-virtual {v3}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {v3}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    const/4 v2, 0x1

    if-eq v0, v2, :cond_1

    if-nez v0, :cond_2

    :cond_1
    return v2

    :cond_2
    return v1
.end method

.method public openKTVDevice()V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/bae/router/device/VivoKTVHelper;->mAudioManager:Landroid/media/AudioManager;

    const-string/jumbo v1, "vivo_ktv_mode=1"

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->setParameters(Ljava/lang/String;)V

    return-void
.end method

.method public setCustomMode(I)V
    .locals 3

    const-string v0, "VivoKTVHelper"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "setCustomMode: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/bytedance/bae/router/device/VivoKTVHelper;->mParamLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p0, v1}, Lcom/bytedance/bae/router/device/VivoKTVHelper;->setExtSpeakerParam(I)V

    invoke-direct {p0, p1}, Lcom/bytedance/bae/router/device/VivoKTVHelper;->setGramophoneParams(I)V

    invoke-direct {p0, p1}, Lcom/bytedance/bae/router/device/VivoKTVHelper;->setReverbParams(I)V

    invoke-direct {p0, p1}, Lcom/bytedance/bae/router/device/VivoKTVHelper;->setEQParams(I)V

    invoke-direct {p0, p1}, Lcom/bytedance/bae/router/device/VivoKTVHelper;->setEchoParams(I)V

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public setExtSpeakerParam(I)V
    .locals 3

    const-string/jumbo v0, "vivo_ktv_ext_speaker="

    iget-object v1, p0, Lcom/bytedance/bae/router/device/VivoKTVHelper;->mParamLock:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v2, p0, Lcom/bytedance/bae/router/device/VivoKTVHelper;->mAudioManager:Landroid/media/AudioManager;

    if-eqz v2, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/bytedance/bae/router/device/VivoKTVHelper;->mAudioManager:Landroid/media/AudioManager;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/media/AudioManager;->setParameters(Ljava/lang/String;)V

    :cond_0
    monitor-exit v1

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public setMicVolParam(I)V
    .locals 3

    const-string/jumbo v0, "vivo_ktv_volume_mic="

    iget-object v1, p0, Lcom/bytedance/bae/router/device/VivoKTVHelper;->mParamLock:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v2, p0, Lcom/bytedance/bae/router/device/VivoKTVHelper;->mAudioManager:Landroid/media/AudioManager;

    if-eqz v2, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/bytedance/bae/router/device/VivoKTVHelper;->mAudioManager:Landroid/media/AudioManager;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/media/AudioManager;->setParameters(Ljava/lang/String;)V

    :cond_0
    monitor-exit v1

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public setPlayFeedbackParam(I)V
    .locals 4

    const-string/jumbo v0, "vivo_ktv_play_source="

    iget-object v1, p0, Lcom/bytedance/bae/router/device/VivoKTVHelper;->mParamLock:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v2, p0, Lcom/bytedance/bae/router/device/VivoKTVHelper;->mAudioManager:Landroid/media/AudioManager;

    if-eqz v2, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/media/AudioManager;->setParameters(Ljava/lang/String;)V

    :cond_0
    monitor-exit v1

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public setVoiceOutParam(I)V
    .locals 4

    const-string/jumbo v0, "vivo_ktv_rec_source="

    iget-object v1, p0, Lcom/bytedance/bae/router/device/VivoKTVHelper;->mParamLock:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v2, p0, Lcom/bytedance/bae/router/device/VivoKTVHelper;->mAudioManager:Landroid/media/AudioManager;

    if-eqz v2, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/media/AudioManager;->setParameters(Ljava/lang/String;)V

    :cond_0
    monitor-exit v1

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method
