.class public Lcom/bytedance/bae/ByteAudioEngine;
.super Lcom/bytedance/bae/IByteAudioEngine;
.source "ByteAudioEngine.java"


# static fields
.field private static sIsLibraryLoaded:Ljava/lang/Boolean;


# instance fields
.field private eventHandlerList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/bytedance/bae/ByteAudioEventHandlerProxy;",
            ">;"
        }
    .end annotation
.end field

.field private nativeEnginePtr:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    sput-object v0, Lcom/bytedance/bae/ByteAudioEngine;->sIsLibraryLoaded:Ljava/lang/Boolean;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Lcom/bytedance/bae/IByteAudioEngine;-><init>()V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/bytedance/bae/ByteAudioEngine;->nativeEnginePtr:J

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/bae/ByteAudioEngine;->eventHandlerList:Ljava/util/List;

    sget-object v0, Lcom/bytedance/bae/ByteAudioEngine;->sIsLibraryLoaded:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "byteaudio"

    :try_start_0
    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    sput-object v0, Lcom/bytedance/bae/ByteAudioEngine;->sIsLibraryLoaded:Ljava/lang/Boolean;
    :try_end_0
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    invoke-static {}, Lcom/bytedance/bae/ByteAudioNativeFunctions;->nativeGetInstance()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/bae/ByteAudioEngine;->nativeEnginePtr:J

    return-void
.end method

.method public static setLibraryLoaded(Z)V
    .locals 0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    sput-object p0, Lcom/bytedance/bae/ByteAudioEngine;->sIsLibraryLoaded:Ljava/lang/Boolean;

    return-void
.end method


# virtual methods
.method public addEnableAudioRouteReference()I
    .locals 5

    iget-wide v0, p0, Lcom/bytedance/bae/ByteAudioEngine;->nativeEnginePtr:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    invoke-static {v0, v1}, Lcom/bytedance/bae/ByteAudioNativeFunctions;->nativeAddEnableAudioRouteReference(J)I

    move-result v0

    return v0

    :cond_0
    const/4 v0, -0x1

    return v0
.end method

.method public addEventHandler(Lcom/bytedance/bae/ByteAudioEventHandler;)V
    .locals 5

    iget-object v0, p0, Lcom/bytedance/bae/ByteAudioEngine;->eventHandlerList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/bae/ByteAudioEventHandlerProxy;

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    :cond_1
    new-instance v0, Lcom/bytedance/bae/ByteAudioEventHandlerProxy;

    invoke-direct {v0, p1}, Lcom/bytedance/bae/ByteAudioEventHandlerProxy;-><init>(Lcom/bytedance/bae/ByteAudioEventHandler;)V

    iget-wide v1, p0, Lcom/bytedance/bae/ByteAudioEngine;->nativeEnginePtr:J

    const-wide/16 v3, 0x0

    cmp-long p1, v1, v3

    if-eqz p1, :cond_2

    invoke-static {v1, v2, v0}, Lcom/bytedance/bae/ByteAudioNativeFunctions;->nativeAddEventHandler(JLcom/bytedance/bae/ByteAudioEventHandlerProxy;)J

    move-result-wide v1

    cmp-long p1, v1, v3

    if-eqz p1, :cond_2

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/bae/ByteAudioEventHandlerProxy;->setNativeHandler(J)V

    iget-object p1, p0, Lcom/bytedance/bae/ByteAudioEngine;->eventHandlerList:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    return-void
.end method

.method public adjustHeadsetMonitorVolume(I)I
    .locals 5

    iget-wide v0, p0, Lcom/bytedance/bae/ByteAudioEngine;->nativeEnginePtr:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    invoke-static {v0, v1, p1}, Lcom/bytedance/bae/ByteAudioNativeFunctions;->nativeAdjustHeadsetMonitorVolume(JI)I

    move-result p1

    return p1

    :cond_0
    const/4 p1, -0x1

    return p1
.end method

.method public adjustPlaybackVolume(I)I
    .locals 5

    iget-wide v0, p0, Lcom/bytedance/bae/ByteAudioEngine;->nativeEnginePtr:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    invoke-static {v0, v1, p1}, Lcom/bytedance/bae/ByteAudioNativeFunctions;->nativeAdjustPlaybackVolume(JI)I

    move-result p1

    return p1

    :cond_0
    const/4 p1, -0x1

    return p1
.end method

.method public adjustRecordVolume(I)I
    .locals 5

    iget-wide v0, p0, Lcom/bytedance/bae/ByteAudioEngine;->nativeEnginePtr:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    invoke-static {v0, v1, p1}, Lcom/bytedance/bae/ByteAudioNativeFunctions;->nativeAdjustRecordVolume(JI)I

    move-result p1

    return p1

    :cond_0
    const/4 p1, -0x1

    return p1
.end method

