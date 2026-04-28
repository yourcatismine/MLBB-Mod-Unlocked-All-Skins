.class public abstract Lcom/bytedance/bae/IByteAudioEngine;
.super Ljava/lang/Object;
.source "IByteAudioEngine.java"


# static fields
.field private static mInstance:Lcom/bytedance/bae/ByteAudioEngine;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static declared-synchronized getInstance()Lcom/bytedance/bae/IByteAudioEngine;
    .locals 2

    const-class v0, Lcom/bytedance/bae/IByteAudioEngine;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/bytedance/bae/IByteAudioEngine;->mInstance:Lcom/bytedance/bae/ByteAudioEngine;

    if-nez v1, :cond_0

    new-instance v1, Lcom/bytedance/bae/ByteAudioEngine;

    invoke-direct {v1}, Lcom/bytedance/bae/ByteAudioEngine;-><init>()V

    sput-object v1, Lcom/bytedance/bae/IByteAudioEngine;->mInstance:Lcom/bytedance/bae/ByteAudioEngine;

    :cond_0
    sget-object v1, Lcom/bytedance/bae/IByteAudioEngine;->mInstance:Lcom/bytedance/bae/ByteAudioEngine;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized releaseInstance()V
    .locals 2

    const-class v0, Lcom/bytedance/bae/IByteAudioEngine;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/bytedance/bae/IByteAudioEngine;->mInstance:Lcom/bytedance/bae/ByteAudioEngine;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/bytedance/bae/ByteAudioEngine;->release()V

    :cond_0
    const/4 v1, 0x0

    sput-object v1, Lcom/bytedance/bae/IByteAudioEngine;->mInstance:Lcom/bytedance/bae/ByteAudioEngine;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static setLibraryLoaded(Z)V
    .locals 0

    invoke-static {p0}, Lcom/bytedance/bae/ByteAudioEngine;->setLibraryLoaded(Z)V

    return-void
.end method


# virtual methods
.method public abstract addEnableAudioRouteReference()I
.end method

.method public abstract addEventHandler(Lcom/bytedance/bae/ByteAudioEventHandler;)V
.end method

.method public abstract adjustHeadsetMonitorVolume(I)I
.end method

.method public abstract adjustPlaybackVolume(I)I
.end method

.method public abstract adjustRecordVolume(I)I
.end method

.method public abstract createAuxStream(Ljava/lang/String;)Lcom/bytedance/bae/ByteAudioAuxStream;
.end method

.method public abstract createInputStream(Ljava/lang/String;)Lcom/bytedance/bae/ByteAudioInputStream;
.end method

.method public abstract createOutputStream(Ljava/lang/String;)Lcom/bytedance/bae/ByteAudioOutputStream;
.end method

.method public abstract enableEarMonitor(Z)I
.end method

.method public abstract enableLocalAudio(Z)V
.end method

.method public abstract getValue(I)Lcom/bytedance/bae/ByteAudioStreamOption;
.end method

.method public abstract pushExternalReferenceBuffer(ILcom/bytedance/bae/ByteAudioStreamBuffer;I)I
.end method

.method public abstract releaseAuxStream(Lcom/bytedance/bae/ByteAudioAuxStream;)I
.end method

.method public abstract releaseInputStream(Lcom/bytedance/bae/ByteAudioInputStream;)I
.end method

.method public abstract releaseOutputStream(Lcom/bytedance/bae/ByteAudioOutputStream;)I
.end method

.method public abstract removeEnableAudioRouteReference()I
.end method

.method public abstract removeEventHandler(Lcom/bytedance/bae/ByteAudioEventHandler;)V
.end method

.method public abstract setAudioModeStrategy(Lcom/bytedance/bae/ByteAudioModeStrategyTable;)I
.end method

.method public abstract setEnableSpeakerphone(Z)V
.end method

.method public abstract setFrontInputFilter(Lcom/bytedance/bae/ByteAudioFilterProxy;II)V
.end method

.method public abstract setInputFilter(Lcom/bytedance/bae/ByteAudioFilterProxy;II)V
.end method

.method public abstract setOutputFilter(Lcom/bytedance/bae/ByteAudioFilterProxy;II)V
.end method

.method public abstract setServerConfigure(Ljava/lang/String;)I
.end method

.method public abstract setValue(ILcom/bytedance/bae/ByteAudioStreamOption;)I
.end method

.method public abstract stopPushExternalReferenceBuffer(I)I
.end method
