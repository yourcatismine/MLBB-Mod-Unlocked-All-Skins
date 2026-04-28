.class Lorg/jcodec/containers/avi/AVIReader$AVITag_AudioChunk;
.super Lorg/jcodec/containers/avi/AVIReader$AVIChunk;
.source "AVIReader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/containers/avi/AVIReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "AVITag_AudioChunk"
.end annotation


# instance fields
.field private raf:Lorg/jcodec/common/io/DataReader;

.field protected streamNo:I


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lorg/jcodec/containers/avi/AVIReader$AVIChunk;-><init>()V

    return-void
.end method


# virtual methods
.method public getAudioPacket()[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AudioChunk;->dwChunkSize:I

    new-array v0, v0, [B

    iget-object v1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AudioChunk;->raf:Lorg/jcodec/common/io/DataReader;

    invoke-virtual {v1, v0}, Lorg/jcodec/common/io/DataReader;->readFully([B)I

    move-result v1

    iget v2, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AudioChunk;->dwChunkSize:I

    if-ne v1, v2, :cond_1

    invoke-virtual {p0}, Lorg/jcodec/containers/avi/AVIReader$AVITag_AudioChunk;->getChunkSize()I

    move-result v1

    iget v2, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AudioChunk;->dwChunkSize:I

    sub-int/2addr v1, v2

    if-lez v1, :cond_0

    iget-object v2, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AudioChunk;->raf:Lorg/jcodec/common/io/DataReader;

    invoke-virtual {v2, v1}, Lorg/jcodec/common/io/DataReader;->skipBytes(I)I

    :cond_0
    return-object v0

    :cond_1
    new-instance v0, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Read mismatch expected chunksize ["

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AudioChunk;->dwChunkSize:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "], Actual read ["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getChunkSize()I
    .locals 2

    iget v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AudioChunk;->dwChunkSize:I

    const/4 v1, 0x1

    and-int/2addr v0, v1

    if-ne v0, v1, :cond_0

    iget v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AudioChunk;->dwChunkSize:I

    add-int/2addr v0, v1

    return v0

    :cond_0
    iget v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AudioChunk;->dwChunkSize:I

    return v0
.end method

.method public read(ILorg/jcodec/common/io/DataReader;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iput-object p2, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AudioChunk;->raf:Lorg/jcodec/common/io/DataReader;

    invoke-super {p0, p1, p2}, Lorg/jcodec/containers/avi/AVIReader$AVIChunk;->read(ILorg/jcodec/common/io/DataReader;)V

    invoke-static {p1}, Lorg/jcodec/containers/avi/AVIReader;->toFourCC(I)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    const/4 v0, 0x2

    invoke-virtual {p1, p2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AudioChunk;->streamNo:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\tAUDIO CHUNK - Stream "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AudioChunk;->streamNo:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", StartOfChunk="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lorg/jcodec/containers/avi/AVIReader$AVITag_AudioChunk;->getStartOfChunk()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", ChunkSize="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lorg/jcodec/containers/avi/AVIReader$AVITag_AudioChunk;->getChunkSize()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
