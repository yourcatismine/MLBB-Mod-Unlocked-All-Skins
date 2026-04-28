.class Lorg/jcodec/containers/avi/AVIReader$AVITag_WaveFormatEx;
.super Lorg/jcodec/containers/avi/AVIReader$AVIChunk;
.source "AVIReader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/containers/avi/AVIReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "AVITag_WaveFormatEx"
.end annotation


# static fields
.field public static final SPEAKER_BACK_CENTER:I = 0x100

.field public static final SPEAKER_BACK_LEFT:I = 0x10

.field public static final SPEAKER_BACK_RIGHT:I = 0x20

.field public static final SPEAKER_FRONT_CENTER:I = 0x4

.field public static final SPEAKER_FRONT_LEFT:I = 0x1

.field public static final SPEAKER_FRONT_LEFT_OF_CENTER:I = 0x40

.field public static final SPEAKER_FRONT_RIGHT:I = 0x2

.field public static final SPEAKER_FRONT_RIGHT_OF_CENTER:I = 0x80

.field public static final SPEAKER_LOW_FREQUENCY:I = 0x8

.field public static final SPEAKER_SIDE_LEFT:I = 0x200

.field public static final SPEAKER_SIDE_RIGHT:I = 0x400

.field public static final SPEAKER_TOP_BACK_CENTER:I = 0x10000

.field public static final SPEAKER_TOP_BACK_LEFT:I = 0x8000

.field public static final SPEAKER_TOP_BACK_RIGHT:I = 0x20000

.field public static final SPEAKER_TOP_CENTER:I = 0x800

.field public static final SPEAKER_TOP_FRONT_CENTER:I = 0x2000

.field public static final SPEAKER_TOP_FRONT_LEFT:I = 0x1000

.field public static final SPEAKER_TOP_FRONT_RIGHT:I = 0x4000


# instance fields
.field private audioFormat:Ljava/lang/String;

.field protected cbSize:S

.field protected channelMask:I

.field protected channels:S

.field protected fdwFlags:I

.field protected guid_data1:I

.field protected guid_data2:S

.field protected guid_data3:S

