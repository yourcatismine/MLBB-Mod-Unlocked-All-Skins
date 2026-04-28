.class Lorg/jcodec/api/transcode/SourceImpl$RawAudioDecoder;
.super Ljava/lang/Object;
.source "SourceImpl.java"

# interfaces
.implements Lorg/jcodec/common/AudioDecoder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/api/transcode/SourceImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "RawAudioDecoder"
.end annotation


# instance fields
.field private format:Lorg/jcodec/common/AudioFormat;


# direct methods
.method public constructor <init>(Lorg/jcodec/common/AudioFormat;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jcodec/api/transcode/SourceImpl$RawAudioDecoder;->format:Lorg/jcodec/common/AudioFormat;

    return-void
.end method


# virtual methods
.method public decodeFrame(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;)Lorg/jcodec/common/model/AudioBuffer;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance p2, Lorg/jcodec/common/model/AudioBuffer;

    iget-object v0, p0, Lorg/jcodec/api/transcode/SourceImpl$RawAudioDecoder;->format:Lorg/jcodec/common/AudioFormat;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1

    iget-object v2, p0, Lorg/jcodec/api/transcode/SourceImpl$RawAudioDecoder;->format:Lorg/jcodec/common/AudioFormat;

    invoke-virtual {v2}, Lorg/jcodec/common/AudioFormat;->getFrameSize()S

    move-result v2

    div-int/2addr v1, v2

    invoke-direct {p2, p1, v0, v1}, Lorg/jcodec/common/model/AudioBuffer;-><init>(Ljava/nio/ByteBuffer;Lorg/jcodec/common/AudioFormat;I)V

    return-object p2
.end method

.method public getCodecMeta(Ljava/nio/ByteBuffer;)Lorg/jcodec/common/AudioCodecMeta;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object p1, p0, Lorg/jcodec/api/transcode/SourceImpl$RawAudioDecoder;->format:Lorg/jcodec/common/AudioFormat;

    invoke-static {p1}, Lorg/jcodec/common/AudioCodecMeta;->fromAudioFormat(Lorg/jcodec/common/AudioFormat;)Lorg/jcodec/common/AudioCodecMeta;

    move-result-object p1

    return-object p1
.end method
