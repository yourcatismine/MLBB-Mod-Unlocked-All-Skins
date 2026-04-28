.class public interface abstract Lcom/bytedance/bae/ByteAudioSinkInterface$ByteAudioAuxSink;
.super Ljava/lang/Object;
.source "ByteAudioSinkInterface.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/bae/ByteAudioSinkInterface;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "ByteAudioAuxSink"
.end annotation


# virtual methods
.method public abstract onMixingBegin(Lcom/bytedance/bae/ByteAudioAuxStream;)V
.end method

.method public abstract onMixingEnd(Lcom/bytedance/bae/ByteAudioAuxStream;)V
.end method

.method public abstract onPullAudioBufferToAuxStream(Lcom/bytedance/bae/ByteAudioAuxStream;Lcom/bytedance/bae/ByteAudioStreamBuffer;)I
.end method
