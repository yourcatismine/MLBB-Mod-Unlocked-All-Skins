.class public Lcom/bytedance/bae/ByteAudioAuxSinkProxy;
.super Ljava/lang/Object;
.source "ByteAudioAuxSinkProxy.java"


# instance fields
.field private nativeSinkPtr:J

.field private pullDirectBuffer:Ljava/nio/ByteBuffer;

.field private pullStreamBuffer:Lcom/bytedance/bae/ByteAudioStreamBuffer;

.field private sink:Lcom/bytedance/bae/ByteAudioSinkInterface$ByteAudioAuxSink;

.field private stream:Lcom/bytedance/bae/ByteAudioAuxStream;


# direct methods
.method public constructor <init>(Lcom/bytedance/bae/ByteAudioSinkInterface$ByteAudioAuxSink;Lcom/bytedance/bae/ByteAudioAuxStream;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/bytedance/bae/ByteAudioAuxSinkProxy;->pullStreamBuffer:Lcom/bytedance/bae/ByteAudioStreamBuffer;

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/bytedance/bae/ByteAudioAuxSinkProxy;->nativeSinkPtr:J

    iput-object p1, p0, Lcom/bytedance/bae/ByteAudioAuxSinkProxy;->sink:Lcom/bytedance/bae/ByteAudioSinkInterface$ByteAudioAuxSink;

    iput-object p2, p0, Lcom/bytedance/bae/ByteAudioAuxSinkProxy;->stream:Lcom/bytedance/bae/ByteAudioAuxStream;

    const/16 p1, 0x3c00

    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/bae/ByteAudioAuxSinkProxy;->pullDirectBuffer:Ljava/nio/ByteBuffer;

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    new-instance p1, Lcom/bytedance/bae/ByteAudioStreamFormat;

    const/4 p2, 0x0

    invoke-direct {p1, p2, p2, p2, p2}, Lcom/bytedance/bae/ByteAudioStreamFormat;-><init>(IIII)V

    new-instance v0, Lcom/bytedance/bae/ByteAudioStreamBuffer;

    iget-object v1, p0, Lcom/bytedance/bae/ByteAudioAuxSinkProxy;->pullDirectBuffer:Ljava/nio/ByteBuffer;

    invoke-direct {v0, v1, p2, p1, p2}, Lcom/bytedance/bae/ByteAudioStreamBuffer;-><init>(Ljava/nio/ByteBuffer;ILcom/bytedance/bae/ByteAudioStreamFormat;I)V

    iput-object v0, p0, Lcom/bytedance/bae/ByteAudioAuxSinkProxy;->pullStreamBuffer:Lcom/bytedance/bae/ByteAudioStreamBuffer;

    return-void
.end method


# virtual methods
.method public getDirectBuffer()Ljava/nio/ByteBuffer;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/bae/ByteAudioAuxSinkProxy;->pullDirectBuffer:Ljava/nio/ByteBuffer;

    return-object v0
.end method

.method public getStreamBuffer()Lcom/bytedance/bae/ByteAudioStreamBuffer;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/bae/ByteAudioAuxSinkProxy;->pullStreamBuffer:Lcom/bytedance/bae/ByteAudioStreamBuffer;

    return-object v0
.end method

.method public onMixingBegin(J)V
    .locals 0

    iget-object p1, p0, Lcom/bytedance/bae/ByteAudioAuxSinkProxy;->sink:Lcom/bytedance/bae/ByteAudioSinkInterface$ByteAudioAuxSink;

    if-eqz p1, :cond_0

    iget-object p2, p0, Lcom/bytedance/bae/ByteAudioAuxSinkProxy;->stream:Lcom/bytedance/bae/ByteAudioAuxStream;

    invoke-interface {p1, p2}, Lcom/bytedance/bae/ByteAudioSinkInterface$ByteAudioAuxSink;->onMixingBegin(Lcom/bytedance/bae/ByteAudioAuxStream;)V

    :cond_0
    return-void
.end method

.method public onMixingEnd(J)V
    .locals 0

    iget-object p1, p0, Lcom/bytedance/bae/ByteAudioAuxSinkProxy;->sink:Lcom/bytedance/bae/ByteAudioSinkInterface$ByteAudioAuxSink;

    if-eqz p1, :cond_0

    iget-object p2, p0, Lcom/bytedance/bae/ByteAudioAuxSinkProxy;->stream:Lcom/bytedance/bae/ByteAudioAuxStream;

    invoke-interface {p1, p2}, Lcom/bytedance/bae/ByteAudioSinkInterface$ByteAudioAuxSink;->onMixingEnd(Lcom/bytedance/bae/ByteAudioAuxStream;)V

    :cond_0
    return-void
.end method

.method public onPullAudioBufferToStream(J)I
    .locals 1

    iget-object p1, p0, Lcom/bytedance/bae/ByteAudioAuxSinkProxy;->sink:Lcom/bytedance/bae/ByteAudioSinkInterface$ByteAudioAuxSink;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/bytedance/bae/ByteAudioAuxSinkProxy;->pullDirectBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    iget-object p1, p0, Lcom/bytedance/bae/ByteAudioAuxSinkProxy;->sink:Lcom/bytedance/bae/ByteAudioSinkInterface$ByteAudioAuxSink;

    iget-object p2, p0, Lcom/bytedance/bae/ByteAudioAuxSinkProxy;->stream:Lcom/bytedance/bae/ByteAudioAuxStream;

    iget-object v0, p0, Lcom/bytedance/bae/ByteAudioAuxSinkProxy;->pullStreamBuffer:Lcom/bytedance/bae/ByteAudioStreamBuffer;

    invoke-interface {p1, p2, v0}, Lcom/bytedance/bae/ByteAudioSinkInterface$ByteAudioAuxSink;->onPullAudioBufferToAuxStream(Lcom/bytedance/bae/ByteAudioAuxStream;Lcom/bytedance/bae/ByteAudioStreamBuffer;)I

    move-result p1

    iget-object p2, p0, Lcom/bytedance/bae/ByteAudioAuxSinkProxy;->pullDirectBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    goto :goto_0

    :cond_0
    const/4 p1, -0x1

    :goto_0
    return p1
.end method

.method public releaseProxySink()V
    .locals 1

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/bytedance/bae/ByteAudioAuxSinkProxy;->sink:Lcom/bytedance/bae/ByteAudioSinkInterface$ByteAudioAuxSink;

    iput-object v0, p0, Lcom/bytedance/bae/ByteAudioAuxSinkProxy;->stream:Lcom/bytedance/bae/ByteAudioAuxStream;

    iput-object v0, p0, Lcom/bytedance/bae/ByteAudioAuxSinkProxy;->pullStreamBuffer:Lcom/bytedance/bae/ByteAudioStreamBuffer;

    return-void
.end method

.method public setNativeSink(J)V
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/bae/ByteAudioAuxSinkProxy;->nativeSinkPtr:J

    return-void
.end method
