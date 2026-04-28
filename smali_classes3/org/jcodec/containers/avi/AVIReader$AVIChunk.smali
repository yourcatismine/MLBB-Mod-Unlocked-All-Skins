.class Lorg/jcodec/containers/avi/AVIReader$AVIChunk;
.super Ljava/lang/Object;
.source "AVIReader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/containers/avi/AVIReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "AVIChunk"
.end annotation


# instance fields
.field protected dwChunkSize:I

.field protected dwFourCC:I

.field protected fwFourCCStr:Ljava/lang/String;

.field protected startOfChunk:J


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getChunkSize()I
    .locals 3

    iget v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVIChunk;->dwChunkSize:I

    and-int/lit8 v1, v0, 0x1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    add-int/2addr v0, v2

    :cond_0
    return v0
.end method

.method public getEndOfChunk()J
    .locals 4

    iget-wide v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVIChunk;->startOfChunk:J

    const-wide/16 v2, 0x8

    add-long/2addr v0, v2

    invoke-virtual {p0}, Lorg/jcodec/containers/avi/AVIReader$AVIChunk;->getChunkSize()I

    move-result v2

    int-to-long v2, v2

    add-long/2addr v0, v2

    return-wide v0
.end method

.method public getFourCC()I
    .locals 1

    iget v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVIChunk;->dwFourCC:I

    return v0
.end method

.method public getStartOfChunk()J
    .locals 2

    iget-wide v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVIChunk;->startOfChunk:J

    return-wide v0
.end method

.method public read(ILorg/jcodec/common/io/DataReader;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->position()J

    move-result-wide v0

    const-wide/16 v2, 0x4

    sub-long/2addr v0, v2

    iput-wide v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVIChunk;->startOfChunk:J

    iput p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVIChunk;->dwFourCC:I

    invoke-static {p1}, Lorg/jcodec/containers/avi/AVIReader;->toFourCC(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVIChunk;->fwFourCCStr:Ljava/lang/String;

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readInt()I

    move-result p1

    iput p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVIChunk;->dwChunkSize:I

    return-void
.end method

.method public skip(Lorg/jcodec/common/io/DataReader;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lorg/jcodec/containers/avi/AVIReader$AVIChunk;->getChunkSize()I

    move-result v0

    if-ltz v0, :cond_0

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/DataReader;->skipBytes(I)I

    return-void

    :cond_0
    new-instance p1, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Negative chunk size for chunk ["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lorg/jcodec/containers/avi/AVIReader$AVIChunk;->dwFourCC:I

    invoke-static {v1}, Lorg/jcodec/containers/avi/AVIReader;->toFourCC(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    iget v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVIChunk;->dwFourCC:I

    invoke-static {v0}, Lorg/jcodec/containers/avi/AVIReader;->toFourCC(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_0

    iget v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVIChunk;->dwFourCC:I

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\tCHUNK ["

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "], Size ["

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVIChunk;->dwChunkSize:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "], StartOfChunk ["

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lorg/jcodec/containers/avi/AVIReader$AVIChunk;->getStartOfChunk()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, "]"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
