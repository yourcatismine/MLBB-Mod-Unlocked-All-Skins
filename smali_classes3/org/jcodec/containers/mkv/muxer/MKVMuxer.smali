.class public Lorg/jcodec/containers/mkv/muxer/MKVMuxer;
.super Ljava/lang/Object;
.source "MKVMuxer.java"

# interfaces
.implements Lorg/jcodec/common/Muxer;


# static fields
.field private static codec2mkv:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lorg/jcodec/common/Codec;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private audioTrack:Lorg/jcodec/containers/mkv/muxer/MKVMuxerTrack;

.field private clusterList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/jcodec/containers/mkv/boxes/EbmlMaster;",
            ">;"
        }
    .end annotation
.end field

.field private mkvCues:Lorg/jcodec/containers/mkv/boxes/EbmlMaster;

.field private mkvInfo:Lorg/jcodec/containers/mkv/boxes/EbmlMaster;

.field private mkvSeekHead:Lorg/jcodec/containers/mkv/boxes/EbmlMaster;

.field private mkvTracks:Lorg/jcodec/containers/mkv/boxes/EbmlMaster;

.field private sink:Lorg/jcodec/common/io/SeekableByteChannel;

.field private tracks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/jcodec/containers/mkv/muxer/MKVMuxerTrack;",
            ">;"
        }
    .end annotation
.end field

.field private videoTrack:Lorg/jcodec/containers/mkv/muxer/MKVMuxerTrack;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->codec2mkv:Ljava/util/Map;

    sget-object v1, Lorg/jcodec/common/Codec;->H264:Lorg/jcodec/common/Codec;

    const-string v2, "V_MPEG4/ISO/AVC"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->codec2mkv:Ljava/util/Map;

    sget-object v1, Lorg/jcodec/common/Codec;->VP8:Lorg/jcodec/common/Codec;

    const-string v2, "V_VP8"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->codec2mkv:Ljava/util/Map;

    sget-object v1, Lorg/jcodec/common/Codec;->VP9:Lorg/jcodec/common/Codec;

    const-string v2, "V_VP9"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lorg/jcodec/common/io/SeekableByteChannel;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->sink:Lorg/jcodec/common/io/SeekableByteChannel;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->tracks:Ljava/util/List;

    new-instance p1, Ljava/util/LinkedList;

    invoke-direct {p1}, Ljava/util/LinkedList;-><init>()V

    iput-object p1, p0, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->clusterList:Ljava/util/List;

    return-void
.end method

.method public static createBuffer(Lorg/jcodec/containers/mkv/boxes/EbmlMaster;Lorg/jcodec/containers/mkv/MKVType;Ljava/nio/ByteBuffer;)V
    .locals 0

    invoke-static {p1}, Lorg/jcodec/containers/mkv/MKVType;->createByType(Lorg/jcodec/containers/mkv/MKVType;)Lorg/jcodec/containers/mkv/boxes/EbmlBase;

    move-result-object p1

    check-cast p1, Lorg/jcodec/containers/mkv/boxes/EbmlBin;

    invoke-virtual {p1, p2}, Lorg/jcodec/containers/mkv/boxes/EbmlBin;->setBuf(Ljava/nio/ByteBuffer;)V

    invoke-virtual {p0, p1}, Lorg/jcodec/containers/mkv/boxes/EbmlMaster;->add(Lorg/jcodec/containers/mkv/boxes/EbmlBase;)V

    return-void
.end method

.method public static createDate(Lorg/jcodec/containers/mkv/boxes/EbmlMaster;Lorg/jcodec/containers/mkv/MKVType;Ljava/util/Date;)V
    .locals 0

    invoke-static {p1}, Lorg/jcodec/containers/mkv/MKVType;->createByType(Lorg/jcodec/containers/mkv/MKVType;)Lorg/jcodec/containers/mkv/boxes/EbmlBase;

    move-result-object p1

    check-cast p1, Lorg/jcodec/containers/mkv/boxes/EbmlDate;

    invoke-virtual {p1, p2}, Lorg/jcodec/containers/mkv/boxes/EbmlDate;->setDate(Ljava/util/Date;)V

    invoke-virtual {p0, p1}, Lorg/jcodec/containers/mkv/boxes/EbmlMaster;->add(Lorg/jcodec/containers/mkv/boxes/EbmlBase;)V

    return-void
.end method

