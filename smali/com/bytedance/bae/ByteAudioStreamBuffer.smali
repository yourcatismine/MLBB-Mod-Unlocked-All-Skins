.class public Lcom/bytedance/bae/ByteAudioStreamBuffer;
.super Ljava/lang/Object;
.source "ByteAudioStreamBuffer.java"


# instance fields
.field public data:Ljava/nio/ByteBuffer;

.field public length:I

.field public streamFormat:Lcom/bytedance/bae/ByteAudioStreamFormat;

.field public timestamp:I


# direct methods
.method public constructor <init>(Ljava/nio/ByteBuffer;ILcom/bytedance/bae/ByteAudioStreamFormat;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytedance/bae/ByteAudioStreamBuffer;->data:Ljava/nio/ByteBuffer;

    iput p2, p0, Lcom/bytedance/bae/ByteAudioStreamBuffer;->length:I

    iput-object p3, p0, Lcom/bytedance/bae/ByteAudioStreamBuffer;->streamFormat:Lcom/bytedance/bae/ByteAudioStreamFormat;

    iput p4, p0, Lcom/bytedance/bae/ByteAudioStreamBuffer;->timestamp:I

    return-void
.end method

.method private static create(Ljava/nio/ByteBuffer;ILcom/bytedance/bae/ByteAudioStreamFormat;I)Lcom/bytedance/bae/ByteAudioStreamBuffer;
    .locals 1

    new-instance v0, Lcom/bytedance/bae/ByteAudioStreamBuffer;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/bytedance/bae/ByteAudioStreamBuffer;-><init>(Ljava/nio/ByteBuffer;ILcom/bytedance/bae/ByteAudioStreamFormat;I)V

    return-object v0
.end method


# virtual methods
.method public getData()Ljava/nio/ByteBuffer;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/bae/ByteAudioStreamBuffer;->data:Ljava/nio/ByteBuffer;

    return-object v0
.end method

.method public getLength()I
    .locals 1

    iget v0, p0, Lcom/bytedance/bae/ByteAudioStreamBuffer;->length:I

    return v0
.end method

.method public getStreamFormat()Lcom/bytedance/bae/ByteAudioStreamFormat;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/bae/ByteAudioStreamBuffer;->streamFormat:Lcom/bytedance/bae/ByteAudioStreamFormat;

    return-object v0
.end method

.method public getTimestamp()I
    .locals 1

    iget v0, p0, Lcom/bytedance/bae/ByteAudioStreamBuffer;->timestamp:I

    return v0
.end method

.method public setLength(I)V
    .locals 0

    iput p1, p0, Lcom/bytedance/bae/ByteAudioStreamBuffer;->length:I

    return-void
.end method

.method public setTimestamp(I)V
    .locals 0

    iput p1, p0, Lcom/bytedance/bae/ByteAudioStreamBuffer;->timestamp:I

    return-void
.end method
