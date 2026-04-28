.class public Lcom/bytedance/bae/ByteAudioFilterProxy;
.super Ljava/lang/Object;
.source "ByteAudioFilterProxy.java"


# instance fields
.field private directBuffer:Ljava/nio/ByteBuffer;

.field private sink:Lcom/bytedance/bae/ByteAudioFilter;

.field private streamBuffer:Lcom/bytedance/bae/ByteAudioStreamBuffer;


# direct methods
.method public constructor <init>(Lcom/bytedance/bae/ByteAudioFilter;)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/bytedance/bae/ByteAudioFilterProxy;->streamBuffer:Lcom/bytedance/bae/ByteAudioStreamBuffer;

    iput-object p1, p0, Lcom/bytedance/bae/ByteAudioFilterProxy;->sink:Lcom/bytedance/bae/ByteAudioFilter;

    const/16 p1, 0x3c00

    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/bae/ByteAudioFilterProxy;->directBuffer:Ljava/nio/ByteBuffer;

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    new-instance p1, Lcom/bytedance/bae/ByteAudioStreamFormat;

    const/4 v0, 0x0

    invoke-direct {p1, v0, v0, v0, v0}, Lcom/bytedance/bae/ByteAudioStreamFormat;-><init>(IIII)V

    new-instance v1, Lcom/bytedance/bae/ByteAudioStreamBuffer;

    iget-object v2, p0, Lcom/bytedance/bae/ByteAudioFilterProxy;->directBuffer:Ljava/nio/ByteBuffer;

    invoke-direct {v1, v2, v0, p1, v0}, Lcom/bytedance/bae/ByteAudioStreamBuffer;-><init>(Ljava/nio/ByteBuffer;ILcom/bytedance/bae/ByteAudioStreamFormat;I)V

    iput-object v1, p0, Lcom/bytedance/bae/ByteAudioFilterProxy;->streamBuffer:Lcom/bytedance/bae/ByteAudioStreamBuffer;

    return-void
.end method


# virtual methods
.method public getDirectBuffer()Ljava/nio/ByteBuffer;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/bae/ByteAudioFilterProxy;->directBuffer:Ljava/nio/ByteBuffer;

    return-object v0
.end method

.method public getStreamBuffer()Lcom/bytedance/bae/ByteAudioStreamBuffer;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/bae/ByteAudioFilterProxy;->streamBuffer:Lcom/bytedance/bae/ByteAudioStreamBuffer;

    return-object v0
.end method

.method public onProcess()I
    .locals 2

    iget-object v0, p0, Lcom/bytedance/bae/ByteAudioFilterProxy;->sink:Lcom/bytedance/bae/ByteAudioFilter;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/bae/ByteAudioFilterProxy;->directBuffer:Ljava/nio/ByteBuffer;

    iget-object v1, p0, Lcom/bytedance/bae/ByteAudioFilterProxy;->streamBuffer:Lcom/bytedance/bae/ByteAudioStreamBuffer;

    invoke-virtual {v1}, Lcom/bytedance/bae/ByteAudioStreamBuffer;->getLength()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    iget-object v0, p0, Lcom/bytedance/bae/ByteAudioFilterProxy;->directBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    iget-object v0, p0, Lcom/bytedance/bae/ByteAudioFilterProxy;->sink:Lcom/bytedance/bae/ByteAudioFilter;

    iget-object v1, p0, Lcom/bytedance/bae/ByteAudioFilterProxy;->streamBuffer:Lcom/bytedance/bae/ByteAudioStreamBuffer;

    invoke-virtual {v0, v1}, Lcom/bytedance/bae/ByteAudioFilter;->onProcess(Lcom/bytedance/bae/ByteAudioStreamBuffer;)I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, -0x1

    :goto_0
    return v0
.end method