.method public static createDouble(Lorg/jcodec/containers/mkv/boxes/EbmlMaster;Lorg/jcodec/containers/mkv/MKVType;D)V
    .locals 1

    :try_start_0
    invoke-static {p1}, Lorg/jcodec/containers/mkv/MKVType;->createByType(Lorg/jcodec/containers/mkv/MKVType;)Lorg/jcodec/containers/mkv/boxes/EbmlBase;

    move-result-object v0

    check-cast v0, Lorg/jcodec/containers/mkv/boxes/EbmlFloat;

    invoke-virtual {v0, p2, p3}, Lorg/jcodec/containers/mkv/boxes/EbmlFloat;->setDouble(D)V

    invoke-virtual {p0, v0}, Lorg/jcodec/containers/mkv/boxes/EbmlMaster;->add(Lorg/jcodec/containers/mkv/boxes/EbmlBase;)V
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    new-instance p2, Ljava/lang/RuntimeException;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "Element of type "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " can\'t be cast to EbmlFloat"

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2
.end method

.method public static createLong(Lorg/jcodec/containers/mkv/boxes/EbmlMaster;Lorg/jcodec/containers/mkv/MKVType;J)V
    .locals 0

    invoke-static {p1}, Lorg/jcodec/containers/mkv/MKVType;->createByType(Lorg/jcodec/containers/mkv/MKVType;)Lorg/jcodec/containers/mkv/boxes/EbmlBase;

    move-result-object p1

    check-cast p1, Lorg/jcodec/containers/mkv/boxes/EbmlUint;

    invoke-virtual {p1, p2, p3}, Lorg/jcodec/containers/mkv/boxes/EbmlUint;->setUint(J)V

    invoke-virtual {p0, p1}, Lorg/jcodec/containers/mkv/boxes/EbmlMaster;->add(Lorg/jcodec/containers/mkv/boxes/EbmlBase;)V

    return-void
.end method

