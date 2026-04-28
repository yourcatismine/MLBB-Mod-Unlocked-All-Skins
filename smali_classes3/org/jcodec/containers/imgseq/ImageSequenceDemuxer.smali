.class public Lorg/jcodec/containers/imgseq/ImageSequenceDemuxer;
.super Ljava/lang/Object;
.source "ImageSequenceDemuxer.java"

# interfaces
.implements Lorg/jcodec/common/Demuxer;
.implements Lorg/jcodec/common/DemuxerTrack;


# static fields
.field private static final MAX_MAX:I = 0x4f1a00

.field private static final VIDEO_FPS:I = 0x19


# instance fields
.field private codec:Lorg/jcodec/common/Codec;

.field private curFrame:Lorg/jcodec/common/model/Packet;

.field private frameNo:I

.field private maxAvailableFrame:I

.field private maxFrames:I

.field private namePattern:Ljava/lang/String;

.field private prevName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jcodec/containers/imgseq/ImageSequenceDemuxer;->namePattern:Ljava/lang/String;

    iput p2, p0, Lorg/jcodec/containers/imgseq/ImageSequenceDemuxer;->maxFrames:I

    const/4 p2, -0x1

    iput p2, p0, Lorg/jcodec/containers/imgseq/ImageSequenceDemuxer;->maxAvailableFrame:I

    invoke-direct {p0}, Lorg/jcodec/containers/imgseq/ImageSequenceDemuxer;->loadFrame()Lorg/jcodec/common/model/Packet;

    move-result-object p2

    iput-object p2, p0, Lorg/jcodec/containers/imgseq/ImageSequenceDemuxer;->curFrame:Lorg/jcodec/common/model/Packet;

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    const-string p2, ".png"

    invoke-virtual {p1, p2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_0

    sget-object p1, Lorg/jcodec/common/Codec;->PNG:Lorg/jcodec/common/Codec;

    iput-object p1, p0, Lorg/jcodec/containers/imgseq/ImageSequenceDemuxer;->codec:Lorg/jcodec/common/Codec;

    goto :goto_0

    :cond_0
    const-string p2, ".jpg"

    invoke-virtual {p1, p2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_1

    const-string p2, ".jpeg"

    invoke-virtual {p1, p2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    :cond_1
    sget-object p1, Lorg/jcodec/common/Codec;->JPEG:Lorg/jcodec/common/Codec;

    iput-object p1, p0, Lorg/jcodec/containers/imgseq/ImageSequenceDemuxer;->codec:Lorg/jcodec/common/Codec;

    :cond_2
    :goto_0
    return-void
.end method

.method private loadFrame()Lorg/jcodec/common/model/Packet;
    .locals 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    iget v1, v0, Lorg/jcodec/containers/imgseq/ImageSequenceDemuxer;->frameNo:I

    iget v2, v0, Lorg/jcodec/containers/imgseq/ImageSequenceDemuxer;->maxFrames:I

    const/4 v3, 0x0

    if-le v1, v2, :cond_0

    return-object v3

    :cond_0
    iget-object v1, v0, Lorg/jcodec/containers/imgseq/ImageSequenceDemuxer;->namePattern:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v4, v2, [Ljava/lang/Object;

    iget v5, v0, Lorg/jcodec/containers/imgseq/ImageSequenceDemuxer;->frameNo:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v6, 0x0

    aput-object v5, v4, v6

    invoke-static {v1, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    iget-object v4, v0, Lorg/jcodec/containers/imgseq/ImageSequenceDemuxer;->prevName:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    return-object v3

    :cond_1
    iput-object v1, v0, Lorg/jcodec/containers/imgseq/ImageSequenceDemuxer;->prevName:Ljava/lang/String;

    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_3

    iget v1, v0, Lorg/jcodec/containers/imgseq/ImageSequenceDemuxer;->frameNo:I

    if-lez v1, :cond_2

    goto :goto_0

    :cond_2
    add-int/lit8 v1, v1, 0x1

    iput v1, v0, Lorg/jcodec/containers/imgseq/ImageSequenceDemuxer;->frameNo:I

    const/4 v5, 0x2

    if-lt v1, v5, :cond_0

    :cond_3
    :goto_0
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_4

    return-object v3

    :cond_4
    new-instance v1, Lorg/jcodec/common/model/Packet;

    invoke-static {v4}, Lorg/jcodec/common/io/NIOUtils;->fetchFromFile(Ljava/io/File;)Ljava/nio/ByteBuffer;

    move-result-object v6

    iget v3, v0, Lorg/jcodec/containers/imgseq/ImageSequenceDemuxer;->frameNo:I

    int-to-long v7, v3

    const/16 v9, 0x19

    const-wide/16 v10, 0x1

    int-to-long v12, v3

    sget-object v14, Lorg/jcodec/common/model/Packet$FrameType;->KEY:Lorg/jcodec/common/model/Packet$FrameType;

    const/4 v15, 0x0

    iget v3, v0, Lorg/jcodec/containers/imgseq/ImageSequenceDemuxer;->frameNo:I

    move-object v5, v1

    move/from16 v16, v3

    invoke-direct/range {v5 .. v16}, Lorg/jcodec/common/model/Packet;-><init>(Ljava/nio/ByteBuffer;JIJJLorg/jcodec/common/model/Packet$FrameType;Lorg/jcodec/common/model/TapeTimecode;I)V

    iget v3, v0, Lorg/jcodec/containers/imgseq/ImageSequenceDemuxer;->frameNo:I

    add-int/2addr v3, v2

    iput v3, v0, Lorg/jcodec/containers/imgseq/ImageSequenceDemuxer;->frameNo:I

    return-object v1
.end method


# virtual methods
.method public close()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method public getAudioTracks()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "+",
            "Lorg/jcodec/common/DemuxerTrack;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0
.end method

.method public getMaxAvailableFrame()I
    .locals 9

    iget v0, p0, Lorg/jcodec/containers/imgseq/ImageSequenceDemuxer;->maxAvailableFrame:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_4

    const v0, 0x4f1a00

    :goto_0
    const/4 v1, 0x1

    const/4 v2, 0x0

    if-lez v0, :cond_1

    new-instance v3, Ljava/io/File;

    iget-object v4, p0, Lorg/jcodec/containers/imgseq/ImageSequenceDemuxer;->namePattern:Ljava/lang/String;

    new-array v5, v1, [Ljava/lang/Object;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v5, v2

    invoke-static {v4, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_1

    :cond_0
    div-int/lit8 v0, v0, 0x2

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_1
    div-int/lit8 v3, v0, 0x2

    :goto_2
    if-le v3, v1, :cond_3

    new-instance v4, Ljava/io/File;

    iget-object v5, p0, Lorg/jcodec/containers/imgseq/ImageSequenceDemuxer;->namePattern:Ljava/lang/String;

    new-array v6, v1, [Ljava/lang/Object;

    add-int v7, v0, v3

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v6, v2

    invoke-static {v5, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_2

    move v0, v7

    :cond_2
    div-int/lit8 v3, v3, 0x2

    goto :goto_2

    :cond_3
    iput v0, p0, Lorg/jcodec/containers/imgseq/ImageSequenceDemuxer;->maxAvailableFrame:I

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Max frame found: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lorg/jcodec/containers/imgseq/ImageSequenceDemuxer;->maxAvailableFrame:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/jcodec/common/logging/Logger;->info(Ljava/lang/String;)V

    :cond_4
    iget v0, p0, Lorg/jcodec/containers/imgseq/ImageSequenceDemuxer;->maxAvailableFrame:I

    iget v1, p0, Lorg/jcodec/containers/imgseq/ImageSequenceDemuxer;->maxFrames:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    return v0
.end method

.method public getMeta()Lorg/jcodec/common/DemuxerTrackMeta;
    .locals 12

    invoke-virtual {p0}, Lorg/jcodec/containers/imgseq/ImageSequenceDemuxer;->getMaxAvailableFrame()I

    move-result v0

    new-instance v11, Lorg/jcodec/common/DemuxerTrackMeta;

    sget-object v2, Lorg/jcodec/common/TrackType;->VIDEO:Lorg/jcodec/common/TrackType;

    iget-object v3, p0, Lorg/jcodec/containers/imgseq/ImageSequenceDemuxer;->codec:Lorg/jcodec/common/Codec;

    add-int/lit8 v7, v0, 0x1

    mul-int/lit8 v0, v7, 0x19

    int-to-double v4, v0

    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v1, v11

    invoke-direct/range {v1 .. v10}, Lorg/jcodec/common/DemuxerTrackMeta;-><init>(Lorg/jcodec/common/TrackType;Lorg/jcodec/common/Codec;D[IILjava/nio/ByteBuffer;Lorg/jcodec/common/VideoCodecMeta;Lorg/jcodec/common/AudioCodecMeta;)V

    return-object v11
.end method

.method public getTracks()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "+",
            "Lorg/jcodec/common/DemuxerTrack;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public getVideoTracks()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "+",
            "Lorg/jcodec/common/DemuxerTrack;",
            ">;"
        }
    .end annotation

    invoke-virtual {p0}, Lorg/jcodec/containers/imgseq/ImageSequenceDemuxer;->getTracks()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public nextFrame()Lorg/jcodec/common/model/Packet;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :try_start_0
    iget-object v0, p0, Lorg/jcodec/containers/imgseq/ImageSequenceDemuxer;->curFrame:Lorg/jcodec/common/model/Packet;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-direct {p0}, Lorg/jcodec/containers/imgseq/ImageSequenceDemuxer;->loadFrame()Lorg/jcodec/common/model/Packet;

    move-result-object v1

    iput-object v1, p0, Lorg/jcodec/containers/imgseq/ImageSequenceDemuxer;->curFrame:Lorg/jcodec/common/model/Packet;

    return-object v0

    :catchall_0
    move-exception v0

    invoke-direct {p0}, Lorg/jcodec/containers/imgseq/ImageSequenceDemuxer;->loadFrame()Lorg/jcodec/common/model/Packet;

    move-result-object v1

    iput-object v1, p0, Lorg/jcodec/containers/imgseq/ImageSequenceDemuxer;->curFrame:Lorg/jcodec/common/model/Packet;

    throw v0
.end method
