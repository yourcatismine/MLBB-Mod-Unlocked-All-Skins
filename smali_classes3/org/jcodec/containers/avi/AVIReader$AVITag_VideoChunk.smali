.class Lorg/jcodec/containers/avi/AVIReader$AVITag_VideoChunk;
.super Lorg/jcodec/containers/avi/AVIReader$AVIChunk;
.source "AVIReader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/containers/avi/AVIReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "AVITag_VideoChunk"
.end annotation


# instance fields
.field protected compressed:Z

.field protected frameNo:I

.field private raf:Lorg/jcodec/common/io/DataReader;

.field protected streamNo:I


# direct methods
.method public constructor <init>(ZLorg/jcodec/common/io/DataReader;)V
    .locals 1

    invoke-direct {p0}, Lorg/jcodec/containers/avi/AVIReader$AVIChunk;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_VideoChunk;->frameNo:I

    iput-boolean p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_VideoChunk;->compressed:Z

    iput-object p2, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_VideoChunk;->raf:Lorg/jcodec/common/io/DataReader;

    return-void
.end method


# virtual methods
.method public getChunkSize()I
    .locals 2

    iget v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_VideoChunk;->dwChunkSize:I

    const/4 v1, 0x1

    and-int/2addr v0, v1

    if-ne v0, v1, :cond_0

    iget v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_VideoChunk;->dwChunkSize:I

    add-int/2addr v0, v1

    return v0

    :cond_0
    iget v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_VideoChunk;->dwChunkSize:I

    return v0
.end method

.method public getStreamNo()I
    .locals 1

    iget v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_VideoChunk;->streamNo:I

    return v0
.end method

.method public getVideoPacket()[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_VideoChunk;->dwChunkSize:I

    new-array v0, v0, [B

    iget-object v1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_VideoChunk;->raf:Lorg/jcodec/common/io/DataReader;

    invoke-virtual {v1, v0}, Lorg/jcodec/common/io/DataReader;->readFully([B)I

    move-result v1

    iget v2, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_VideoChunk;->dwChunkSize:I

    if-ne v1, v2, :cond_1

    invoke-virtual {p0}, Lorg/jcodec/containers/avi/AVIReader$AVITag_VideoChunk;->getChunkSize()I

    move-result v1

    iget v2, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_VideoChunk;->dwChunkSize:I

    sub-int/2addr v1, v2

    if-lez v1, :cond_0

    iget-object v2, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_VideoChunk;->raf:Lorg/jcodec/common/io/DataReader;

    invoke-virtual {v2, v1}, Lorg/jcodec/common/io/DataReader;->skipBytes(I)I

    :cond_0
    return-object v0

    :cond_1
    new-instance v0, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Read mismatch expected chunksize ["

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_VideoChunk;->dwChunkSize:I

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

.method public read(ILorg/jcodec/common/io/DataReader;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-super {p0, p1, p2}, Lorg/jcodec/containers/avi/AVIReader$AVIChunk;->read(ILorg/jcodec/common/io/DataReader;)V

    invoke-static {p1}, Lorg/jcodec/containers/avi/AVIReader;->toFourCC(I)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    const/4 v0, 0x2

    invoke-virtual {p1, p2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_VideoChunk;->streamNo:I

    return-void
.end method

.method public setFrameNo(I)V
    .locals 0

    iput p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_VideoChunk;->frameNo:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\tVIDEO CHUNK - Stream "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_VideoChunk;->streamNo:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",  chunkStart="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lorg/jcodec/containers/avi/AVIReader$AVITag_VideoChunk;->getStartOfChunk()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_VideoChunk;->compressed:Z

    if-eqz v1, :cond_0

    const-string v1, "compressed"

    goto :goto_0

    :cond_0
    const-string/jumbo v1, "uncompressed"

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", ChunkSize="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lorg/jcodec/containers/avi/AVIReader$AVITag_VideoChunk;->getChunkSize()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", FrameNo="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_VideoChunk;->frameNo:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