.method public static createString(Lorg/jcodec/containers/mkv/boxes/EbmlMaster;Lorg/jcodec/containers/mkv/MKVType;Ljava/lang/String;)V
    .locals 0

    invoke-static {p1}, Lorg/jcodec/containers/mkv/MKVType;->createByType(Lorg/jcodec/containers/mkv/MKVType;)Lorg/jcodec/containers/mkv/boxes/EbmlBase;

    move-result-object p1

    check-cast p1, Lorg/jcodec/containers/mkv/boxes/EbmlString;

    invoke-virtual {p1, p2}, Lorg/jcodec/containers/mkv/boxes/EbmlString;->setString(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lorg/jcodec/containers/mkv/boxes/EbmlMaster;->add(Lorg/jcodec/containers/mkv/boxes/EbmlBase;)V

    return-void
.end method

.method private defaultEbmlHeader()Lorg/jcodec/containers/mkv/boxes/EbmlMaster;
    .locals 4

    sget-object v0, Lorg/jcodec/containers/mkv/MKVType;->EBML:Lorg/jcodec/containers/mkv/MKVType;

    invoke-static {v0}, Lorg/jcodec/containers/mkv/MKVType;->createByType(Lorg/jcodec/containers/mkv/MKVType;)Lorg/jcodec/containers/mkv/boxes/EbmlBase;

    move-result-object v0

    check-cast v0, Lorg/jcodec/containers/mkv/boxes/EbmlMaster;

    sget-object v1, Lorg/jcodec/containers/mkv/MKVType;->EBMLVersion:Lorg/jcodec/containers/mkv/MKVType;

    const-wide/16 v2, 0x1

    invoke-static {v0, v1, v2, v3}, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->createLong(Lorg/jcodec/containers/mkv/boxes/EbmlMaster;Lorg/jcodec/containers/mkv/MKVType;J)V

    sget-object v1, Lorg/jcodec/containers/mkv/MKVType;->EBMLReadVersion:Lorg/jcodec/containers/mkv/MKVType;

    invoke-static {v0, v1, v2, v3}, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->createLong(Lorg/jcodec/containers/mkv/boxes/EbmlMaster;Lorg/jcodec/containers/mkv/MKVType;J)V

    sget-object v1, Lorg/jcodec/containers/mkv/MKVType;->EBMLMaxIDLength:Lorg/jcodec/containers/mkv/MKVType;

    const-wide/16 v2, 0x4

    invoke-static {v0, v1, v2, v3}, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->createLong(Lorg/jcodec/containers/mkv/boxes/EbmlMaster;Lorg/jcodec/containers/mkv/MKVType;J)V

    sget-object v1, Lorg/jcodec/containers/mkv/MKVType;->EBMLMaxSizeLength:Lorg/jcodec/containers/mkv/MKVType;

    const-wide/16 v2, 0x8

    invoke-static {v0, v1, v2, v3}, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->createLong(Lorg/jcodec/containers/mkv/boxes/EbmlMaster;Lorg/jcodec/containers/mkv/MKVType;J)V

    sget-object v1, Lorg/jcodec/containers/mkv/MKVType;->DocType:Lorg/jcodec/containers/mkv/MKVType;

    const-string/jumbo v2, "webm"

    invoke-static {v0, v1, v2}, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->createString(Lorg/jcodec/containers/mkv/boxes/EbmlMaster;Lorg/jcodec/containers/mkv/MKVType;Ljava/lang/String;)V

    sget-object v1, Lorg/jcodec/containers/mkv/MKVType;->DocTypeVersion:Lorg/jcodec/containers/mkv/MKVType;

    const-wide/16 v2, 0x2

    invoke-static {v0, v1, v2, v3}, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->createLong(Lorg/jcodec/containers/mkv/boxes/EbmlMaster;Lorg/jcodec/containers/mkv/MKVType;J)V

    sget-object v1, Lorg/jcodec/containers/mkv/MKVType;->DocTypeReadVersion:Lorg/jcodec/containers/mkv/MKVType;

    invoke-static {v0, v1, v2, v3}, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->createLong(Lorg/jcodec/containers/mkv/boxes/EbmlMaster;Lorg/jcodec/containers/mkv/MKVType;J)V

    return-object v0
.end method

.method private muxCues()V
    .locals 5

    new-instance v0, Lorg/jcodec/containers/mkv/CuesFactory;

    iget-object v1, p0, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->mkvSeekHead:Lorg/jcodec/containers/mkv/boxes/EbmlMaster;

    invoke-virtual {v1}, Lorg/jcodec/containers/mkv/boxes/EbmlMaster;->size()J

    move-result-wide v1

    iget-object v3, p0, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->mkvInfo:Lorg/jcodec/containers/mkv/boxes/EbmlMaster;

    invoke-virtual {v3}, Lorg/jcodec/containers/mkv/boxes/EbmlMaster;->size()J

    move-result-wide v3

    add-long/2addr v1, v3

    iget-object v3, p0, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->mkvTracks:Lorg/jcodec/containers/mkv/boxes/EbmlMaster;

    invoke-virtual {v3}, Lorg/jcodec/containers/mkv/boxes/EbmlMaster;->size()J

    move-result-wide v3

    add-long/2addr v1, v3

    iget-object v3, p0, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->videoTrack:Lorg/jcodec/containers/mkv/muxer/MKVMuxerTrack;

    iget v3, v3, Lorg/jcodec/containers/mkv/muxer/MKVMuxerTrack;->trackNo:I

    int-to-long v3, v3

    invoke-direct {v0, v1, v2, v3, v4}, Lorg/jcodec/containers/mkv/CuesFactory;-><init>(JJ)V

    iget-object v1, p0, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->videoTrack:Lorg/jcodec/containers/mkv/muxer/MKVMuxerTrack;

    iget-object v1, v1, Lorg/jcodec/containers/mkv/muxer/MKVMuxerTrack;->trackBlocks:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jcodec/containers/mkv/boxes/MkvBlock;

    invoke-direct {p0, v2}, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->singleBlockedCluster(Lorg/jcodec/containers/mkv/boxes/MkvBlock;)Lorg/jcodec/containers/mkv/boxes/EbmlMaster;

    move-result-object v2

    iget-object v3, p0, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->clusterList:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-static {v2}, Lorg/jcodec/containers/mkv/CuesFactory$CuePointMock;->make(Lorg/jcodec/containers/mkv/boxes/EbmlMaster;)Lorg/jcodec/containers/mkv/CuesFactory$CuePointMock;

    move-result-object v2

    invoke-virtual {v0, v2}, Lorg/jcodec/containers/mkv/CuesFactory;->add(Lorg/jcodec/containers/mkv/CuesFactory$CuePointMock;)V

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lorg/jcodec/containers/mkv/CuesFactory;->createCues()Lorg/jcodec/containers/mkv/boxes/EbmlMaster;

    move-result-object v0

    iget-object v0, v0, Lorg/jcodec/containers/mkv/boxes/EbmlMaster;->children:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jcodec/containers/mkv/boxes/EbmlBase;

    iget-object v2, p0, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->mkvCues:Lorg/jcodec/containers/mkv/boxes/EbmlMaster;

    invoke-virtual {v2, v1}, Lorg/jcodec/containers/mkv/boxes/EbmlMaster;->add(Lorg/jcodec/containers/mkv/boxes/EbmlBase;)V

    goto :goto_1

    :cond_1
    return-void
.end method

.method private muxInfo()Lorg/jcodec/containers/mkv/boxes/EbmlMaster;
    .locals 10

    sget-object v0, Lorg/jcodec/containers/mkv/MKVType;->Info:Lorg/jcodec/containers/mkv/MKVType;

    invoke-static {v0}, Lorg/jcodec/containers/mkv/MKVType;->createByType(Lorg/jcodec/containers/mkv/MKVType;)Lorg/jcodec/containers/mkv/boxes/EbmlBase;

    move-result-object v0

    check-cast v0, Lorg/jcodec/containers/mkv/boxes/EbmlMaster;

    sget-object v1, Lorg/jcodec/containers/mkv/MKVType;->TimecodeScale:Lorg/jcodec/containers/mkv/MKVType;

    const v2, 0x2625a00

    int-to-long v2, v2

    invoke-static {v0, v1, v2, v3}, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->createLong(Lorg/jcodec/containers/mkv/boxes/EbmlMaster;Lorg/jcodec/containers/mkv/MKVType;J)V

    sget-object v1, Lorg/jcodec/containers/mkv/MKVType;->WritingApp:Lorg/jcodec/containers/mkv/MKVType;

    const-string v4, "JCodec"

    invoke-static {v0, v1, v4}, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->createString(Lorg/jcodec/containers/mkv/boxes/EbmlMaster;Lorg/jcodec/containers/mkv/MKVType;Ljava/lang/String;)V

    sget-object v1, Lorg/jcodec/containers/mkv/MKVType;->MuxingApp:Lorg/jcodec/containers/mkv/MKVType;

    invoke-static {v0, v1, v4}, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->createString(Lorg/jcodec/containers/mkv/boxes/EbmlMaster;Lorg/jcodec/containers/mkv/MKVType;Ljava/lang/String;)V

    iget-object v1, p0, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->tracks:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const-wide/16 v4, 0x0

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/jcodec/containers/mkv/muxer/MKVMuxerTrack;

    iget-object v7, v6, Lorg/jcodec/containers/mkv/muxer/MKVMuxerTrack;->trackBlocks:Ljava/util/List;

    iget-object v6, v6, Lorg/jcodec/containers/mkv/muxer/MKVMuxerTrack;->trackBlocks:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    add-int/lit8 v6, v6, -0x1

    invoke-interface {v7, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/jcodec/containers/mkv/boxes/MkvBlock;

    iget-wide v7, v6, Lorg/jcodec/containers/mkv/boxes/MkvBlock;->absoluteTimecode:J

    cmp-long v9, v7, v4

    if-lez v9, :cond_0

    iget-wide v4, v6, Lorg/jcodec/containers/mkv/boxes/MkvBlock;->absoluteTimecode:J

    goto :goto_0

    :cond_1
    sget-object v1, Lorg/jcodec/containers/mkv/MKVType;->Duration:Lorg/jcodec/containers/mkv/MKVType;

    const-wide/16 v6, 0x1

    add-long/2addr v4, v6

    mul-long v4, v4, v2

    long-to-double v2, v4

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v2, v2, v4

    invoke-static {v0, v1, v2, v3}, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->createDouble(Lorg/jcodec/containers/mkv/boxes/EbmlMaster;Lorg/jcodec/containers/mkv/MKVType;D)V

    sget-object v1, Lorg/jcodec/containers/mkv/MKVType;->DateUTC:Lorg/jcodec/containers/mkv/MKVType;

    new-instance v2, Ljava/util/Date;

    invoke-direct {v2}, Ljava/util/Date;-><init>()V

    invoke-static {v0, v1, v2}, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->createDate(Lorg/jcodec/containers/mkv/boxes/EbmlMaster;Lorg/jcodec/containers/mkv/MKVType;Ljava/util/Date;)V

    return-object v0
.end method

.method private muxSeekHead()Lorg/jcodec/containers/mkv/boxes/EbmlMaster;
    .locals 2

    new-instance v0, Lorg/jcodec/containers/mkv/SeekHeadFactory;

    invoke-direct {v0}, Lorg/jcodec/containers/mkv/SeekHeadFactory;-><init>()V

    iget-object v1, p0, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->mkvInfo:Lorg/jcodec/containers/mkv/boxes/EbmlMaster;

    invoke-virtual {v0, v1}, Lorg/jcodec/containers/mkv/SeekHeadFactory;->add(Lorg/jcodec/containers/mkv/boxes/EbmlBase;)V

    iget-object v1, p0, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->mkvTracks:Lorg/jcodec/containers/mkv/boxes/EbmlMaster;

    invoke-virtual {v0, v1}, Lorg/jcodec/containers/mkv/SeekHeadFactory;->add(Lorg/jcodec/containers/mkv/boxes/EbmlBase;)V

    iget-object v1, p0, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->mkvCues:Lorg/jcodec/containers/mkv/boxes/EbmlMaster;

    invoke-virtual {v0, v1}, Lorg/jcodec/containers/mkv/SeekHeadFactory;->add(Lorg/jcodec/containers/mkv/boxes/EbmlBase;)V

    invoke-virtual {v0}, Lorg/jcodec/containers/mkv/SeekHeadFactory;->indexSeekHead()Lorg/jcodec/containers/mkv/boxes/EbmlMaster;

    move-result-object v0

    return-object v0
.end method

.method private muxTracks()Lorg/jcodec/containers/mkv/boxes/EbmlMaster;
    .locals 8

    sget-object v0, Lorg/jcodec/containers/mkv/MKVType;->Tracks:Lorg/jcodec/containers/mkv/MKVType;

    invoke-static {v0}, Lorg/jcodec/containers/mkv/MKVType;->createByType(Lorg/jcodec/containers/mkv/MKVType;)Lorg/jcodec/containers/mkv/boxes/EbmlBase;

    move-result-object v0

    check-cast v0, Lorg/jcodec/containers/mkv/boxes/EbmlMaster;

    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->tracks:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    iget-object v2, p0, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->tracks:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jcodec/containers/mkv/muxer/MKVMuxerTrack;

    sget-object v3, Lorg/jcodec/containers/mkv/MKVType;->TrackEntry:Lorg/jcodec/containers/mkv/MKVType;

    invoke-static {v3}, Lorg/jcodec/containers/mkv/MKVType;->createByType(Lorg/jcodec/containers/mkv/MKVType;)Lorg/jcodec/containers/mkv/boxes/EbmlBase;

    move-result-object v3

    check-cast v3, Lorg/jcodec/containers/mkv/boxes/EbmlMaster;

    sget-object v4, Lorg/jcodec/containers/mkv/MKVType;->TrackNumber:Lorg/jcodec/containers/mkv/MKVType;

    iget v5, v2, Lorg/jcodec/containers/mkv/muxer/MKVMuxerTrack;->trackNo:I

    int-to-long v5, v5

    invoke-static {v3, v4, v5, v6}, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->createLong(Lorg/jcodec/containers/mkv/boxes/EbmlMaster;Lorg/jcodec/containers/mkv/MKVType;J)V

    sget-object v4, Lorg/jcodec/containers/mkv/MKVType;->TrackUID:Lorg/jcodec/containers/mkv/MKVType;

    iget v5, v2, Lorg/jcodec/containers/mkv/muxer/MKVMuxerTrack;->trackNo:I

    int-to-long v5, v5

    invoke-static {v3, v4, v5, v6}, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->createLong(Lorg/jcodec/containers/mkv/boxes/EbmlMaster;Lorg/jcodec/containers/mkv/MKVType;J)V

    sget-object v4, Lorg/jcodec/containers/mkv/muxer/MKVMuxerTrack$MKVMuxerTrackType;->VIDEO:Lorg/jcodec/containers/mkv/muxer/MKVMuxerTrack$MKVMuxerTrackType;

    iget-object v5, v2, Lorg/jcodec/containers/mkv/muxer/MKVMuxerTrack;->type:Lorg/jcodec/containers/mkv/muxer/MKVMuxerTrack$MKVMuxerTrackType;

    invoke-virtual {v4, v5}, Lorg/jcodec/containers/mkv/muxer/MKVMuxerTrack$MKVMuxerTrackType;->equals(Ljava/lang/Object;)Z

    move-result v4

    const-string v5, "Track "

    if-eqz v4, :cond_0

    sget-object v4, Lorg/jcodec/containers/mkv/MKVType;->TrackType:Lorg/jcodec/containers/mkv/MKVType;

    const-wide/16 v6, 0x1

    invoke-static {v3, v4, v6, v7}, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->createLong(Lorg/jcodec/containers/mkv/boxes/EbmlMaster;Lorg/jcodec/containers/mkv/MKVType;J)V

    sget-object v4, Lorg/jcodec/containers/mkv/MKVType;->Name:Lorg/jcodec/containers/mkv/MKVType;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/lit8 v5, v1, 0x1

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " Video"

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v4, v5}, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->createString(Lorg/jcodec/containers/mkv/boxes/EbmlMaster;Lorg/jcodec/containers/mkv/MKVType;Ljava/lang/String;)V

    sget-object v4, Lorg/jcodec/containers/mkv/MKVType;->CodecID:Lorg/jcodec/containers/mkv/MKVType;

    iget-object v5, v2, Lorg/jcodec/containers/mkv/muxer/MKVMuxerTrack;->codecId:Ljava/lang/String;

    invoke-static {v3, v4, v5}, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->createString(Lorg/jcodec/containers/mkv/boxes/EbmlMaster;Lorg/jcodec/containers/mkv/MKVType;Ljava/lang/String;)V

    sget-object v4, Lorg/jcodec/containers/mkv/MKVType;->Video:Lorg/jcodec/containers/mkv/MKVType;

    invoke-static {v4}, Lorg/jcodec/containers/mkv/MKVType;->createByType(Lorg/jcodec/containers/mkv/MKVType;)Lorg/jcodec/containers/mkv/boxes/EbmlBase;

    move-result-object v4

    check-cast v4, Lorg/jcodec/containers/mkv/boxes/EbmlMaster;

    sget-object v5, Lorg/jcodec/containers/mkv/MKVType;->PixelWidth:Lorg/jcodec/containers/mkv/MKVType;

    iget-object v6, v2, Lorg/jcodec/containers/mkv/muxer/MKVMuxerTrack;->videoMeta:Lorg/jcodec/common/VideoCodecMeta;

    invoke-virtual {v6}, Lorg/jcodec/common/VideoCodecMeta;->getSize()Lorg/jcodec/common/model/Size;

    move-result-object v6

    invoke-virtual {v6}, Lorg/jcodec/common/model/Size;->getWidth()I

    move-result v6

    int-to-long v6, v6

    invoke-static {v4, v5, v6, v7}, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->createLong(Lorg/jcodec/containers/mkv/boxes/EbmlMaster;Lorg/jcodec/containers/mkv/MKVType;J)V

    sget-object v5, Lorg/jcodec/containers/mkv/MKVType;->PixelHeight:Lorg/jcodec/containers/mkv/MKVType;

    iget-object v2, v2, Lorg/jcodec/containers/mkv/muxer/MKVMuxerTrack;->videoMeta:Lorg/jcodec/common/VideoCodecMeta;

    invoke-virtual {v2}, Lorg/jcodec/common/VideoCodecMeta;->getSize()Lorg/jcodec/common/model/Size;

    move-result-object v2

    invoke-virtual {v2}, Lorg/jcodec/common/model/Size;->getHeight()I

    move-result v2

    int-to-long v6, v2

    invoke-static {v4, v5, v6, v7}, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->createLong(Lorg/jcodec/containers/mkv/boxes/EbmlMaster;Lorg/jcodec/containers/mkv/MKVType;J)V

    invoke-virtual {v3, v4}, Lorg/jcodec/containers/mkv/boxes/EbmlMaster;->add(Lorg/jcodec/containers/mkv/boxes/EbmlBase;)V

    goto :goto_1

    :cond_0
    sget-object v4, Lorg/jcodec/containers/mkv/MKVType;->TrackType:Lorg/jcodec/containers/mkv/MKVType;

    const-wide/16 v6, 0x2

    invoke-static {v3, v4, v6, v7}, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->createLong(Lorg/jcodec/containers/mkv/boxes/EbmlMaster;Lorg/jcodec/containers/mkv/MKVType;J)V

    sget-object v4, Lorg/jcodec/containers/mkv/MKVType;->Name:Lorg/jcodec/containers/mkv/MKVType;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/lit8 v5, v1, 0x1

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " Audio"

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v4, v5}, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->createString(Lorg/jcodec/containers/mkv/boxes/EbmlMaster;Lorg/jcodec/containers/mkv/MKVType;Ljava/lang/String;)V

    sget-object v4, Lorg/jcodec/containers/mkv/MKVType;->CodecID:Lorg/jcodec/containers/mkv/MKVType;

    iget-object v2, v2, Lorg/jcodec/containers/mkv/muxer/MKVMuxerTrack;->codecId:Ljava/lang/String;

    invoke-static {v3, v4, v2}, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->createString(Lorg/jcodec/containers/mkv/boxes/EbmlMaster;Lorg/jcodec/containers/mkv/MKVType;Ljava/lang/String;)V

    :goto_1
    invoke-virtual {v0, v3}, Lorg/jcodec/containers/mkv/boxes/EbmlMaster;->add(Lorg/jcodec/containers/mkv/boxes/EbmlBase;)V

    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    :cond_1
    return-object v0
