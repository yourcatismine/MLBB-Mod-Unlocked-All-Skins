.class public Lorg/jcodec/containers/flv/FLVTrackDemuxer;
.super Ljava/lang/Object;
.source "FLVTrackDemuxer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jcodec/containers/flv/FLVTrackDemuxer$FLVDemuxerTrack;
    }
.end annotation


# static fields
.field private static final MAX_CRAWL_DISTANCE_SEC:I = 0xa


# instance fields
.field private _in:Lorg/jcodec/common/io/SeekableByteChannel;

.field private audio:Lorg/jcodec/containers/flv/FLVTrackDemuxer$FLVDemuxerTrack;

.field private demuxer:Lorg/jcodec/containers/flv/FLVReader;

.field private packets:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lorg/jcodec/containers/flv/FLVTag;",
            ">;"
        }
    .end annotation
.end field

.field private video:Lorg/jcodec/containers/flv/FLVTrackDemuxer$FLVDemuxerTrack;


# direct methods
.method public constructor <init>(Lorg/jcodec/common/io/SeekableByteChannel;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lorg/jcodec/containers/flv/FLVTrackDemuxer;->packets:Ljava/util/LinkedList;

    iput-object p1, p0, Lorg/jcodec/containers/flv/FLVTrackDemuxer;->_in:Lorg/jcodec/common/io/SeekableByteChannel;

    const-wide/16 v0, 0x0

    invoke-interface {p1, v0, v1}, Lorg/jcodec/common/io/SeekableByteChannel;->setPosition(J)Lorg/jcodec/common/io/SeekableByteChannel;

    new-instance v0, Lorg/jcodec/containers/flv/FLVReader;

    invoke-direct {v0, p1}, Lorg/jcodec/containers/flv/FLVReader;-><init>(Lorg/jcodec/common/io/SeekableByteChannel;)V

    iput-object v0, p0, Lorg/jcodec/containers/flv/FLVTrackDemuxer;->demuxer:Lorg/jcodec/containers/flv/FLVReader;

    new-instance p1, Lorg/jcodec/containers/flv/FLVTrackDemuxer$FLVDemuxerTrack;

    sget-object v0, Lorg/jcodec/containers/flv/FLVTag$Type;->VIDEO:Lorg/jcodec/containers/flv/FLVTag$Type;

    invoke-direct {p1, p0, v0}, Lorg/jcodec/containers/flv/FLVTrackDemuxer$FLVDemuxerTrack;-><init>(Lorg/jcodec/containers/flv/FLVTrackDemuxer;Lorg/jcodec/containers/flv/FLVTag$Type;)V

    iput-object p1, p0, Lorg/jcodec/containers/flv/FLVTrackDemuxer;->video:Lorg/jcodec/containers/flv/FLVTrackDemuxer$FLVDemuxerTrack;

    new-instance p1, Lorg/jcodec/containers/flv/FLVTrackDemuxer$FLVDemuxerTrack;

    sget-object v0, Lorg/jcodec/containers/flv/FLVTag$Type;->AUDIO:Lorg/jcodec/containers/flv/FLVTag$Type;

    invoke-direct {p1, p0, v0}, Lorg/jcodec/containers/flv/FLVTrackDemuxer$FLVDemuxerTrack;-><init>(Lorg/jcodec/containers/flv/FLVTrackDemuxer;Lorg/jcodec/containers/flv/FLVTag$Type;)V

    iput-object p1, p0, Lorg/jcodec/containers/flv/FLVTrackDemuxer;->audio:Lorg/jcodec/containers/flv/FLVTrackDemuxer$FLVDemuxerTrack;

    return-void
.end method

.method static synthetic access$000(Lorg/jcodec/containers/flv/FLVTrackDemuxer;Lorg/jcodec/containers/flv/FLVTag$Type;Z)Lorg/jcodec/containers/flv/FLVTag;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Lorg/jcodec/containers/flv/FLVTrackDemuxer;->nextFrameI(Lorg/jcodec/containers/flv/FLVTag$Type;Z)Lorg/jcodec/containers/flv/FLVTag;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100(Lorg/jcodec/containers/flv/FLVTrackDemuxer;Lorg/jcodec/containers/flv/FLVTag$Type;Z)Lorg/jcodec/containers/flv/FLVTag;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Lorg/jcodec/containers/flv/FLVTrackDemuxer;->prevFrameI(Lorg/jcodec/containers/flv/FLVTag$Type;Z)Lorg/jcodec/containers/flv/FLVTag;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Lorg/jcodec/containers/flv/FLVTrackDemuxer;J)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Lorg/jcodec/containers/flv/FLVTrackDemuxer;->resetToPosition(J)V

    return-void
