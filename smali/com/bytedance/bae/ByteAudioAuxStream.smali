.class public Lcom/bytedance/bae/ByteAudioAuxStream;
.super Ljava/lang/Object;
.source "ByteAudioAuxStream.java"


# instance fields
.field public gain:I

.field public mute:Z

.field public nativeAuxStreamSink:J

.field public nativeEnginePtr:J

.field public nativeStreamPtr:J

.field public sinkProxy:Lcom/bytedance/bae/ByteAudioAuxSinkProxy;

.field public final streamLock:Ljava/lang/Object;

.field public stream_id:I


# direct methods
.method public constructor <init>(JLjava/lang/String;)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/bytedance/bae/ByteAudioAuxStream;->sinkProxy:Lcom/bytedance/bae/ByteAudioAuxSinkProxy;

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/bytedance/bae/ByteAudioAuxStream;->nativeEnginePtr:J

    iput-wide v0, p0, Lcom/bytedance/bae/ByteAudioAuxStream;->nativeStreamPtr:J

    iput-wide v0, p0, Lcom/bytedance/bae/ByteAudioAuxStream;->nativeAuxStreamSink:J

    new-instance v2, Ljava/lang/Object;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iput-object v2, p0, Lcom/bytedance/bae/ByteAudioAuxStream;->streamLock:Ljava/lang/Object;

    iput-wide p1, p0, Lcom/bytedance/bae/ByteAudioAuxStream;->nativeEnginePtr:J

    cmp-long v2, p1, v0

    if-eqz v2, :cond_0

    invoke-static {p1, p2, p3}, Lcom/bytedance/bae/ByteAudioNativeFunctions;->nativeCreateAuxStream(JLjava/lang/String;)J

    move-result-wide p1

    iput-wide p1, p0, Lcom/bytedance/bae/ByteAudioAuxStream;->nativeStreamPtr:J

    :cond_0
    return-void
.end method


