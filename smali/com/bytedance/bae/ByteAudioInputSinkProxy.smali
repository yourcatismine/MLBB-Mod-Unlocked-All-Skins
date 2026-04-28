.class public Lcom/bytedance/bae/ByteAudioInputSinkProxy;
.super Ljava/lang/Object;
.source "ByteAudioInputSinkProxy.java"


# instance fields
.field private nativeSinkPtr:J

.field private pushDirectBuffer:Ljava/nio/ByteBuffer;

.field private pushStreamBuffer:Lcom/bytedance/bae/ByteAudioStreamBuffer;

.field private sink:Lcom/bytedance/bae/ByteAudioSinkInterface$ByteAudioInputSink;

.field private stream:Lcom/bytedance/bae/ByteAudioInputStream;


# direct methods
.method public constructor <init>(Lcom/bytedance/bae/ByteAudioSinkInterface$ByteAudioInputSink;Lcom/bytedance/bae/ByteAudioInputStream;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/bytedance/bae/ByteAudioInputSinkProxy;->pushStreamBuffer:Lcom/bytedance/bae/ByteAudioStreamBuffer;

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/bytedance/bae/ByteAudioInputSinkProxy;->nativeSinkPtr:J

    iput-object p1, p0, Lcom/bytedance/bae/ByteAudioInputSinkProxy;->sink:Lcom/bytedance/bae/ByteAudioSinkInterface$ByteAudioInputSink;

    iput-object p2, p0, Lcom/bytedance/bae/ByteAudioInputSinkProxy;->stream:Lcom/bytedance/bae/ByteAudioInputStream;

    const/16 p1, 0x3c00

    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/bae/ByteAudioInputSinkProxy;->pushDirectBuffer:Ljava/nio/ByteBuffer;

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    new-instance p1, Lcom/bytedance/bae/ByteAudioStreamFormat;

    const/4 p2, 0x0

    invoke-direct {p1, p2, p2, p2, p2}, Lcom/bytedance/bae/ByteAudioStreamFormat;-><init>(IIII)V

    new-instance v0, Lcom/bytedance/bae/ByteAudioStreamBuffer;

    iget-object v1, p0, Lcom/bytedance/bae/ByteAudioInputSinkProxy;->pushDirectBuffer:Ljava/nio/ByteBuffer;

    invoke-direct {v0, v1, p2, p1, p2}, Lcom/bytedance/bae/ByteAudioStreamBuffer;-><init>(Ljava/nio/ByteBuffer;ILcom/bytedance/bae/ByteAudioStreamFormat;I)V

    iput-object v0, p0, Lcom/bytedance/bae/ByteAudioInputSinkProxy;->pushStreamBuffer:Lcom/bytedance/bae/ByteAudioStreamBuffer;

    return-void
.end method


# virtual methods
.method public getDirectBuffer()Ljava/nio/ByteBuffer;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/bae/ByteAudioInputSinkProxy;->pushDirectBuffer:Ljava/nio/ByteBuffer;

    return-object v0
.end method

.method public getStreamBuffer()Lcom/bytedance/bae/ByteAudioStreamBuffer;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/bae/ByteAudioInputSinkProxy;->pushStreamBuffer:Lcom/bytedance/bae/ByteAudioStreamBuffer;

    return-object v0
.end method

.method public onPushAudioBufferFromStream(J)I
    .locals 1

    iget-object p1, p0, Lcom/bytedance/bae/ByteAudioInputSinkProxy;->sink:Lcom/bytedance/bae/ByteAudioSinkInterface$ByteAudioInputSink;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/bytedance/bae/ByteAudioInputSinkProxy;->pushDirectBuffer:Ljava/nio/ByteBuffer;

    iget-object p2, p0, Lcom/bytedance/bae/ByteAudioInputSinkProxy;->pushStreamBuffer:Lcom/bytedance/bae/ByteAudioStreamBuffer;

    invoke-virtual {p2}, Lcom/bytedance/bae/ByteAudioStreamBuffer;->getLength()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    iget-object p1, p0, Lcom/bytedance/bae/ByteAudioInputSinkProxy;->pushDirectBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    iget-object p1, p0, Lcom/bytedance/bae/ByteAudioInputSinkProxy;->sink:Lcom/bytedance/bae/ByteAudioSinkInterface$ByteAudioInputSink;

    iget-object p2, p0, Lcom/bytedance/bae/ByteAudioInputSinkProxy;->stream:Lcom/bytedance/bae/ByteAudioInputStream;

    iget-object v0, p0, Lcom/bytedance/bae/ByteAudioInputSinkProxy;->pushStreamBuffer:Lcom/bytedance/bae/ByteAudioStreamBuffer;

    invoke-interface {p1, p2, v0}, Lcom/bytedance/bae/ByteAudioSinkInterface$ByteAudioInputSink;->onPushAudioBufferFromStream(Lcom/bytedance/bae/ByteAudioInputStream;Lcom/bytedance/bae/ByteAudioStreamBuffer;)I

    move-result p1

    iget-object p2, p0, Lcom/bytedance/bae/ByteAudioInputSinkProxy;->pushDirectBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    goto :goto_0

    :cond_0
    const/4 p1, -0x1

    :goto_0
    return p1
.end method

.method public releaseProxySink()V
    .locals 1

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/bytedance/bae/ByteAudioInputSinkProxy;->sink:Lcom/bytedance/bae/ByteAudioSinkInterface$ByteAudioInputSink;

    iput-object v0, p0, Lcom/bytedance/bae/ByteAudioInputSinkProxy;->stream:Lcom/bytedance/bae/ByteAudioInputStream;

    iput-object v0, p0, Lcom/bytedance/bae/ByteAudioInputSinkProxy;->pushStreamBuffer:Lcom/bytedance/bae/ByteAudioStreamBuffer;

    return-void
.end method

.method public setNativeSink(J)V
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/bae/ByteAudioInputSinkProxy;->nativeSinkPtr:J

    return-void
.end method
