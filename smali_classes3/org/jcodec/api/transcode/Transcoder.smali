.class public Lorg/jcodec/api/transcode/Transcoder;
.super Ljava/lang/Object;
.source "Transcoder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jcodec/api/transcode/Transcoder$TranscoderBuilder;,
        Lorg/jcodec/api/transcode/Transcoder$Stream;,
        Lorg/jcodec/api/transcode/Transcoder$Mapping;
    }
.end annotation


# static fields
.field static final REORDER_BUFFER_SIZE:I = 0x7


# instance fields
.field private audioMappings:[Lorg/jcodec/api/transcode/Transcoder$Mapping;

.field private extraFilters:[Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Ljava/util/List<",
            "Lorg/jcodec/api/transcode/Filter;",
            ">;"
        }
    .end annotation
.end field

.field private maxFrames:[I

.field private seekFrames:[I

.field private sinks:[Lorg/jcodec/api/transcode/Sink;

.field private sources:[Lorg/jcodec/api/transcode/Source;

.field private videoMappings:[Lorg/jcodec/api/transcode/Transcoder$Mapping;


# direct methods
.method private constructor <init>([Lorg/jcodec/api/transcode/Source;[Lorg/jcodec/api/transcode/Sink;[Lorg/jcodec/api/transcode/Transcoder$Mapping;[Lorg/jcodec/api/transcode/Transcoder$Mapping;[Ljava/util/List;[I[I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Lorg/jcodec/api/transcode/Source;",
            "[",
            "Lorg/jcodec/api/transcode/Sink;",
            "[",
            "Lorg/jcodec/api/transcode/Transcoder$Mapping;",
            "[",
            "Lorg/jcodec/api/transcode/Transcoder$Mapping;",
            "[",
            "Ljava/util/List<",
            "Lorg/jcodec/api/transcode/Filter;",
            ">;[I[I)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p5, p0, Lorg/jcodec/api/transcode/Transcoder;->extraFilters:[Ljava/util/List;

    iput-object p3, p0, Lorg/jcodec/api/transcode/Transcoder;->videoMappings:[Lorg/jcodec/api/transcode/Transcoder$Mapping;

    iput-object p4, p0, Lorg/jcodec/api/transcode/Transcoder;->audioMappings:[Lorg/jcodec/api/transcode/Transcoder$Mapping;

    iput-object p6, p0, Lorg/jcodec/api/transcode/Transcoder;->seekFrames:[I

    iput-object p7, p0, Lorg/jcodec/api/transcode/Transcoder;->maxFrames:[I

    iput-object p1, p0, Lorg/jcodec/api/transcode/Transcoder;->sources:[Lorg/jcodec/api/transcode/Source;

    iput-object p2, p0, Lorg/jcodec/api/transcode/Transcoder;->sinks:[Lorg/jcodec/api/transcode/Sink;

    return-void
.end method

.method synthetic constructor <init>([Lorg/jcodec/api/transcode/Source;[Lorg/jcodec/api/transcode/Sink;[Lorg/jcodec/api/transcode/Transcoder$Mapping;[Lorg/jcodec/api/transcode/Transcoder$Mapping;[Ljava/util/List;[I[ILorg/jcodec/api/transcode/Transcoder$1;)V
    .locals 0

    invoke-direct/range {p0 .. p7}, Lorg/jcodec/api/transcode/Transcoder;-><init>([Lorg/jcodec/api/transcode/Source;[Lorg/jcodec/api/transcode/Sink;[Lorg/jcodec/api/transcode/Transcoder$Mapping;[Lorg/jcodec/api/transcode/Transcoder$Mapping;[Ljava/util/List;[I[I)V

    return-void
.end method

.method public static newTranscoder()Lorg/jcodec/api/transcode/Transcoder$TranscoderBuilder;
    .locals 1

    new-instance v0, Lorg/jcodec/api/transcode/Transcoder$TranscoderBuilder;

    invoke-direct {v0}, Lorg/jcodec/api/transcode/Transcoder$TranscoderBuilder;-><init>()V

    return-object v0
.end method

.method private printLegend(IILorg/jcodec/common/model/Packet;)V
    .locals 1

    rem-int/lit8 p2, p1, 0x64

    if-nez p2, :cond_0

    sget-object p2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const/4 p3, 0x1

    new-array p3, p3, [Ljava/lang/Object;

    const/4 v0, 0x0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, p3, v0

    const-string p1, "[%6d]\r"

    invoke-static {p1, p3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public transcode()V
    .locals 22
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v1, p0

    new-instance v0, Lorg/jcodec/api/transcode/PixelStoreImpl;

    invoke-direct {v0}, Lorg/jcodec/api/transcode/PixelStoreImpl;-><init>()V

    iget-object v2, v1, Lorg/jcodec/api/transcode/Transcoder;->sources:[Lorg/jcodec/api/transcode/Source;

    array-length v3, v2

    new-array v8, v3, [Ljava/util/List;

    array-length v9, v2

    new-array v10, v9, [Ljava/util/List;

    array-length v3, v2

    new-array v11, v3, [Z

    array-length v3, v2

    new-array v12, v3, [Z

    array-length v3, v2

    new-array v13, v3, [Z

    array-length v3, v2

    new-array v14, v3, [Z

    iget-object v3, v1, Lorg/jcodec/api/transcode/Transcoder;->sinks:[Lorg/jcodec/api/transcode/Sink;

    array-length v15, v3

    new-array v7, v15, [Lorg/jcodec/api/transcode/Transcoder$Stream;

    array-length v2, v2

    new-array v6, v2, [I

    const/4 v5, 0x0

    const/4 v2, 0x0

    :goto_0
    iget-object v3, v1, Lorg/jcodec/api/transcode/Transcoder;->sources:[Lorg/jcodec/api/transcode/Source;

    array-length v3, v3

    if-ge v2, v3, :cond_0

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    aput-object v3, v8, v2

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    aput-object v3, v10, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_1
    iget-object v3, v1, Lorg/jcodec/api/transcode/Transcoder;->sinks:[Lorg/jcodec/api/transcode/Sink;

    array-length v4, v3

    if-ge v2, v4, :cond_1

    aget-object v3, v3, v2

    invoke-interface {v3}, Lorg/jcodec/api/transcode/Sink;->init()V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    :goto_2
    iget-object v3, v1, Lorg/jcodec/api/transcode/Transcoder;->sources:[Lorg/jcodec/api/transcode/Source;

    array-length v4, v3

    if-ge v2, v4, :cond_2

    aget-object v3, v3, v2

    invoke-interface {v3, v0}, Lorg/jcodec/api/transcode/Source;->init(Lorg/jcodec/api/transcode/PixelStore;)V

    iget-object v3, v1, Lorg/jcodec/api/transcode/Transcoder;->sources:[Lorg/jcodec/api/transcode/Source;

    aget-object v3, v3, v2

    iget-object v4, v1, Lorg/jcodec/api/transcode/Transcoder;->seekFrames:[I

    aget v4, v4, v2

    invoke-interface {v3, v4}, Lorg/jcodec/api/transcode/Source;->seekFrames(I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_2
    const/4 v4, 0x0

    :goto_3
    iget-object v2, v1, Lorg/jcodec/api/transcode/Transcoder;->sinks:[Lorg/jcodec/api/transcode/Sink;

    array-length v3, v2

    const/16 v16, 0x1

    if-ge v4, v3, :cond_7

    new-instance v3, Lorg/jcodec/api/transcode/Transcoder$Stream;

    aget-object v17, v2, v4

    iget-object v2, v1, Lorg/jcodec/api/transcode/Transcoder;->videoMappings:[Lorg/jcodec/api/transcode/Transcoder$Mapping;

    aget-object v2, v2, v4

    invoke-static {v2}, Lorg/jcodec/api/transcode/Transcoder$Mapping;->access$000(Lorg/jcodec/api/transcode/Transcoder$Mapping;)Z

    move-result v18

    iget-object v2, v1, Lorg/jcodec/api/transcode/Transcoder;->audioMappings:[Lorg/jcodec/api/transcode/Transcoder$Mapping;

    aget-object v2, v2, v4

    invoke-static {v2}, Lorg/jcodec/api/transcode/Transcoder$Mapping;->access$000(Lorg/jcodec/api/transcode/Transcoder$Mapping;)Z

    move-result v19

    iget-object v2, v1, Lorg/jcodec/api/transcode/Transcoder;->extraFilters:[Ljava/util/List;

    aget-object v20, v2, v4

    move-object v2, v3

    move/from16 v21, v15

    move-object v15, v3

    move-object/from16 v3, v17

    move/from16 v17, v4

    move/from16 v4, v18

    move/from16 v18, v9

    const/4 v9, 0x0

    move/from16 v5, v19

    move-object/from16 v19, v6

    move-object/from16 v6, v20

    move-object/from16 v20, v7

    move-object v7, v0

    invoke-direct/range {v2 .. v7}, Lorg/jcodec/api/transcode/Transcoder$Stream;-><init>(Lorg/jcodec/api/transcode/Sink;ZZLjava/util/List;Lorg/jcodec/api/transcode/PixelStore;)V

    aput-object v15, v20, v17

    iget-object v2, v1, Lorg/jcodec/api/transcode/Transcoder;->sources:[Lorg/jcodec/api/transcode/Source;

    iget-object v3, v1, Lorg/jcodec/api/transcode/Transcoder;->videoMappings:[Lorg/jcodec/api/transcode/Transcoder$Mapping;

    aget-object v3, v3, v17

    invoke-static {v3}, Lorg/jcodec/api/transcode/Transcoder$Mapping;->access$100(Lorg/jcodec/api/transcode/Transcoder$Mapping;)I

    move-result v3

    aget-object v2, v2, v3

    invoke-interface {v2}, Lorg/jcodec/api/transcode/Source;->isVideo()Z

    move-result v2

    if-eqz v2, :cond_3

    iget-object v2, v1, Lorg/jcodec/api/transcode/Transcoder;->videoMappings:[Lorg/jcodec/api/transcode/Transcoder$Mapping;

    aget-object v2, v2, v17

    invoke-static {v2}, Lorg/jcodec/api/transcode/Transcoder$Mapping;->access$100(Lorg/jcodec/api/transcode/Transcoder$Mapping;)I

    move-result v2

    aget-object v2, v8, v2

    invoke-interface {v2, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v2, v1, Lorg/jcodec/api/transcode/Transcoder;->videoMappings:[Lorg/jcodec/api/transcode/Transcoder$Mapping;

    aget-object v2, v2, v17

    invoke-static {v2}, Lorg/jcodec/api/transcode/Transcoder$Mapping;->access$000(Lorg/jcodec/api/transcode/Transcoder$Mapping;)Z

    move-result v2

    if-nez v2, :cond_4

    iget-object v2, v1, Lorg/jcodec/api/transcode/Transcoder;->videoMappings:[Lorg/jcodec/api/transcode/Transcoder$Mapping;

    aget-object v2, v2, v17

    invoke-static {v2}, Lorg/jcodec/api/transcode/Transcoder$Mapping;->access$100(Lorg/jcodec/api/transcode/Transcoder$Mapping;)I

    move-result v2

    aput-boolean v16, v11, v2

    goto :goto_4

    :cond_3
    iget-object v2, v1, Lorg/jcodec/api/transcode/Transcoder;->videoMappings:[Lorg/jcodec/api/transcode/Transcoder$Mapping;

    aget-object v2, v2, v17

    invoke-static {v2}, Lorg/jcodec/api/transcode/Transcoder$Mapping;->access$100(Lorg/jcodec/api/transcode/Transcoder$Mapping;)I

    move-result v2

    aput-boolean v16, v13, v2

    :cond_4
    :goto_4
    iget-object v2, v1, Lorg/jcodec/api/transcode/Transcoder;->sources:[Lorg/jcodec/api/transcode/Source;

    iget-object v3, v1, Lorg/jcodec/api/transcode/Transcoder;->audioMappings:[Lorg/jcodec/api/transcode/Transcoder$Mapping;

    aget-object v3, v3, v17

    invoke-static {v3}, Lorg/jcodec/api/transcode/Transcoder$Mapping;->access$100(Lorg/jcodec/api/transcode/Transcoder$Mapping;)I

    move-result v3

    aget-object v2, v2, v3

    invoke-interface {v2}, Lorg/jcodec/api/transcode/Source;->isAudio()Z

    move-result v2

    if-eqz v2, :cond_5

    iget-object v2, v1, Lorg/jcodec/api/transcode/Transcoder;->audioMappings:[Lorg/jcodec/api/transcode/Transcoder$Mapping;

    aget-object v2, v2, v17

    invoke-static {v2}, Lorg/jcodec/api/transcode/Transcoder$Mapping;->access$100(Lorg/jcodec/api/transcode/Transcoder$Mapping;)I

    move-result v2

    aget-object v2, v10, v2

    invoke-interface {v2, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v2, v1, Lorg/jcodec/api/transcode/Transcoder;->audioMappings:[Lorg/jcodec/api/transcode/Transcoder$Mapping;

    aget-object v2, v2, v17

    invoke-static {v2}, Lorg/jcodec/api/transcode/Transcoder$Mapping;->access$000(Lorg/jcodec/api/transcode/Transcoder$Mapping;)Z

    move-result v2

    if-nez v2, :cond_6

    iget-object v2, v1, Lorg/jcodec/api/transcode/Transcoder;->audioMappings:[Lorg/jcodec/api/transcode/Transcoder$Mapping;

    aget-object v2, v2, v17

    invoke-static {v2}, Lorg/jcodec/api/transcode/Transcoder$Mapping;->access$100(Lorg/jcodec/api/transcode/Transcoder$Mapping;)I

    move-result v2

    aput-boolean v16, v12, v2

    goto :goto_5

    :cond_5
    iget-object v2, v1, Lorg/jcodec/api/transcode/Transcoder;->audioMappings:[Lorg/jcodec/api/transcode/Transcoder$Mapping;

    aget-object v2, v2, v17

    invoke-static {v2}, Lorg/jcodec/api/transcode/Transcoder$Mapping;->access$100(Lorg/jcodec/api/transcode/Transcoder$Mapping;)I

    move-result v2

    aput-boolean v16, v14, v2

    :cond_6
    :goto_5
    add-int/lit8 v4, v17, 0x1

    move/from16 v9, v18

    move-object/from16 v6, v19

    move-object/from16 v7, v20

    move/from16 v15, v21

    const/4 v5, 0x0

    goto/16 :goto_3

    :cond_7
    move-object/from16 v19, v6

    move-object/from16 v20, v7

    move/from16 v18, v9

    move/from16 v21, v15

    :goto_6
    const/4 v9, 0x0

    const/4 v5, 0x0

    :goto_7
    :try_start_0
    iget-object v2, v1, Lorg/jcodec/api/transcode/Transcoder;->sources:[Lorg/jcodec/api/transcode/Source;

    array-length v3, v2

    if-ge v5, v3, :cond_1d

    aget-object v2, v2, v5

    aget-boolean v3, v13, v5

    if-nez v3, :cond_8

    const/4 v3, 0x1

    goto :goto_8

    :cond_8
    const/4 v3, 0x0

    :goto_8
    aget-object v4, v8, v5

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_9
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_b

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/jcodec/api/transcode/Transcoder$Stream;

    invoke-virtual {v6}, Lorg/jcodec/api/transcode/Transcoder$Stream;->needsVideoFrame()Z

    move-result v7

    if-nez v7, :cond_a

    invoke-virtual {v6}, Lorg/jcodec/api/transcode/Transcoder$Stream;->hasLeadingAudio()Z

    move-result v6

    if-nez v6, :cond_a

    aget-boolean v6, v14, v5

    if-eqz v6, :cond_9

    goto :goto_a

    :cond_9
    const/4 v6, 0x0

    goto :goto_b

    :cond_a
    :goto_a
    const/4 v6, 0x1

    :goto_b
    and-int/2addr v3, v6

    goto :goto_9

    :cond_b
    const/4 v4, 0x0

    if-eqz v3, :cond_15

    aget v3, v19, v5

    iget-object v6, v1, Lorg/jcodec/api/transcode/Transcoder;->maxFrames:[I

    aget v6, v6, v5

    if-lt v3, v6, :cond_c

    aput-boolean v16, v13, v5

    move-object v6, v4

    :goto_c
    move v7, v5

    goto :goto_f

    :cond_c
    aget-boolean v3, v11, v5

    if-nez v3, :cond_f

    instance-of v3, v2, Lorg/jcodec/api/transcode/PacketSource;

    if-nez v3, :cond_d

    goto :goto_e

    :cond_d
    move-object v3, v2

    check-cast v3, Lorg/jcodec/api/transcode/PacketSource;

    invoke-interface {v3}, Lorg/jcodec/api/transcode/PacketSource;->inputVideoPacket()Lorg/jcodec/common/model/Packet;

    move-result-object v3

    if-nez v3, :cond_e

    aput-boolean v16, v13, v5

    goto :goto_d

    :cond_e
    aget v6, v19, v5

    add-int/lit8 v6, v6, 0x1

    aput v6, v19, v5

    :goto_d
    new-instance v6, Lorg/jcodec/api/transcode/VideoFrameWithPacket;

    invoke-direct {v6, v3, v4}, Lorg/jcodec/api/transcode/VideoFrameWithPacket;-><init>(Lorg/jcodec/common/model/Packet;Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;)V

    goto :goto_c

    :cond_f
    :goto_e
    invoke-interface {v2}, Lorg/jcodec/api/transcode/Source;->getNextVideoFrame()Lorg/jcodec/api/transcode/VideoFrameWithPacket;

    move-result-object v6

    if-nez v6, :cond_10

    aput-boolean v16, v13, v5

    goto :goto_c

    :cond_10
    aget v3, v19, v5

    add-int/lit8 v3, v3, 0x1

    aput v3, v19, v5

    invoke-virtual {v6}, Lorg/jcodec/api/transcode/VideoFrameWithPacket;->getPacket()Lorg/jcodec/common/model/Packet;

    move-result-object v3

    move v7, v5

    invoke-virtual {v3}, Lorg/jcodec/common/model/Packet;->getFrameNo()J

    move-result-wide v4

    long-to-int v3, v4

    invoke-virtual {v6}, Lorg/jcodec/api/transcode/VideoFrameWithPacket;->getPacket()Lorg/jcodec/common/model/Packet;

    move-result-object v4

    invoke-direct {v1, v3, v9, v4}, Lorg/jcodec/api/transcode/Transcoder;->printLegend(IILorg/jcodec/common/model/Packet;)V

    :goto_f
    aget-boolean v3, v13, v7

    if-eqz v3, :cond_13

    aget-object v3, v8, v7

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_10
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_12

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/jcodec/api/transcode/Transcoder$Stream;

    const/4 v5, 0x0

    :goto_11
    move/from16 v15, v18

    if-ge v5, v15, :cond_11

    aget-object v9, v10, v5

    invoke-interface {v9, v4}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    move/from16 v18, v15

    const/4 v9, 0x0

    goto :goto_11

    :cond_11
    move/from16 v18, v15

    goto :goto_10

    :cond_12
    move/from16 v15, v18

    aget-object v3, v8, v7

    invoke-interface {v3}, Ljava/util/List;->clear()V

    goto :goto_12

    :cond_13
    move/from16 v15, v18

    :goto_12
    if-eqz v6, :cond_16

    aget-object v3, v8, v7

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_13
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_14

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/jcodec/api/transcode/Transcoder$Stream;

    invoke-interface {v2}, Lorg/jcodec/api/transcode/Source;->getVideoCodecMeta()Lorg/jcodec/common/VideoCodecMeta;

    move-result-object v5

    invoke-virtual {v4, v6, v5}, Lorg/jcodec/api/transcode/Transcoder$Stream;->addVideoPacket(Lorg/jcodec/api/transcode/VideoFrameWithPacket;Lorg/jcodec/common/VideoCodecMeta;)V

    goto :goto_13

    :cond_14
    invoke-virtual {v6}, Lorg/jcodec/api/transcode/VideoFrameWithPacket;->getFrame()Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;

    move-result-object v3

    if-eqz v3, :cond_16

    invoke-virtual {v6}, Lorg/jcodec/api/transcode/VideoFrameWithPacket;->getFrame()Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;

    move-result-object v3

    invoke-interface {v0, v3}, Lorg/jcodec/api/transcode/PixelStore;->putBack(Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;)V

    goto :goto_14

    :cond_15
    move v7, v5

    move/from16 v15, v18

    :cond_16
    :goto_14
    aget-object v3, v10, v7

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1b

    aget-boolean v3, v12, v7

    if-nez v3, :cond_19

    instance-of v3, v2, Lorg/jcodec/api/transcode/PacketSource;

    if-nez v3, :cond_17

    goto :goto_15

    :cond_17
    move-object v3, v2

    check-cast v3, Lorg/jcodec/api/transcode/PacketSource;

    invoke-interface {v3}, Lorg/jcodec/api/transcode/PacketSource;->inputAudioPacket()Lorg/jcodec/common/model/Packet;

    move-result-object v3

    if-nez v3, :cond_18

    aput-boolean v16, v14, v7

    const/4 v4, 0x0

    goto :goto_16

    :cond_18
    new-instance v4, Lorg/jcodec/api/transcode/AudioFrameWithPacket;

    const/4 v5, 0x0

    invoke-direct {v4, v5, v3}, Lorg/jcodec/api/transcode/AudioFrameWithPacket;-><init>(Lorg/jcodec/common/model/AudioBuffer;Lorg/jcodec/common/model/Packet;)V

    goto :goto_16

    :cond_19
    :goto_15
    invoke-interface {v2}, Lorg/jcodec/api/transcode/Source;->getNextAudioFrame()Lorg/jcodec/api/transcode/AudioFrameWithPacket;

    move-result-object v4

    if-nez v4, :cond_1a

    aput-boolean v16, v14, v7

    :cond_1a
    :goto_16
    if-eqz v4, :cond_1c

    aget-object v3, v10, v7

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_17
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1c

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/jcodec/api/transcode/Transcoder$Stream;

    invoke-interface {v2}, Lorg/jcodec/api/transcode/Source;->getAudioCodecMeta()Lorg/jcodec/common/AudioCodecMeta;

    move-result-object v6

    invoke-virtual {v5, v4, v6}, Lorg/jcodec/api/transcode/Transcoder$Stream;->addAudioPacket(Lorg/jcodec/api/transcode/AudioFrameWithPacket;Lorg/jcodec/common/AudioCodecMeta;)V

    goto :goto_17

    :cond_1b
    aput-boolean v16, v14, v7

    :cond_1c
    add-int/lit8 v5, v7, 0x1

    move/from16 v18, v15

    const/4 v9, 0x0

    goto/16 :goto_7

    :cond_1d
    move/from16 v15, v18

    const/4 v5, 0x0

    :goto_18
    move/from16 v2, v21

    if-ge v5, v2, :cond_1e

    aget-object v3, v20, v5

    invoke-virtual {v3}, Lorg/jcodec/api/transcode/Transcoder$Stream;->tryFlushQueues()V

    add-int/lit8 v5, v5, 0x1

    move/from16 v21, v2

    goto :goto_18

    :cond_1e
    const/4 v3, 0x1

    const/4 v5, 0x0

    :goto_19
    iget-object v4, v1, Lorg/jcodec/api/transcode/Transcoder;->sources:[Lorg/jcodec/api/transcode/Source;

    array-length v4, v4

    if-ge v5, v4, :cond_1f

    aget-boolean v4, v13, v5

    aget-boolean v6, v14, v5

    and-int/2addr v4, v6

    and-int/2addr v3, v4

    add-int/lit8 v5, v5, 0x1

    goto :goto_19

    :cond_1f
    if-eqz v3, :cond_23

    const/4 v5, 0x0

    :goto_1a
    if-ge v5, v2, :cond_20

    aget-object v0, v20, v5

    invoke-virtual {v0}, Lorg/jcodec/api/transcode/Transcoder$Stream;->finalFlushQueues()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/lit8 v5, v5, 0x1

    goto :goto_1a

    :cond_20
    const/4 v5, 0x0

    :goto_1b
    iget-object v0, v1, Lorg/jcodec/api/transcode/Transcoder;->sources:[Lorg/jcodec/api/transcode/Source;

    array-length v2, v0

    if-ge v5, v2, :cond_21

    const/4 v2, 0x0

    aget-object v0, v0, v2

    invoke-interface {v0}, Lorg/jcodec/api/transcode/Source;->finish()V

    add-int/lit8 v5, v5, 0x1

    goto :goto_1b

    :cond_21
    const/4 v5, 0x0

    :goto_1c
    iget-object v0, v1, Lorg/jcodec/api/transcode/Transcoder;->sinks:[Lorg/jcodec/api/transcode/Sink;

    array-length v2, v0

    if-ge v5, v2, :cond_22

    aget-object v0, v0, v5

    invoke-interface {v0}, Lorg/jcodec/api/transcode/Sink;->finish()V

    add-int/lit8 v5, v5, 0x1

    goto :goto_1c

    :cond_22
    return-void

    :cond_23
    move/from16 v21, v2

    move/from16 v18, v15

    goto/16 :goto_6

    :catchall_0
    move-exception v0

    const/4 v5, 0x0

    :goto_1d
    iget-object v2, v1, Lorg/jcodec/api/transcode/Transcoder;->sources:[Lorg/jcodec/api/transcode/Source;

    array-length v3, v2

    if-ge v5, v3, :cond_24

    const/4 v3, 0x0

    aget-object v2, v2, v3

    invoke-interface {v2}, Lorg/jcodec/api/transcode/Source;->finish()V

    add-int/lit8 v5, v5, 0x1

    goto :goto_1d

    :cond_24
    const/4 v3, 0x0

    const/4 v5, 0x0

    :goto_1e
    iget-object v2, v1, Lorg/jcodec/api/transcode/Transcoder;->sinks:[Lorg/jcodec/api/transcode/Sink;

    array-length v3, v2

    if-ge v5, v3, :cond_25

    aget-object v2, v2, v5

    invoke-interface {v2}, Lorg/jcodec/api/transcode/Sink;->finish()V

    add-int/lit8 v5, v5, 0x1

    goto :goto_1e

    :cond_25
    goto :goto_20

    :goto_1f
    throw v0

    :goto_20
    goto :goto_1f
.end method
