.class public Lcom/bytedance/bae/ByteAudioInputStream;
.super Ljava/lang/Object;
.source "ByteAudioInputStream.java"


# instance fields
.field public gain:I

.field public mute:Z

.field public nativeEnginePtr:J

.field public nativeInputStreamSink:J

.field public nativeStreamPtr:J

.field public sinkProxy:Lcom/bytedance/bae/ByteAudioInputSinkProxy;

.field public final streamLock:Ljava/lang/Object;

.field public stream_id:I


# direct methods
.method public constructor <init>(JLjava/lang/String;)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/bytedance/bae/ByteAudioInputStream;->sinkProxy:Lcom/bytedance/bae/ByteAudioInputSinkProxy;

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/bytedance/bae/ByteAudioInputStream;->nativeEnginePtr:J

    iput-wide v0, p0, Lcom/bytedance/bae/ByteAudioInputStream;->nativeStreamPtr:J

    iput-wide v0, p0, Lcom/bytedance/bae/ByteAudioInputStream;->nativeInputStreamSink:J

    new-instance v2, Ljava/lang/Object;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iput-object v2, p0, Lcom/bytedance/bae/ByteAudioInputStream;->streamLock:Ljava/lang/Object;

    iput-wide p1, p0, Lcom/bytedance/bae/ByteAudioInputStream;->nativeEnginePtr:J

    cmp-long v2, p1, v0

    if-eqz v2, :cond_0

    invoke-static {p1, p2, p3}, Lcom/bytedance/bae/ByteAudioNativeFunctions;->nativeCreateInputStream(JLjava/lang/String;)J

    move-result-wide p1

    iput-wide p1, p0, Lcom/bytedance/bae/ByteAudioInputStream;->nativeStreamPtr:J

    :cond_0
    return-void
.end method


# virtual methods
.method public getID()J
    .locals 6

    iget-object v0, p0, Lcom/bytedance/bae/ByteAudioInputStream;->streamLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-wide v1, p0, Lcom/bytedance/bae/ByteAudioInputStream;->nativeStreamPtr:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-eqz v5, :cond_0

    invoke-static {v1, v2}, Lcom/bytedance/bae/ByteAudioNativeFunctions;->nativeInputStreamGetId(J)J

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

    iget-object v0, p0, Lcom/bytedance/bae/ByteAudioInputStream;->streamLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-wide v1, p0, Lcom/bytedance/bae/ByteAudioInputStream;->nativeStreamPtr:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-eqz v5, :cond_0

    invoke-static {v1, v2}, Lcom/bytedance/bae/ByteAudioNativeFunctions;->nativeInputStreamGetName(J)Ljava/lang/String;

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

.method public getStatsReport()Ljava/util/LinkedHashMap;
    .locals 6

    iget-object v0, p0, Lcom/bytedance/bae/ByteAudioInputStream;->streamLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-wide v1, p0, Lcom/bytedance/bae/ByteAudioInputStream;->nativeStreamPtr:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-eqz v5, :cond_0

    invoke-static {v1, v2}, Lcom/bytedance/bae/ByteAudioNativeFunctions;->nativeInputStreamGetStatsReport(J)Ljava/util/LinkedHashMap;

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

.method public inputStreamGetValue(I)Lcom/bytedance/bae/ByteAudioStreamOption;
    .locals 6

    iget-object v0, p0, Lcom/bytedance/bae/ByteAudioInputStream;->streamLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-wide v1, p0, Lcom/bytedance/bae/ByteAudioInputStream;->nativeStreamPtr:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-eqz v5, :cond_0

    invoke-static {v1, v2, p1}, Lcom/bytedance/bae/ByteAudioNativeFunctions;->nativeInputStreamGetValue(JI)Lcom/bytedance/bae/ByteAudioStreamOption;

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

.method public inputStreamSetValue(ILcom/bytedance/bae/ByteAudioStreamOption;)I
    .locals 6

    iget-object v0, p0, Lcom/bytedance/bae/ByteAudioInputStream;->streamLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-wide v1, p0, Lcom/bytedance/bae/ByteAudioInputStream;->nativeStreamPtr:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-eqz v5, :cond_0

    invoke-static {v1, v2, p1, p2}, Lcom/bytedance/bae/ByteAudioNativeFunctions;->nativeInputStreamSetValue(JILcom/bytedance/bae/ByteAudioStreamOption;)I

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