.method public createAuxStream(Ljava/lang/String;)Lcom/bytedance/bae/ByteAudioAuxStream;
    .locals 5

    iget-wide v0, p0, Lcom/bytedance/bae/ByteAudioEngine;->nativeEnginePtr:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    new-instance v2, Lcom/bytedance/bae/ByteAudioAuxStream;

    invoke-direct {v2, v0, v1, p1}, Lcom/bytedance/bae/ByteAudioAuxStream;-><init>(JLjava/lang/String;)V

    return-object v2

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public createInputStream(Ljava/lang/String;)Lcom/bytedance/bae/ByteAudioInputStream;
    .locals 5

    iget-wide v0, p0, Lcom/bytedance/bae/ByteAudioEngine;->nativeEnginePtr:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    new-instance v2, Lcom/bytedance/bae/ByteAudioInputStream;

    invoke-direct {v2, v0, v1, p1}, Lcom/bytedance/bae/ByteAudioInputStream;-><init>(JLjava/lang/String;)V

    return-object v2

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public createOutputStream(Ljava/lang/String;)Lcom/bytedance/bae/ByteAudioOutputStream;
    .locals 5

    iget-wide v0, p0, Lcom/bytedance/bae/ByteAudioEngine;->nativeEnginePtr:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    new-instance v2, Lcom/bytedance/bae/ByteAudioOutputStream;

    invoke-direct {v2, v0, v1, p1}, Lcom/bytedance/bae/ByteAudioOutputStream;-><init>(JLjava/lang/String;)V

    return-object v2

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public enableEarMonitor(Z)I
    .locals 5

    iget-wide v0, p0, Lcom/bytedance/bae/ByteAudioEngine;->nativeEnginePtr:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    invoke-static {v0, v1, p1}, Lcom/bytedance/bae/ByteAudioNativeFunctions;->nativeEnableEarMonitor(JZ)V

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public enableLocalAudio(Z)V
    .locals 5

    iget-wide v0, p0, Lcom/bytedance/bae/ByteAudioEngine;->nativeEnginePtr:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    invoke-static {v0, v1, p1}, Lcom/bytedance/bae/ByteAudioNativeFunctions;->nativeEnableLocalAudio(JZ)V

    :cond_0
    return-void
.end method

.method public getValue(I)Lcom/bytedance/bae/ByteAudioStreamOption;
    .locals 5

    iget-wide v0, p0, Lcom/bytedance/bae/ByteAudioEngine;->nativeEnginePtr:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    invoke-static {v0, v1, p1}, Lcom/bytedance/bae/ByteAudioNativeFunctions;->nativeGetValue(JI)Lcom/bytedance/bae/ByteAudioStreamOption;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public pushExternalReferenceBuffer(ILcom/bytedance/bae/ByteAudioStreamBuffer;I)I
    .locals 5

    iget-wide v0, p0, Lcom/bytedance/bae/ByteAudioEngine;->nativeEnginePtr:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    invoke-static {v0, v1, p1, p2, p3}, Lcom/bytedance/bae/ByteAudioNativeFunctions;->nativePushExternalReferenceBuffer(JILcom/bytedance/bae/ByteAudioStreamBuffer;I)I

    :cond_0
    const/4 p1, -0x1

    return p1
.end method

.method public release()V
    .locals 5

    iget-wide v0, p0, Lcom/bytedance/bae/ByteAudioEngine;->nativeEnginePtr:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    invoke-static {}, Lcom/bytedance/bae/ByteAudioNativeFunctions;->nativeReleaseInstance()I

    :cond_0
    return-void
.end method

.method public releaseAuxStream(Lcom/bytedance/bae/ByteAudioAuxStream;)I
    .locals 0

    invoke-virtual {p1}, Lcom/bytedance/bae/ByteAudioAuxStream;->releaseStream()V

    const/4 p1, -0x1

    return p1
.end method

.method public releaseInputStream(Lcom/bytedance/bae/ByteAudioInputStream;)I
    .locals 0

    invoke-virtual {p1}, Lcom/bytedance/bae/ByteAudioInputStream;->releaseStream()V

    const/4 p1, -0x1

    return p1
.end method

.method public releaseOutputStream(Lcom/bytedance/bae/ByteAudioOutputStream;)I
    .locals 0

    invoke-virtual {p1}, Lcom/bytedance/bae/ByteAudioOutputStream;->releaseStream()V

    const/4 p1, -0x1

    return p1
.end method

.method public removeEnableAudioRouteReference()I
    .locals 5

    iget-wide v0, p0, Lcom/bytedance/bae/ByteAudioEngine;->nativeEnginePtr:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    invoke-static {v0, v1}, Lcom/bytedance/bae/ByteAudioNativeFunctions;->nativeRemoveEnableAudioRouteReference(J)I

    move-result v0

    return v0

    :cond_0
    const/4 v0, -0x1

    return v0
.end method

