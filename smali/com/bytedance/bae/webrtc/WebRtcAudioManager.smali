.class public Lcom/bytedance/bae/webrtc/WebRtcAudioManager;
.super Ljava/lang/Object;
.source "WebRtcAudioManager.java"

# interfaces
.implements Lcom/bytedance/bae/webrtc/observer/VolumeChangedObserver$OnVolumeChangedListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/bae/webrtc/WebRtcAudioManager$AudioManagerRecordingCallback;,
        Lcom/bytedance/bae/webrtc/WebRtcAudioManager$NativeRecordCallbackInfo;,
        Lcom/bytedance/bae/webrtc/WebRtcAudioManager$NativeAudioLayer;
    }
.end annotation


# static fields
.field private static final BITS_PER_SAMPLE:I = 0x10

.field private static final DEBUG:Z = false

.field private static final DEFAULT_FRAME_PER_BUFFER:I = 0x100

.field private static MAX_VOLUMED:I = 0x0

.field private static MAX_VOLUMED_VOIP:I = 0x0

.field private static final TAG:Ljava/lang/String; = "WebRtcAudioManager"

.field private static final blacklistDeviceForAAudioUsage:Z = true

.field private static blacklistDeviceForOpenSLESUsage:Z

.field private static blacklistDeviceForOpenSLESUsageIsOverridden:Z

.field private static useStereoInput:Z

.field private static useStereoOutput:Z


# instance fields
.field private aAudio:Z

.field private final audioManager:Landroid/media/AudioManager;

.field private hardwareAEC:Z

.field private hardwareAGC:Z

.field private hardwareNS:Z

.field private initialized:Z

.field private inputBufferSize:I

.field private inputChannels:I

.field private lastRecordcallbackInfos:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/bytedance/bae/webrtc/WebRtcAudioManager$NativeRecordCallbackInfo;",
            ">;"
        }
    .end annotation
.end field

.field private lowLatencyInput:Z

.field private lowLatencyOutput:Z

.field private mByteAudioEarback:Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack;

.field private mVolumeChangedObserver:Lcom/bytedance/bae/webrtc/observer/VolumeChangedObserver;

.field private microphoneVolume:I

.field private nativeAudioManager:J

.field private nativeChannels:I

.field private nativeSampleRate:I

.field private outputBufferSize:I

.field private outputChannels:I

.field private preferAudioLayer:I

.field private proAudio:Z

.field private recordingCallback:Lcom/bytedance/bae/webrtc/WebRtcAudioManager$AudioManagerRecordingCallback;

.field private sampleRate:I