.method public releaseStream()V
    .locals 8

    iget-object v0, p0, Lcom/bytedance/bae/ByteAudioInputStream;->streamLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-wide v1, p0, Lcom/bytedance/bae/ByteAudioInputStream;->nativeStreamPtr:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-eqz v5, :cond_2

    iget-wide v5, p0, Lcom/bytedance/bae/ByteAudioInputStream;->nativeEnginePtr:J

    cmp-long v7, v5, v3

    if-eqz v7, :cond_2

    invoke-static {v5, v6, v1, v2}, Lcom/bytedance/bae/ByteAudioNativeFunctions;->nativeDestroyInputStream(JJ)V

    iput-wide v3, p0, Lcom/bytedance/bae/ByteAudioInputStream;->nativeStreamPtr:J

    iget-wide v1, p0, Lcom/bytedance/bae/ByteAudioInputStream;->nativeInputStreamSink:J

    cmp-long v5, v1, v3

    if-eqz v5, :cond_0

    invoke-static {v1, v2}, Lcom/bytedance/bae/ByteAudioNativeFunctions;->nativeReleaseInputStreamSink(J)V

    iput-wide v3, p0, Lcom/bytedance/bae/ByteAudioInputStream;->nativeInputStreamSink:J

    :cond_0
    iget-object v1, p0, Lcom/bytedance/bae/ByteAudioInputStream;->sinkProxy:Lcom/bytedance/bae/ByteAudioInputSinkProxy;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lcom/bytedance/bae/ByteAudioInputSinkProxy;->releaseProxySink()V

    :cond_1
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/bytedance/bae/ByteAudioInputStream;->sinkProxy:Lcom/bytedance/bae/ByteAudioInputSinkProxy;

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

.method public setGain(I)I
    .locals 6

    iget-object v0, p0, Lcom/bytedance/bae/ByteAudioInputStream;->streamLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-wide v1, p0, Lcom/bytedance/bae/ByteAudioInputStream;->nativeStreamPtr:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-eqz v5, :cond_0

    iput p1, p0, Lcom/bytedance/bae/ByteAudioInputStream;->gain:I

    invoke-static {v1, v2, p1}, Lcom/bytedance/bae/ByteAudioNativeFunctions;->nativeInputStreamSetGain(JI)I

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

.method public setMute(Z)I
    .locals 6

    iget-object v0, p0, Lcom/bytedance/bae/ByteAudioInputStream;->streamLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-wide v1, p0, Lcom/bytedance/bae/ByteAudioInputStream;->nativeStreamPtr:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-eqz v5, :cond_0

    invoke-static {v1, v2, p1}, Lcom/bytedance/bae/ByteAudioNativeFunctions;->nativeInputStreamSetMute(JZ)I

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

.method public setSink(Lcom/bytedance/bae/ByteAudioSinkInterface$ByteAudioInputSink;)V
    .locals 6

    iget-object v0, p0, Lcom/bytedance/bae/ByteAudioInputStream;->streamLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    new-instance v1, Lcom/bytedance/bae/ByteAudioInputSinkProxy;

    invoke-direct {v1, p1, p0}, Lcom/bytedance/bae/ByteAudioInputSinkProxy;-><init>(Lcom/bytedance/bae/ByteAudioSinkInterface$ByteAudioInputSink;Lcom/bytedance/bae/ByteAudioInputStream;)V

    iput-object v1, p0, Lcom/bytedance/bae/ByteAudioInputStream;->sinkProxy:Lcom/bytedance/bae/ByteAudioInputSinkProxy;

    iget-wide v2, p0, Lcom/bytedance/bae/ByteAudioInputStream;->nativeStreamPtr:J

    const-wide/16 v4, 0x0

    cmp-long p1, v2, v4

    if-eqz p1, :cond_0

    invoke-static {v2, v3, v1}, Lcom/bytedance/bae/ByteAudioNativeFunctions;->nativeInputStreamSetSink(JLcom/bytedance/bae/ByteAudioInputSinkProxy;)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/bytedance/bae/ByteAudioInputStream;->nativeInputStreamSink:J

    monitor-exit v0

    return-void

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

    iget-object v0, p0, Lcom/bytedance/bae/ByteAudioInputStream;->streamLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-wide v1, p0, Lcom/bytedance/bae/ByteAudioInputStream;->nativeStreamPtr:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-eqz v5, :cond_0

    invoke-static {v1, v2, p1}, Lcom/bytedance/bae/ByteAudioNativeFunctions;->nativeInputStreamSetFormat(JLcom/bytedance/bae/ByteAudioStreamFormat;)I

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

    iget-object v0, p0, Lcom/bytedance/bae/ByteAudioInputStream;->streamLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-wide v1, p0, Lcom/bytedance/bae/ByteAudioInputStream;->nativeStreamPtr:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-eqz v5, :cond_0

    invoke-static {v1, v2}, Lcom/bytedance/bae/ByteAudioNativeFunctions;->nativeInputStreamStart(J)I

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

    iget-object v0, p0, Lcom/bytedance/bae/ByteAudioInputStream;->streamLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-wide v1, p0, Lcom/bytedance/bae/ByteAudioInputStream;->nativeStreamPtr:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-eqz v5, :cond_0

    invoke-static {v1, v2}, Lcom/bytedance/bae/ByteAudioNativeFunctions;->nativeInputStreamStop(J)I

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

.method public updateStreamFormat(Lcom/bytedance/bae/ByteAudioStreamFormat;)I
    .locals 6

    iget-object v0, p0, Lcom/bytedance/bae/ByteAudioInputStream;->streamLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-wide v1, p0, Lcom/bytedance/bae/ByteAudioInputStream;->nativeStreamPtr:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-eqz v5, :cond_0

    invoke-static {v1, v2, p1}, Lcom/bytedance/bae/ByteAudioNativeFunctions;->nativeInputStreamUpdateFormat(JLcom/bytedance/bae/ByteAudioStreamFormat;)I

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
