.class public Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;
.super Ljava/lang/Object;
.source "WebRtcAudioRecord.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$AudioRecordThread;,
        Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$WebRtcAudioRecordSamplesReadyCallback;,
        Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$AudioSamples;,
        Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$WebRtcAudioRecordErrorCallback;,
        Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$AudioRecordStartErrorCode;
    }
.end annotation


# static fields
.field private static final AUDIO_RECORD_THREAD_JOIN_TIMEOUT_MS:J = 0x7d0L

.field private static final BITS_PER_SAMPLE:I = 0x10

.field private static final BUFFERS_PER_SECOND:I = 0x64

.field private static final BUFFER_SIZE_FACTOR:I = 0x2

.field private static final CALLBACK_BUFFER_SIZE_MS:I = 0xa

.field private static final DEBUG:Z = false

.field private static final DEFAULT_AUDIO_SOURCE:I

.field private static final INVALID_AUDIO_SESSION_ID:I = -0x1

.field private static final INVALID_AUDIO_SOURCE:I = -0x1

.field private static final TAG:Ljava/lang/String; = "WebRtcAudioRecord"

.field private static audioSamplesReadyCallback:Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$WebRtcAudioRecordSamplesReadyCallback;

.field private static defaultMediaModeAudioSource:I

.field private static errorCallback:Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$WebRtcAudioRecordErrorCallback;

.field private static volatile microphoneMute:Z


# instance fields
.field private apiResult:Ljava/lang/String;

.field private audioRecord:Landroid/media/AudioRecord;

.field private audioThread:Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$AudioRecordThread;

.field private byteBuffer:Ljava/nio/ByteBuffer;

.field private effects:Lcom/bytedance/bae/webrtc/WebRtcAudioEffects;

