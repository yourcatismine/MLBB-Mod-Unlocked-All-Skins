.class Lorg/jcodec/containers/avi/AVIReader$AVITag_STRH;
.super Lorg/jcodec/containers/avi/AVIReader$AVIChunk;
.source "AVIReader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/containers/avi/AVIReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "AVITag_STRH"
.end annotation


# static fields
.field static final AVISF_DISABLED:I = 0x1

.field static final AVISF_VIDEO_PALCHANGES:I = 0x10000


# instance fields
.field private bottom:S

.field private dwFlags:I

.field private dwInitialFrames:I

.field private dwLength:I

.field private dwQuality:I

.field private dwRate:I

.field private dwSampleSize:I

.field private dwScale:I

.field private dwStart:I

.field private dwSuggestedBufferSize:I

.field private fccCodecHandler:I

.field private fccType:I

.field private left:S

.field private right:S

.field private top:S

.field private wLanguage:S

.field private wPriority:S


# direct methods
.method constructor <init>()V
    .locals 2

    invoke-direct {p0}, Lorg/jcodec/containers/avi/AVIReader$AVIChunk;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_STRH;->dwFlags:I

    iput-short v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_STRH;->wPriority:S

    iput-short v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_STRH;->wLanguage:S

    iput v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_STRH;->dwInitialFrames:I

    iput v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_STRH;->dwScale:I

    const v1, 0xf4240

    iput v1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_STRH;->dwRate:I

    iput v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_STRH;->dwStart:I

    iput v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_STRH;->dwLength:I

    iput v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_STRH;->dwSuggestedBufferSize:I

    const/4 v1, -0x1

    iput v1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_STRH;->dwQuality:I

    iput v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_STRH;->dwSampleSize:I

    iput-short v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_STRH;->left:S

    iput-short v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_STRH;->top:S

    iput-short v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_STRH;->right:S

    iput-short v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_STRH;->bottom:S

    return-void
.end method


# virtual methods
.method public getHandler()I
    .locals 1

    iget v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_STRH;->fccCodecHandler:I

    return v0
.end method

.method public getHandlerStr()Ljava/lang/String;
    .locals 1

    iget v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_STRH;->fccCodecHandler:I

    if-eqz v0, :cond_0

    invoke-static {v0}, Lorg/jcodec/containers/avi/AVIReader;->toFourCC(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const-string v0, ""

    return-object v0
.end method

.method public getInitialFrames()I
    .locals 1

    iget v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_STRH;->dwInitialFrames:I

    return v0
.end method

.method public getType()I
    .locals 1

    iget v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_STRH;->fccType:I

    return v0
.end method

.method public read(ILorg/jcodec/common/io/DataReader;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-super {p0, p1, p2}, Lorg/jcodec/containers/avi/AVIReader$AVIChunk;->read(ILorg/jcodec/common/io/DataReader;)V

    const v0, 0x68727473

    if-ne p1, v0, :cond_0

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readInt()I

    move-result p1

    iput p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_STRH;->fccType:I

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readInt()I

    move-result p1

    iput p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_STRH;->fccCodecHandler:I

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readInt()I

    move-result p1

    iput p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_STRH;->dwFlags:I

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readShort()S

    move-result p1

    iput-short p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_STRH;->wPriority:S

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readShort()S

    move-result p1

    iput-short p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_STRH;->wLanguage:S

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readInt()I

    move-result p1

    iput p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_STRH;->dwInitialFrames:I

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readInt()I

    move-result p1

    iput p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_STRH;->dwScale:I

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readInt()I

    move-result p1

    iput p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_STRH;->dwRate:I

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readInt()I

    move-result p1

    iput p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_STRH;->dwStart:I

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readInt()I

    move-result p1

    iput p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_STRH;->dwLength:I

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readInt()I

    move-result p1

    iput p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_STRH;->dwSuggestedBufferSize:I

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readInt()I

    move-result p1

    iput p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_STRH;->dwQuality:I

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readInt()I

    move-result p1

    iput p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_STRH;->dwSampleSize:I

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readShort()S

    move-result p1

    iput-short p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_STRH;->left:S

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readShort()S

    move-result p1

    iput-short p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_STRH;->top:S

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readShort()S

    move-result p1

    iput-short p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_STRH;->right:S

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readShort()S

    move-result p1

    iput-short p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_STRH;->bottom:S

    return-void

    :cond_0
    new-instance p1, Ljava/io/IOException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Expected \'strh\' fourcc got ["

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_STRH;->dwFourCC:I

    invoke-static {v0}, Lorg/jcodec/containers/avi/AVIReader;->toFourCC(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "]"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\tCHUNK ["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_STRH;->dwFourCC:I

    invoke-static {v1}, Lorg/jcodec/containers/avi/AVIReader;->toFourCC(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "], Type["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_STRH;->fccType:I

    const-string v2, "    "

    if-lez v1, :cond_0

    invoke-static {v1}, Lorg/jcodec/containers/avi/AVIReader;->toFourCC(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    move-object v1, v2

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "], Handler ["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_STRH;->fccCodecHandler:I

    if-lez v1, :cond_1

    invoke-static {v1}, Lorg/jcodec/containers/avi/AVIReader;->toFourCC(I)Ljava/lang/String;

    move-result-object v2

    :cond_1
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
