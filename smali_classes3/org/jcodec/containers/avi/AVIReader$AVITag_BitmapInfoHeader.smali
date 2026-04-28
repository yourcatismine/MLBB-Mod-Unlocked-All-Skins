.class Lorg/jcodec/containers/avi/AVIReader$AVITag_BitmapInfoHeader;
.super Lorg/jcodec/containers/avi/AVIReader$AVIChunk;
.source "AVIReader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/containers/avi/AVIReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "AVITag_BitmapInfoHeader"
.end annotation


# instance fields
.field private b:B

.field private biBitCount:S

.field private biClrImportant:I

.field private biClrUsed:I

.field private biCompression:I

.field private biHeight:I

.field private biPlanes:S

.field private biSize:I

.field private biSizeImage:I

.field private biWidth:I

.field private biXPelsPerMeter:I

.field private biYPelsPerMeter:I

.field private g:B

.field private r:B

.field private x:B


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lorg/jcodec/containers/avi/AVIReader$AVIChunk;-><init>()V

    return-void
.end method


# virtual methods
.method public getChunkSize()I
    .locals 1

    iget v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_BitmapInfoHeader;->biSize:I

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

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readInt()I

    move-result p1

    iput p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_BitmapInfoHeader;->biSize:I

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readInt()I

    move-result p1

    iput p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_BitmapInfoHeader;->biWidth:I

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readInt()I

    move-result p1

    iput p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_BitmapInfoHeader;->biHeight:I

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readShort()S

    move-result p1

    iput-short p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_BitmapInfoHeader;->biPlanes:S

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readShort()S

    move-result p1

    iput-short p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_BitmapInfoHeader;->biBitCount:S

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readInt()I

    move-result p1

    iput p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_BitmapInfoHeader;->biCompression:I

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readInt()I

    move-result p1

    iput p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_BitmapInfoHeader;->biSizeImage:I

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readInt()I

    move-result p1

    iput p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_BitmapInfoHeader;->biXPelsPerMeter:I

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readInt()I

    move-result p1

    iput p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_BitmapInfoHeader;->biYPelsPerMeter:I

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readInt()I

    move-result p1

    iput p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_BitmapInfoHeader;->biClrUsed:I

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readInt()I

    move-result p1

    iput p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_BitmapInfoHeader;->biClrImportant:I

    invoke-virtual {p0}, Lorg/jcodec/containers/avi/AVIReader$AVITag_BitmapInfoHeader;->getChunkSize()I

    move-result p1

    const/16 v0, 0x38

    if-ne p1, v0, :cond_0

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readByte()B

    move-result p1

    iput-byte p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_BitmapInfoHeader;->r:B

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readByte()B

    move-result p1

    iput-byte p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_BitmapInfoHeader;->g:B

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readByte()B

    move-result p1

    iput-byte p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_BitmapInfoHeader;->b:B

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readByte()B

    move-result p1

    iput-byte p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_BitmapInfoHeader;->x:B

    :cond_0
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\tCHUNK ["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_BitmapInfoHeader;->dwFourCC:I

    invoke-static {v1}, Lorg/jcodec/containers/avi/AVIReader;->toFourCC(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "], BitsPerPixel ["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-short v1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_BitmapInfoHeader;->biBitCount:S

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "], Resolution ["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_BitmapInfoHeader;->biWidth:I

    int-to-long v1, v1

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " x "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_BitmapInfoHeader;->biHeight:I

    int-to-long v1, v1

    and-long/2addr v1, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "], Planes ["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-short v1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_BitmapInfoHeader;->biPlanes:S

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