.field private emptyBytes:[B

.field private final nativeAudioRecord:J

.field private recordThreadPriority:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    invoke-static {}, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->getDefaultAudioSource()I

    move-result v0

    sput v0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->DEFAULT_AUDIO_SOURCE:I

    sput v0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->defaultMediaModeAudioSource:I

    return-void
.end method

.method constructor <init>(J)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->apiResult:Ljava/lang/String;

    const/16 v0, -0x13

    iput v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->recordThreadPriority:I

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ctor"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/bae/webrtc/WebRtcAudioUtils;->getThreadInfo()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WebRtcAudioRecord"

    invoke-static {v1, v0}, Lcom/bytedance/bae/base/BaeLogging;->i(Ljava/lang/String;Ljava/lang/String;)V

    iput-wide p1, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->nativeAudioRecord:J

    invoke-static {}, Lcom/bytedance/bae/webrtc/WebRtcAudioEffects;->IsAudioEffectSupported()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-static {}, Lcom/bytedance/bae/webrtc/WebRtcAudioEffects;->create()Lcom/bytedance/bae/webrtc/WebRtcAudioEffects;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->effects:Lcom/bytedance/bae/webrtc/WebRtcAudioEffects;

    :cond_0
    return-void
.end method

.method static synthetic access$000(Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;)I
    .locals 0

    iget p0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->recordThreadPriority:I

    return p0
.end method

.method static synthetic access$100(Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;)Landroid/media/AudioRecord;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->audioRecord:Landroid/media/AudioRecord;

    return-object p0
.end method

.method static synthetic access$200(Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->reportWebRtcAudioRecordError(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$300(Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;)Ljava/nio/ByteBuffer;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->byteBuffer:Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method static synthetic access$400()Z
    .locals 1

    sget-boolean v0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->microphoneMute:Z

    return v0
.end method

.method static synthetic access$500(Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;)[B
    .locals 0

    iget-object p0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->emptyBytes:[B

    return-object p0
.end method

.method static synthetic access$600(Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;)J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->nativeAudioRecord:J

    return-wide v0
.end method

.method static synthetic access$700(Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;IJ)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->nativeDataIsRecorded(IJ)V

    return-void
.end method

.method static synthetic access$800()Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$WebRtcAudioRecordSamplesReadyCallback;
    .locals 1

    sget-object v0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->audioSamplesReadyCallback:Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$WebRtcAudioRecordSamplesReadyCallback;

    return-object v0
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

.method private channelCountToConfiguration(I)I
    .locals 1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    const/16 p1, 0x10

    goto :goto_0

    :cond_0
    const/16 p1, 0xc

    :goto_0
    return p1
.end method

.method private enableBuiltInAEC(Z)Z
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "enableBuiltInAEC("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WebRtcAudioRecord"

    invoke-static {v1, v0}, Lcom/bytedance/bae/base/BaeLogging;->i(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->effects:Lcom/bytedance/bae/webrtc/WebRtcAudioEffects;

    if-nez v0, :cond_0

    const-string p1, "Built-in AEC is not supported on this platform"

    invoke-static {v1, p1}, Lcom/bytedance/bae/base/BaeLogging;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    return p1

    :cond_0
    invoke-virtual {v0, p1}, Lcom/bytedance/bae/webrtc/WebRtcAudioEffects;->setAEC(Z)Z

    move-result p1

    return p1
.end method

.method private enableBuiltInNS(Z)Z
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "enableBuiltInNS("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WebRtcAudioRecord"

    invoke-static {v1, v0}, Lcom/bytedance/bae/base/BaeLogging;->i(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->effects:Lcom/bytedance/bae/webrtc/WebRtcAudioEffects;

    if-nez v0, :cond_0

    const-string p1, "Built-in NS is not supported on this platform"

    invoke-static {v1, p1}, Lcom/bytedance/bae/base/BaeLogging;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    return p1

    :cond_0
    invoke-virtual {v0, p1}, Lcom/bytedance/bae/webrtc/WebRtcAudioEffects;->setNS(Z)Z

    move-result p1

    return p1
.end method

.method private getApiResult()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->apiResult:Ljava/lang/String;

    return-object v0
.end method

.method private getAudioSessionId()I
    .locals 1

    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->audioRecord:Landroid/media/AudioRecord;

    if-nez v0, :cond_0

    const/4 v0, -0x1

    return v0

    :cond_0
    invoke-virtual {v0}, Landroid/media/AudioRecord;->getAudioSessionId()I

    move-result v0

    return v0
.end method

.method private getAudioSource()I
    .locals 1

    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->audioRecord:Landroid/media/AudioRecord;

    if-nez v0, :cond_0

    const/4 v0, -0x1

    return v0

    :cond_0
    invoke-virtual {v0}, Landroid/media/AudioRecord;->getAudioSource()I

    move-result v0

    return v0
.end method

.method private static getDefaultAudioSource()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method private initRecording(IIIZI)I
    .locals 13

    move-object v1, p0

    move v0, p1

    move v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "InitRecording(sampleRate="

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ", channels="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ", framesize="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ", forbidVoip="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v7, ", preferredMediaModeSource="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, "):"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v1, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->apiResult:Ljava/lang/String;

    const-string v7, "WebRtcAudioRecord"

    invoke-static {v7, v6}, Lcom/bytedance/bae/base/BaeLogging;->w(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v6, v1, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->audioRecord:Landroid/media/AudioRecord;

    const/4 v8, -0x1

    if-eqz v6, :cond_0

    const-string v0, "InitRecording called twice without StopRecording."

    invoke-direct {p0, v0}, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->reportWebRtcAudioRecordInitError(Ljava/lang/String;)V

    return v8

    :cond_0
    mul-int/lit8 v6, v2, 0x2

    div-int/lit8 v7, v0, 0x64

    if-lez v3, :cond_1

    rem-int/lit8 v9, v3, 0xa

    if-nez v9, :cond_1

    mul-int v3, v3, v0

    div-int/lit16 v7, v3, 0x3e8

    :cond_1
    move v9, v7

    mul-int v6, v6, v9

    invoke-static {v6}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v3

    iput-object v3, v1, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->byteBuffer:Ljava/nio/ByteBuffer;

    const-string v3, "WebRtcAudioRecord"

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "byteBuffer.capacity: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v7, v1, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->byteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v6}, Lcom/bytedance/bae/base/BaeLogging;->i(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v3, v1, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->byteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v3

    new-array v3, v3, [B

    iput-object v3, v1, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->emptyBytes:[B

    iget-object v3, v1, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->byteBuffer:Ljava/nio/ByteBuffer;

    iget-wide v6, v1, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->nativeAudioRecord:J

    invoke-direct {p0, v3, v6, v7}, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->nativeCacheDirectBufferAddress(Ljava/nio/ByteBuffer;J)V

    invoke-direct {p0, p2}, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->channelCountToConfiguration(I)I

    move-result v6

    const/4 v2, 0x2

    invoke-static {p1, v6, v2}, Landroid/media/AudioRecord;->getMinBufferSize(III)I

    move-result v3

    if-eq v3, v8, :cond_8

    const/4 v7, -0x2

    if-ne v3, v7, :cond_2

    goto/16 :goto_2

    :cond_2
    const-string v7, "WebRtcAudioRecord"

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "AudioRecord.getMinBufferSize: "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v7, v10}, Lcom/bytedance/bae/base/BaeLogging;->i(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v7, v1, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->byteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v7

    mul-int/lit8 v7, v7, 0x2

    invoke-static {v3, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    const-string v2, "WebRtcAudioRecord"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v10, "bufferSizeInBytes: "

    invoke-direct {v3, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/bytedance/bae/base/BaeLogging;->i(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_0
    monitor-enter p0
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    sget v2, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->defaultMediaModeAudioSource:I

    const/4 v10, 0x1

    if-ne v5, v10, :cond_3

    const/4 v2, 0x6

    :cond_3
    new-instance v11, Landroid/media/AudioRecord;

    if-eqz v4, :cond_4

    move v3, v2

    goto :goto_0

    :cond_4
    const/4 v2, 0x7

    const/4 v3, 0x7

    :goto_0
    const/4 v12, 0x2

    move-object v2, v11

    move v4, p1

    move v5, v6

    move v6, v12

    invoke-direct/range {v2 .. v7}, Landroid/media/AudioRecord;-><init>(IIIII)V

    iput-object v11, v1, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->audioRecord:Landroid/media/AudioRecord;

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    invoke-virtual {v11}, Landroid/media/AudioRecord;->getState()I

    move-result v0

    if-eq v0, v10, :cond_6

    const-string v0, "Failed to create a new AudioRecord instance"

    invoke-direct {p0, v0}, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->reportWebRtcAudioRecordInitError(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->releaseAudioResources()V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, v1, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->apiResult:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "Failed to create a new AudioRecord instance state:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v1, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->audioRecord:Landroid/media/AudioRecord;

    if-nez v2, :cond_5

    const-string v2, "null"

    goto :goto_1

    :cond_5
    invoke-virtual {v2}, Landroid/media/AudioRecord;->getState()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    :goto_1
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->apiResult:Ljava/lang/String;

    return v8

    :cond_6
    iget-object v0, v1, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->effects:Lcom/bytedance/bae/webrtc/WebRtcAudioEffects;

    if-eqz v0, :cond_7

    iget-object v2, v1, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->audioRecord:Landroid/media/AudioRecord;

    invoke-virtual {v2}, Landroid/media/AudioRecord;->getAudioSessionId()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/bytedance/bae/webrtc/WebRtcAudioEffects;->enable(I)V

    :cond_7
    invoke-direct {p0}, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->logMainParameters()V

    invoke-direct {p0}, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->logMainParametersExtended()V

    return v9

    :catchall_0
    move-exception v0

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    throw v0
    :try_end_3
    .catch Ljava/lang/IllegalArgumentException; {:try_start_3 .. :try_end_3} :catch_0

    :catch_0
    move-exception v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "AudioRecord ctor error: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/IllegalArgumentException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->reportWebRtcAudioRecordInitError(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->releaseAudioResources()V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, v1, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->apiResult:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "AudioRecord ctor error: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/IllegalArgumentException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->apiResult:Ljava/lang/String;

    return v8

    :cond_8
    :goto_2
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "AudioRecord.getMinBufferSize failed: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->reportWebRtcAudioRecordInitError(Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, v1, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->apiResult:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "AudioRecord.getMinBufferSize failed: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->apiResult:Ljava/lang/String;

    return v8
.end method

.method private logMainParameters()V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "AudioRecord: session ID: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->audioRecord:Landroid/media/AudioRecord;

    invoke-virtual {v1}, Landroid/media/AudioRecord;->getAudioSessionId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", channels: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->audioRecord:Landroid/media/AudioRecord;

    invoke-virtual {v1}, Landroid/media/AudioRecord;->getChannelCount()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", sample rate: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->audioRecord:Landroid/media/AudioRecord;

    invoke-virtual {v1}, Landroid/media/AudioRecord;->getSampleRate()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", source:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->audioRecord:Landroid/media/AudioRecord;

    invoke-virtual {v1}, Landroid/media/AudioRecord;->getAudioSource()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WebRtcAudioRecord"

    invoke-static {v1, v0}, Lcom/bytedance/bae/base/BaeLogging;->w(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private logMainParametersExtended()V
    .locals 2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "AudioRecord: buffer size in frames: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->audioRecord:Landroid/media/AudioRecord;

    invoke-virtual {v1}, Landroid/media/AudioRecord;->getBufferSizeInFrames()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WebRtcAudioRecord"

    invoke-static {v1, v0}, Lcom/bytedance/bae/base/BaeLogging;->w(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private native nativeCacheDirectBufferAddress(Ljava/nio/ByteBuffer;J)V
.end method

.method private native nativeDataIsRecorded(IJ)V
.end method

.method private releaseAudioResources()V
    .locals 2

    const-string v0, "WebRtcAudioRecord"

    const-string v1, "releaseAudioResources"

    invoke-static {v0, v1}, Lcom/bytedance/bae/base/BaeLogging;->i(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->audioRecord:Landroid/media/AudioRecord;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/media/AudioRecord;->release()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->audioRecord:Landroid/media/AudioRecord;

    :cond_0
    return-void
.end method

.method private reportWebRtcAudioRecordError(Ljava/lang/String;)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Run-time recording error: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WebRtcAudioRecord"

    invoke-static {v1, v0}, Lcom/bytedance/bae/base/BaeLogging;->e(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v1}, Lcom/bytedance/bae/webrtc/WebRtcAudioUtils;->logAudioState(Ljava/lang/String;)V

    sget-object v0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->errorCallback:Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$WebRtcAudioRecordErrorCallback;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$WebRtcAudioRecordErrorCallback;->onWebRtcAudioRecordError(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private reportWebRtcAudioRecordInitError(Ljava/lang/String;)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Init recording error: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WebRtcAudioRecord"

    invoke-static {v1, v0}, Lcom/bytedance/bae/base/BaeLogging;->e(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v1}, Lcom/bytedance/bae/webrtc/WebRtcAudioUtils;->logAudioState(Ljava/lang/String;)V

    sget-object v0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->errorCallback:Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$WebRtcAudioRecordErrorCallback;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$WebRtcAudioRecordErrorCallback;->onWebRtcAudioRecordInitError(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private reportWebRtcAudioRecordStartError(Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$AudioRecordStartErrorCode;Ljava/lang/String;)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Start recording error: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ". "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WebRtcAudioRecord"

    invoke-static {v1, v0}, Lcom/bytedance/bae/base/BaeLogging;->e(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v1}, Lcom/bytedance/bae/webrtc/WebRtcAudioUtils;->logAudioState(Ljava/lang/String;)V

    sget-object v0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->errorCallback:Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$WebRtcAudioRecordErrorCallback;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1, p2}, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$WebRtcAudioRecordErrorCallback;->onWebRtcAudioRecordStartError(Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$AudioRecordStartErrorCode;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static setErrorCallback(Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$WebRtcAudioRecordErrorCallback;)V
    .locals 2

    const-string v0, "WebRtcAudioRecord"

    const-string v1, "Set error callback"

    invoke-static {v0, v1}, Lcom/bytedance/bae/base/BaeLogging;->i(Ljava/lang/String;Ljava/lang/String;)V

    sput-object p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->errorCallback:Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$WebRtcAudioRecordErrorCallback;

    return-void
.end method

.method public static setMicrophoneMute(Z)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setMicrophoneMute("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WebRtcAudioRecord"

    invoke-static {v1, v0}, Lcom/bytedance/bae/base/BaeLogging;->w(Ljava/lang/String;Ljava/lang/String;)V

    sput-boolean p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->microphoneMute:Z

    return-void
.end method

.method public static setOnAudioSamplesReady(Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$WebRtcAudioRecordSamplesReadyCallback;)V
    .locals 0

    sput-object p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->audioSamplesReadyCallback:Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$WebRtcAudioRecordSamplesReadyCallback;

    return-void
.end method

.method private startRecording()Z
    .locals 6

    const-string v0, "StartRecording:"

    iput-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->apiResult:Ljava/lang/String;

    const-string v1, "WebRtcAudioRecord"

    invoke-static {v1, v0}, Lcom/bytedance/bae/base/BaeLogging;->i(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->audioRecord:Landroid/media/AudioRecord;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->assertTrue(Z)V

    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->audioThread:Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$AudioRecordThread;

    if-nez v0, :cond_1

    const/4 v0, 0x1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    invoke-static {v0}, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->assertTrue(Z)V

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->audioRecord:Landroid/media/AudioRecord;

    invoke-virtual {v0}, Landroid/media/AudioRecord;->startRecording()V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->audioRecord:Landroid/media/AudioRecord;

    invoke-virtual {v0}, Landroid/media/AudioRecord;->getRecordingState()I

    move-result v0

    const/4 v3, 0x3

    if-eq v0, v3, :cond_3

    sget-object v0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$AudioRecordStartErrorCode;->AUDIO_RECORD_START_STATE_MISMATCH:Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$AudioRecordStartErrorCode;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "AudioRecord.startRecording failed - incorrect state :"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->audioRecord:Landroid/media/AudioRecord;

    invoke-virtual {v4}, Landroid/media/AudioRecord;->getRecordingState()I

    move-result v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->reportWebRtcAudioRecordStartError(Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$AudioRecordStartErrorCode;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->apiResult:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->audioRecord:Landroid/media/AudioRecord;

    invoke-virtual {v1}, Landroid/media/AudioRecord;->getRecordingState()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->apiResult:Ljava/lang/String;

    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->effects:Lcom/bytedance/bae/webrtc/WebRtcAudioEffects;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/bytedance/bae/webrtc/WebRtcAudioEffects;->release()V

    :cond_2
    invoke-direct {p0}, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->releaseAudioResources()V

    return v2

    :cond_3
    new-instance v0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$AudioRecordThread;

    const-string v2, "BaeRecordJavaThread"

    invoke-direct {v0, p0, v2}, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$AudioRecordThread;-><init>(Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->audioThread:Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$AudioRecordThread;

    invoke-virtual {v0}, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$AudioRecordThread;->start()V

    return v1

    :catch_0
    move-exception v0

    sget-object v1, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$AudioRecordStartErrorCode;->AUDIO_RECORD_START_EXCEPTION:Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$AudioRecordStartErrorCode;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "AudioRecord.startRecording failed: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/IllegalStateException;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v1, v3}, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->reportWebRtcAudioRecordStartError(Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$AudioRecordStartErrorCode;Ljava/lang/String;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->apiResult:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/IllegalStateException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->apiResult:Ljava/lang/String;

    invoke-direct {p0}, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->releaseAudioResources()V

    return v2
.end method

.method private stopRecording()Z
    .locals 5

    const-string v0, "StopRecording:"

    iput-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->apiResult:Ljava/lang/String;

    const-string v1, "WebRtcAudioRecord"

    invoke-static {v1, v0}, Lcom/bytedance/bae/base/BaeLogging;->i(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->audioThread:Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$AudioRecordThread;

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->assertTrue(Z)V

    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->audioThread:Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$AudioRecordThread;

    invoke-virtual {v0}, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$AudioRecordThread;->stopThread()V

    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->audioThread:Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$AudioRecordThread;

    const-wide/16 v3, 0x7d0

    invoke-static {v0, v3, v4}, Lcom/bytedance/bae/base/ThreadUtils;->joinUninterruptibly(Ljava/lang/Thread;J)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "Join of AudioRecordJavaThread timed out"

    invoke-static {v1, v0}, Lcom/bytedance/bae/base/BaeLogging;->e(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v1}, Lcom/bytedance/bae/webrtc/WebRtcAudioUtils;->logAudioState(Ljava/lang/String;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->apiResult:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->apiResult:Ljava/lang/String;

    :cond_1
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->audioThread:Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$AudioRecordThread;

    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->effects:Lcom/bytedance/bae/webrtc/WebRtcAudioEffects;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/bytedance/bae/webrtc/WebRtcAudioEffects;->release()V

    :cond_2
    invoke-direct {p0}, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->releaseAudioResources()V

    return v2
.end method


# virtual methods
.method public setRecordThreadPriority(I)I
    .locals 1

    const/4 v0, 0x3

    if-lt p1, v0, :cond_0

    const/16 p1, -0x13

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    const/16 p1, 0xa

    goto :goto_0

    :cond_1
    const/4 v0, 0x1

    if-ne p1, v0, :cond_2

    const/16 p1, 0x13

    :goto_0
    iput p1, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->recordThreadPriority:I

    const/4 p1, 0x0

    return p1

    :cond_2
    const/4 p1, -0x1

    return p1
.end method
