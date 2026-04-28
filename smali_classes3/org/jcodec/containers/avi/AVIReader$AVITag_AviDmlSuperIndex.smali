.class Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlSuperIndex;
.super Lorg/jcodec/containers/avi/AVIReader$AVIChunk;
.source "AVIReader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/containers/avi/AVIReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "AVITag_AviDmlSuperIndex"
.end annotation


# instance fields
.field protected bIndexSubType:B

.field protected bIndexType:B

.field protected dwChunkId:I

.field protected dwDuration:[I

.field protected dwReserved:[I

.field protected dwSize:[I

.field protected nEntriesInUse:I

.field private numIndex:I

.field private numIndexFill:I

.field protected qwOffset:[J

.field sb:Ljava/lang/StringBuilder;

.field private streamNo:I

.field protected wLongsPerEntry:S


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lorg/jcodec/containers/avi/AVIReader$AVIChunk;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlSuperIndex;->streamNo:I

    const/4 v0, 0x3

    new-array v0, v0, [I

    iput-object v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlSuperIndex;->dwReserved:[I

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlSuperIndex;->sb:Ljava/lang/StringBuilder;

    return-void
.end method


# virtual methods
.method public read(ILorg/jcodec/common/io/DataReader;)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-super {p0, p1, p2}, Lorg/jcodec/containers/avi/AVIReader$AVIChunk;->read(ILorg/jcodec/common/io/DataReader;)V

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readShort()S

    move-result p1

    iput-short p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlSuperIndex;->wLongsPerEntry:S

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readByte()B

    move-result p1

    iput-byte p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlSuperIndex;->bIndexSubType:B

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readByte()B

    move-result p1

    iput-byte p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlSuperIndex;->bIndexType:B

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readInt()I

    move-result p1

    iput p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlSuperIndex;->nEntriesInUse:I

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readInt()I

    move-result p1

    iput p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlSuperIndex;->dwChunkId:I

    iget-object p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlSuperIndex;->dwReserved:[I

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readInt()I

    move-result v0

    const/4 v1, 0x0

    aput v0, p1, v1

    iget-object p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlSuperIndex;->dwReserved:[I

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readInt()I

    move-result v0

    const/4 v2, 0x1

    aput v0, p1, v2

    iget-object p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlSuperIndex;->dwReserved:[I

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readInt()I

    move-result v0

    const/4 v3, 0x2

    aput v0, p1, v3

    iget p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlSuperIndex;->nEntriesInUse:I

    new-array v0, p1, [J

    iput-object v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlSuperIndex;->qwOffset:[J

    new-array v0, p1, [I

    iput-object v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlSuperIndex;->dwSize:[I

    new-array p1, p1, [I

    iput-object p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlSuperIndex;->dwDuration:[I

    iget p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlSuperIndex;->dwChunkId:I

    invoke-static {p1}, Lorg/jcodec/containers/avi/AVIReader;->toFourCC(I)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlSuperIndex;->sb:Ljava/lang/StringBuilder;

    const/4 v4, 0x5

    new-array v4, v4, [Ljava/lang/Object;

    invoke-virtual {p0}, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlSuperIndex;->getChunkSize()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v1

    iget v5, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlSuperIndex;->nEntriesInUse:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v2

    iget-short v5, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlSuperIndex;->wLongsPerEntry:S

    invoke-static {v5}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v5

    aput-object v5, v4, v3

    invoke-virtual {p1, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x3

    aput-object v5, v4, v6

    const/4 v5, 0x4

    invoke-virtual {p1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v4, v5

    const-string p1, "\tAvi DML Super Index List - ChunkSize=%d, NumIndexes = %d, longsPerEntry = %d, Stream = %s, Type = %s"

    invoke-static {p1, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 p1, 0x0

    :goto_0
    iget v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlSuperIndex;->nEntriesInUse:I

    if-ge p1, v0, :cond_0

    iget-object v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlSuperIndex;->qwOffset:[J

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readLong()J

    move-result-wide v4

    aput-wide v4, v0, p1

    iget-object v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlSuperIndex;->dwSize:[I

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readInt()I

    move-result v4

    aput v4, v0, p1

    iget-object v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlSuperIndex;->dwDuration:[I

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readInt()I

    move-result v4

    aput v4, v0, p1

    iget-object v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlSuperIndex;->sb:Ljava/lang/StringBuilder;

    new-array v4, v6, [Ljava/lang/Object;

    iget-object v5, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlSuperIndex;->qwOffset:[J

    aget-wide v7, v5, p1

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    aput-object v5, v4, v1

    iget-object v5, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlSuperIndex;->dwSize:[I

    aget v5, v5, p1

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v2

    iget-object v5, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlSuperIndex;->dwDuration:[I

    aget v5, v5, p1

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v3

    const-string v5, "\n\t\tStandard Index - Offset [%d], Size [%d], Duration [%d]"

    invoke-static {v5, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlSuperIndex;->getEndOfChunk()J

    move-result-wide v0

    invoke-virtual {p2, v0, v1}, Lorg/jcodec/common/io/DataReader;->setPosition(J)J

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlSuperIndex;->sb:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
