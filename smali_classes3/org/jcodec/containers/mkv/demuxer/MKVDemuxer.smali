.class public final Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;
.super Ljava/lang/Object;
.source "MKVDemuxer.java"

# interfaces
.implements Lorg/jcodec/common/Demuxer;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$AudioTrack;,
        Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$IndexedBlock;,
        Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$VideoTrack;
    }
.end annotation


# static fields
.field private static codecMapping:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/jcodec/common/Codec;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private aTracks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/jcodec/common/DemuxerTrack;",
            ">;"
        }
    .end annotation
.end field

.field private channel:Lorg/jcodec/common/io/SeekableByteChannel;

.field pictureHeight:I

.field pictureWidth:I

.field private t:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/jcodec/containers/mkv/boxes/EbmlMaster;",
            ">;"
        }
    .end annotation
.end field

.field timescale:I

.field private vTrack:Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$VideoTrack;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;->codecMapping:Ljava/util/Map;

    const-string v1, "V_VP8"

    sget-object v2, Lorg/jcodec/common/Codec;->VP8:Lorg/jcodec/common/Codec;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;->codecMapping:Ljava/util/Map;

    const-string v1, "V_VP9"

    sget-object v2, Lorg/jcodec/common/Codec;->VP9:Lorg/jcodec/common/Codec;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;->codecMapping:Ljava/util/Map;

    const-string v1, "V_MPEG4/ISO/AVC"

    sget-object v2, Lorg/jcodec/common/Codec;->H264:Lorg/jcodec/common/Codec;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lorg/jcodec/common/io/SeekableByteChannel;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;->vTrack:Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$VideoTrack;

    const/4 v0, 0x1

    iput v0, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;->timescale:I

    iput-object p1, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;->channel:Lorg/jcodec/common/io/SeekableByteChannel;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;->aTracks:Ljava/util/List;

    new-instance p1, Lorg/jcodec/containers/mkv/MKVParser;

    iget-object v0, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;->channel:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-direct {p1, v0}, Lorg/jcodec/containers/mkv/MKVParser;-><init>(Lorg/jcodec/common/io/SeekableByteChannel;)V

    invoke-virtual {p1}, Lorg/jcodec/containers/mkv/MKVParser;->parse()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;->t:Ljava/util/List;

    invoke-direct {p0}, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;->demux()V

    return-void
.end method

.method static synthetic access$100(Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;)Lorg/jcodec/common/io/SeekableByteChannel;
    .locals 0

    iget-object p0, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;->channel:Lorg/jcodec/common/io/SeekableByteChannel;

    return-object p0
.end method

