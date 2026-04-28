.class Lorg/jcodec/api/transcode/Transcoder$Stream;
.super Ljava/lang/Object;
.source "Transcoder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/api/transcode/Transcoder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Stream"
.end annotation


# static fields
.field private static final AUDIO_LEADING_TIME:D = 0.2

.field private static final REORDER_LENGTH:I = 0x5


# instance fields
.field private audioCodecMeta:Lorg/jcodec/common/AudioCodecMeta;

.field private audioCopy:Z

.field private audioQueue:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lorg/jcodec/api/transcode/AudioFrameWithPacket;",
            ">;"
        }
    .end annotation
.end field

.field private extraFilters:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/jcodec/api/transcode/Filter;",
            ">;"
        }
    .end annotation
.end field

.field private filters:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/jcodec/api/transcode/Filter;",
            ">;"
        }
    .end annotation
.end field

.field private pixelStore:Lorg/jcodec/api/transcode/PixelStore;

.field private sink:Lorg/jcodec/api/transcode/Sink;

.field private videoCodecMeta:Lorg/jcodec/common/VideoCodecMeta;

.field private videoCopy:Z

.field private videoQueue:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lorg/jcodec/api/transcode/VideoFrameWithPacket;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lorg/jcodec/api/transcode/Sink;ZZLjava/util/List;Lorg/jcodec/api/transcode/PixelStore;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jcodec/api/transcode/Sink;",
            "ZZ",
            "Ljava/util/List<",
            "Lorg/jcodec/api/transcode/Filter;",
            ">;",
            "Lorg/jcodec/api/transcode/PixelStore;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lorg/jcodec/api/transcode/Transcoder$Stream;->videoQueue:Ljava/util/LinkedList;

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lorg/jcodec/api/transcode/Transcoder$Stream;->audioQueue:Ljava/util/LinkedList;

    iput-object p1, p0, Lorg/jcodec/api/transcode/Transcoder$Stream;->sink:Lorg/jcodec/api/transcode/Sink;

    iput-boolean p2, p0, Lorg/jcodec/api/transcode/Transcoder$Stream;->videoCopy:Z

    iput-boolean p3, p0, Lorg/jcodec/api/transcode/Transcoder$Stream;->audioCopy:Z

    iput-object p4, p0, Lorg/jcodec/api/transcode/Transcoder$Stream;->extraFilters:Ljava/util/List;

    iput-object p5, p0, Lorg/jcodec/api/transcode/Transcoder$Stream;->pixelStore:Lorg/jcodec/api/transcode/PixelStore;

    return-void
.end method

.method private filterFrame(Lorg/jcodec/api/transcode/VideoFrameWithPacket;)Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;
    .locals 4

    invoke-virtual {p1}, Lorg/jcodec/api/transcode/VideoFrameWithPacket;->getFrame()Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;

    move-result-object p1

    iget-object v0, p0, Lorg/jcodec/api/transcode/Transcoder$Stream;->filters:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jcodec/api/transcode/Filter;

    invoke-virtual {p1}, Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;->getPicture()Lorg/jcodec/common/model/Picture;

    move-result-object v2

    iget-object v3, p0, Lorg/jcodec/api/transcode/Transcoder$Stream;->pixelStore:Lorg/jcodec/api/transcode/PixelStore;

    invoke-interface {v1, v2, v3}, Lorg/jcodec/api/transcode/Filter;->filter(Lorg/jcodec/common/model/Picture;Lorg/jcodec/api/transcode/PixelStore;)Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;

    move-result-object v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lorg/jcodec/api/transcode/Transcoder$Stream;->pixelStore:Lorg/jcodec/api/transcode/PixelStore;

    invoke-interface {v2, p1}, Lorg/jcodec/api/transcode/PixelStore;->putBack(Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;)V

    move-object p1, v1

    goto :goto_0

    :cond_1
    return-object p1
.end method

