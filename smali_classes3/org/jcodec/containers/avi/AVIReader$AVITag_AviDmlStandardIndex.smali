.class Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlStandardIndex;
.super Lorg/jcodec/containers/avi/AVIReader$AVIChunk;
.source "AVIReader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/containers/avi/AVIReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "AVITag_AviDmlStandardIndex"
.end annotation


# instance fields
.field protected bIndexSubType:B

.field protected bIndexType:B

.field protected dwChunkId:I

.field protected dwDuration:[I

.field protected dwOffset:[I

.field protected dwReserved2:I

.field lastDuration:I

.field lastOffset:I

.field protected nEntriesInUse:I

.field protected qwBaseOffset:J

.field protected wLongsPerEntry:S


# direct methods
.method constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lorg/jcodec/containers/avi/AVIReader$AVIChunk;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlStandardIndex;->lastOffset:I

    iput v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlStandardIndex;->lastDuration:I

    return-void
.end method


# virtual methods
.method public getChunkSize()I
    .locals 1

    iget v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlStandardIndex;->dwChunkSize:I

    return v0
.end method

.method public read(ILorg/jcodec/common/io/DataReader;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-super {p0, p1, p2}, Lorg/jcodec/containers/avi/AVIReader$AVIChunk;->read(ILorg/jcodec/common/io/DataReader;)V

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readShort()S

    move-result p1

    iput-short p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlStandardIndex;->wLongsPerEntry:S

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readByte()B

    move-result p1

    iput-byte p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlStandardIndex;->bIndexSubType:B

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readByte()B

    move-result p1

    iput-byte p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlStandardIndex;->bIndexType:B

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readInt()I

    move-result p1

    iput p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlStandardIndex;->nEntriesInUse:I

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readInt()I

    move-result p1

    iput p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlStandardIndex;->dwChunkId:I

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlStandardIndex;->qwBaseOffset:J

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readInt()I

    move-result p1

    iput p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlStandardIndex;->dwReserved2:I

    iget p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlStandardIndex;->nEntriesInUse:I

    new-array v0, p1, [I

    iput-object v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlStandardIndex;->dwOffset:[I

    new-array p1, p1, [I

    iput-object p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlStandardIndex;->dwDuration:[I

    const/4 p1, 0x0

    :goto_0
    :try_start_0
    iget v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlStandardIndex;->nEntriesInUse:I

    if-ge p1, v0, :cond_0

    iget-object v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlStandardIndex;->dwOffset:[I

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readInt()I

    move-result v1

    aput v1, v0, p1

    iget-object v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlStandardIndex;->dwDuration:[I

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readInt()I

    move-result v1

    aput v1, v0, p1

    iget-object v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlStandardIndex;->dwOffset:[I

    aget v0, v0, p1

    iput v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlStandardIndex;->lastOffset:I

    iget-object v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlStandardIndex;->dwDuration:[I

    aget v0, v0, p1

    iput v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlStandardIndex;->lastDuration:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :catch_0
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Failed to read : "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlStandardIndex;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lorg/jcodec/common/logging/Logger;->debug(Ljava/lang/String;)V

    :cond_0
    invoke-virtual {p0}, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlStandardIndex;->getEndOfChunk()J

    move-result-wide v0

    invoke-virtual {p2, v0, v1}, Lorg/jcodec/common/io/DataReader;->setPosition(J)J

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    const/16 v0, 0xb

    new-array v0, v0, [Ljava/lang/Object;

    iget-byte v1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlStandardIndex;->bIndexType:B

    invoke-static {v1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    iget-byte v1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlStandardIndex;->bIndexSubType:B

    invoke-static {v1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v1

    const/4 v3, 0x1

    aput-object v1, v0, v3

    iget v1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlStandardIndex;->dwChunkId:I

    invoke-static {v1}, Lorg/jcodec/containers/avi/AVIReader;->toFourCC(I)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x2

    aput-object v1, v0, v3

    invoke-virtual {p0}, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlStandardIndex;->getStartOfChunk()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const/4 v3, 0x3

    aput-object v1, v0, v3

    iget v1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlStandardIndex;->nEntriesInUse:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v3, 0x4

    aput-object v1, v0, v3

    iget-short v1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlStandardIndex;->wLongsPerEntry:S

    invoke-static {v1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v1

    const/4 v3, 0x5

    aput-object v1, v0, v3

    invoke-virtual {p0}, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlStandardIndex;->getChunkSize()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v3, 0x6

    aput-object v1, v0, v3

    iget-object v1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlStandardIndex;->dwOffset:[I

    aget v1, v1, v2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v3, 0x7

    aput-object v1, v0, v3

    iget-object v1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlStandardIndex;->dwDuration:[I

    aget v1, v1, v2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x8

    aput-object v1, v0, v2

    iget v1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlStandardIndex;->lastOffset:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x9

    aput-object v1, v0, v2

    iget v1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlStandardIndex;->lastDuration:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0xa

    aput-object v1, v0, v2

    const-string v1, "\tAvi DML Standard Index List Type=%d, SubType=%d, ChunkId=%s, StartOfChunk=%d, NumIndexes=%d, LongsPerEntry=%d, ChunkSize=%d, FirstOffset=%d, FirstDuration=%d,LastOffset=%d, LastDuration=%d"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
