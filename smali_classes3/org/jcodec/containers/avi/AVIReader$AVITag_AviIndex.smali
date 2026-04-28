.class Lorg/jcodec/containers/avi/AVIReader$AVITag_AviIndex;
.super Lorg/jcodec/containers/avi/AVIReader$AVIChunk;
.source "AVIReader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/containers/avi/AVIReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "AVITag_AviIndex"
.end annotation


# instance fields
.field protected ckid:[I

.field protected dwChunkLength:[I

.field protected dwChunkOffset:[I

.field protected dwFlags:[I

.field protected numIndexes:I


# direct methods
.method constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lorg/jcodec/containers/avi/AVIReader$AVIChunk;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviIndex;->numIndexes:I

    return-void
.end method


# virtual methods
.method public debugOut()V
    .locals 2

    const/4 v0, 0x0

    :goto_0
    iget v1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviIndex;->numIndexes:I

    if-ge v0, v1, :cond_0

    const-string v1, "\t"

    invoke-static {v1}, Lorg/jcodec/common/logging/Logger;->debug(Ljava/lang/String;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public getCkid()[I
    .locals 1

    iget-object v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviIndex;->ckid:[I

    return-object v0
.end method

.method public getDwChunkLength()[I
    .locals 1

    iget-object v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviIndex;->dwChunkLength:[I

    return-object v0
.end method

.method public getDwChunkOffset()[I
    .locals 1

    iget-object v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviIndex;->dwChunkOffset:[I

    return-object v0
.end method

.method public getDwFlags()[I
    .locals 1

    iget-object v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviIndex;->dwFlags:[I

    return-object v0
.end method

.method public getNumIndexes()I
    .locals 1

    iget v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviIndex;->numIndexes:I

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

    invoke-virtual {p0}, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviIndex;->getChunkSize()I

    move-result p1

    shr-int/lit8 p1, p1, 0x4

    iput p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviIndex;->numIndexes:I

    new-array v0, p1, [I

    iput-object v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviIndex;->ckid:[I

    new-array v0, p1, [I

    iput-object v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviIndex;->dwFlags:[I

    new-array v0, p1, [I

    iput-object v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviIndex;->dwChunkOffset:[I

    new-array p1, p1, [I

    iput-object p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviIndex;->dwChunkLength:[I

    const/4 p1, 0x0

    :goto_0
    iget v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviIndex;->numIndexes:I

    if-ge p1, v0, :cond_0

    iget-object v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviIndex;->ckid:[I

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readInt()I

    move-result v1

    aput v1, v0, p1

    iget-object v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviIndex;->dwFlags:[I

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readInt()I

    move-result v1

    aput v1, v0, p1

    iget-object v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviIndex;->dwChunkOffset:[I

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readInt()I

    move-result v1

    aput v1, v0, p1

    iget-object v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviIndex;->dwChunkLength:[I

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readInt()I

    move-result v1

    aput v1, v0, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviIndex;->getEndOfChunk()J

    move-result-wide v0

    invoke-virtual {p2, v0, v1}, Lorg/jcodec/common/io/DataReader;->setPosition(J)J

    invoke-virtual {p0}, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviIndex;->getChunkSize()I

    move-result p1

    iget v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviIndex;->dwChunkSize:I

    sub-int/2addr p1, v0

    if-lez p1, :cond_1

    invoke-virtual {p2, p1}, Lorg/jcodec/common/io/DataReader;->skipBytes(I)I

    :cond_1
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {p0}, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviIndex;->getStartOfChunk()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    iget v1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviIndex;->dwChunkSize:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    invoke-virtual {p0}, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviIndex;->getChunkSize()I

    move-result v1

    shr-int/lit8 v1, v1, 0x4

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    const-string v1, "\tAvi Index List, StartOfChunk [%d], ChunkSize [%d], NumIndexes [%d]"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