.end method

.method static synthetic access$300(Lorg/jcodec/containers/flv/FLVTrackDemuxer;D)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Lorg/jcodec/containers/flv/FLVTrackDemuxer;->seekI(D)V

    return-void
.end method

.method private nextFrameI(Lorg/jcodec/containers/flv/FLVTag$Type;Z)Lorg/jcodec/containers/flv/FLVTag;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/containers/flv/FLVTrackDemuxer;->packets:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jcodec/containers/flv/FLVTag;

    invoke-virtual {v1}, Lorg/jcodec/containers/flv/FLVTag;->getType()Lorg/jcodec/containers/flv/FLVTag$Type;

    move-result-object v2

    if-ne v2, p1, :cond_0

    if-eqz p2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    :cond_1
    return-object v1

    :cond_2
    :goto_0
    iget-object v0, p0, Lorg/jcodec/containers/flv/FLVTrackDemuxer;->demuxer:Lorg/jcodec/containers/flv/FLVReader;

    invoke-virtual {v0}, Lorg/jcodec/containers/flv/FLVReader;->readNextPacket()Lorg/jcodec/containers/flv/FLVTag;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lorg/jcodec/containers/flv/FLVTag;->getType()Lorg/jcodec/containers/flv/FLVTag$Type;

    move-result-object v1

    if-eq v1, p1, :cond_3

    iget-object v1, p0, Lorg/jcodec/containers/flv/FLVTrackDemuxer;->packets:Ljava/util/LinkedList;

    invoke-virtual {v1, v0}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_3
    if-nez p2, :cond_4

    iget-object p1, p0, Lorg/jcodec/containers/flv/FLVTrackDemuxer;->packets:Ljava/util/LinkedList;

    invoke-virtual {p1, v0}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    :cond_4
    return-object v0
.end method

.method private prevFrameI(Lorg/jcodec/containers/flv/FLVTag$Type;Z)Lorg/jcodec/containers/flv/FLVTag;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/containers/flv/FLVTrackDemuxer;->packets:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->listIterator()Ljava/util/ListIterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/ListIterator;->hasPrevious()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jcodec/containers/flv/FLVTag;

    invoke-virtual {v1}, Lorg/jcodec/containers/flv/FLVTag;->getType()Lorg/jcodec/containers/flv/FLVTag$Type;

    move-result-object v2

    if-ne v2, p1, :cond_0

    if-eqz p2, :cond_1

    invoke-interface {v0}, Ljava/util/ListIterator;->remove()V

    :cond_1
    return-object v1

    :cond_2
    :goto_0
    iget-object v0, p0, Lorg/jcodec/containers/flv/FLVTrackDemuxer;->demuxer:Lorg/jcodec/containers/flv/FLVReader;

    invoke-virtual {v0}, Lorg/jcodec/containers/flv/FLVReader;->readPrevPacket()Lorg/jcodec/containers/flv/FLVTag;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lorg/jcodec/containers/flv/FLVTag;->getType()Lorg/jcodec/containers/flv/FLVTag$Type;

    move-result-object v2

    if-eq v2, p1, :cond_3

    iget-object v2, p0, Lorg/jcodec/containers/flv/FLVTrackDemuxer;->packets:Ljava/util/LinkedList;

    invoke-virtual {v2, v1, v0}, Ljava/util/LinkedList;->add(ILjava/lang/Object;)V

    goto :goto_0

    :cond_3
    if-nez p2, :cond_4

    iget-object p1, p0, Lorg/jcodec/containers/flv/FLVTrackDemuxer;->packets:Ljava/util/LinkedList;

    invoke-virtual {p1, v1, v0}, Ljava/util/LinkedList;->add(ILjava/lang/Object;)V

    :cond_4
    return-object v0
.end method