# virtual methods
.method public addInputStreamNameForMix(Ljava/lang/String;)V
    .locals 6

    iget-object v0, p0, Lcom/bytedance/bae/ByteAudioAuxStream;->streamLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-wide v1, p0, Lcom/bytedance/bae/ByteAudioAuxStream;->nativeStreamPtr:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-eqz v5, :cond_0

    invoke-static {v1, v2, p1}, Lcom/bytedance/bae/ByteAudioNativeFunctions;->nativeAddInputStreamNameForMix(JLjava/lang/String;)I

    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public auxStreamGetValue(I)Lcom/bytedance/bae/ByteAudioStreamOption;
    .locals 6

    iget-object v0, p0, Lcom/bytedance/bae/ByteAudioAuxStream;->streamLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-wide v1, p0, Lcom/bytedance/bae/ByteAudioAuxStream;->nativeStreamPtr:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-eqz v5, :cond_0

    invoke-static {v1, v2, p1}, Lcom/bytedance/bae/ByteAudioNativeFunctions;->nativeAuxStreamGetValue(JI)Lcom/bytedance/bae/ByteAudioStreamOption;

    move-result-object p1

    monitor-exit v0

    return-object p1

    :cond_0
    monitor-exit v0

    const/4 p1, 0x0

    return-object p1

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public auxStreamSetValue(ILcom/bytedance/bae/ByteAudioStreamOption;)I
    .locals 6

    iget-object v0, p0, Lcom/bytedance/bae/ByteAudioAuxStream;->streamLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-wide v1, p0, Lcom/bytedance/bae/ByteAudioAuxStream;->nativeStreamPtr:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-eqz v5, :cond_0

    invoke-static {v1, v2, p1, p2}, Lcom/bytedance/bae/ByteAudioNativeFunctions;->nativeAuxStreamSetValue(JILcom/bytedance/bae/ByteAudioStreamOption;)I

    move-result p1

    monitor-exit v0

    return p1

    :cond_0
    monitor-exit v0

    const/4 p1, -0x1

    return p1

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public clearInputStreamNameForMix()V
    .locals 6

    iget-object v0, p0, Lcom/bytedance/bae/ByteAudioAuxStream;->streamLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-wide v1, p0, Lcom/bytedance/bae/ByteAudioAuxStream;->nativeStreamPtr:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-eqz v5, :cond_0

    invoke-static {v1, v2}, Lcom/bytedance/bae/ByteAudioNativeFunctions;->nativeClearInputStreamNameForMix(J)I

    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public getID()J
    .locals 6

    iget-object v0, p0, Lcom/bytedance/bae/ByteAudioAuxStream;->streamLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-wide v1, p0, Lcom/bytedance/bae/ByteAudioAuxStream;->nativeStreamPtr:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-eqz v5, :cond_0

    invoke-static {v1, v2}, Lcom/bytedance/bae/ByteAudioNativeFunctions;->nativeAuxStreamGetId(J)J

    move-result-wide v1

    monitor-exit v0

    return-wide v1

    :cond_0
    monitor-exit v0

    const-wide/16 v0, -0x1

    return-wide v0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public getName()Ljava/lang/String;
    .locals 6

    iget-object v0, p0, Lcom/bytedance/bae/ByteAudioAuxStream;->streamLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-wide v1, p0, Lcom/bytedance/bae/ByteAudioAuxStream;->nativeStreamPtr:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-eqz v5, :cond_0

    invoke-static {v1, v2}, Lcom/bytedance/bae/ByteAudioNativeFunctions;->nativeAuxStreamGetName(J)Ljava/lang/String;

    move-result-object v1

    monitor-exit v0

    return-object v1

    :cond_0
    monitor-exit v0

    const/4 v0, 0x0

    return-object v0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public pauseStream()I
    .locals 6

    iget-object v0, p0, Lcom/bytedance/bae/ByteAudioAuxStream;->streamLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-wide v1, p0, Lcom/bytedance/bae/ByteAudioAuxStream;->nativeStreamPtr:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-eqz v5, :cond_0

    invoke-static {v1, v2}, Lcom/bytedance/bae/ByteAudioNativeFunctions;->nativeAuxStreamPause(J)I

    move-result v1

    monitor-exit v0

    return v1

    :cond_0
    monitor-exit v0

    const/4 v0, -0x1

    return v0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public releaseStream()V
    .locals 8

    iget-object v0, p0, Lcom/bytedance/bae/ByteAudioAuxStream;->streamLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-wide v1, p0, Lcom/bytedance/bae/ByteAudioAuxStream;->nativeStreamPtr:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-eqz v5, :cond_2

    iget-wide v5, p0, Lcom/bytedance/bae/ByteAudioAuxStream;->nativeEnginePtr:J

    cmp-long v7, v5, v3

    if-eqz v7, :cond_2

    invoke-static {v5, v6, v1, v2}, Lcom/bytedance/bae/ByteAudioNativeFunctions;->nativeDestroyAuxStream(JJ)V

    iput-wide v3, p0, Lcom/bytedance/bae/ByteAudioAuxStream;->nativeStreamPtr:J

    iget-wide v1, p0, Lcom/bytedance/bae/ByteAudioAuxStream;->nativeAuxStreamSink:J

    cmp-long v5, v1, v3

    if-eqz v5, :cond_0

    invoke-static {v1, v2}, Lcom/bytedance/bae/ByteAudioNativeFunctions;->nativeReleaseAuxStreamSink(J)V

    iput-wide v3, p0, Lcom/bytedance/bae/ByteAudioAuxStream;->nativeAuxStreamSink:J

    :cond_0
    iget-object v1, p0, Lcom/bytedance/bae/ByteAudioAuxStream;->sinkProxy:Lcom/bytedance/bae/ByteAudioAuxSinkProxy;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lcom/bytedance/bae/ByteAudioAuxSinkProxy;->releaseProxySink()V

    :cond_1
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/bytedance/bae/ByteAudioAuxStream;->sinkProxy:Lcom/bytedance/bae/ByteAudioAuxSinkProxy;

    :cond_2
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public resumeStream()I
    .locals 6

    iget-object v0, p0, Lcom/bytedance/bae/ByteAudioAuxStream;->streamLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-wide v1, p0, Lcom/bytedance/bae/ByteAudioAuxStream;->nativeStreamPtr:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-eqz v5, :cond_0

    invoke-static {v1, v2}, Lcom/bytedance/bae/ByteAudioNativeFunctions;->nativeAuxStreamResume(J)I

    move-result v1

    monitor-exit v0

    return v1

    :cond_0
    monitor-exit v0

    const/4 v0, -0x1

    return v0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public setGain(I)I
    .locals 6

    iget-object v0, p0, Lcom/bytedance/bae/ByteAudioAuxStream;->streamLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-wide v1, p0, Lcom/bytedance/bae/ByteAudioAuxStream;->nativeStreamPtr:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-eqz v5, :cond_0

    iput p1, p0, Lcom/bytedance/bae/ByteAudioAuxStream;->gain:I

    invoke-static {v1, v2, p1}, Lcom/bytedance/bae/ByteAudioNativeFunctions;->nativeAuxStreamSetGain(JI)I

    move-result p1

    monitor-exit v0

    return p1

    :cond_0
    monitor-exit v0

    const/4 p1, -0x1

    return p1

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public setPath(Ljava/lang/String;)V
    .locals 6

    iget-object v0, p0, Lcom/bytedance/bae/ByteAudioAuxStream;->streamLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-wide v1, p0, Lcom/bytedance/bae/ByteAudioAuxStream;->nativeStreamPtr:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-eqz v5, :cond_0

    invoke-static {v1, v2, p1}, Lcom/bytedance/bae/ByteAudioNativeFunctions;->nativeAuxStreamSetPath(JLjava/lang/String;)I

    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public setSink(Lcom/bytedance/bae/ByteAudioSinkInterface$ByteAudioAuxSink;)V
    .locals 6

    iget-object v0, p0, Lcom/bytedance/bae/ByteAudioAuxStream;->streamLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    new-instance v1, Lcom/bytedance/bae/ByteAudioAuxSinkProxy;

    invoke-direct {v1, p1, p0}, Lcom/bytedance/bae/ByteAudioAuxSinkProxy;-><init>(Lcom/bytedance/bae/ByteAudioSinkInterface$ByteAudioAuxSink;Lcom/bytedance/bae/ByteAudioAuxStream;)V

    iput-object v1, p0, Lcom/bytedance/bae/ByteAudioAuxStream;->sinkProxy:Lcom/bytedance/bae/ByteAudioAuxSinkProxy;

    iget-wide v2, p0, Lcom/bytedance/bae/ByteAudioAuxStream;->nativeStreamPtr:J

    const-wide/16 v4, 0x0

    cmp-long p1, v2, v4

    if-eqz p1, :cond_0

    invoke-static {v2, v3, v1}, Lcom/bytedance/bae/ByteAudioNativeFunctions;->nativeAuxStreamSetSink(JLcom/bytedance/bae/ByteAudioAuxSinkProxy;)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/bytedance/bae/ByteAudioAuxStream;->nativeAuxStreamSink:J

    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public setStreamFormat(Lcom/bytedance/bae/ByteAudioStreamFormat;)I
    .locals 6

    iget-object v0, p0, Lcom/bytedance/bae/ByteAudioAuxStream;->streamLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-wide v1, p0, Lcom/bytedance/bae/ByteAudioAuxStream;->nativeStreamPtr:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-eqz v5, :cond_0

    invoke-static {v1, v2, p1}, Lcom/bytedance/bae/ByteAudioNativeFunctions;->nativeAuxStreamSetFormat(JLcom/bytedance/bae/ByteAudioStreamFormat;)I

    move-result p1

    monitor-exit v0

    return p1

    :cond_0
    monitor-exit v0

    const/4 p1, -0x1

    return p1

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public startStream()I
    .locals 6

    iget-object v0, p0, Lcom/bytedance/bae/ByteAudioAuxStream;->streamLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-wide v1, p0, Lcom/bytedance/bae/ByteAudioAuxStream;->nativeStreamPtr:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-eqz v5, :cond_0

    invoke-static {v1, v2}, Lcom/bytedance/bae/ByteAudioNativeFunctions;->nativeAuxStreamStart(J)I

    move-result v1

    monitor-exit v0

    return v1

    :cond_0
    monitor-exit v0

    const/4 v0, -0x1

    return v0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public stopStream()I
    .locals 6

    iget-object v0, p0, Lcom/bytedance/bae/ByteAudioAuxStream;->streamLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-wide v1, p0, Lcom/bytedance/bae/ByteAudioAuxStream;->nativeStreamPtr:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-eqz v5, :cond_0

    invoke-static {v1, v2}, Lcom/bytedance/bae/ByteAudioNativeFunctions;->nativeAuxStreamStop(J)I

    move-result v1

    monitor-exit v0

    return v1

    :cond_0
    monitor-exit v0

    const/4 v0, -0x1

    return v0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
