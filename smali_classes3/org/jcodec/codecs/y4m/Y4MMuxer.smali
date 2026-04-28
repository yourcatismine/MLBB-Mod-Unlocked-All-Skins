.class public Lorg/jcodec/codecs/y4m/Y4MMuxer;
.super Ljava/lang/Object;
.source "Y4MMuxer.java"

# interfaces
.implements Lorg/jcodec/common/Muxer;
.implements Lorg/jcodec/common/MuxerTrack;


# static fields
.field public static final frameTag:[B


# instance fields
.field private ch:Ljava/nio/channels/WritableByteChannel;

.field private headerWritten:Z

.field private meta:Lorg/jcodec/common/VideoCodecMeta;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "FRAME\n"

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    sput-object v0, Lorg/jcodec/codecs/y4m/Y4MMuxer;->frameTag:[B

    return-void
.end method

.method public constructor <init>(Ljava/nio/channels/WritableByteChannel;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jcodec/codecs/y4m/Y4MMuxer;->ch:Ljava/nio/channels/WritableByteChannel;

    return-void
.end method


# virtual methods
.method public addAudioTrack(Lorg/jcodec/common/Codec;Lorg/jcodec/common/AudioCodecMeta;)Lorg/jcodec/common/MuxerTrack;
    .locals 0

    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "Y4M doesn\'t support audio"

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public addFrame(Lorg/jcodec/common/model/Packet;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-boolean v0, p0, Lorg/jcodec/codecs/y4m/Y4MMuxer;->headerWritten:Z

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lorg/jcodec/codecs/y4m/Y4MMuxer;->writeHeader()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/jcodec/codecs/y4m/Y4MMuxer;->headerWritten:Z

    :cond_0
    iget-object v0, p0, Lorg/jcodec/codecs/y4m/Y4MMuxer;->ch:Ljava/nio/channels/WritableByteChannel;

    sget-object v1, Lorg/jcodec/codecs/y4m/Y4MMuxer;->frameTag:[B

    invoke-static {v1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/nio/channels/WritableByteChannel;->write(Ljava/nio/ByteBuffer;)I

    iget-object v0, p0, Lorg/jcodec/codecs/y4m/Y4MMuxer;->ch:Ljava/nio/channels/WritableByteChannel;

    iget-object p1, p1, Lorg/jcodec/common/model/Packet;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/nio/channels/WritableByteChannel;->write(Ljava/nio/ByteBuffer;)I

    return-void
.end method

.method public addVideoTrack(Lorg/jcodec/common/Codec;Lorg/jcodec/common/VideoCodecMeta;)Lorg/jcodec/common/MuxerTrack;
    .locals 0

    iput-object p2, p0, Lorg/jcodec/codecs/y4m/Y4MMuxer;->meta:Lorg/jcodec/common/VideoCodecMeta;

    return-object p0
.end method

.method public finish()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method protected writeHeader()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/codecs/y4m/Y4MMuxer;->meta:Lorg/jcodec/common/VideoCodecMeta;

    invoke-virtual {v0}, Lorg/jcodec/common/VideoCodecMeta;->getSize()Lorg/jcodec/common/model/Size;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0}, Lorg/jcodec/common/model/Size;->getWidth()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-virtual {v0}, Lorg/jcodec/common/model/Size;->getHeight()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v2, 0x1

    aput-object v0, v1, v2

    const-string v0, "YUV4MPEG2 W%d H%d F25:1 Ip A0:0 C420jpeg XYSCSS=420JPEG\n"

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    iget-object v1, p0, Lorg/jcodec/codecs/y4m/Y4MMuxer;->ch:Ljava/nio/channels/WritableByteChannel;

    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/nio/channels/WritableByteChannel;->write(Ljava/nio/ByteBuffer;)I

    return-void
.end method
