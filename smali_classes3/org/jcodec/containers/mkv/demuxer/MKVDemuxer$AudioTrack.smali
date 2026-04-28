.class public Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$AudioTrack;
.super Ljava/lang/Object;
.source "MKVDemuxer.java"

# interfaces
.implements Lorg/jcodec/common/SeekableDemuxerTrack;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AudioTrack"
.end annotation


# instance fields
.field private blockIdx:I

.field blocks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$IndexedBlock;",
            ">;"
        }
    .end annotation
.end field

.field private demuxer:Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;

.field private frameIdx:I

.field private frameInBlockIdx:I

.field private framesCount:I

.field public samplingFrequency:D

.field public final trackNo:I


# direct methods
.method public constructor <init>(ILorg/jcodec/containers/mkv/demuxer/MKVDemuxer;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$AudioTrack;->framesCount:I

    iput v0, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$AudioTrack;->frameIdx:I

    iput v0, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$AudioTrack;->blockIdx:I

    iput v0, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$AudioTrack;->frameInBlockIdx:I

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$AudioTrack;->blocks:Ljava/util/List;

    iput p1, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$AudioTrack;->trackNo:I

    iput-object p2, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$AudioTrack;->demuxer:Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;

    return-void
.end method

.method static synthetic access$000(Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$AudioTrack;)I
    .locals 0

    iget p0, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$AudioTrack;->framesCount:I

    return p0
.end method

.method static synthetic access$002(Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$AudioTrack;I)I
    .locals 0

    iput p1, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$AudioTrack;->framesCount:I

    return p1
.end method

.method private findBlockIndex(J)I
    .locals 4

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$AudioTrack;->blocks:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    iget-object v1, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$AudioTrack;->blocks:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$IndexedBlock;

    iget-object v1, v1, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$IndexedBlock;->block:Lorg/jcodec/containers/mkv/boxes/MkvBlock;

    iget-object v1, v1, Lorg/jcodec/containers/mkv/boxes/MkvBlock;->frameSizes:[I

    array-length v1, v1

    int-to-long v1, v1

    cmp-long v3, p1, v1

    if-gez v3, :cond_0

    return v0

    :cond_0
    iget-object v1, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$AudioTrack;->blocks:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$IndexedBlock;

    iget-object v1, v1, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$IndexedBlock;->block:Lorg/jcodec/containers/mkv/boxes/MkvBlock;

    iget-object v1, v1, Lorg/jcodec/containers/mkv/boxes/MkvBlock;->frameSizes:[I

    array-length v1, v1

    int-to-long v1, v1

    sub-long/2addr p1, v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, -0x1

    return p1
.end method


# virtual methods
.method public getCurFrame()J
    .locals 2

    iget v0, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$AudioTrack;->frameIdx:I

    int-to-long v0, v0

    return-wide v0
.end method

.method public getFrames(I)Lorg/jcodec/common/model/Packet;
    .locals 13

    iget v0, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$AudioTrack;->frameIdx:I

    add-int/2addr v0, p1

    iget v1, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$AudioTrack;->framesCount:I

    if-lt v0, v1, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$AudioTrack;->blocks:Ljava/util/List;

    iget v2, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$AudioTrack;->blockIdx:I

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$IndexedBlock;

    iget-object v1, v1, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$IndexedBlock;->block:Lorg/jcodec/containers/mkv/boxes/MkvBlock;

    :goto_0
    const/4 v2, 0x0

    if-lez p1, :cond_4

    iget-object v3, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$AudioTrack;->blocks:Ljava/util/List;

    iget v4, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$AudioTrack;->blockIdx:I

    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$IndexedBlock;

    iget-object v3, v3, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$IndexedBlock;->block:Lorg/jcodec/containers/mkv/boxes/MkvBlock;

    iget-object v4, v3, Lorg/jcodec/containers/mkv/boxes/MkvBlock;->frames:[Ljava/nio/ByteBuffer;

    if-eqz v4, :cond_1

    iget-object v4, v3, Lorg/jcodec/containers/mkv/boxes/MkvBlock;->frames:[Ljava/nio/ByteBuffer;

    array-length v4, v4

    if-nez v4, :cond_2

    :cond_1
    :try_start_0
    iget-object v4, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$AudioTrack;->demuxer:Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;

    invoke-static {v4}, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;->access$100(Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;)Lorg/jcodec/common/io/SeekableByteChannel;

    move-result-object v4

    iget-wide v5, v3, Lorg/jcodec/containers/mkv/boxes/MkvBlock;->dataOffset:J

    invoke-interface {v4, v5, v6}, Lorg/jcodec/common/io/SeekableByteChannel;->setPosition(J)Lorg/jcodec/common/io/SeekableByteChannel;

    iget v4, v3, Lorg/jcodec/containers/mkv/boxes/MkvBlock;->dataLen:I

    invoke-static {v4}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v4

    iget-object v5, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$AudioTrack;->demuxer:Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;

    invoke-static {v5}, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;->access$100(Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;)Lorg/jcodec/common/io/SeekableByteChannel;

    move-result-object v5

    invoke-interface {v5, v4}, Lorg/jcodec/common/io/SeekableByteChannel;->read(Ljava/nio/ByteBuffer;)I

    invoke-virtual {v3, v4}, Lorg/jcodec/containers/mkv/boxes/MkvBlock;->readFrames(Ljava/nio/ByteBuffer;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_2
    iget-object v4, v3, Lorg/jcodec/containers/mkv/boxes/MkvBlock;->frames:[Ljava/nio/ByteBuffer;

    iget v5, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$AudioTrack;->frameInBlockIdx:I

    aget-object v4, v4, v5

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget v4, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$AudioTrack;->frameIdx:I

    add-int/lit8 v4, v4, 0x1

    iput v4, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$AudioTrack;->frameIdx:I

    iget v4, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$AudioTrack;->frameInBlockIdx:I

    add-int/lit8 v4, v4, 0x1

    iput v4, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$AudioTrack;->frameInBlockIdx:I

    iget-object v3, v3, Lorg/jcodec/containers/mkv/boxes/MkvBlock;->frames:[Ljava/nio/ByteBuffer;

    array-length v3, v3

    if-lt v4, v3, :cond_3

    iput v2, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$AudioTrack;->frameInBlockIdx:I

    iget v2, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$AudioTrack;->blockIdx:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$AudioTrack;->blockIdx:I

    :cond_3
    add-int/lit8 p1, p1, -0x1

    goto :goto_0

    :catch_0
    move-exception p1

    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "while reading frames of a Block at offset 0x"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v2, v3, Lorg/jcodec/containers/mkv/boxes/MkvBlock;->dataOffset:J

    invoke-static {v2, v3}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    :cond_4
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/nio/ByteBuffer;

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->limit()I

    move-result v3

    add-int/2addr v2, v3

    goto :goto_1

    :cond_5
    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/nio/ByteBuffer;

    invoke-virtual {v3, v2}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    goto :goto_2

    :cond_6
    iget-wide v4, v1, Lorg/jcodec/containers/mkv/boxes/MkvBlock;->absoluteTimecode:J

    iget-wide v1, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$AudioTrack;->samplingFrequency:D

    invoke-static {v1, v2}, Ljava/lang/Math;->round(D)J

    move-result-wide v1

    long-to-int v6, v1

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p1

    int-to-long v7, p1

    const-wide/16 v9, 0x0

    sget-object v11, Lorg/jcodec/common/model/Packet$FrameType;->KEY:Lorg/jcodec/common/model/Packet$FrameType;

    sget-object v12, Lorg/jcodec/common/model/TapeTimecode;->ZERO_TAPE_TIMECODE:Lorg/jcodec/common/model/TapeTimecode;

    invoke-static/range {v3 .. v12}, Lorg/jcodec/common/model/Packet;->createPacket(Ljava/nio/ByteBuffer;JIJJLorg/jcodec/common/model/Packet$FrameType;Lorg/jcodec/common/model/TapeTimecode;)Lorg/jcodec/common/model/Packet;

    move-result-object p1

    return-object p1
.end method

.method public getMeta()Lorg/jcodec/common/DemuxerTrackMeta;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public gotoFrame(J)Z
    .locals 4

    const-wide/32 v0, 0x7fffffff

    const/4 v2, 0x0

    cmp-long v3, p1, v0

    if-lez v3, :cond_0

    return v2

    :cond_0
    iget v0, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$AudioTrack;->framesCount:I

    int-to-long v0, v0

    cmp-long v3, p1, v0

    if-lez v3, :cond_1

    return v2

    :cond_1
    invoke-direct {p0, p1, p2}, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$AudioTrack;->findBlockIndex(J)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_2

    return v2

    :cond_2
    long-to-int p2, p1

    iput p2, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$AudioTrack;->frameIdx:I

    iput v0, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$AudioTrack;->blockIdx:I

    iget-object p1, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$AudioTrack;->blocks:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$IndexedBlock;

    iget p1, p1, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$IndexedBlock;->firstFrameNo:I

    sub-int/2addr p2, p1

    iput p2, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$AudioTrack;->frameInBlockIdx:I

    const/4 p1, 0x1

    return p1
.end method

.method public gotoSyncFrame(J)Z
    .locals 0

    invoke-virtual {p0, p1, p2}, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$AudioTrack;->gotoFrame(J)Z

    move-result p1

    return p1
.end method

.method public nextFrame()Lorg/jcodec/common/model/Packet;
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$AudioTrack;->frameIdx:I

    iget-object v1, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$AudioTrack;->blocks:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-le v0, v1, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    iget-object v0, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$AudioTrack;->blocks:Ljava/util/List;

    iget v1, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$AudioTrack;->blockIdx:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$IndexedBlock;

    iget-object v0, v0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$IndexedBlock;->block:Lorg/jcodec/containers/mkv/boxes/MkvBlock;

    if-eqz v0, :cond_4

    iget-object v1, v0, Lorg/jcodec/containers/mkv/boxes/MkvBlock;->frames:[Ljava/nio/ByteBuffer;

    if-eqz v1, :cond_1

    iget-object v1, v0, Lorg/jcodec/containers/mkv/boxes/MkvBlock;->frames:[Ljava/nio/ByteBuffer;

    array-length v1, v1

    if-nez v1, :cond_2

    :cond_1
    iget-object v1, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$AudioTrack;->demuxer:Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;

    invoke-static {v1}, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;->access$100(Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;)Lorg/jcodec/common/io/SeekableByteChannel;

    move-result-object v1

    iget-wide v2, v0, Lorg/jcodec/containers/mkv/boxes/MkvBlock;->dataOffset:J

    invoke-interface {v1, v2, v3}, Lorg/jcodec/common/io/SeekableByteChannel;->setPosition(J)Lorg/jcodec/common/io/SeekableByteChannel;

    iget v1, v0, Lorg/jcodec/containers/mkv/boxes/MkvBlock;->dataLen:I

    invoke-static {v1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    iget-object v2, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$AudioTrack;->demuxer:Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;

    invoke-static {v2}, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;->access$100(Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;)Lorg/jcodec/common/io/SeekableByteChannel;

    move-result-object v2

    invoke-interface {v2, v1}, Lorg/jcodec/common/io/SeekableByteChannel;->read(Ljava/nio/ByteBuffer;)I

    invoke-virtual {v0, v1}, Lorg/jcodec/containers/mkv/boxes/MkvBlock;->readFrames(Ljava/nio/ByteBuffer;)V

    :cond_2
    iget-object v1, v0, Lorg/jcodec/containers/mkv/boxes/MkvBlock;->frames:[Ljava/nio/ByteBuffer;

    iget v2, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$AudioTrack;->frameInBlockIdx:I

    aget-object v1, v1, v2

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v2

    iget v1, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$AudioTrack;->frameInBlockIdx:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$AudioTrack;->frameInBlockIdx:I

    iget v3, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$AudioTrack;->frameIdx:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$AudioTrack;->frameIdx:I

    iget-object v3, v0, Lorg/jcodec/containers/mkv/boxes/MkvBlock;->frames:[Ljava/nio/ByteBuffer;

    array-length v3, v3

    if-lt v1, v3, :cond_3

    iget v1, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$AudioTrack;->blockIdx:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$AudioTrack;->blockIdx:I

    const/4 v1, 0x0

    iput v1, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$AudioTrack;->frameInBlockIdx:I

    :cond_3
    iget-wide v3, v0, Lorg/jcodec/containers/mkv/boxes/MkvBlock;->absoluteTimecode:J

    iget-wide v0, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$AudioTrack;->samplingFrequency:D

    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-int v5, v0

    const-wide/16 v6, 0x1

    const-wide/16 v8, 0x0

    sget-object v10, Lorg/jcodec/common/model/Packet$FrameType;->KEY:Lorg/jcodec/common/model/Packet$FrameType;

    sget-object v11, Lorg/jcodec/common/model/TapeTimecode;->ZERO_TAPE_TIMECODE:Lorg/jcodec/common/model/TapeTimecode;

    invoke-static/range {v2 .. v11}, Lorg/jcodec/common/model/Packet;->createPacket(Ljava/nio/ByteBuffer;JIJJLorg/jcodec/common/model/Packet$FrameType;Lorg/jcodec/common/model/TapeTimecode;)Lorg/jcodec/common/model/Packet;

    move-result-object v0

    return-object v0

    :cond_4
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Something somewhere went wrong."

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public seek(D)V
    .locals 0

    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "Not implemented yet"

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