.method private demux()V
    .locals 17

    move-object/from16 v0, p0

    const/4 v1, 0x3

    new-array v2, v1, [Lorg/jcodec/containers/mkv/MKVType;

    sget-object v3, Lorg/jcodec/containers/mkv/MKVType;->Segment:Lorg/jcodec/containers/mkv/MKVType;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    sget-object v3, Lorg/jcodec/containers/mkv/MKVType;->Info:Lorg/jcodec/containers/mkv/MKVType;

    const/4 v5, 0x1

    aput-object v3, v2, v5

    sget-object v3, Lorg/jcodec/containers/mkv/MKVType;->TimecodeScale:Lorg/jcodec/containers/mkv/MKVType;

    const/4 v6, 0x2

    aput-object v3, v2, v6

    iget-object v3, v0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;->t:Ljava/util/List;

    invoke-static {v3, v2}, Lorg/jcodec/containers/mkv/MKVType;->findFirstTree(Ljava/util/List;[Lorg/jcodec/containers/mkv/MKVType;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jcodec/containers/mkv/boxes/EbmlUint;

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Lorg/jcodec/containers/mkv/boxes/EbmlUint;->getUint()J

    move-result-wide v2

    long-to-int v3, v2

    iput v3, v0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;->timescale:I

    :cond_0
    new-array v2, v1, [Lorg/jcodec/containers/mkv/MKVType;

    sget-object v3, Lorg/jcodec/containers/mkv/MKVType;->Segment:Lorg/jcodec/containers/mkv/MKVType;

    aput-object v3, v2, v4

    sget-object v3, Lorg/jcodec/containers/mkv/MKVType;->Tracks:Lorg/jcodec/containers/mkv/MKVType;

    aput-object v3, v2, v5

    sget-object v3, Lorg/jcodec/containers/mkv/MKVType;->TrackEntry:Lorg/jcodec/containers/mkv/MKVType;

    aput-object v3, v2, v6

    iget-object v3, v0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;->t:Ljava/util/List;

    const-class v7, Lorg/jcodec/containers/mkv/boxes/EbmlMaster;

    invoke-static {v3, v7, v2}, Lorg/jcodec/containers/mkv/MKVType;->findList(Ljava/util/List;Ljava/lang/Class;[Lorg/jcodec/containers/mkv/MKVType;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jcodec/containers/mkv/boxes/EbmlMaster;

    new-array v7, v6, [Lorg/jcodec/containers/mkv/MKVType;

    sget-object v8, Lorg/jcodec/containers/mkv/MKVType;->TrackEntry:Lorg/jcodec/containers/mkv/MKVType;

    aput-object v8, v7, v4

    sget-object v8, Lorg/jcodec/containers/mkv/MKVType;->TrackType:Lorg/jcodec/containers/mkv/MKVType;

    aput-object v8, v7, v5

    invoke-static {v3, v7}, Lorg/jcodec/containers/mkv/MKVType;->findFirst(Lorg/jcodec/containers/mkv/boxes/EbmlBase;[Lorg/jcodec/containers/mkv/MKVType;)Lorg/jcodec/containers/mkv/boxes/EbmlBase;

    move-result-object v7

    check-cast v7, Lorg/jcodec/containers/mkv/boxes/EbmlUint;

    invoke-virtual {v7}, Lorg/jcodec/containers/mkv/boxes/EbmlUint;->getUint()J

    move-result-wide v7

    new-array v9, v6, [Lorg/jcodec/containers/mkv/MKVType;

    sget-object v10, Lorg/jcodec/containers/mkv/MKVType;->TrackEntry:Lorg/jcodec/containers/mkv/MKVType;

    aput-object v10, v9, v4

    sget-object v10, Lorg/jcodec/containers/mkv/MKVType;->TrackNumber:Lorg/jcodec/containers/mkv/MKVType;

    aput-object v10, v9, v5

    invoke-static {v3, v9}, Lorg/jcodec/containers/mkv/MKVType;->findFirst(Lorg/jcodec/containers/mkv/boxes/EbmlBase;[Lorg/jcodec/containers/mkv/MKVType;)Lorg/jcodec/containers/mkv/boxes/EbmlBase;

    move-result-object v9

    check-cast v9, Lorg/jcodec/containers/mkv/boxes/EbmlUint;

    invoke-virtual {v9}, Lorg/jcodec/containers/mkv/boxes/EbmlUint;->getUint()J

    move-result-wide v9

    const-wide/16 v11, 0x1

    cmp-long v13, v7, v11

    if-nez v13, :cond_8

    iget-object v7, v0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;->vTrack:Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$VideoTrack;

    if-nez v7, :cond_7

    new-array v7, v6, [Lorg/jcodec/containers/mkv/MKVType;

    sget-object v8, Lorg/jcodec/containers/mkv/MKVType;->TrackEntry:Lorg/jcodec/containers/mkv/MKVType;

    aput-object v8, v7, v4

    sget-object v8, Lorg/jcodec/containers/mkv/MKVType;->CodecPrivate:Lorg/jcodec/containers/mkv/MKVType;

    aput-object v8, v7, v5

    new-array v8, v6, [Lorg/jcodec/containers/mkv/MKVType;

    sget-object v11, Lorg/jcodec/containers/mkv/MKVType;->TrackEntry:Lorg/jcodec/containers/mkv/MKVType;

    aput-object v11, v8, v4

    sget-object v11, Lorg/jcodec/containers/mkv/MKVType;->CodecID:Lorg/jcodec/containers/mkv/MKVType;

    aput-object v11, v8, v5

    invoke-static {v3, v8}, Lorg/jcodec/containers/mkv/MKVType;->findFirst(Lorg/jcodec/containers/mkv/boxes/EbmlBase;[Lorg/jcodec/containers/mkv/MKVType;)Lorg/jcodec/containers/mkv/boxes/EbmlBase;

    move-result-object v8

    check-cast v8, Lorg/jcodec/containers/mkv/boxes/EbmlString;

    sget-object v11, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;->codecMapping:Ljava/util/Map;

    invoke-virtual {v8}, Lorg/jcodec/containers/mkv/boxes/EbmlString;->getString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v11, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lorg/jcodec/common/Codec;

    invoke-static {v3, v7}, Lorg/jcodec/containers/mkv/MKVType;->findFirst(Lorg/jcodec/containers/mkv/boxes/EbmlBase;[Lorg/jcodec/containers/mkv/MKVType;)Lorg/jcodec/containers/mkv/boxes/EbmlBase;

    move-result-object v7

    check-cast v7, Lorg/jcodec/containers/mkv/boxes/EbmlBin;

    if-eqz v7, :cond_2

    iget-object v7, v7, Lorg/jcodec/containers/mkv/boxes/EbmlBin;->data:Ljava/nio/ByteBuffer;

    goto :goto_1

    :cond_2
    const/4 v7, 0x0

    :goto_1
    new-array v11, v1, [Lorg/jcodec/containers/mkv/MKVType;

    sget-object v12, Lorg/jcodec/containers/mkv/MKVType;->TrackEntry:Lorg/jcodec/containers/mkv/MKVType;

    aput-object v12, v11, v4

    sget-object v12, Lorg/jcodec/containers/mkv/MKVType;->Video:Lorg/jcodec/containers/mkv/MKVType;

    aput-object v12, v11, v5

    sget-object v12, Lorg/jcodec/containers/mkv/MKVType;->PixelWidth:Lorg/jcodec/containers/mkv/MKVType;

    aput-object v12, v11, v6

    invoke-static {v3, v11}, Lorg/jcodec/containers/mkv/MKVType;->findFirst(Lorg/jcodec/containers/mkv/boxes/EbmlBase;[Lorg/jcodec/containers/mkv/MKVType;)Lorg/jcodec/containers/mkv/boxes/EbmlBase;

    move-result-object v11

    check-cast v11, Lorg/jcodec/containers/mkv/boxes/EbmlUint;

    new-array v12, v1, [Lorg/jcodec/containers/mkv/MKVType;

    sget-object v13, Lorg/jcodec/containers/mkv/MKVType;->TrackEntry:Lorg/jcodec/containers/mkv/MKVType;

    aput-object v13, v12, v4

    sget-object v13, Lorg/jcodec/containers/mkv/MKVType;->Video:Lorg/jcodec/containers/mkv/MKVType;

    aput-object v13, v12, v5

    sget-object v13, Lorg/jcodec/containers/mkv/MKVType;->PixelHeight:Lorg/jcodec/containers/mkv/MKVType;

    aput-object v13, v12, v6

    invoke-static {v3, v12}, Lorg/jcodec/containers/mkv/MKVType;->findFirst(Lorg/jcodec/containers/mkv/boxes/EbmlBase;[Lorg/jcodec/containers/mkv/MKVType;)Lorg/jcodec/containers/mkv/boxes/EbmlBase;

    move-result-object v12

    check-cast v12, Lorg/jcodec/containers/mkv/boxes/EbmlUint;

    new-array v13, v1, [Lorg/jcodec/containers/mkv/MKVType;

    sget-object v14, Lorg/jcodec/containers/mkv/MKVType;->TrackEntry:Lorg/jcodec/containers/mkv/MKVType;

    aput-object v14, v13, v4

    sget-object v14, Lorg/jcodec/containers/mkv/MKVType;->Video:Lorg/jcodec/containers/mkv/MKVType;

    aput-object v14, v13, v5

    sget-object v14, Lorg/jcodec/containers/mkv/MKVType;->DisplayWidth:Lorg/jcodec/containers/mkv/MKVType;

    aput-object v14, v13, v6

    invoke-static {v3, v13}, Lorg/jcodec/containers/mkv/MKVType;->findFirst(Lorg/jcodec/containers/mkv/boxes/EbmlBase;[Lorg/jcodec/containers/mkv/MKVType;)Lorg/jcodec/containers/mkv/boxes/EbmlBase;

    move-result-object v13

    check-cast v13, Lorg/jcodec/containers/mkv/boxes/EbmlUint;

    new-array v14, v1, [Lorg/jcodec/containers/mkv/MKVType;

    sget-object v15, Lorg/jcodec/containers/mkv/MKVType;->TrackEntry:Lorg/jcodec/containers/mkv/MKVType;

    aput-object v15, v14, v4

    sget-object v15, Lorg/jcodec/containers/mkv/MKVType;->Video:Lorg/jcodec/containers/mkv/MKVType;

    aput-object v15, v14, v5

    sget-object v15, Lorg/jcodec/containers/mkv/MKVType;->DisplayHeight:Lorg/jcodec/containers/mkv/MKVType;

    aput-object v15, v14, v6

    invoke-static {v3, v14}, Lorg/jcodec/containers/mkv/MKVType;->findFirst(Lorg/jcodec/containers/mkv/boxes/EbmlBase;[Lorg/jcodec/containers/mkv/MKVType;)Lorg/jcodec/containers/mkv/boxes/EbmlBase;

    move-result-object v14

    check-cast v14, Lorg/jcodec/containers/mkv/boxes/EbmlUint;

    new-array v15, v1, [Lorg/jcodec/containers/mkv/MKVType;

    sget-object v16, Lorg/jcodec/containers/mkv/MKVType;->TrackEntry:Lorg/jcodec/containers/mkv/MKVType;

    aput-object v16, v15, v4

    sget-object v16, Lorg/jcodec/containers/mkv/MKVType;->Video:Lorg/jcodec/containers/mkv/MKVType;

    aput-object v16, v15, v5

    sget-object v16, Lorg/jcodec/containers/mkv/MKVType;->DisplayUnit:Lorg/jcodec/containers/mkv/MKVType;

    aput-object v16, v15, v6

    invoke-static {v3, v15}, Lorg/jcodec/containers/mkv/MKVType;->findFirst(Lorg/jcodec/containers/mkv/boxes/EbmlBase;[Lorg/jcodec/containers/mkv/MKVType;)Lorg/jcodec/containers/mkv/boxes/EbmlBase;

    move-result-object v3

    check-cast v3, Lorg/jcodec/containers/mkv/boxes/EbmlUint;

    if-eqz v11, :cond_3

    if-eqz v12, :cond_3

    invoke-virtual {v11}, Lorg/jcodec/containers/mkv/boxes/EbmlUint;->getUint()J

    move-result-wide v13

    long-to-int v3, v13

    iput v3, v0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;->pictureWidth:I

    invoke-virtual {v12}, Lorg/jcodec/containers/mkv/boxes/EbmlUint;->getUint()J

    move-result-wide v11

    long-to-int v3, v11

    iput v3, v0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;->pictureHeight:I

    goto :goto_3

    :cond_3
    if-eqz v13, :cond_6

    if-eqz v14, :cond_6

    if-eqz v3, :cond_5

    invoke-virtual {v3}, Lorg/jcodec/containers/mkv/boxes/EbmlUint;->getUint()J

    move-result-wide v11

    const-wide/16 v15, 0x0

    cmp-long v3, v11, v15

    if-nez v3, :cond_4

    goto :goto_2

    :cond_4
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "DisplayUnits other then 0 are not implemented yet"

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_5
    :goto_2
    invoke-virtual {v14}, Lorg/jcodec/containers/mkv/boxes/EbmlUint;->getUint()J

    move-result-wide v11

    long-to-int v3, v11

    iput v3, v0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;->pictureHeight:I

    invoke-virtual {v13}, Lorg/jcodec/containers/mkv/boxes/EbmlUint;->getUint()J

    move-result-wide v11

    long-to-int v3, v11

    iput v3, v0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;->pictureWidth:I

    :cond_6
    :goto_3
    new-instance v3, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$VideoTrack;

    long-to-int v10, v9

    invoke-direct {v3, v0, v10, v7, v8}, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$VideoTrack;-><init>(Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;ILjava/nio/ByteBuffer;Lorg/jcodec/common/Codec;)V

    iput-object v3, v0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;->vTrack:Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$VideoTrack;

    goto/16 :goto_0

    :cond_7
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "More then 1 video track, can not compute..."

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_8
    const-wide/16 v11, 0x2

    cmp-long v13, v7, v11

    if-nez v13, :cond_1

    new-instance v7, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$AudioTrack;

    long-to-int v8, v9

    invoke-direct {v7, v8, v0}, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$AudioTrack;-><init>(ILorg/jcodec/containers/mkv/demuxer/MKVDemuxer;)V

    new-array v8, v1, [Lorg/jcodec/containers/mkv/MKVType;

    sget-object v9, Lorg/jcodec/containers/mkv/MKVType;->TrackEntry:Lorg/jcodec/containers/mkv/MKVType;

    aput-object v9, v8, v4

    sget-object v9, Lorg/jcodec/containers/mkv/MKVType;->Audio:Lorg/jcodec/containers/mkv/MKVType;

    aput-object v9, v8, v5

    sget-object v9, Lorg/jcodec/containers/mkv/MKVType;->SamplingFrequency:Lorg/jcodec/containers/mkv/MKVType;

    aput-object v9, v8, v6

    invoke-static {v3, v8}, Lorg/jcodec/containers/mkv/MKVType;->findFirst(Lorg/jcodec/containers/mkv/boxes/EbmlBase;[Lorg/jcodec/containers/mkv/MKVType;)Lorg/jcodec/containers/mkv/boxes/EbmlBase;

    move-result-object v3

    check-cast v3, Lorg/jcodec/containers/mkv/boxes/EbmlFloat;

    if-eqz v3, :cond_9

    invoke-virtual {v3}, Lorg/jcodec/containers/mkv/boxes/EbmlFloat;->getDouble()D

    move-result-wide v8

    iput-wide v8, v7, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$AudioTrack;->samplingFrequency:D

    :cond_9
    iget-object v3, v0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;->aTracks:Ljava/util/List;

    invoke-interface {v3, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :cond_a
    new-array v1, v6, [Lorg/jcodec/containers/mkv/MKVType;

    sget-object v2, Lorg/jcodec/containers/mkv/MKVType;->Segment:Lorg/jcodec/containers/mkv/MKVType;

    aput-object v2, v1, v4

    sget-object v2, Lorg/jcodec/containers/mkv/MKVType;->Cluster:Lorg/jcodec/containers/mkv/MKVType;

    aput-object v2, v1, v5

    iget-object v2, v0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;->t:Ljava/util/List;

    const-class v3, Lorg/jcodec/containers/mkv/boxes/EbmlMaster;

    invoke-static {v2, v3, v1}, Lorg/jcodec/containers/mkv/MKVType;->findList(Ljava/util/List;Ljava/lang/Class;[Lorg/jcodec/containers/mkv/MKVType;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jcodec/containers/mkv/boxes/EbmlMaster;

    new-array v3, v6, [Lorg/jcodec/containers/mkv/MKVType;

    sget-object v7, Lorg/jcodec/containers/mkv/MKVType;->Cluster:Lorg/jcodec/containers/mkv/MKVType;

    aput-object v7, v3, v4

    sget-object v7, Lorg/jcodec/containers/mkv/MKVType;->Timecode:Lorg/jcodec/containers/mkv/MKVType;

    aput-object v7, v3, v5

    invoke-static {v2, v3}, Lorg/jcodec/containers/mkv/MKVType;->findFirst(Lorg/jcodec/containers/mkv/boxes/EbmlBase;[Lorg/jcodec/containers/mkv/MKVType;)Lorg/jcodec/containers/mkv/boxes/EbmlBase;

    move-result-object v3

    check-cast v3, Lorg/jcodec/containers/mkv/boxes/EbmlUint;

    invoke-virtual {v3}, Lorg/jcodec/containers/mkv/boxes/EbmlUint;->getUint()J

    move-result-wide v7

    iget-object v2, v2, Lorg/jcodec/containers/mkv/boxes/EbmlMaster;->children:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_c
    :goto_4
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jcodec/containers/mkv/boxes/EbmlBase;

    sget-object v9, Lorg/jcodec/containers/mkv/MKVType;->SimpleBlock:Lorg/jcodec/containers/mkv/MKVType;

    iget-object v10, v3, Lorg/jcodec/containers/mkv/boxes/EbmlBase;->type:Lorg/jcodec/containers/mkv/MKVType;

    invoke-virtual {v9, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_d

    check-cast v3, Lorg/jcodec/containers/mkv/boxes/MkvBlock;

    iget v9, v3, Lorg/jcodec/containers/mkv/boxes/MkvBlock;->timecode:I

    int-to-long v9, v9

    add-long/2addr v9, v7

    iput-wide v9, v3, Lorg/jcodec/containers/mkv/boxes/MkvBlock;->absoluteTimecode:J

    invoke-direct {v0, v3}, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;->putIntoRightBasket(Lorg/jcodec/containers/mkv/boxes/MkvBlock;)V

    goto :goto_4

    :cond_d
    sget-object v9, Lorg/jcodec/containers/mkv/MKVType;->BlockGroup:Lorg/jcodec/containers/mkv/MKVType;

    iget-object v10, v3, Lorg/jcodec/containers/mkv/boxes/EbmlBase;->type:Lorg/jcodec/containers/mkv/MKVType;

    invoke-virtual {v9, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_c

    move-object v9, v3

    check-cast v9, Lorg/jcodec/containers/mkv/boxes/EbmlMaster;

    iget-object v9, v9, Lorg/jcodec/containers/mkv/boxes/EbmlMaster;->children:Ljava/util/ArrayList;

    invoke-virtual {v9}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_e
    :goto_5
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_c

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lorg/jcodec/containers/mkv/boxes/EbmlBase;

    iget-object v10, v10, Lorg/jcodec/containers/mkv/boxes/EbmlBase;->type:Lorg/jcodec/containers/mkv/MKVType;

    sget-object v11, Lorg/jcodec/containers/mkv/MKVType;->Block:Lorg/jcodec/containers/mkv/MKVType;

    if-ne v10, v11, :cond_e

    move-object v10, v3

    check-cast v10, Lorg/jcodec/containers/mkv/boxes/MkvBlock;

    iget v11, v10, Lorg/jcodec/containers/mkv/boxes/MkvBlock;->timecode:I

    int-to-long v11, v11

    add-long/2addr v11, v7

    iput-wide v11, v10, Lorg/jcodec/containers/mkv/boxes/MkvBlock;->absoluteTimecode:J

    invoke-direct {v0, v10}, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;->putIntoRightBasket(Lorg/jcodec/containers/mkv/boxes/MkvBlock;)V

    goto :goto_5

    :cond_f
    return-void
.end method

.method private putIntoRightBasket(Lorg/jcodec/containers/mkv/boxes/MkvBlock;)V
    .locals 7

    iget-wide v0, p1, Lorg/jcodec/containers/mkv/boxes/MkvBlock;->trackNumber:J

    iget-object v2, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;->vTrack:Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$VideoTrack;

    iget v2, v2, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$VideoTrack;->trackNo:I

    int-to-long v2, v2

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    iget-object v0, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;->vTrack:Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$VideoTrack;

    iget-object v0, v0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$VideoTrack;->blocks:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;->aTracks:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_2

    iget-object v1, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;->aTracks:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$AudioTrack;

    iget-wide v2, p1, Lorg/jcodec/containers/mkv/boxes/MkvBlock;->trackNumber:J

    iget v4, v1, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$AudioTrack;->trackNo:I

    int-to-long v4, v4

    cmp-long v6, v2, v4

    if-nez v6, :cond_1

    iget-object v2, v1, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$AudioTrack;->blocks:Ljava/util/List;

    invoke-static {v1}, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$AudioTrack;->access$000(Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$AudioTrack;)I

    move-result v3

    invoke-static {v3, p1}, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$IndexedBlock;->make(ILorg/jcodec/containers/mkv/boxes/MkvBlock;)Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$IndexedBlock;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-static {v1}, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$AudioTrack;->access$000(Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$AudioTrack;)I

    move-result v2

    iget-object v3, p1, Lorg/jcodec/containers/mkv/boxes/MkvBlock;->frameSizes:[I

    array-length v3, v3

    add-int/2addr v2, v3

    invoke-static {v1, v2}, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$AudioTrack;->access$002(Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$AudioTrack;I)I

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return-void
.end method


# virtual methods
.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;->channel:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-interface {v0}, Lorg/jcodec/common/io/SeekableByteChannel;->close()V

    return-void
.end method

.method public getAudioTracks()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/jcodec/common/DemuxerTrack;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;->aTracks:Ljava/util/List;

    return-object v0
.end method

.method public getPictureHeight()I
    .locals 1

    iget v0, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;->pictureHeight:I

    return v0
.end method

.method public getPictureWidth()I
    .locals 1

    iget v0, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;->pictureWidth:I

    return v0
.end method

.method public getTracks()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/jcodec/common/DemuxerTrack;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;->aTracks:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iget-object v1, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;->vTrack:Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$VideoTrack;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public getTree()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "+",
            "Lorg/jcodec/containers/mkv/boxes/EbmlBase;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;->t:Ljava/util/List;

    return-object v0
.end method

.method public getVideoTracks()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/jcodec/common/DemuxerTrack;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;->vTrack:Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$VideoTrack;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object v0
.end method