.end method

.method private singleBlockedCluster(Lorg/jcodec/containers/mkv/boxes/MkvBlock;)Lorg/jcodec/containers/mkv/boxes/EbmlMaster;
    .locals 6

    sget-object v0, Lorg/jcodec/containers/mkv/MKVType;->Cluster:Lorg/jcodec/containers/mkv/MKVType;

    invoke-static {v0}, Lorg/jcodec/containers/mkv/MKVType;->createByType(Lorg/jcodec/containers/mkv/MKVType;)Lorg/jcodec/containers/mkv/boxes/EbmlBase;

    move-result-object v0

    check-cast v0, Lorg/jcodec/containers/mkv/boxes/EbmlMaster;

    sget-object v1, Lorg/jcodec/containers/mkv/MKVType;->Timecode:Lorg/jcodec/containers/mkv/MKVType;

    iget-wide v2, p1, Lorg/jcodec/containers/mkv/boxes/MkvBlock;->absoluteTimecode:J

    iget v4, p1, Lorg/jcodec/containers/mkv/boxes/MkvBlock;->timecode:I

    int-to-long v4, v4

    sub-long/2addr v2, v4

    invoke-static {v0, v1, v2, v3}, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->createLong(Lorg/jcodec/containers/mkv/boxes/EbmlMaster;Lorg/jcodec/containers/mkv/MKVType;J)V

    invoke-virtual {v0, p1}, Lorg/jcodec/containers/mkv/boxes/EbmlMaster;->add(Lorg/jcodec/containers/mkv/boxes/EbmlBase;)V

    return-object v0