.method private resetToPosition(J)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/containers/flv/FLVTrackDemuxer;->_in:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-interface {v0, p1, p2}, Lorg/jcodec/common/io/SeekableByteChannel;->setPosition(J)Lorg/jcodec/common/io/SeekableByteChannel;

    iget-object p1, p0, Lorg/jcodec/containers/flv/FLVTrackDemuxer;->demuxer:Lorg/jcodec/containers/flv/FLVReader;

    invoke-virtual {p1}, Lorg/jcodec/containers/flv/FLVReader;->reset()V

    iget-object p1, p0, Lorg/jcodec/containers/flv/FLVTrackDemuxer;->packets:Ljava/util/LinkedList;

    invoke-virtual {p1}, Ljava/util/LinkedList;->clear()V

    return-void
.end method

.method private seekI(D)V
    .locals 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object v0, p0

    iget-object v1, v0, Lorg/jcodec/containers/flv/FLVTrackDemuxer;->packets:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->clear()V

    :goto_0
    iget-object v1, v0, Lorg/jcodec/containers/flv/FLVTrackDemuxer;->demuxer:Lorg/jcodec/containers/flv/FLVReader;

    invoke-virtual {v1}, Lorg/jcodec/containers/flv/FLVReader;->readNextPacket()Lorg/jcodec/containers/flv/FLVTag;

    move-result-object v1

    const-wide/16 v2, 0x0

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lorg/jcodec/containers/flv/FLVTag;->getPtsD()D

    move-result-wide v4

    cmpl-double v6, v4, v2

    if-nez v6, :cond_0

    goto :goto_0

    :cond_0
    if-nez v1, :cond_1

    return-void

    :cond_1
    iget-object v4, v0, Lorg/jcodec/containers/flv/FLVTrackDemuxer;->_in:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-virtual {v1}, Lorg/jcodec/containers/flv/FLVTag;->getPosition()J

    move-result-wide v5

    const-wide/32 v7, 0x100000

    add-long/2addr v5, v7

    invoke-interface {v4, v5, v6}, Lorg/jcodec/common/io/SeekableByteChannel;->setPosition(J)Lorg/jcodec/common/io/SeekableByteChannel;

    iget-object v4, v0, Lorg/jcodec/containers/flv/FLVTrackDemuxer;->demuxer:Lorg/jcodec/containers/flv/FLVReader;

    invoke-virtual {v4}, Lorg/jcodec/containers/flv/FLVReader;->reposition()V

    iget-object v4, v0, Lorg/jcodec/containers/flv/FLVTrackDemuxer;->demuxer:Lorg/jcodec/containers/flv/FLVReader;

    invoke-virtual {v4}, Lorg/jcodec/containers/flv/FLVReader;->readNextPacket()Lorg/jcodec/containers/flv/FLVTag;

    move-result-object v4

    invoke-virtual {v4}, Lorg/jcodec/containers/flv/FLVTag;->getPosition()J

    move-result-wide v5

    invoke-virtual {v1}, Lorg/jcodec/containers/flv/FLVTag;->getPosition()J

    move-result-wide v7

    sub-long/2addr v5, v7

    long-to-double v5, v5

    invoke-virtual {v4}, Lorg/jcodec/containers/flv/FLVTag;->getPtsD()D

    move-result-wide v7

    invoke-virtual {v1}, Lorg/jcodec/containers/flv/FLVTag;->getPtsD()D

    move-result-wide v9

    sub-double/2addr v7, v9

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v5, v7

    double-to-int v4, v5

    invoke-virtual {v1}, Lorg/jcodec/containers/flv/FLVTag;->getPosition()J

    move-result-wide v5

    invoke-virtual {v1}, Lorg/jcodec/containers/flv/FLVTag;->getPtsD()D

    move-result-wide v7

    sub-double v7, p1, v7

    int-to-double v9, v4

    invoke-static {v9, v10}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v7, v7, v9

    double-to-long v7, v7

    add-long/2addr v5, v7

    iget-object v1, v0, Lorg/jcodec/containers/flv/FLVTrackDemuxer;->_in:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-interface {v1, v5, v6}, Lorg/jcodec/common/io/SeekableByteChannel;->setPosition(J)Lorg/jcodec/common/io/SeekableByteChannel;

    iget-object v1, v0, Lorg/jcodec/containers/flv/FLVTrackDemuxer;->demuxer:Lorg/jcodec/containers/flv/FLVReader;

    invoke-virtual {v1}, Lorg/jcodec/containers/flv/FLVReader;->reposition()V

    const/4 v1, 0x0

    :goto_1
    const/4 v4, 0x5

    if-ge v1, v4, :cond_6

    iget-object v4, v0, Lorg/jcodec/containers/flv/FLVTrackDemuxer;->demuxer:Lorg/jcodec/containers/flv/FLVReader;

    invoke-virtual {v4}, Lorg/jcodec/containers/flv/FLVReader;->readNextPacket()Lorg/jcodec/containers/flv/FLVTag;

    move-result-object v4

    invoke-virtual {v4}, Lorg/jcodec/containers/flv/FLVTag;->getPtsD()D

    move-result-wide v5

    sub-double v5, p1, v5

    cmpl-double v7, v5, v2

    if-lez v7, :cond_4

    const-wide/high16 v7, 0x4024000000000000L    # 10.0

    cmpg-double v11, v5, v7

    if-gez v11, :cond_4

    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Crawling forward: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v5, v6}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :goto_2
    iget-object v1, v0, Lorg/jcodec/containers/flv/FLVTrackDemuxer;->demuxer:Lorg/jcodec/containers/flv/FLVReader;

    invoke-virtual {v1}, Lorg/jcodec/containers/flv/FLVReader;->readNextPacket()Lorg/jcodec/containers/flv/FLVTag;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Lorg/jcodec/containers/flv/FLVTag;->getPtsD()D

    move-result-wide v2

    cmpg-double v5, v2, p1

    if-gez v5, :cond_2

    goto :goto_2

    :cond_2
    if-eqz v1, :cond_3

    iget-object v1, v0, Lorg/jcodec/containers/flv/FLVTrackDemuxer;->packets:Ljava/util/LinkedList;

    invoke-virtual {v1, v4}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    :cond_3
    return-void

    :cond_4
    cmpg-double v7, v5, v2

    if-gez v7, :cond_5

    const-wide/high16 v7, -0x3fdc000000000000L    # -10.0

    cmpl-double v11, v5, v7

    if-lez v11, :cond_5

    sget-object v7, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v11, "Overshoot by: "

    invoke-direct {v8, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    neg-double v11, v5

    invoke-virtual {v8, v11, v12}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    iget-object v7, v0, Lorg/jcodec/containers/flv/FLVTrackDemuxer;->_in:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-virtual {v4}, Lorg/jcodec/containers/flv/FLVTag;->getPosition()J

    move-result-wide v11

    const-wide/high16 v13, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v5, v13

    invoke-static {v9, v10}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v5, v5, v9

    double-to-long v4, v5

    add-long/2addr v11, v4

    invoke-interface {v7, v11, v12}, Lorg/jcodec/common/io/SeekableByteChannel;->setPosition(J)Lorg/jcodec/common/io/SeekableByteChannel;

    iget-object v4, v0, Lorg/jcodec/containers/flv/FLVTrackDemuxer;->demuxer:Lorg/jcodec/containers/flv/FLVReader;

    invoke-virtual {v4}, Lorg/jcodec/containers/flv/FLVReader;->reposition()V

    :cond_5
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_6
    return-void
.end method


# virtual methods
.method public getAudioTrack()Lorg/jcodec/common/DemuxerTrack;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/containers/flv/FLVTrackDemuxer;->video:Lorg/jcodec/containers/flv/FLVTrackDemuxer$FLVDemuxerTrack;

    return-object v0
.end method

.method public getTracks()[Lorg/jcodec/common/DemuxerTrack;
    .locals 3

    const/4 v0, 0x2

    new-array v0, v0, [Lorg/jcodec/common/DemuxerTrack;

    const/4 v1, 0x0

    iget-object v2, p0, Lorg/jcodec/containers/flv/FLVTrackDemuxer;->video:Lorg/jcodec/containers/flv/FLVTrackDemuxer$FLVDemuxerTrack;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    iget-object v2, p0, Lorg/jcodec/containers/flv/FLVTrackDemuxer;->audio:Lorg/jcodec/containers/flv/FLVTrackDemuxer$FLVDemuxerTrack;

    aput-object v2, v0, v1

    return-object v0
.end method

.method public getVideoTrack()Lorg/jcodec/common/DemuxerTrack;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/containers/flv/FLVTrackDemuxer;->video:Lorg/jcodec/containers/flv/FLVTrackDemuxer$FLVDemuxerTrack;

    return-object v0
.end method