.method public removeEventHandler(Lcom/bytedance/bae/ByteAudioEventHandler;)V
    .locals 8

    iget-wide v0, p0, Lcom/bytedance/bae/ByteAudioEngine;->nativeEnginePtr:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_1

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/bytedance/bae/ByteAudioEngine;->eventHandlerList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    iget-object v1, p0, Lcom/bytedance/bae/ByteAudioEngine;->eventHandlerList:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/bae/ByteAudioEventHandlerProxy;

    iget-object v4, v1, Lcom/bytedance/bae/ByteAudioEventHandlerProxy;->handler:Lcom/bytedance/bae/ByteAudioEventHandler;

    if-ne v4, p1, :cond_0

    iget-wide v4, p0, Lcom/bytedance/bae/ByteAudioEngine;->nativeEnginePtr:J

    iget-wide v6, v1, Lcom/bytedance/bae/ByteAudioEventHandlerProxy;->nativeHandlerPtr:J

    invoke-static {v4, v5, v6, v7}, Lcom/bytedance/bae/ByteAudioNativeFunctions;->nativeRemoveEventHandler(JJ)V

    iget-object p1, p0, Lcom/bytedance/bae/ByteAudioEngine;->eventHandlerList:Ljava/util/List;

    invoke-interface {p1, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    const/4 p1, 0x0

    iput-object p1, v1, Lcom/bytedance/bae/ByteAudioEventHandlerProxy;->handler:Lcom/bytedance/bae/ByteAudioEventHandler;

    iput-wide v2, v1, Lcom/bytedance/bae/ByteAudioEventHandlerProxy;->nativeHandlerPtr:J

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method

.method public setAudioModeStrategy(Lcom/bytedance/bae/ByteAudioModeStrategyTable;)I
    .locals 5

    iget-wide v0, p0, Lcom/bytedance/bae/ByteAudioEngine;->nativeEnginePtr:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    invoke-static {p1}, Lcom/bytedance/bae/base/Utils;->convertAudioModeStrategyTable(Lcom/bytedance/bae/ByteAudioModeStrategyTable;)I

    move-result p1

    invoke-static {v0, v1, p1}, Lcom/bytedance/bae/ByteAudioNativeFunctions;->nativeSetAudioModeStrategy(JI)I

    move-result p1

    return p1

    :cond_0
    const/4 p1, -0x1

    return p1
.end method

.method public setEnableSpeakerphone(Z)V
    .locals 5

    iget-wide v0, p0, Lcom/bytedance/bae/ByteAudioEngine;->nativeEnginePtr:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    invoke-static {v0, v1, p1}, Lcom/bytedance/bae/ByteAudioNativeFunctions;->nativeSetEnableSpeakerphone(JZ)V

    :cond_0
    return-void
.end method

.method public setFrontInputFilter(Lcom/bytedance/bae/ByteAudioFilterProxy;II)V
    .locals 5

    iget-wide v0, p0, Lcom/bytedance/bae/ByteAudioEngine;->nativeEnginePtr:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    invoke-static {v0, v1, p1, p2, p3}, Lcom/bytedance/bae/ByteAudioNativeFunctions;->nativeSetFrontInputFilter(JLcom/bytedance/bae/ByteAudioFilterProxy;II)J

    :cond_0
    return-void
.end method

.method public setInputFilter(Lcom/bytedance/bae/ByteAudioFilterProxy;II)V
    .locals 5

    iget-wide v0, p0, Lcom/bytedance/bae/ByteAudioEngine;->nativeEnginePtr:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    invoke-static {v0, v1, p1, p2, p3}, Lcom/bytedance/bae/ByteAudioNativeFunctions;->nativeSetInputFilter(JLcom/bytedance/bae/ByteAudioFilterProxy;II)J

    :cond_0
    return-void
.end method

.method public setOutputFilter(Lcom/bytedance/bae/ByteAudioFilterProxy;II)V
    .locals 5

    iget-wide v0, p0, Lcom/bytedance/bae/ByteAudioEngine;->nativeEnginePtr:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    invoke-static {v0, v1, p1, p2, p3}, Lcom/bytedance/bae/ByteAudioNativeFunctions;->nativeSetOutputFilter(JLcom/bytedance/bae/ByteAudioFilterProxy;II)J

    :cond_0
    return-void
.end method

.method public setServerConfigure(Ljava/lang/String;)I
    .locals 5

    iget-wide v0, p0, Lcom/bytedance/bae/ByteAudioEngine;->nativeEnginePtr:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    invoke-static {v0, v1, p1}, Lcom/bytedance/bae/ByteAudioNativeFunctions;->nativeSetServerConfigure(JLjava/lang/String;)I

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, -0x1

    :goto_0
    return p1
.end method

.method public setValue(ILcom/bytedance/bae/ByteAudioStreamOption;)I
    .locals 5

    iget-wide v0, p0, Lcom/bytedance/bae/ByteAudioEngine;->nativeEnginePtr:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    invoke-static {v0, v1, p1, p2}, Lcom/bytedance/bae/ByteAudioNativeFunctions;->nativeSetValue(JILcom/bytedance/bae/ByteAudioStreamOption;)I

    move-result p1

    return p1

    :cond_0
    const/4 p1, -0x1

    return p1
.end method

.method public stopPushExternalReferenceBuffer(I)I
    .locals 5

    iget-wide v0, p0, Lcom/bytedance/bae/ByteAudioEngine;->nativeEnginePtr:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    invoke-static {v0, v1, p1}, Lcom/bytedance/bae/ByteAudioNativeFunctions;->nativeStopPushExternalReferenceBuffer(JI)I

    :cond_0
    const/4 p1, -0x1

    return p1
.end method