.method private initColorTransform(Lorg/jcodec/common/model/ColorSpace;Ljava/util/List;Lorg/jcodec/api/transcode/Sink;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jcodec/common/model/ColorSpace;",
            "Ljava/util/List<",
            "Lorg/jcodec/api/transcode/Filter;",
            ">;",
            "Lorg/jcodec/api/transcode/Sink;",
            ")",
            "Ljava/util/List<",
            "Lorg/jcodec/api/transcode/Filter;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_0
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jcodec/api/transcode/Filter;

    invoke-interface {v1}, Lorg/jcodec/api/transcode/Filter;->getInputColor()Lorg/jcodec/common/model/ColorSpace;

    move-result-object v2

    invoke-virtual {p1, v2}, Lorg/jcodec/common/model/ColorSpace;->matches(Lorg/jcodec/common/model/ColorSpace;)Z

    move-result v3

    if-nez v3, :cond_1

    new-instance v3, Lorg/jcodec/api/transcode/filters/ColorTransformFilter;

    invoke-direct {v3, v2}, Lorg/jcodec/api/transcode/filters/ColorTransformFilter;-><init>(Lorg/jcodec/common/model/ColorSpace;)V

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-interface {v1}, Lorg/jcodec/api/transcode/Filter;->getOutputColor()Lorg/jcodec/common/model/ColorSpace;

    move-result-object v2

    sget-object v3, Lorg/jcodec/common/model/ColorSpace;->SAME:Lorg/jcodec/common/model/ColorSpace;

    if-eq v2, v3, :cond_0

    invoke-interface {v1}, Lorg/jcodec/api/transcode/Filter;->getOutputColor()Lorg/jcodec/common/model/ColorSpace;

    move-result-object p1

    goto :goto_0

    :cond_2
    invoke-interface {p3}, Lorg/jcodec/api/transcode/Sink;->getInputColor()Lorg/jcodec/common/model/ColorSpace;

    move-result-object p2

    if-eqz p2, :cond_3

    if-eq p2, p1, :cond_3

    new-instance p1, Lorg/jcodec/api/transcode/filters/ColorTransformFilter;

    invoke-direct {p1, p2}, Lorg/jcodec/api/transcode/filters/ColorTransformFilter;-><init>(Lorg/jcodec/common/model/ColorSpace;)V

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3
    return-object v0
.end method


# virtual methods
.method public addAudioPacket(Lorg/jcodec/api/transcode/AudioFrameWithPacket;Lorg/jcodec/common/AudioCodecMeta;)V
    .locals 1

    iget-object v0, p0, Lorg/jcodec/api/transcode/Transcoder$Stream;->audioQueue:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    iput-object p2, p0, Lorg/jcodec/api/transcode/Transcoder$Stream;->audioCodecMeta:Lorg/jcodec/common/AudioCodecMeta;

    return-void
.end method

.method public addVideoPacket(Lorg/jcodec/api/transcode/VideoFrameWithPacket;Lorg/jcodec/common/VideoCodecMeta;)V
    .locals 2

    invoke-virtual {p1}, Lorg/jcodec/api/transcode/VideoFrameWithPacket;->getFrame()Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/jcodec/api/transcode/Transcoder$Stream;->pixelStore:Lorg/jcodec/api/transcode/PixelStore;

    invoke-virtual {p1}, Lorg/jcodec/api/transcode/VideoFrameWithPacket;->getFrame()Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;

    move-result-object v1

    invoke-interface {v0, v1}, Lorg/jcodec/api/transcode/PixelStore;->retake(Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;)V

    :cond_0
    iget-object v0, p0, Lorg/jcodec/api/transcode/Transcoder$Stream;->videoQueue:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    iput-object p2, p0, Lorg/jcodec/api/transcode/Transcoder$Stream;->videoCodecMeta:Lorg/jcodec/common/VideoCodecMeta;

    iget-object p1, p0, Lorg/jcodec/api/transcode/Transcoder$Stream;->filters:Ljava/util/List;

    if-nez p1, :cond_1

    invoke-virtual {p2}, Lorg/jcodec/common/VideoCodecMeta;->getColor()Lorg/jcodec/common/model/ColorSpace;

    move-result-object p1

    iget-object p2, p0, Lorg/jcodec/api/transcode/Transcoder$Stream;->extraFilters:Ljava/util/List;

    iget-object v0, p0, Lorg/jcodec/api/transcode/Transcoder$Stream;->sink:Lorg/jcodec/api/transcode/Sink;

    invoke-direct {p0, p1, p2, v0}, Lorg/jcodec/api/transcode/Transcoder$Stream;->initColorTransform(Lorg/jcodec/common/model/ColorSpace;Ljava/util/List;Lorg/jcodec/api/transcode/Sink;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lorg/jcodec/api/transcode/Transcoder$Stream;->filters:Ljava/util/List;

    :cond_1
    return-void
.end method

.method public finalFlushQueues()V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/api/transcode/Transcoder$Stream;->videoQueue:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jcodec/api/transcode/VideoFrameWithPacket;

    if-eqz v1, :cond_1

    invoke-virtual {v2}, Lorg/jcodec/api/transcode/VideoFrameWithPacket;->getPacket()Lorg/jcodec/common/model/Packet;

    move-result-object v3

    invoke-virtual {v3}, Lorg/jcodec/common/model/Packet;->getPtsD()D

    move-result-wide v3

    invoke-virtual {v1}, Lorg/jcodec/api/transcode/VideoFrameWithPacket;->getPacket()Lorg/jcodec/common/model/Packet;

    move-result-object v5

    invoke-virtual {v5}, Lorg/jcodec/common/model/Packet;->getPtsD()D

    move-result-wide v5

    cmpl-double v7, v3, v5

    if-ltz v7, :cond_0

    :cond_1
    move-object v1, v2

    goto :goto_0

    :cond_2
    if-eqz v1, :cond_8

    iget-object v0, p0, Lorg/jcodec/api/transcode/Transcoder$Stream;->audioQueue:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jcodec/api/transcode/AudioFrameWithPacket;

    invoke-virtual {v2}, Lorg/jcodec/api/transcode/AudioFrameWithPacket;->getPacket()Lorg/jcodec/common/model/Packet;

    move-result-object v3

    invoke-virtual {v3}, Lorg/jcodec/common/model/Packet;->getPtsD()D

    move-result-wide v3

    invoke-virtual {v1}, Lorg/jcodec/api/transcode/VideoFrameWithPacket;->getPacket()Lorg/jcodec/common/model/Packet;

    move-result-object v5

    invoke-virtual {v5}, Lorg/jcodec/common/model/Packet;->getPtsD()D

    move-result-wide v5

    cmpl-double v7, v3, v5

    if-lez v7, :cond_3

    goto :goto_2

    :cond_3
    iget-boolean v3, p0, Lorg/jcodec/api/transcode/Transcoder$Stream;->audioCopy:Z

    if-eqz v3, :cond_4

    iget-object v3, p0, Lorg/jcodec/api/transcode/Transcoder$Stream;->sink:Lorg/jcodec/api/transcode/Sink;

    instance-of v4, v3, Lorg/jcodec/api/transcode/PacketSink;

    if-eqz v4, :cond_4

    check-cast v3, Lorg/jcodec/api/transcode/PacketSink;

    invoke-virtual {v2}, Lorg/jcodec/api/transcode/AudioFrameWithPacket;->getPacket()Lorg/jcodec/common/model/Packet;

    move-result-object v2

    iget-object v4, p0, Lorg/jcodec/api/transcode/Transcoder$Stream;->audioCodecMeta:Lorg/jcodec/common/AudioCodecMeta;

    invoke-interface {v3, v2, v4}, Lorg/jcodec/api/transcode/PacketSink;->outputAudioPacket(Lorg/jcodec/common/model/Packet;Lorg/jcodec/common/AudioCodecMeta;)V

    goto :goto_1

    :cond_4
    iget-object v3, p0, Lorg/jcodec/api/transcode/Transcoder$Stream;->sink:Lorg/jcodec/api/transcode/Sink;

    invoke-interface {v3, v2}, Lorg/jcodec/api/transcode/Sink;->outputAudioFrame(Lorg/jcodec/api/transcode/AudioFrameWithPacket;)V

    goto :goto_1

    :cond_5
    :goto_2
    iget-object v0, p0, Lorg/jcodec/api/transcode/Transcoder$Stream;->videoQueue:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jcodec/api/transcode/VideoFrameWithPacket;

    if-eqz v1, :cond_6

    iget-boolean v2, p0, Lorg/jcodec/api/transcode/Transcoder$Stream;->videoCopy:Z

    if-eqz v2, :cond_7

    iget-object v2, p0, Lorg/jcodec/api/transcode/Transcoder$Stream;->sink:Lorg/jcodec/api/transcode/Sink;

    instance-of v3, v2, Lorg/jcodec/api/transcode/PacketSink;

    if-eqz v3, :cond_7

    check-cast v2, Lorg/jcodec/api/transcode/PacketSink;

    invoke-virtual {v1}, Lorg/jcodec/api/transcode/VideoFrameWithPacket;->getPacket()Lorg/jcodec/common/model/Packet;

    move-result-object v1

    iget-object v3, p0, Lorg/jcodec/api/transcode/Transcoder$Stream;->videoCodecMeta:Lorg/jcodec/common/VideoCodecMeta;

    invoke-interface {v2, v1, v3}, Lorg/jcodec/api/transcode/PacketSink;->outputVideoPacket(Lorg/jcodec/common/model/Packet;Lorg/jcodec/common/VideoCodecMeta;)V

    goto :goto_3

    :cond_7
    invoke-direct {p0, v1}, Lorg/jcodec/api/transcode/Transcoder$Stream;->filterFrame(Lorg/jcodec/api/transcode/VideoFrameWithPacket;)Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;

    move-result-object v2

    iget-object v3, p0, Lorg/jcodec/api/transcode/Transcoder$Stream;->sink:Lorg/jcodec/api/transcode/Sink;

    new-instance v4, Lorg/jcodec/api/transcode/VideoFrameWithPacket;

    invoke-virtual {v1}, Lorg/jcodec/api/transcode/VideoFrameWithPacket;->getPacket()Lorg/jcodec/common/model/Packet;

    move-result-object v1

    invoke-direct {v4, v1, v2}, Lorg/jcodec/api/transcode/VideoFrameWithPacket;-><init>(Lorg/jcodec/common/model/Packet;Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;)V

    invoke-interface {v3, v4}, Lorg/jcodec/api/transcode/Sink;->outputVideoFrame(Lorg/jcodec/api/transcode/VideoFrameWithPacket;)V

    iget-object v1, p0, Lorg/jcodec/api/transcode/Transcoder$Stream;->pixelStore:Lorg/jcodec/api/transcode/PixelStore;

    invoke-interface {v1, v2}, Lorg/jcodec/api/transcode/PixelStore;->putBack(Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;)V

    goto :goto_3

    :cond_8
    iget-object v0, p0, Lorg/jcodec/api/transcode/Transcoder$Stream;->audioQueue:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jcodec/api/transcode/AudioFrameWithPacket;

    iget-boolean v2, p0, Lorg/jcodec/api/transcode/Transcoder$Stream;->audioCopy:Z

    if-eqz v2, :cond_9

    iget-object v2, p0, Lorg/jcodec/api/transcode/Transcoder$Stream;->sink:Lorg/jcodec/api/transcode/Sink;

    instance-of v3, v2, Lorg/jcodec/api/transcode/PacketSink;

    if-eqz v3, :cond_9

    check-cast v2, Lorg/jcodec/api/transcode/PacketSink;

    invoke-virtual {v1}, Lorg/jcodec/api/transcode/AudioFrameWithPacket;->getPacket()Lorg/jcodec/common/model/Packet;

    move-result-object v1

    iget-object v3, p0, Lorg/jcodec/api/transcode/Transcoder$Stream;->audioCodecMeta:Lorg/jcodec/common/AudioCodecMeta;

    invoke-interface {v2, v1, v3}, Lorg/jcodec/api/transcode/PacketSink;->outputAudioPacket(Lorg/jcodec/common/model/Packet;Lorg/jcodec/common/AudioCodecMeta;)V

    goto :goto_4

    :cond_9
    iget-object v2, p0, Lorg/jcodec/api/transcode/Transcoder$Stream;->sink:Lorg/jcodec/api/transcode/Sink;

    invoke-interface {v2, v1}, Lorg/jcodec/api/transcode/Sink;->outputAudioFrame(Lorg/jcodec/api/transcode/AudioFrameWithPacket;)V

    goto :goto_4

    :cond_a
    return-void
.end method

.method public hasLeadingAudio()Z
    .locals 9

    iget-object v0, p0, Lorg/jcodec/api/transcode/Transcoder$Stream;->videoQueue:Ljava/util/LinkedList;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jcodec/api/transcode/VideoFrameWithPacket;

    iget-object v2, p0, Lorg/jcodec/api/transcode/Transcoder$Stream;->audioQueue:Ljava/util/LinkedList;

    invoke-virtual {v2}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jcodec/api/transcode/AudioFrameWithPacket;

    invoke-virtual {v3}, Lorg/jcodec/api/transcode/AudioFrameWithPacket;->getPacket()Lorg/jcodec/common/model/Packet;

    move-result-object v3

    invoke-virtual {v3}, Lorg/jcodec/common/model/Packet;->getPtsD()D

    move-result-wide v3

    invoke-virtual {v0}, Lorg/jcodec/api/transcode/VideoFrameWithPacket;->getPacket()Lorg/jcodec/common/model/Packet;

    move-result-object v5

    invoke-virtual {v5}, Lorg/jcodec/common/model/Packet;->getPtsD()D

    move-result-wide v5

    const-wide v7, 0x3fc999999999999aL    # 0.2

    add-double/2addr v5, v7

    cmpl-double v7, v3, v5

    if-ltz v7, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_1
    return v1
.end method

.method public needsVideoFrame()Z
    .locals 3

    iget-object v0, p0, Lorg/jcodec/api/transcode/Transcoder$Stream;->videoQueue:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    const/4 v1, 0x1

    if-gtz v0, :cond_0

    return v1

    :cond_0
    iget-boolean v0, p0, Lorg/jcodec/api/transcode/Transcoder$Stream;->videoCopy:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/jcodec/api/transcode/Transcoder$Stream;->videoQueue:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    const/4 v2, 0x5

    if-ge v0, v2, :cond_1

    return v1

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public tryFlushQueues()V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/api/transcode/Transcoder$Stream;->videoQueue:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    if-gtz v0, :cond_0

    return-void

    :cond_0
    iget-boolean v0, p0, Lorg/jcodec/api/transcode/Transcoder$Stream;->videoCopy:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/jcodec/api/transcode/Transcoder$Stream;->videoQueue:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    const/4 v1, 0x5

    if-ge v0, v1, :cond_1

    return-void

    :cond_1
    invoke-virtual {p0}, Lorg/jcodec/api/transcode/Transcoder$Stream;->hasLeadingAudio()Z

    move-result v0

    if-nez v0, :cond_2

    return-void

    :cond_2
    iget-object v0, p0, Lorg/jcodec/api/transcode/Transcoder$Stream;->videoQueue:Ljava/util/LinkedList;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jcodec/api/transcode/VideoFrameWithPacket;

    iget-boolean v2, p0, Lorg/jcodec/api/transcode/Transcoder$Stream;->videoCopy:Z

    if-eqz v2, :cond_4

    iget-object v2, p0, Lorg/jcodec/api/transcode/Transcoder$Stream;->videoQueue:Ljava/util/LinkedList;

    invoke-virtual {v2}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_3
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jcodec/api/transcode/VideoFrameWithPacket;

    invoke-virtual {v3}, Lorg/jcodec/api/transcode/VideoFrameWithPacket;->getPacket()Lorg/jcodec/common/model/Packet;

    move-result-object v4

    invoke-virtual {v4}, Lorg/jcodec/common/model/Packet;->getFrameNo()J

    move-result-wide v4

    invoke-virtual {v0}, Lorg/jcodec/api/transcode/VideoFrameWithPacket;->getPacket()Lorg/jcodec/common/model/Packet;

    move-result-object v6

    invoke-virtual {v6}, Lorg/jcodec/common/model/Packet;->getFrameNo()J

    move-result-wide v6

    cmp-long v8, v4, v6

    if-gez v8, :cond_3

    move-object v0, v3

    goto :goto_0

    :cond_4
    iget-object v2, p0, Lorg/jcodec/api/transcode/Transcoder$Stream;->audioQueue:Ljava/util/LinkedList;

    invoke-virtual {v2}, Ljava/util/LinkedList;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_1
    if-ge v3, v2, :cond_7

    iget-object v4, p0, Lorg/jcodec/api/transcode/Transcoder$Stream;->audioQueue:Ljava/util/LinkedList;

    invoke-virtual {v4, v1}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/jcodec/api/transcode/AudioFrameWithPacket;

    invoke-virtual {v4}, Lorg/jcodec/api/transcode/AudioFrameWithPacket;->getPacket()Lorg/jcodec/common/model/Packet;

    move-result-object v5

    invoke-virtual {v5}, Lorg/jcodec/common/model/Packet;->getPtsD()D

    move-result-wide v5

    invoke-virtual {v0}, Lorg/jcodec/api/transcode/VideoFrameWithPacket;->getPacket()Lorg/jcodec/common/model/Packet;

    move-result-object v7

    invoke-virtual {v7}, Lorg/jcodec/common/model/Packet;->getPtsD()D

    move-result-wide v7

    const-wide v9, 0x3fc999999999999aL    # 0.2

    add-double/2addr v7, v9

    cmpl-double v9, v5, v7

    if-ltz v9, :cond_5

    goto :goto_3

    :cond_5
    iget-object v5, p0, Lorg/jcodec/api/transcode/Transcoder$Stream;->audioQueue:Ljava/util/LinkedList;

    invoke-virtual {v5, v1}, Ljava/util/LinkedList;->remove(I)Ljava/lang/Object;

    iget-boolean v5, p0, Lorg/jcodec/api/transcode/Transcoder$Stream;->audioCopy:Z

    if-eqz v5, :cond_6

    iget-object v5, p0, Lorg/jcodec/api/transcode/Transcoder$Stream;->sink:Lorg/jcodec/api/transcode/Sink;

    instance-of v6, v5, Lorg/jcodec/api/transcode/PacketSink;

    if-eqz v6, :cond_6

    check-cast v5, Lorg/jcodec/api/transcode/PacketSink;

    invoke-virtual {v4}, Lorg/jcodec/api/transcode/AudioFrameWithPacket;->getPacket()Lorg/jcodec/common/model/Packet;

    move-result-object v4

    iget-object v6, p0, Lorg/jcodec/api/transcode/Transcoder$Stream;->audioCodecMeta:Lorg/jcodec/common/AudioCodecMeta;

    invoke-interface {v5, v4, v6}, Lorg/jcodec/api/transcode/PacketSink;->outputAudioPacket(Lorg/jcodec/common/model/Packet;Lorg/jcodec/common/AudioCodecMeta;)V

    goto :goto_2

    :cond_6
    iget-object v5, p0, Lorg/jcodec/api/transcode/Transcoder$Stream;->sink:Lorg/jcodec/api/transcode/Sink;

    invoke-interface {v5, v4}, Lorg/jcodec/api/transcode/Sink;->outputAudioFrame(Lorg/jcodec/api/transcode/AudioFrameWithPacket;)V

    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_7
    :goto_3
    iget-object v1, p0, Lorg/jcodec/api/transcode/Transcoder$Stream;->videoQueue:Ljava/util/LinkedList;

    invoke-virtual {v1, v0}, Ljava/util/LinkedList;->remove(Ljava/lang/Object;)Z

    iget-boolean v1, p0, Lorg/jcodec/api/transcode/Transcoder$Stream;->videoCopy:Z

    if-eqz v1, :cond_8

    iget-object v1, p0, Lorg/jcodec/api/transcode/Transcoder$Stream;->sink:Lorg/jcodec/api/transcode/Sink;

    instance-of v2, v1, Lorg/jcodec/api/transcode/PacketSink;

    if-eqz v2, :cond_8

    check-cast v1, Lorg/jcodec/api/transcode/PacketSink;

    invoke-virtual {v0}, Lorg/jcodec/api/transcode/VideoFrameWithPacket;->getPacket()Lorg/jcodec/common/model/Packet;

    move-result-object v0

    iget-object v2, p0, Lorg/jcodec/api/transcode/Transcoder$Stream;->videoCodecMeta:Lorg/jcodec/common/VideoCodecMeta;

    invoke-interface {v1, v0, v2}, Lorg/jcodec/api/transcode/PacketSink;->outputVideoPacket(Lorg/jcodec/common/model/Packet;Lorg/jcodec/common/VideoCodecMeta;)V

    goto :goto_4

    :cond_8
    invoke-direct {p0, v0}, Lorg/jcodec/api/transcode/Transcoder$Stream;->filterFrame(Lorg/jcodec/api/transcode/VideoFrameWithPacket;)Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;

    move-result-object v1

    iget-object v2, p0, Lorg/jcodec/api/transcode/Transcoder$Stream;->sink:Lorg/jcodec/api/transcode/Sink;

    new-instance v3, Lorg/jcodec/api/transcode/VideoFrameWithPacket;

    invoke-virtual {v0}, Lorg/jcodec/api/transcode/VideoFrameWithPacket;->getPacket()Lorg/jcodec/common/model/Packet;

    move-result-object v0

    invoke-direct {v3, v0, v1}, Lorg/jcodec/api/transcode/VideoFrameWithPacket;-><init>(Lorg/jcodec/common/model/Packet;Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;)V

    invoke-interface {v2, v3}, Lorg/jcodec/api/transcode/Sink;->outputVideoFrame(Lorg/jcodec/api/transcode/VideoFrameWithPacket;)V

    iget-object v0, p0, Lorg/jcodec/api/transcode/Transcoder$Stream;->pixelStore:Lorg/jcodec/api/transcode/PixelStore;

    invoke-interface {v0, v1}, Lorg/jcodec/api/transcode/PixelStore;->putBack(Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;)V

    :goto_4
    return-void
.end method