.end method


# virtual methods
.method public addAudioTrack(Lorg/jcodec/common/Codec;Lorg/jcodec/common/AudioCodecMeta;)Lorg/jcodec/common/MuxerTrack;
    .locals 1

    new-instance p2, Lorg/jcodec/containers/mkv/muxer/MKVMuxerTrack;

    invoke-direct {p2}, Lorg/jcodec/containers/mkv/muxer/MKVMuxerTrack;-><init>()V

    iput-object p2, p0, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->audioTrack:Lorg/jcodec/containers/mkv/muxer/MKVMuxerTrack;

    iget-object v0, p0, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->tracks:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object p2, p0, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->audioTrack:Lorg/jcodec/containers/mkv/muxer/MKVMuxerTrack;

    sget-object v0, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->codec2mkv:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    iput-object p1, p2, Lorg/jcodec/containers/mkv/muxer/MKVMuxerTrack;->codecId:Ljava/lang/String;

    iget-object p1, p0, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->audioTrack:Lorg/jcodec/containers/mkv/muxer/MKVMuxerTrack;

    iget-object p2, p0, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->tracks:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    iput p2, p1, Lorg/jcodec/containers/mkv/muxer/MKVMuxerTrack;->trackNo:I

    iget-object p1, p0, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->audioTrack:Lorg/jcodec/containers/mkv/muxer/MKVMuxerTrack;

    return-object p1
