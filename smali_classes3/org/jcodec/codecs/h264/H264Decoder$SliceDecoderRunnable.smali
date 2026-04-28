.class final Lorg/jcodec/codecs/h264/H264Decoder$SliceDecoderRunnable;
.super Ljava/lang/Object;
.source "H264Decoder.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/codecs/h264/H264Decoder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SliceDecoderRunnable"
.end annotation


# instance fields
.field private fdec:Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;

.field private final result:Lorg/jcodec/codecs/h264/io/model/Frame;

.field private final sliceReader:Lorg/jcodec/codecs/h264/decode/SliceReader;


# direct methods
.method private constructor <init>(Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;Lorg/jcodec/codecs/h264/decode/SliceReader;Lorg/jcodec/codecs/h264/io/model/Frame;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jcodec/codecs/h264/H264Decoder$SliceDecoderRunnable;->fdec:Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;

    iput-object p2, p0, Lorg/jcodec/codecs/h264/H264Decoder$SliceDecoderRunnable;->sliceReader:Lorg/jcodec/codecs/h264/decode/SliceReader;

    iput-object p3, p0, Lorg/jcodec/codecs/h264/H264Decoder$SliceDecoderRunnable;->result:Lorg/jcodec/codecs/h264/io/model/Frame;

    return-void
.end method

.method synthetic constructor <init>(Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;Lorg/jcodec/codecs/h264/decode/SliceReader;Lorg/jcodec/codecs/h264/io/model/Frame;Lorg/jcodec/codecs/h264/H264Decoder$1;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lorg/jcodec/codecs/h264/H264Decoder$SliceDecoderRunnable;-><init>(Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;Lorg/jcodec/codecs/h264/decode/SliceReader;Lorg/jcodec/codecs/h264/io/model/Frame;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    new-instance v6, Lorg/jcodec/codecs/h264/decode/SliceDecoder;

    iget-object v0, p0, Lorg/jcodec/codecs/h264/H264Decoder$SliceDecoderRunnable;->fdec:Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;

    invoke-static {v0}, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->access$000(Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;)Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    move-result-object v1

    iget-object v0, p0, Lorg/jcodec/codecs/h264/H264Decoder$SliceDecoderRunnable;->fdec:Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;

    invoke-static {v0}, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->access$100(Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;)Lorg/jcodec/codecs/h264/H264Decoder;

    move-result-object v0

    invoke-static {v0}, Lorg/jcodec/codecs/h264/H264Decoder;->access$200(Lorg/jcodec/codecs/h264/H264Decoder;)[Lorg/jcodec/codecs/h264/io/model/Frame;

    move-result-object v2

    iget-object v0, p0, Lorg/jcodec/codecs/h264/H264Decoder$SliceDecoderRunnable;->fdec:Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;

    invoke-static {v0}, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->access$100(Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;)Lorg/jcodec/codecs/h264/H264Decoder;

    move-result-object v0

    invoke-static {v0}, Lorg/jcodec/codecs/h264/H264Decoder;->access$300(Lorg/jcodec/codecs/h264/H264Decoder;)Lorg/jcodec/common/IntObjectMap;

    move-result-object v3

    iget-object v0, p0, Lorg/jcodec/codecs/h264/H264Decoder$SliceDecoderRunnable;->fdec:Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;

    invoke-static {v0}, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->access$400(Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;)Lorg/jcodec/codecs/h264/decode/DeblockerInput;

    move-result-object v4

    iget-object v5, p0, Lorg/jcodec/codecs/h264/H264Decoder$SliceDecoderRunnable;->result:Lorg/jcodec/codecs/h264/io/model/Frame;

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lorg/jcodec/codecs/h264/decode/SliceDecoder;-><init>(Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;[Lorg/jcodec/codecs/h264/io/model/Frame;Lorg/jcodec/common/IntObjectMap;Lorg/jcodec/codecs/h264/decode/DeblockerInput;Lorg/jcodec/codecs/h264/io/model/Frame;)V

    iget-object v0, p0, Lorg/jcodec/codecs/h264/H264Decoder$SliceDecoderRunnable;->sliceReader:Lorg/jcodec/codecs/h264/decode/SliceReader;

    invoke-virtual {v6, v0}, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->decodeFromReader(Lorg/jcodec/codecs/h264/decode/SliceReader;)V

    return-void
.end method
