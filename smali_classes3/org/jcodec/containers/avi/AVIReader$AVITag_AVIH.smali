.class Lorg/jcodec/containers/avi/AVIReader$AVITag_AVIH;
.super Lorg/jcodec/containers/avi/AVIReader$AVIChunk;
.source "AVIReader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/containers/avi/AVIReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "AVITag_AVIH"
.end annotation


# static fields
.field static final AVIF_COPYRIGHTED:I = 0x20000

.field static final AVIF_HASINDEX:I = 0x10

.field static final AVIF_ISINTERLEAVED:I = 0x100

.field static final AVIF_MUSTUSEINDEX:I = 0x20

.field static final AVIF_TRUSTCKTYPE:I = 0x800

.field static final AVIF_WASCAPTUREFILE:I = 0x10000


# instance fields
.field public _getHeight:Ljava/lang/String;

.field private dwFlags:I

.field private dwHeight:I

.field private dwInitialFrames:I

.field private dwMaxBytesPerSec:I

.field private dwMicroSecPerFrame:I

.field private dwPaddingGranularity:I

.field private dwReserved:[I

.field private dwStreams:I

.field private dwSuggestedBufferSize:I

.field private dwTotalFrames:I

.field private dwWidth:I


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lorg/jcodec/containers/avi/AVIReader$AVIChunk;-><init>()V

    const/4 v0, 0x4

    new-array v0, v0, [I

    iput-object v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AVIH;->dwReserved:[I

    return-void
.end method


# virtual methods
.method public getHeight()I
    .locals 1

    iget v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AVIH;->dwHeight:I

    return v0
.end method

.method public getStreams()I
    .locals 1

    iget v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AVIH;->dwStreams:I

    return v0
.end method

.method public getTotalFrames()I
    .locals 1

    iget v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AVIH;->dwTotalFrames:I

    return v0
.end method

.method public getWidth()I
    .locals 1

    iget v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AVIH;->dwWidth:I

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

    const v0, 0x68697661

    if-ne p1, v0, :cond_1

    invoke-virtual {p0}, Lorg/jcodec/containers/avi/AVIReader$AVITag_AVIH;->getChunkSize()I

    move-result p1

    const/16 v0, 0x38

    if-ne p1, v0, :cond_0

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readInt()I

    move-result p1

    iput p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AVIH;->dwMicroSecPerFrame:I

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readInt()I

    move-result p1

    iput p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AVIH;->dwMaxBytesPerSec:I

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readInt()I

    move-result p1

    iput p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AVIH;->dwPaddingGranularity:I

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readInt()I

    move-result p1

    iput p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AVIH;->dwFlags:I

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readInt()I

    move-result p1

    iput p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AVIH;->dwTotalFrames:I

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readInt()I

    move-result p1

    iput p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AVIH;->dwInitialFrames:I

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readInt()I

    move-result p1

    iput p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AVIH;->dwStreams:I

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readInt()I

    move-result p1

    iput p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AVIH;->dwSuggestedBufferSize:I

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readInt()I

    move-result p1

    iput p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AVIH;->dwWidth:I

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readInt()I

    move-result p1

    iput p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AVIH;->dwHeight:I

    iget-object p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AVIH;->dwReserved:[I

    const/4 v0, 0x0

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readInt()I

    move-result v1

    aput v1, p1, v0

    iget-object p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AVIH;->dwReserved:[I

    const/4 v0, 0x1

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readInt()I

    move-result v1

    aput v1, p1, v0

    iget-object p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AVIH;->dwReserved:[I

    const/4 v0, 0x2

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readInt()I

    move-result v1

    aput v1, p1, v0

    iget-object p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AVIH;->dwReserved:[I

    const/4 v0, 0x3

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readInt()I

    move-result p2

    aput p2, p1, v0

    return-void

    :cond_0
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Expected dwSize=56"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    new-instance p2, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unexpected AVI header : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lorg/jcodec/containers/avi/AVIReader;->toFourCC(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AVIH;->dwFlags:I

    and-int/lit8 v1, v1, 0x10

    if-eqz v1, :cond_0

    const-string v1, "HASINDEX "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_0
    iget v1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AVIH;->dwFlags:I

    and-int/lit8 v1, v1, 0x20

    if-eqz v1, :cond_1

    const-string v1, "MUSTUSEINDEX "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    iget v1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AVIH;->dwFlags:I

    and-int/lit16 v1, v1, 0x100

    if-eqz v1, :cond_2

    const-string v1, "ISINTERLEAVED "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_2
    iget v1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AVIH;->dwFlags:I

    const/high16 v2, 0x10000

    and-int/2addr v1, v2

    if-eqz v1, :cond_3

    const-string v1, "AVIF_WASCAPTUREFILE "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_3
    iget v1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AVIH;->dwFlags:I

    const/high16 v2, 0x20000

    and-int/2addr v1, v2

    if-eqz v1, :cond_4

    const-string v1, "AVIF_COPYRIGHTED "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_4
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "AVIH Resolution ["

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AVIH;->dwWidth:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string/jumbo v2, "x"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AVIH;->dwHeight:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "], NumFrames ["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AVIH;->dwTotalFrames:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "], Flags ["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_AVIH;->dwFlags:I

    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "] - ["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "]"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