.field protected guid_data4:[B

.field protected mp3Flag:Z

.field protected nAvgBytesPerSec:I

.field protected nBlockAlign:S

.field protected nBlockSize:S

.field protected nCodecDelay:S

.field protected nFramesPerBlock:S

.field protected nSamplesPerSec:I

.field protected samplesValidBitsPerSample:S

.field protected wBitsPerSample:S

.field protected wFormatTag:S

.field protected wID:S

.field protected wReserved:S

.field protected wValidBitsPerSample:S


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lorg/jcodec/containers/avi/AVIReader$AVIChunk;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_WaveFormatEx;->mp3Flag:Z

    const-string v0, "?"

    iput-object v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_WaveFormatEx;->audioFormat:Ljava/lang/String;

    const/16 v0, 0x8

    new-array v0, v0, [B

    iput-object v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_WaveFormatEx;->guid_data4:[B

    return-void
.end method


# virtual methods
.method public getCbSize()S
    .locals 1

    iget-short v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_WaveFormatEx;->cbSize:S

    return v0
.end method

.method public isMP3()Z
    .locals 1

    iget-boolean v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_WaveFormatEx;->mp3Flag:Z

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

    iput-short p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_WaveFormatEx;->wFormatTag:S

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readShort()S

    move-result p1

    iput-short p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_WaveFormatEx;->channels:S

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readInt()I

    move-result p1

    iput p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_WaveFormatEx;->nSamplesPerSec:I

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readInt()I

    move-result p1

    iput p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_WaveFormatEx;->nAvgBytesPerSec:I

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readShort()S

    move-result p1

    iput-short p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_WaveFormatEx;->nBlockAlign:S

    iget-short p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_WaveFormatEx;->wFormatTag:S

    const/4 v0, 0x1

    if-eq p1, v0, :cond_5

    const/16 v1, 0x55

    if-eq p1, v1, :cond_4

    const/16 v0, 0x566f

    if-eq p1, v0, :cond_3

    const v0, 0xfffe

    if-eq p1, v0, :cond_2

    const/16 p2, 0x2000

    if-eq p1, p2, :cond_1

    const/16 p2, 0x2001

    if-eq p1, p2, :cond_0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Unknown : "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-short p2, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_WaveFormatEx;->wFormatTag:S

    invoke-static {p2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_WaveFormatEx;->audioFormat:Ljava/lang/String;

    goto/16 :goto_0

    :cond_0
    const-string p1, "DTS"

    iput-object p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_WaveFormatEx;->audioFormat:Ljava/lang/String;

    goto/16 :goto_0

    :cond_1
    const-string p1, "AC3"

    iput-object p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_WaveFormatEx;->audioFormat:Ljava/lang/String;

    goto/16 :goto_0

    :cond_2
    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readShort()S

    move-result p1

    iput-short p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_WaveFormatEx;->wBitsPerSample:S

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readShort()S

    move-result p1

    iput-short p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_WaveFormatEx;->cbSize:S

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readShort()S

    move-result p1

    iput-short p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_WaveFormatEx;->wReserved:S

    iput-short p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_WaveFormatEx;->samplesValidBitsPerSample:S

    iput-short p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_WaveFormatEx;->wValidBitsPerSample:S

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readInt()I

    move-result p1

    iput p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_WaveFormatEx;->channelMask:I

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readInt()I

    move-result p1

    iput p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_WaveFormatEx;->guid_data1:I

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readShort()S

    move-result p1

    iput-short p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_WaveFormatEx;->guid_data2:S

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readShort()S

    move-result p1

    iput-short p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_WaveFormatEx;->guid_data3:S

    iget-object p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_WaveFormatEx;->guid_data4:[B

    invoke-virtual {p2, p1}, Lorg/jcodec/common/io/DataReader;->readFully([B)I

    const-string p1, "EXTENSIBLE"

    iput-object p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_WaveFormatEx;->audioFormat:Ljava/lang/String;

    goto :goto_0

    :cond_3
    const-string p1, "VORBIS"

    iput-object p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_WaveFormatEx;->audioFormat:Ljava/lang/String;

    goto :goto_0

    :cond_4
    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readShort()S

    move-result p1

    iput-short p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_WaveFormatEx;->wBitsPerSample:S

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readShort()S

    move-result p1

    iput-short p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_WaveFormatEx;->cbSize:S

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readShort()S

    move-result p1

    iput-short p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_WaveFormatEx;->wID:S

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readInt()I

    move-result p1

    iput p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_WaveFormatEx;->fdwFlags:I

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readShort()S

    move-result p1

    iput-short p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_WaveFormatEx;->nBlockSize:S

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readShort()S

    move-result p1

    iput-short p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_WaveFormatEx;->nFramesPerBlock:S

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readShort()S

    move-result p1

    iput-short p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_WaveFormatEx;->nCodecDelay:S

    iput-boolean v0, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_WaveFormatEx;->mp3Flag:Z

    const-string p1, "MP3"

    iput-object p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_WaveFormatEx;->audioFormat:Ljava/lang/String;

    goto :goto_0

    :cond_5
    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readShort()S

    move-result p1

    iput-short p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_WaveFormatEx;->wBitsPerSample:S

    iget p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_WaveFormatEx;->dwChunkSize:I

    const/16 v0, 0x28

    if-ne p1, v0, :cond_6

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readShort()S

    move-result p1

    iput-short p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_WaveFormatEx;->wReserved:S

    iput-short p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_WaveFormatEx;->samplesValidBitsPerSample:S

    iput-short p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_WaveFormatEx;->wValidBitsPerSample:S

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readShort()S

    move-result p1

    iput-short p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_WaveFormatEx;->cbSize:S

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readInt()I

    move-result p1

    iput p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_WaveFormatEx;->channelMask:I

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readInt()I

    move-result p1

    iput p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_WaveFormatEx;->guid_data1:I

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readShort()S

    move-result p1

    iput-short p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_WaveFormatEx;->guid_data2:S

    invoke-virtual {p2}, Lorg/jcodec/common/io/DataReader;->readShort()S

    move-result p1

    iput-short p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_WaveFormatEx;->guid_data3:S

    iget-object p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_WaveFormatEx;->guid_data4:[B

    invoke-virtual {p2, p1}, Lorg/jcodec/common/io/DataReader;->readFully([B)I

    :cond_6
    const-string p1, "PCM"

    iput-object p1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_WaveFormatEx;->audioFormat:Ljava/lang/String;

    :goto_0
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    const/16 v0, 0x9

    new-array v0, v0, [Ljava/lang/Object;

    iget v1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_WaveFormatEx;->dwFourCC:I

    invoke-static {v1}, Lorg/jcodec/containers/avi/AVIReader;->toFourCC(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    invoke-virtual {p0}, Lorg/jcodec/containers/avi/AVIReader$AVITag_WaveFormatEx;->getChunkSize()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const/4 v1, 0x2

    iget-object v2, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_WaveFormatEx;->audioFormat:Ljava/lang/String;

    aput-object v2, v0, v1

    iget-short v1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_WaveFormatEx;->channels:S

    invoke-static {v1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v1

    const/4 v2, 0x3

    aput-object v1, v0, v2

    iget v1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_WaveFormatEx;->channelMask:I

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x4

    aput-object v1, v0, v2

    iget-boolean v1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_WaveFormatEx;->mp3Flag:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x5

    aput-object v1, v0, v2

    iget v1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_WaveFormatEx;->nSamplesPerSec:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x6

    aput-object v1, v0, v2

    invoke-virtual {p0}, Lorg/jcodec/containers/avi/AVIReader$AVITag_WaveFormatEx;->getStartOfChunk()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const/4 v2, 0x7

    aput-object v1, v0, v2

    iget-short v1, p0, Lorg/jcodec/containers/avi/AVIReader$AVITag_WaveFormatEx;->nBlockAlign:S

    invoke-static {v1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v1

    const/16 v2, 0x8

    aput-object v1, v0, v2

    const-string v1, "\tCHUNK [%s], ChunkSize [%d], Format [%s], Channels [%d], Channel Mask [%s], MP3 [%b], SamplesPerSec [%d], nBlockAlign [%d]"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