# direct methods
.method constructor <init>(J)V
    .locals 17

    move-object/from16 v15, p0

    const-string v0, "ctor("

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    const/4 v1, 0x0

    iput v1, v15, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->preferAudioLayer:I

    const/4 v2, 0x0

    iput-object v2, v15, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->recordingCallback:Lcom/bytedance/bae/webrtc/WebRtcAudioManager$AudioManagerRecordingCallback;

    const/16 v2, 0x64

    iput v2, v15, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->microphoneVolume:I

    monitor-enter p0

    :try_start_0
    const-string v2, "WebRtcAudioManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/bytedance/bae/webrtc/WebRtcAudioUtils;->getThreadInfo()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/bytedance/bae/base/BaeLogging;->i(Ljava/lang/String;Ljava/lang/String;)V

    move-wide/from16 v13, p1

    iput-wide v13, v15, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->nativeAudioManager:J

    invoke-static {}, Lcom/bytedance/bae/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v2, "audio"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    iput-object v0, v15, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->audioManager:Landroid/media/AudioManager;

    const/4 v2, 0x3

    invoke-virtual {v0, v2}, Landroid/media/AudioManager;->getStreamMaxVolume(I)I

    move-result v2

    sput v2, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->MAX_VOLUMED:I

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->getStreamMaxVolume(I)I

    move-result v0

    sput v0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->MAX_VOLUMED_VOIP:I

    invoke-direct/range {p0 .. p0}, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->storeAudioParameters()V

    iget v2, v15, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->sampleRate:I

    iget v3, v15, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->outputChannels:I

    iget v4, v15, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->inputChannels:I

    iget-boolean v5, v15, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->hardwareAEC:Z

    iget-boolean v6, v15, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->hardwareAGC:Z

    iget-boolean v7, v15, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->hardwareNS:Z

    iget-boolean v8, v15, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->lowLatencyOutput:Z

    iget-boolean v9, v15, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->lowLatencyInput:Z

    iget-boolean v10, v15, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->proAudio:Z

    iget-boolean v11, v15, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->aAudio:Z

    iget v12, v15, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->outputBufferSize:I

    iget v0, v15, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->inputBufferSize:I

    iget v1, v15, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->preferAudioLayer:I

    move/from16 v16, v1

    move-object/from16 v1, p0

    move v13, v0

    move/from16 v14, v16

    move-wide/from16 v15, p1

    invoke-direct/range {v1 .. v16}, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->nativeCacheAudioParameters(IIIZZZZZZZIIIJ)V

    const-string v0, "WebRtcAudioManager"

    invoke-static {v0}, Lcom/bytedance/bae/webrtc/WebRtcAudioUtils;->logAudioState(Ljava/lang/String;)V

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method private SetAudioMode(I)I
    .locals 1

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->audioManager:Landroid/media/AudioManager;

    invoke-virtual {v0, p1}, Landroid/media/AudioManager;->setMode(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x0

    return p1

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    const/4 p1, -0x1

    return p1
.end method

.method static synthetic access$500(Lcom/bytedance/bae/webrtc/WebRtcAudioManager;)J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->nativeAudioManager:J

    return-wide v0
.end method

.method static synthetic access$600(Lcom/bytedance/bae/webrtc/WebRtcAudioManager;)Ljava/util/Set;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->lastRecordcallbackInfos:Ljava/util/Set;

    return-object p0
.end method

.method static synthetic access$602(Lcom/bytedance/bae/webrtc/WebRtcAudioManager;Ljava/util/Set;)Ljava/util/Set;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->lastRecordcallbackInfos:Ljava/util/Set;

    return-object p1
.end method

.method static synthetic access$700(Lcom/bytedance/bae/webrtc/WebRtcAudioManager;[Ljava/lang/Object;J)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->nativeRecordCallbackChanged([Ljava/lang/Object;J)V

    return-void
.end method

.method private static assertTrue(Z)V
    .locals 1

    if-eqz p0, :cond_0

    return-void

    :cond_0
    new-instance p0, Ljava/lang/AssertionError;

    const-string v0, "Expected condition to be true"

    invoke-direct {p0, v0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p0
.end method

.method private earBackEnable(Z)I
    .locals 1

    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->mByteAudioEarback:Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack;->ByteAudioEarBackEnable(Z)I

    :cond_0
    const/4 p1, -0x1

    return p1
.end method

.method private earBackGetIsSupport()Z
    .locals 1

    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->mByteAudioEarback:Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack;->ByteAudioEarBackSupport()Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private earBackInit()V
    .locals 1

    new-instance v0, Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack;

    invoke-direct {v0, p0}, Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack;-><init>(Lcom/bytedance/bae/webrtc/WebRtcAudioManager;)V

    iput-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->mByteAudioEarback:Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack;

    return-void
.end method

.method private earBackSetEffect(I)I
    .locals 1

    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->mByteAudioEarback:Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack;->ByteAudioEarBackEffect(I)V

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method private earBackSetEqualizer(I)I
    .locals 1

    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->mByteAudioEarback:Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack;->ByteAudioEarBackEqualizer(I)V

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method private earBackSetVolume(I)I
    .locals 1

    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->mByteAudioEarback:Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack;->ByteAudioEarBackSetVolume(I)I

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method private getActiveRecordingSessionIds()[I
    .locals 5

    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->audioManager:Landroid/media/AudioManager;

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x18

    const/4 v3, 0x0

    if-lt v1, v2, :cond_4

    if-nez v0, :cond_0

    goto :goto_2

    :cond_0
    :try_start_0
    invoke-virtual {v0}, Landroid/media/AudioManager;->getActiveRecordingConfigurations()Ljava/util/List;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    if-ge v2, v4, :cond_2

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/media/AudioRecordingConfiguration;

    if-eqz v4, :cond_1

    invoke-virtual {v4}, Landroid/media/AudioRecordingConfiguration;->getClientAudioSessionId()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [I

    :goto_1
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v3, v2, :cond_3

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    aput v2, v0, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_3
    return-object v0

    :catchall_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    new-array v0, v3, [I

    return-object v0

    :cond_4
    :goto_2
    new-array v0, v3, [I

    return-object v0
.end method

.method private getAudioDeviceInfo()Ljava/lang/String;
    .locals 3

    const-string/jumbo v0, "{ Audio State: audio mode: "

    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->audioManager:Landroid/media/AudioManager;

    invoke-virtual {v0}, Landroid/media/AudioManager;->getMode()I

    move-result v0

    invoke-static {v0}, Lcom/bytedance/bae/webrtc/WebRtcAudioUtils;->modeToString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", has mic: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/bytedance/bae/webrtc/WebRtcAudioUtils;->hasMicrophone()Z

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", music active: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->audioManager:Landroid/media/AudioManager;

    invoke-virtual {v0}, Landroid/media/AudioManager;->isMusicActive()Z

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", speakerphone: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->audioManager:Landroid/media/AudioManager;

    invoke-virtual {v0}, Landroid/media/AudioManager;->isSpeakerphoneOn()Z

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", headset: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->audioManager:Landroid/media/AudioManager;

    invoke-virtual {v0}, Landroid/media/AudioManager;->isWiredHeadsetOn()Z

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, "BT SCO: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->audioManager:Landroid/media/AudioManager;

    invoke-virtual {v0}, Landroid/media/AudioManager;->isBluetoothScoOn()Z

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, "music actived: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->audioManager:Landroid/media/AudioManager;

    invoke-virtual {v0}, Landroid/media/AudioManager;->isMusicActive()Z

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, "permission: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/bytedance/bae/webrtc/WebRtcAudioUtils;->isPermissionGranted()Z

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, " bt_sco_available_off_call: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->audioManager:Landroid/media/AudioManager;

    invoke-virtual {v0}, Landroid/media/AudioManager;->isBluetoothScoAvailableOffCall()Z

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, " }"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    new-instance v1, Ljava/io/StringWriter;

    invoke-direct {v1}, Ljava/io/StringWriter;-><init>()V

    new-instance v2, Ljava/io/PrintWriter;

    invoke-direct {v2, v1}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    invoke-virtual {v0, v2}, Ljava/lang/Exception;->printStackTrace(Ljava/io/PrintWriter;)V

    const-string v0, "WebRtcAudioManager"

    invoke-virtual {v1}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/bytedance/bae/base/BaeLogging;->e(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private getFixedDevicePlayVolume()I
    .locals 6

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->audioManager:Landroid/media/AudioManager;

    invoke-virtual {v0}, Landroid/media/AudioManager;->getMode()I

    move-result v0

    const/4 v1, 0x3

    if-eqz v0, :cond_2

    const/4 v2, 0x1

    const/4 v3, 0x2

    if-eq v0, v2, :cond_1

    if-eq v0, v3, :cond_0

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    goto :goto_0

    :cond_1
    const/4 v1, 0x2

    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->audioManager:Landroid/media/AudioManager;

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    int-to-double v2, v0

    const-wide/high16 v4, 0x4059000000000000L    # 100.0

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v2, v2, v4

    :try_start_1
    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->audioManager:Landroid/media/AudioManager;

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->getStreamMaxVolume(I)I

    move-result v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    int-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v2, v0

    double-to-int v0, v2

    return v0

    :catch_0
    move-exception v0

    new-instance v1, Ljava/io/StringWriter;

    invoke-direct {v1}, Ljava/io/StringWriter;-><init>()V

    new-instance v2, Ljava/io/PrintWriter;

    invoke-direct {v2, v1}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    invoke-virtual {v0, v2}, Ljava/lang/Exception;->printStackTrace(Ljava/io/PrintWriter;)V

    const-string v0, "WebRtcAudioManager"

    invoke-virtual {v1}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/bytedance/bae/base/BaeLogging;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, -0x1

    return v0
.end method

.method private getFixedDeviceRecordVolume()I
    .locals 1

    iget v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->microphoneVolume:I

    return v0
.end method

.method private getLowLatencyInputFramesPerBuffer()I
    .locals 1

    invoke-virtual {p0}, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->isLowLatencyInputSupported()Z

    move-result v0

    invoke-static {v0}, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->assertTrue(Z)V

    invoke-direct {p0}, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->getLowLatencyOutputFramesPerBuffer()I

    move-result v0

    return v0
.end method

.method private getLowLatencyOutputFramesPerBuffer()I
    .locals 3

    invoke-direct {p0}, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->isLowLatencyOutputSupported()Z

    move-result v0

    invoke-static {v0}, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->assertTrue(Z)V

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->audioManager:Landroid/media/AudioManager;

    const-string v1, "android.media.property.OUTPUT_FRAMES_PER_BUFFER"

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    new-instance v1, Ljava/io/StringWriter;

    invoke-direct {v1}, Ljava/io/StringWriter;-><init>()V

    new-instance v2, Ljava/io/PrintWriter;

    invoke-direct {v2, v1}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    invoke-virtual {v0, v2}, Ljava/lang/Exception;->printStackTrace(Ljava/io/PrintWriter;)V

    const-string v0, "WebRtcAudioManager"

    invoke-virtual {v1}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/bytedance/bae/base/BaeLogging;->e(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, ""

    :goto_0
    if-nez v0, :cond_0

    const/16 v0, 0x100

    goto :goto_1

    :cond_0
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    :goto_1
    return v0
.end method

.method private static getMinInputFrameSize(II)I
    .locals 2

    mul-int/lit8 v0, p1, 0x2

    const/4 v1, 0x1

    if-ne p1, v1, :cond_0

    const/16 p1, 0x10

    goto :goto_0

    :cond_0
    const/16 p1, 0xc

    :goto_0
    const/4 v1, 0x2

    invoke-static {p0, p1, v1}, Landroid/media/AudioRecord;->getMinBufferSize(III)I

    move-result p0

    div-int/2addr p0, v0

    return p0
.end method

.method private static getMinOutputFrameSize(II)I
    .locals 2

    mul-int/lit8 v0, p1, 0x2

    const/4 v1, 0x1

    if-ne p1, v1, :cond_0

    const/4 p1, 0x4

    goto :goto_0

    :cond_0
    const/16 p1, 0xc

    :goto_0
    const/4 v1, 0x2

    invoke-static {p0, p1, v1}, Landroid/media/AudioTrack;->getMinBufferSize(III)I

    move-result p0

    div-int/2addr p0, v0

    return p0
.end method

.method private getMode()I
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->audioManager:Landroid/media/AudioManager;

    invoke-virtual {v0}, Landroid/media/AudioManager;->getMode()I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v0

    new-instance v1, Ljava/io/StringWriter;

    invoke-direct {v1}, Ljava/io/StringWriter;-><init>()V

    new-instance v2, Ljava/io/PrintWriter;

    invoke-direct {v2, v1}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    invoke-virtual {v0, v2}, Ljava/lang/Exception;->printStackTrace(Ljava/io/PrintWriter;)V

    const-string v0, "WebRtcAudioManager"

    invoke-virtual {v1}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/bytedance/bae/base/BaeLogging;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, -0x1

    return v0
.end method

.method private getNativeOutputSampleRate()I
    .locals 5

    invoke-static {}, Lcom/bytedance/bae/webrtc/WebRtcAudioUtils;->runningOnEmulator()Z

    move-result v0

    const-string v1, "WebRtcAudioManager"

    if-eqz v0, :cond_0

    const-string v0, "Running emulator, overriding sample rate to 8 kHz."

    invoke-static {v1, v0}, Lcom/bytedance/bae/base/BaeLogging;->i(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v0, 0x1f40

    return v0

    :cond_0
    invoke-static {}, Lcom/bytedance/bae/webrtc/WebRtcAudioUtils;->isDefaultSampleRateOverridden()Z

    move-result v0

    const-string v2, " Hz"

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "Default sample rate is overriden to "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/bae/webrtc/WebRtcAudioUtils;->getDefaultSampleRateHz()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/bytedance/bae/base/BaeLogging;->i(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/bae/webrtc/WebRtcAudioUtils;->getDefaultSampleRateHz()I

    move-result v0

    return v0

    :cond_1
    invoke-static {}, Lcom/bytedance/bae/webrtc/WebRtcAudioUtils;->getDefaultSampleRateHz()I

    move-result v0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Sample rate is set to "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/bytedance/bae/base/BaeLogging;->i(Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method

.method private getPreferAudioLayer()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method private getSampleRateForApiLevel()I
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->audioManager:Landroid/media/AudioManager;

    const-string v1, "android.media.property.OUTPUT_SAMPLE_RATE"

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    new-instance v1, Ljava/io/StringWriter;

    invoke-direct {v1}, Ljava/io/StringWriter;-><init>()V

    new-instance v2, Ljava/io/PrintWriter;

    invoke-direct {v2, v1}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    invoke-virtual {v0, v2}, Ljava/lang/Exception;->printStackTrace(Ljava/io/PrintWriter;)V

    const-string v0, "WebRtcAudioManager"

    invoke-virtual {v1}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/bytedance/bae/base/BaeLogging;->e(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, ""

    :goto_0
    if-nez v0, :cond_0

    invoke-static {}, Lcom/bytedance/bae/webrtc/WebRtcAudioUtils;->getDefaultSampleRateHz()I

    move-result v0

    goto :goto_1

    :cond_0
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    :goto_1
    return v0
.end method

.method public static declared-synchronized getStereoInput()Z
    .locals 2

    const-class v0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;

    monitor-enter v0

    :try_start_0
    sget-boolean v1, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->useStereoInput:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized getStereoOutput()Z
    .locals 2

    const-class v0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;

    monitor-enter v0

    :try_start_0
    sget-boolean v1, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->useStereoOutput:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private hasEarpiece()Z
    .locals 2

    invoke-static {}, Lcom/bytedance/bae/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v1, "android.hardware.telephony"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method private init()Z
    .locals 5

    const-string v0, "audio mode is: "

    const-string v1, "init("

    monitor-enter p0

    :try_start_0
    const-string v2, "WebRtcAudioManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/bytedance/bae/webrtc/WebRtcAudioUtils;->getThreadInfo()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/bytedance/bae/base/BaeLogging;->i(Ljava/lang/String;Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->initialized:Z

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    monitor-exit p0

    return v2

    :cond_0
    const-string v1, "WebRtcAudioManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->audioManager:Landroid/media/AudioManager;

    invoke-virtual {v0}, Landroid/media/AudioManager;->getMode()I

    move-result v0

    invoke-static {v0}, Lcom/bytedance/bae/webrtc/WebRtcAudioUtils;->modeToString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/bytedance/bae/base/BaeLogging;->i(Ljava/lang/String;Ljava/lang/String;)V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    if-lt v0, v1, :cond_1

    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->recordingCallback:Lcom/bytedance/bae/webrtc/WebRtcAudioManager$AudioManagerRecordingCallback;

    if-nez v0, :cond_1

    new-instance v0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager$AudioManagerRecordingCallback;

    invoke-direct {v0, p0, p0}, Lcom/bytedance/bae/webrtc/WebRtcAudioManager$AudioManagerRecordingCallback;-><init>(Lcom/bytedance/bae/webrtc/WebRtcAudioManager;Lcom/bytedance/bae/webrtc/WebRtcAudioManager;)V

    iput-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->recordingCallback:Lcom/bytedance/bae/webrtc/WebRtcAudioManager$AudioManagerRecordingCallback;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    iget-object v1, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->audioManager:Landroid/media/AudioManager;

    const/4 v3, 0x0

    invoke-virtual {v1, v0, v3}, Landroid/media/AudioManager;->registerAudioRecordingCallback(Landroid/media/AudioManager$AudioRecordingCallback;Landroid/os/Handler;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v0

    :try_start_2
    new-instance v1, Ljava/io/StringWriter;

    invoke-direct {v1}, Ljava/io/StringWriter;-><init>()V

    new-instance v3, Ljava/io/PrintWriter;

    invoke-direct {v3, v1}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    invoke-virtual {v0, v3}, Ljava/lang/Exception;->printStackTrace(Ljava/io/PrintWriter;)V

    const-string v0, "WebRtcAudioManager"

    invoke-virtual {v1}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/bytedance/bae/base/BaeLogging;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    new-instance v0, Lcom/bytedance/bae/webrtc/observer/VolumeChangedObserver;

    invoke-direct {v0, p0}, Lcom/bytedance/bae/webrtc/observer/VolumeChangedObserver;-><init>(Lcom/bytedance/bae/webrtc/observer/VolumeChangedObserver$OnVolumeChangedListener;)V

    iput-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->mVolumeChangedObserver:Lcom/bytedance/bae/webrtc/observer/VolumeChangedObserver;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const/4 v0, 0x0

    :try_start_3
    iget-object v1, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->audioManager:Landroid/media/AudioManager;

    invoke-virtual {v1}, Landroid/media/AudioManager;->getMode()I

    move-result v1

    const/4 v3, 0x3

    if-nez v1, :cond_2

    iget-object v1, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->audioManager:Landroid/media/AudioManager;

    invoke-virtual {v1, v3}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result v1

    invoke-virtual {p0, v3, v1}, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->onVolumeChanged(II)V

    goto :goto_1

    :cond_2
    if-ne v1, v3, :cond_3

    iget-object v1, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->audioManager:Landroid/media/AudioManager;

    invoke-virtual {v1, v0}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->onVolumeChanged(II)V

    :cond_3
    :goto_1
    iput-boolean v2, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->initialized:Z
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_2

    :catch_1
    move-exception v1

    :try_start_4
    new-instance v3, Ljava/io/StringWriter;

    invoke-direct {v3}, Ljava/io/StringWriter;-><init>()V

    new-instance v4, Ljava/io/PrintWriter;

    invoke-direct {v4, v3}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    invoke-virtual {v1, v4}, Ljava/lang/Exception;->printStackTrace(Ljava/io/PrintWriter;)V

    const-string v1, "WebRtcAudioManager"

    invoke-virtual {v3}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/bytedance/bae/base/BaeLogging;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :goto_2
    :try_start_5
    iget-object v1, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->audioManager:Landroid/media/AudioManager;

    invoke-virtual {v1}, Landroid/media/AudioManager;->isMicrophoneMute()Z

    move-result v1

    if-eqz v1, :cond_4

    goto :goto_3

    :cond_4
    const/16 v0, 0x64

    :goto_3
    iput v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->microphoneVolume:I
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_2
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto :goto_4

    :catch_2
    move-exception v0

    :try_start_6
    new-instance v1, Ljava/io/StringWriter;

    invoke-direct {v1}, Ljava/io/StringWriter;-><init>()V

    new-instance v3, Ljava/io/PrintWriter;

    invoke-direct {v3, v1}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    invoke-virtual {v0, v3}, Ljava/lang/Exception;->printStackTrace(Ljava/io/PrintWriter;)V

    const-string v0, "WebRtcAudioManager"

    invoke-virtual {v1}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/bytedance/bae/base/BaeLogging;->e(Ljava/lang/String;Ljava/lang/String;)V

    :goto_4
    monitor-exit p0

    return v2

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    throw v0
.end method

.method private isAAudioSupported()Z
    .locals 2

    const-string v0, "WebRtcAudioManager"

    const-string v1, "AAudio support is currently disabled on all devices!"

    invoke-static {v0, v1}, Lcom/bytedance/bae/base/BaeLogging;->w(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    return v0
.end method

.method private static isAcousticEchoCancelerSupported()Z
    .locals 1

    invoke-static {}, Lcom/bytedance/bae/webrtc/WebRtcAudioEffects;->canUseAcousticEchoCanceler()Z

    move-result v0

    return v0
.end method

.method private isCommunicationModeEnabled()Z
    .locals 4

    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->audioManager:Landroid/media/AudioManager;

    invoke-virtual {v1}, Landroid/media/AudioManager;->getMode()I

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v2, 0x3

    if-ne v2, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :catch_0
    move-exception v1

    new-instance v2, Ljava/io/StringWriter;

    invoke-direct {v2}, Ljava/io/StringWriter;-><init>()V

    new-instance v3, Ljava/io/PrintWriter;

    invoke-direct {v3, v2}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    invoke-virtual {v1, v3}, Ljava/lang/Exception;->printStackTrace(Ljava/io/PrintWriter;)V

    const-string v1, "WebRtcAudioManager"

    invoke-virtual {v2}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/bytedance/bae/base/BaeLogging;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    :goto_0
    return v0
.end method

.method private isDeviceBlacklistedForOpenSLESUsage()Z
    .locals 3

    sget-boolean v0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->blacklistDeviceForOpenSLESUsageIsOverridden:Z

    if-eqz v0, :cond_0

    sget-boolean v0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->blacklistDeviceForOpenSLESUsage:Z

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/bytedance/bae/webrtc/WebRtcAudioUtils;->deviceIsBlacklistedForOpenSLESUsage()Z

    move-result v0

    :goto_0
    if-eqz v0, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " is blacklisted for OpenSL ES usage!"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "WebRtcAudioManager"

    invoke-static {v2, v1}, Lcom/bytedance/bae/base/BaeLogging;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return v0
.end method

.method private isLowLatencyOutputSupported()Z
    .locals 2

    invoke-static {}, Lcom/bytedance/bae/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v1, "android.hardware.audio.low_latency"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method private static isNoiseSuppressorSupported()Z
    .locals 1

    invoke-static {}, Lcom/bytedance/bae/webrtc/WebRtcAudioEffects;->canUseNoiseSuppressor()Z

    move-result v0

    return v0
.end method

.method private isOpenSLESRecordShouldUseVoiceRecognition()Z
    .locals 2

    sget-object v0, Landroid/os/Build;->BRAND:Ljava/lang/String;

    const-string v1, "samsung"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private isPermissionGranted()Z
    .locals 1

    invoke-static {}, Lcom/bytedance/bae/webrtc/WebRtcAudioUtils;->isPermissionGranted()Z

    move-result v0

    return v0
.end method

.method private isProAudioSupported()Z
    .locals 2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_0

    invoke-static {}, Lcom/bytedance/bae/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v1, "android.hardware.audio.pro"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private isWiredHeadsetOn()Z
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->audioManager:Landroid/media/AudioManager;

    invoke-virtual {v0}, Landroid/media/AudioManager;->isWiredHeadsetOn()Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    new-instance v1, Ljava/io/StringWriter;

    invoke-direct {v1}, Ljava/io/StringWriter;-><init>()V

    new-instance v2, Ljava/io/PrintWriter;

    invoke-direct {v2, v1}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    invoke-virtual {v0, v2}, Ljava/lang/Exception;->printStackTrace(Ljava/io/PrintWriter;)V

    const-string v0, "WebRtcAudioManager"

    invoke-virtual {v1}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/bytedance/bae/base/BaeLogging;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private native nativeCacheAudioParameters(IIIZZZZZZZIIIJ)V
.end method

.method private native nativeOnHardwareEarbackReleased(ZJ)V
.end method

.method private native nativeOnHardwareEarbackSupported(ZJ)V
.end method

.method private native nativeRecordCallbackChanged([Ljava/lang/Object;J)V
.end method

.method private native onVolumeChanged(IIJ)V
.end method

.method public static declared-synchronized setBlacklistDeviceForOpenSLESUsage(Z)V
    .locals 2

    const-class v0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;

    monitor-enter v0

    const/4 v1, 0x1

    :try_start_0
    sput-boolean v1, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->blacklistDeviceForOpenSLESUsageIsOverridden:Z

    sput-boolean p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->blacklistDeviceForOpenSLESUsage:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized setStereoInput(Z)V
    .locals 4

    const-string v0, "Overriding default input behavior: setStereoInput("

    const-class v1, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;

    monitor-enter v1

    :try_start_0
    const-string v2, "WebRtcAudioManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const/16 v0, 0x29

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/bytedance/bae/base/BaeLogging;->w(Ljava/lang/String;Ljava/lang/String;)V

    sput-boolean p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->useStereoInput:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v1

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v1

    throw p0
.end method

.method public static declared-synchronized setStereoOutput(Z)V
    .locals 4

    const-string v0, "Overriding default output behavior: setStereoOutput("

    const-class v1, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;

    monitor-enter v1

    :try_start_0
    const-string v2, "WebRtcAudioManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const/16 v0, 0x29

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/bytedance/bae/base/BaeLogging;->w(Ljava/lang/String;Ljava/lang/String;)V

    sput-boolean p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->useStereoOutput:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v1

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v1

    throw p0
.end method

.method private storeAudioParameters()V
    .locals 3

    invoke-static {}, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->getStereoOutput()Z

    move-result v0

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    :goto_0
    iput v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->outputChannels:I

    invoke-static {}, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->getStereoInput()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    const/4 v1, 0x1

    :goto_1
    iput v1, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->inputChannels:I

    invoke-direct {p0}, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->getNativeOutputSampleRate()I

    move-result v0

    iput v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->sampleRate:I

    invoke-static {}, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->isAcousticEchoCancelerSupported()Z

    move-result v0

    iput-boolean v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->hardwareAEC:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->hardwareAGC:Z

    invoke-static {}, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->isNoiseSuppressorSupported()Z

    move-result v0

    iput-boolean v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->hardwareNS:Z

    invoke-direct {p0}, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->isLowLatencyOutputSupported()Z

    move-result v0

    iput-boolean v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->lowLatencyOutput:Z

    invoke-virtual {p0}, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->isLowLatencyInputSupported()Z

    move-result v0

    iput-boolean v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->lowLatencyInput:Z

    invoke-direct {p0}, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->isProAudioSupported()Z

    move-result v0

    iput-boolean v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->proAudio:Z

    invoke-direct {p0}, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->isAAudioSupported()Z

    move-result v0

    iput-boolean v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->aAudio:Z

    iget-boolean v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->lowLatencyOutput:Z

    if-eqz v0, :cond_2

    invoke-direct {p0}, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->getLowLatencyOutputFramesPerBuffer()I

    move-result v0

    goto :goto_2

    :cond_2
    iget v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->sampleRate:I

    iget v1, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->outputChannels:I

    invoke-static {v0, v1}, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->getMinOutputFrameSize(II)I

    move-result v0

    :goto_2
    iput v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->outputBufferSize:I

    iget-boolean v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->lowLatencyInput:Z

    if-eqz v0, :cond_3

    invoke-direct {p0}, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->getLowLatencyInputFramesPerBuffer()I

    move-result v0

    goto :goto_3

    :cond_3
    iget v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->sampleRate:I

    iget v1, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->inputChannels:I

    invoke-static {v0, v1}, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->getMinInputFrameSize(II)I

    move-result v0

    :goto_3
    iput v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->inputBufferSize:I

    invoke-direct {p0}, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->getPreferAudioLayer()I

    move-result v0

    iput v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->preferAudioLayer:I

    return-void
.end method

.method private terminate()V
    .locals 4

    const-string v0, "terminate("

    monitor-enter p0

    :try_start_0
    const-string v1, "WebRtcAudioManager"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/bytedance/bae/webrtc/WebRtcAudioUtils;->getThreadInfo()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/bytedance/bae/base/BaeLogging;->i(Ljava/lang/String;Ljava/lang/String;)V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    const/4 v2, 0x0

    if-lt v0, v1, :cond_0

    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->recordingCallback:Lcom/bytedance/bae/webrtc/WebRtcAudioManager$AudioManagerRecordingCallback;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    :try_start_1
    iget-object v1, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->audioManager:Landroid/media/AudioManager;

    invoke-virtual {v1, v0}, Landroid/media/AudioManager;->unregisterAudioRecordingCallback(Landroid/media/AudioManager$AudioRecordingCallback;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v0

    :try_start_2
    new-instance v1, Ljava/io/StringWriter;

    invoke-direct {v1}, Ljava/io/StringWriter;-><init>()V

    new-instance v3, Ljava/io/PrintWriter;

    invoke-direct {v3, v1}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    invoke-virtual {v0, v3}, Ljava/lang/Exception;->printStackTrace(Ljava/io/PrintWriter;)V

    const-string v0, "WebRtcAudioManager"

    invoke-virtual {v1}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/bytedance/bae/base/BaeLogging;->e(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    iput-object v2, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->recordingCallback:Lcom/bytedance/bae/webrtc/WebRtcAudioManager$AudioManagerRecordingCallback;

    :cond_0
    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->mVolumeChangedObserver:Lcom/bytedance/bae/webrtc/observer/VolumeChangedObserver;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/bytedance/bae/webrtc/observer/VolumeChangedObserver;->release()V

    iput-object v2, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->mVolumeChangedObserver:Lcom/bytedance/bae/webrtc/observer/VolumeChangedObserver;

    :cond_1
    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->mByteAudioEarback:Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack;->ByteAudioEarBackRelease()V

    :cond_2
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->nativeAudioManager:J

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method


# virtual methods
.method public isLowLatencyInputSupported()Z
    .locals 2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_0

    invoke-direct {p0}, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->isLowLatencyOutputSupported()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public onHardwareEarbackReleased(Z)V
    .locals 5

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->nativeAudioManager:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    invoke-direct {p0, p1, v0, v1}, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->nativeOnHardwareEarbackReleased(ZJ)V

    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public onHardwareEarbackSupported(Z)V
    .locals 5

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->nativeAudioManager:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    invoke-direct {p0, p1, v0, v1}, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->nativeOnHardwareEarbackSupported(ZJ)V

    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public onVolumeChanged(II)V
    .locals 6

    if-nez p1, :cond_0

    sget v0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->MAX_VOLUMED_VOIP:I

    goto :goto_0

    :cond_0
    sget v0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->MAX_VOLUMED:I

    :goto_0
    int-to-double v0, v0

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    int-to-double v4, p2

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v4, v4, v2

    div-double/2addr v4, v0

    const-wide/high16 v0, 0x4059000000000000L    # 100.0

    mul-double v4, v4, v0

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->nativeAudioManager:J

    const-wide/16 v2, 0x0

    cmp-long p2, v0, v2

    if-eqz p2, :cond_1

    double-to-int p2, v4

    invoke-direct {p0, p1, p2, v0, v1}, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->onVolumeChanged(IIJ)V

    :cond_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method
