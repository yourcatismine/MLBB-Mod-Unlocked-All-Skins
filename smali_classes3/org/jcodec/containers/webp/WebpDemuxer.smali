.class public Lorg/jcodec/containers/webp/WebpDemuxer;
.super Ljava/lang/Object;
.source "WebpDemuxer.java"

# interfaces
.implements Lorg/jcodec/common/Demuxer;
.implements Lorg/jcodec/common/DemuxerTrack;


# static fields
.field public static final FOURCC_ALPH:I = 0x48504c41

.field public static final FOURCC_ANIM:I = 0x4d494e41

.field public static final FOURCC_ANMF:I = 0x464d4e41

.field public static final FOURCC_EXIF:I = 0x46495845

.field public static final FOURCC_ICCP:I = 0x50434349

.field public static final FOURCC_RIFF:I = 0x46464952

.field public static final FOURCC_VP8:I = 0x20385056

.field public static final FOURCC_VP8L:I = 0x4c385056

.field public static final FOURCC_VP8X:I = 0x58385056

.field public static final FOURCC_WEBP:I = 0x50424557

.field public static final FOURCC_XMP:I = 0x20504d58


# instance fields
.field private done:Z

.field private headerRead:Z

.field private raf:Lorg/jcodec/common/io/DataReader;

.field private vt:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lorg/jcodec/common/DemuxerTrack;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lorg/jcodec/common/io/SeekableByteChannel;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-static {p1, v0}, Lorg/jcodec/common/io/DataReader;->createDataReader(Lorg/jcodec/common/io/SeekableByteChannel;Ljava/nio/ByteOrder;)Lorg/jcodec/common/io/DataReader;

    move-result-object p1

    iput-object p1, p0, Lorg/jcodec/containers/webp/WebpDemuxer;->raf:Lorg/jcodec/common/io/DataReader;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lorg/jcodec/containers/webp/WebpDemuxer;->vt:Ljava/util/ArrayList;

    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public static probe(Ljava/nio/ByteBuffer;)I
    .locals 3

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    const/16 v1, 0xc

    const/4 v2, 0x0

    if-ge v0, v1, :cond_0

    return v2

    :cond_0
    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    const v1, 0x46464952

    if-eq v0, v1, :cond_1

    return v2

    :cond_1
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p0

    const v0, 0x50424557

    if-eq p0, v0, :cond_2

    return v2

    :cond_2
    const/16 p0, 0x64

    return p0
.end method

.method private readHeader()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/containers/webp/WebpDemuxer;->raf:Lorg/jcodec/common/io/DataReader;

    invoke-virtual {v0}, Lorg/jcodec/common/io/DataReader;->readInt()I

    move-result v0

    const v1, 0x46464952

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lorg/jcodec/containers/webp/WebpDemuxer;->raf:Lorg/jcodec/common/io/DataReader;

    invoke-virtual {v0}, Lorg/jcodec/common/io/DataReader;->readInt()I

    iget-object v0, p0, Lorg/jcodec/containers/webp/WebpDemuxer;->raf:Lorg/jcodec/common/io/DataReader;

    invoke-virtual {v0}, Lorg/jcodec/common/io/DataReader;->readInt()I

    move-result v0

    const v1, 0x50424557

    if-ne v0, v1, :cond_0

    return-void

    :cond_0
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Not a WEBP file."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid RIFF file."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/containers/webp/WebpDemuxer;->raf:Lorg/jcodec/common/io/DataReader;

    invoke-virtual {v0}, Lorg/jcodec/common/io/DataReader;->close()V

    return-void
.end method

.method public getAudioTracks()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "+",
            "Lorg/jcodec/common/DemuxerTrack;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0
.end method

.method public getMeta()Lorg/jcodec/common/DemuxerTrackMeta;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getTracks()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "+",
            "Lorg/jcodec/common/DemuxerTrack;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/containers/webp/WebpDemuxer;->vt:Ljava/util/ArrayList;

    return-object v0
.end method

.method public getVideoTracks()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "+",
            "Lorg/jcodec/common/DemuxerTrack;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/containers/webp/WebpDemuxer;->vt:Ljava/util/ArrayList;

    return-object v0
.end method

.method public nextFrame()Lorg/jcodec/common/model/Packet;
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-boolean v0, p0, Lorg/jcodec/containers/webp/WebpDemuxer;->done:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    :cond_0
    iget-boolean v0, p0, Lorg/jcodec/containers/webp/WebpDemuxer;->headerRead:Z

    const/4 v2, 0x1

    if-nez v0, :cond_1

    invoke-direct {p0}, Lorg/jcodec/containers/webp/WebpDemuxer;->readHeader()V

    iput-boolean v2, p0, Lorg/jcodec/containers/webp/WebpDemuxer;->headerRead:Z

    :cond_1
    iget-object v0, p0, Lorg/jcodec/containers/webp/WebpDemuxer;->raf:Lorg/jcodec/common/io/DataReader;

    invoke-virtual {v0}, Lorg/jcodec/common/io/DataReader;->readInt()I

    move-result v0

    iget-object v3, p0, Lorg/jcodec/containers/webp/WebpDemuxer;->raf:Lorg/jcodec/common/io/DataReader;

    invoke-virtual {v3}, Lorg/jcodec/common/io/DataReader;->readInt()I

    move-result v3

    iput-boolean v2, p0, Lorg/jcodec/containers/webp/WebpDemuxer;->done:Z

    const v2, 0x20385056

    if-eq v0, v2, :cond_2

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "Skipping unsupported chunk: "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lorg/jcodec/common/JCodecUtil;->dwToFourCC(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "."

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/jcodec/common/logging/Logger;->warn(Ljava/lang/String;)V

    new-array v0, v3, [B

    iget-object v2, p0, Lorg/jcodec/containers/webp/WebpDemuxer;->raf:Lorg/jcodec/common/io/DataReader;

    invoke-virtual {v2, v0}, Lorg/jcodec/common/io/DataReader;->readFully([B)I

    return-object v1

    :cond_2
    new-array v0, v3, [B

    iget-object v1, p0, Lorg/jcodec/containers/webp/WebpDemuxer;->raf:Lorg/jcodec/common/io/DataReader;

    invoke-virtual {v1, v0}, Lorg/jcodec/common/io/DataReader;->readFully([B)I

    new-instance v1, Lorg/jcodec/common/model/Packet;

    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v3

    const-wide/16 v4, 0x0

    const/16 v6, 0x19

    const-wide/16 v7, 0x1

    const-wide/16 v9, 0x0

    sget-object v11, Lorg/jcodec/common/model/Packet$FrameType;->KEY:Lorg/jcodec/common/model/Packet$FrameType;

    const/4 v12, 0x0

    const/4 v13, 0x0

    move-object v2, v1

    invoke-direct/range {v2 .. v13}, Lorg/jcodec/common/model/Packet;-><init>(Ljava/nio/ByteBuffer;JIJJLorg/jcodec/common/model/Packet$FrameType;Lorg/jcodec/common/model/TapeTimecode;I)V

    return-object v1
.end method
