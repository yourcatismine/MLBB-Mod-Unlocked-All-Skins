.class Lorg/jcodec/containers/avi/AVIReader$AVIList;
.super Lorg/jcodec/containers/avi/AVIReader$AVIChunk;
.source "AVIReader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/containers/avi/AVIReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "AVIList"
.end annotation


# instance fields
.field protected dwListTypeFourCC:I

.field protected dwListTypeFourCCStr:Ljava/lang/String;


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lorg/jcodec/containers/avi/AVIReader$AVIChunk;-><init>()V

    return-void
.end method


# virtual methods
.method public getListType()I
    .locals 1

    iget v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVIList;->dwListTypeFourCC:I

    return v0
.end method

.method public read(ILorg/jcodec/common/io/DataReader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-super {p0, p1, p2}, Lorg/jcodec/containers/avi/AVIReader$AVIChunk;->read(ILorg/jcodec/common/io/DataReader;)V

    iget p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVIList;->dwChunkSize:I

    add-int/lit8 p1, p1, -0x4

    iput p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVIList;->dwChunkSize:I

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readInt()I

    move-result p1

    iput p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVIList;->dwListTypeFourCC:I

    invoke-static {p1}, Lorg/jcodec/containers/avi/AVIReader;->toFourCC(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVIList;->dwListTypeFourCCStr:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    iget v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVIList;->dwFourCC:I

    invoke-static {v0}, Lorg/jcodec/containers/avi/AVIReader;->toFourCC(I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " ["

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVIList;->dwListTypeFourCCStr:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "], Size ["

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVIList;->dwChunkSize:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "], StartOfChunk ["

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lorg/jcodec/containers/avi/AVIReader$AVIList;->getStartOfChunk()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, "]"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