.end method

.method public addVideoTrack(Lorg/jcodec/common/Codec;Lorg/jcodec/common/VideoCodecMeta;)Lorg/jcodec/common/MuxerTrack;
    .locals 1

    sget-object v0, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->codec2mkv:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p2, p1}, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->createVideoTrack(Lorg/jcodec/common/VideoCodecMeta;Ljava/lang/String;)Lorg/jcodec/containers/mkv/muxer/MKVMuxerTrack;

    move-result-object p1

    return-object p1
.end method

.method public createVideoTrack(Lorg/jcodec/common/VideoCodecMeta;Ljava/lang/String;)Lorg/jcodec/containers/mkv/muxer/MKVMuxerTrack;
    .locals 2

    iget-object v0, p0, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->videoTrack:Lorg/jcodec/containers/mkv/muxer/MKVMuxerTrack;

    if-nez v0, :cond_0

    new-instance v0, Lorg/jcodec/containers/mkv/muxer/MKVMuxerTrack;

    invoke-direct {v0}, Lorg/jcodec/containers/mkv/muxer/MKVMuxerTrack;-><init>()V

    iput-object v0, p0, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->videoTrack:Lorg/jcodec/containers/mkv/muxer/MKVMuxerTrack;

    iget-object v1, p0, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->tracks:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->videoTrack:Lorg/jcodec/containers/mkv/muxer/MKVMuxerTrack;

    iput-object p2, v0, Lorg/jcodec/containers/mkv/muxer/MKVMuxerTrack;->codecId:Ljava/lang/String;

    iget-object p2, p0, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->videoTrack:Lorg/jcodec/containers/mkv/muxer/MKVMuxerTrack;

    iput-object p1, p2, Lorg/jcodec/containers/mkv/muxer/MKVMuxerTrack;->videoMeta:Lorg/jcodec/common/VideoCodecMeta;

    iget-object p1, p0, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->videoTrack:Lorg/jcodec/containers/mkv/muxer/MKVMuxerTrack;

    iget-object p2, p0, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->tracks:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    iput p2, p1, Lorg/jcodec/containers/mkv/muxer/MKVMuxerTrack;->trackNo:I

    :cond_0
    iget-object p1, p0, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->videoTrack:Lorg/jcodec/containers/mkv/muxer/MKVMuxerTrack;

    return-object p1
