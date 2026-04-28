.class Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack$ByteArrayWrapper;
.super Ljava/lang/Object;
.source "CodecMP4MuxerTrack.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ByteArrayWrapper"
.end annotation


# instance fields
.field private bytes:[B


# direct methods
.method public constructor <init>(Ljava/nio/ByteBuffer;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Lorg/jcodec/common/io/NIOUtils;->toArray(Ljava/nio/ByteBuffer;)[B

    move-result-object p1

    iput-object p1, p0, Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack$ByteArrayWrapper;->bytes:[B

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 1

    instance-of v0, p1, Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack$ByteArrayWrapper;

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack$ByteArrayWrapper;->bytes:[B

    check-cast p1, Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack$ByteArrayWrapper;

    iget-object p1, p1, Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack$ByteArrayWrapper;->bytes:[B

    invoke-static {v0, p1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p1

    return p1
.end method

.method public get()Ljava/nio/ByteBuffer;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack$ByteArrayWrapper;->bytes:[B

    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method public hashCode()I
    .locals 1

    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack$ByteArrayWrapper;->bytes:[B

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([B)I

    move-result v0

    return v0
.end method