.end method

.method public finish()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-direct {p0}, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->defaultEbmlHeader()Lorg/jcodec/containers/mkv/boxes/EbmlMaster;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v1, Lorg/jcodec/containers/mkv/MKVType;->Segment:Lorg/jcodec/containers/mkv/MKVType;

    invoke-static {v1}, Lorg/jcodec/containers/mkv/MKVType;->createByType(Lorg/jcodec/containers/mkv/MKVType;)Lorg/jcodec/containers/mkv/boxes/EbmlBase;

    move-result-object v1

    check-cast v1, Lorg/jcodec/containers/mkv/boxes/EbmlMaster;

    invoke-direct {p0}, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->muxInfo()Lorg/jcodec/containers/mkv/boxes/EbmlMaster;

    move-result-object v2

    iput-object v2, p0, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->mkvInfo:Lorg/jcodec/containers/mkv/boxes/EbmlMaster;

    invoke-direct {p0}, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->muxTracks()Lorg/jcodec/containers/mkv/boxes/EbmlMaster;

    move-result-object v2

    iput-object v2, p0, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->mkvTracks:Lorg/jcodec/containers/mkv/boxes/EbmlMaster;

    sget-object v2, Lorg/jcodec/containers/mkv/MKVType;->Cues:Lorg/jcodec/containers/mkv/MKVType;

    invoke-static {v2}, Lorg/jcodec/containers/mkv/MKVType;->createByType(Lorg/jcodec/containers/mkv/MKVType;)Lorg/jcodec/containers/mkv/boxes/EbmlBase;

    move-result-object v2

    check-cast v2, Lorg/jcodec/containers/mkv/boxes/EbmlMaster;

    iput-object v2, p0, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->mkvCues:Lorg/jcodec/containers/mkv/boxes/EbmlMaster;

    invoke-direct {p0}, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->muxSeekHead()Lorg/jcodec/containers/mkv/boxes/EbmlMaster;

    move-result-object v2

    iput-object v2, p0, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->mkvSeekHead:Lorg/jcodec/containers/mkv/boxes/EbmlMaster;

    invoke-direct {p0}, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->muxCues()V

    iget-object v2, p0, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->mkvSeekHead:Lorg/jcodec/containers/mkv/boxes/EbmlMaster;

    invoke-virtual {v1, v2}, Lorg/jcodec/containers/mkv/boxes/EbmlMaster;->add(Lorg/jcodec/containers/mkv/boxes/EbmlBase;)V

    iget-object v2, p0, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->mkvInfo:Lorg/jcodec/containers/mkv/boxes/EbmlMaster;

    invoke-virtual {v1, v2}, Lorg/jcodec/containers/mkv/boxes/EbmlMaster;->add(Lorg/jcodec/containers/mkv/boxes/EbmlBase;)V

    iget-object v2, p0, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->mkvTracks:Lorg/jcodec/containers/mkv/boxes/EbmlMaster;

    invoke-virtual {v1, v2}, Lorg/jcodec/containers/mkv/boxes/EbmlMaster;->add(Lorg/jcodec/containers/mkv/boxes/EbmlBase;)V

    iget-object v2, p0, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->mkvCues:Lorg/jcodec/containers/mkv/boxes/EbmlMaster;

    invoke-virtual {v1, v2}, Lorg/jcodec/containers/mkv/boxes/EbmlMaster;->add(Lorg/jcodec/containers/mkv/boxes/EbmlBase;)V

    iget-object v2, p0, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->clusterList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jcodec/containers/mkv/boxes/EbmlMaster;

    invoke-virtual {v1, v3}, Lorg/jcodec/containers/mkv/boxes/EbmlMaster;->add(Lorg/jcodec/containers/mkv/boxes/EbmlBase;)V

    goto :goto_0

    :cond_0
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jcodec/containers/mkv/boxes/EbmlMaster;

    iget-object v2, p0, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;->sink:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-virtual {v1, v2}, Lorg/jcodec/containers/mkv/boxes/EbmlMaster;->mux(Lorg/jcodec/common/io/SeekableByteChannel;)J

    goto :goto_1

    :cond_1
    return-void
.end method
