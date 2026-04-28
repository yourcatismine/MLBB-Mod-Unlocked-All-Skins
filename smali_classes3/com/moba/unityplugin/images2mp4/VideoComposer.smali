.class public Lcom/moba/unityplugin/images2mp4/VideoComposer;
.super Ljava/lang/Object;
.source "VideoComposer.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "VideoComposer"


# instance fields
.field private mAudioFormat:Landroid/media/MediaFormat;

.field private mMuxer:Landroid/media/MediaMuxer;

.field private mOutAudioTrackIndex:I

.field private mOutVideoTrackIndex:I

.field private mOutputFilePath:Ljava/lang/String;

.field private mReadBuffer:Ljava/nio/ByteBuffer;

.field private mVideoFormat:Landroid/media/MediaFormat;

.field private mVideoList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/ArrayList;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/moba/unityplugin/images2mp4/VideoComposer;->mVideoList:Ljava/util/ArrayList;

    iput-object p2, p0, Lcom/moba/unityplugin/images2mp4/VideoComposer;->mOutputFilePath:Ljava/lang/String;

    const/high16 p1, 0x100000

    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    iput-object p1, p0, Lcom/moba/unityplugin/images2mp4/VideoComposer;->mReadBuffer:Ljava/nio/ByteBuffer;

    return-void
.end method

.method private selectTrack(Landroid/media/MediaExtractor;Ljava/lang/String;)I
    .locals 4

    invoke-virtual {p1}, Landroid/media/MediaExtractor;->getTrackCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-lt v1, v0, :cond_0

    const/4 p1, -0x1

    return p1

    :cond_0
    invoke-virtual {p1, v1}, Landroid/media/MediaExtractor;->getTrackFormat(I)Landroid/media/MediaFormat;

    move-result-object v2

    const-string v3, "mime"

    invoke-virtual {v2, v3}, Landroid/media/MediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    return v1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method


# virtual methods
.method public join()Z
    .locals 27

    move-object/from16 v1, p0

    iget-object v0, v1, Lcom/moba/unityplugin/images2mp4/VideoComposer;->mVideoList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    :cond_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const-string v6, "audio/"

    const-string/jumbo v7, "video/"

    const/4 v8, 0x1

    const-string v9, "VideoComposer"

    if-nez v0, :cond_1

    goto/16 :goto_3

    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Ljava/lang/String;

    new-instance v11, Landroid/media/MediaExtractor;

    invoke-direct {v11}, Landroid/media/MediaExtractor;-><init>()V

    :try_start_0
    invoke-virtual {v11, v10}, Landroid/media/MediaExtractor;->setDataSource(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    move-object v12, v0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v13, "join, video setDataSource Throwable"

    invoke-direct {v0, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Lcom/moba/unityplugin/Utile;->LogWarn(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_0
    if-nez v4, :cond_4

    invoke-direct {v1, v11, v7}, Lcom/moba/unityplugin/images2mp4/VideoComposer;->selectTrack(Landroid/media/MediaExtractor;Ljava/lang/String;)I

    move-result v0

    if-gez v0, :cond_3

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v12, "join, No video track found in: "

    invoke-direct {v0, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Lcom/moba/unityplugin/Utile;->LogWarn(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_3
    invoke-virtual {v11, v0}, Landroid/media/MediaExtractor;->selectTrack(I)V

    invoke-virtual {v11, v0}, Landroid/media/MediaExtractor;->getTrackFormat(I)Landroid/media/MediaFormat;

    move-result-object v0

    iput-object v0, v1, Lcom/moba/unityplugin/images2mp4/VideoComposer;->mVideoFormat:Landroid/media/MediaFormat;

    const/4 v4, 0x1

    :cond_4
    :goto_1
    if-nez v5, :cond_6

    invoke-direct {v1, v11, v6}, Lcom/moba/unityplugin/images2mp4/VideoComposer;->selectTrack(Landroid/media/MediaExtractor;Ljava/lang/String;)I

    move-result v0

    if-gez v0, :cond_5

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_6

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v12, "join, No audio track found in: "

    invoke-direct {v0, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Lcom/moba/unityplugin/Utile;->LogWarn(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    :cond_5
    invoke-virtual {v11, v0}, Landroid/media/MediaExtractor;->selectTrack(I)V

    invoke-virtual {v11, v0}, Landroid/media/MediaExtractor;->getTrackFormat(I)Landroid/media/MediaFormat;

    move-result-object v0

    iput-object v0, v1, Lcom/moba/unityplugin/images2mp4/VideoComposer;->mAudioFormat:Landroid/media/MediaFormat;

    const/4 v5, 0x1

    :cond_6
    :goto_2
    invoke-virtual {v11}, Landroid/media/MediaExtractor;->release()V

    if-eqz v4, :cond_0

    if-eqz v5, :cond_0

    :goto_3
    if-nez v4, :cond_7

    if-nez v5, :cond_7

    return v3

    :cond_7
    new-instance v0, Ljava/io/File;

    iget-object v2, v1, Lcom/moba/unityplugin/images2mp4/VideoComposer;->mOutputFilePath:Ljava/lang/String;

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/moba/unityplugin/Utile;->DeleteFile(Ljava/io/File;)V

    :try_start_1
    new-instance v0, Landroid/media/MediaMuxer;

    iget-object v2, v1, Lcom/moba/unityplugin/images2mp4/VideoComposer;->mOutputFilePath:Ljava/lang/String;

    invoke-direct {v0, v2, v3}, Landroid/media/MediaMuxer;-><init>(Ljava/lang/String;I)V

    iput-object v0, v1, Lcom/moba/unityplugin/images2mp4/VideoComposer;->mMuxer:Landroid/media/MediaMuxer;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_6

    if-eqz v4, :cond_8

    iget-object v2, v1, Lcom/moba/unityplugin/images2mp4/VideoComposer;->mVideoFormat:Landroid/media/MediaFormat;

    invoke-virtual {v0, v2}, Landroid/media/MediaMuxer;->addTrack(Landroid/media/MediaFormat;)I

    move-result v0

    iput v0, v1, Lcom/moba/unityplugin/images2mp4/VideoComposer;->mOutVideoTrackIndex:I

    :cond_8
    if-eqz v5, :cond_9

    iget-object v0, v1, Lcom/moba/unityplugin/images2mp4/VideoComposer;->mMuxer:Landroid/media/MediaMuxer;

    iget-object v2, v1, Lcom/moba/unityplugin/images2mp4/VideoComposer;->mAudioFormat:Landroid/media/MediaFormat;

    invoke-virtual {v0, v2}, Landroid/media/MediaMuxer;->addTrack(Landroid/media/MediaFormat;)I

    move-result v0

    iput v0, v1, Lcom/moba/unityplugin/images2mp4/VideoComposer;->mOutAudioTrackIndex:I

    :cond_9
    iget-object v0, v1, Lcom/moba/unityplugin/images2mp4/VideoComposer;->mMuxer:Landroid/media/MediaMuxer;

    invoke-virtual {v0}, Landroid/media/MediaMuxer;->start()V

    iget-object v0, v1, Lcom/moba/unityplugin/images2mp4/VideoComposer;->mVideoList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v0, 0x0

    const-wide/16 v10, 0x0

    :goto_4
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-nez v12, :cond_d

    iget-object v0, v1, Lcom/moba/unityplugin/images2mp4/VideoComposer;->mMuxer:Landroid/media/MediaMuxer;

    if-eqz v0, :cond_b

    :try_start_2
    invoke-virtual {v0}, Landroid/media/MediaMuxer;->stop()V

    iget-object v0, v1, Lcom/moba/unityplugin/images2mp4/VideoComposer;->mMuxer:Landroid/media/MediaMuxer;

    invoke-virtual {v0}, Landroid/media/MediaMuxer;->release()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_5

    :catchall_1
    move-exception v0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_a

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "join, Muxer close Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_a
    :goto_5
    const/4 v0, 0x0

    iput-object v0, v1, Lcom/moba/unityplugin/images2mp4/VideoComposer;->mMuxer:Landroid/media/MediaMuxer;

    :cond_b
    iget-object v0, v1, Lcom/moba/unityplugin/images2mp4/VideoComposer;->mVideoList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_c

    const-string v0, "join, finished"

    invoke-static {v9, v0}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_c
    return v8

    :cond_d
    add-int/lit8 v12, v0, 0x1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v13, v0

    check-cast v13, Ljava/lang/String;

    new-instance v14, Landroid/media/MediaExtractor;

    invoke-direct {v14}, Landroid/media/MediaExtractor;-><init>()V

    :try_start_3
    invoke-virtual {v14, v13}, Landroid/media/MediaExtractor;->setDataSource(Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_6

    :catchall_2
    move-exception v0

    move-object v15, v0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_e

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "join, track video setDataSource Throwable: "

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v15}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Lcom/moba/unityplugin/Utile;->LogWarn(Ljava/lang/String;Ljava/lang/String;)V

    :cond_e
    :goto_6
    invoke-direct {v1, v14, v7}, Lcom/moba/unityplugin/images2mp4/VideoComposer;->selectTrack(Landroid/media/MediaExtractor;Ljava/lang/String;)I

    move-result v4

    if-gez v4, :cond_f

    const/4 v5, 0x0

    goto :goto_7

    :cond_f
    const/4 v5, 0x1

    :goto_7
    :try_start_4
    invoke-virtual {v14, v4}, Landroid/media/MediaExtractor;->selectTrack(I)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    goto :goto_8

    :catchall_3
    move-exception v0

    move-object v15, v0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_10

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v8, "join, track video selectTrack Throwable: "

    invoke-direct {v0, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v15}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Lcom/moba/unityplugin/Utile;->LogWarn(Ljava/lang/String;Ljava/lang/String;)V

    :cond_10
    :goto_8
    new-instance v8, Landroid/media/MediaExtractor;

    invoke-direct {v8}, Landroid/media/MediaExtractor;-><init>()V

    :try_start_5
    invoke-virtual {v8, v13}, Landroid/media/MediaExtractor;->setDataSource(Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    goto :goto_9

    :catchall_4
    move-exception v0

    move-object v15, v0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_11

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "join, track audio setDataSource Throwable: "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v15}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Lcom/moba/unityplugin/Utile;->LogWarn(Ljava/lang/String;Ljava/lang/String;)V

    :cond_11
    :goto_9
    invoke-direct {v1, v8, v6}, Lcom/moba/unityplugin/images2mp4/VideoComposer;->selectTrack(Landroid/media/MediaExtractor;Ljava/lang/String;)I

    move-result v3

    if-gez v3, :cond_12

    const/4 v15, 0x0

    goto :goto_a

    :cond_12
    const/4 v15, 0x1

    :goto_a
    :try_start_6
    invoke-virtual {v8, v3}, Landroid/media/MediaExtractor;->selectTrack(I)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    :cond_13
    move-object/from16 v17, v2

    goto :goto_b

    :catchall_5
    move-exception v0

    move-object/from16 v16, v0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_13

    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v17, v2

    const-string v2, "join, track audio selectTrack Throwable: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Lcom/moba/unityplugin/Utile;->LogWarn(Ljava/lang/String;Ljava/lang/String;)V

    :goto_b
    const-wide/16 v18, 0x0

    const-wide/16 v20, 0x0

    :goto_c
    if-nez v5, :cond_16

    if-nez v15, :cond_16

    cmp-long v0, v20, v18

    if-lez v0, :cond_14

    move-wide/from16 v18, v20

    :cond_14
    add-long v10, v10, v18

    const-wide/16 v2, 0x2710

    add-long/2addr v10, v2

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_15

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "join, "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "/"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v1, Lcom/moba/unityplugin/images2mp4/VideoComposer;->mVideoList:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", ptsOffset: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ", videoPath: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_15
    invoke-virtual {v14}, Landroid/media/MediaExtractor;->release()V

    invoke-virtual {v8}, Landroid/media/MediaExtractor;->release()V

    move v0, v12

    move-object/from16 v2, v17

    const/4 v3, 0x0

    const/4 v8, 0x1

    goto/16 :goto_4

    :cond_16
    if-eqz v5, :cond_17

    sub-long v22, v18, v20

    const-wide/32 v24, 0xc350

    cmp-long v0, v22, v24

    if-gtz v0, :cond_18

    :cond_17
    if-eqz v15, :cond_18

    iget v0, v1, Lcom/moba/unityplugin/images2mp4/VideoComposer;->mOutAudioTrackIndex:I

    move/from16 v16, v5

    move-object/from16 v22, v6

    move-object v2, v8

    move v5, v3

    goto :goto_d

    :cond_18
    iget v0, v1, Lcom/moba/unityplugin/images2mp4/VideoComposer;->mOutVideoTrackIndex:I

    move/from16 v16, v5

    move-object/from16 v22, v6

    move-object v2, v14

    move v5, v4

    :goto_d
    iget-object v6, v1, Lcom/moba/unityplugin/images2mp4/VideoComposer;->mReadBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v6}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    iget-object v6, v1, Lcom/moba/unityplugin/images2mp4/VideoComposer;->mReadBuffer:Ljava/nio/ByteBuffer;

    move-object/from16 v23, v7

    const/4 v7, 0x0

    invoke-virtual {v2, v6, v7}, Landroid/media/MediaExtractor;->readSampleData(Ljava/nio/ByteBuffer;I)I

    move-result v6

    if-gez v6, :cond_1b

    if-ne v5, v4, :cond_19

    move-object/from16 v6, v22

    move-object/from16 v7, v23

    const/4 v5, 0x0

    goto/16 :goto_c

    :cond_19
    if-ne v5, v3, :cond_1a

    move/from16 v5, v16

    move-object/from16 v6, v22

    move-object/from16 v7, v23

    const/4 v15, 0x0

    goto/16 :goto_c

    :cond_1a
    move/from16 v5, v16

    move-object/from16 v6, v22

    move-object/from16 v7, v23

    goto/16 :goto_c

    :cond_1b
    invoke-virtual {v2}, Landroid/media/MediaExtractor;->getSampleTrackIndex()I

    move-result v7

    if-eq v7, v5, :cond_1c

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v7

    if-eqz v7, :cond_1c

    new-instance v7, Ljava/lang/StringBuilder;

    move/from16 v24, v3

    const-string v3, "join, got sample from track: "

    invoke-direct {v7, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Landroid/media/MediaExtractor;->getSampleTrackIndex()I

    move-result v3

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", expected: "

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v9, v3}, Lcom/moba/unityplugin/Utile;->LogWarn(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_e

    :cond_1c
    move/from16 v24, v3

    :goto_e
    invoke-virtual {v2}, Landroid/media/MediaExtractor;->getSampleTime()J

    move-result-wide v25

    if-ne v5, v4, :cond_1d

    move-wide/from16 v20, v25

    goto :goto_f

    :cond_1d
    move-wide/from16 v18, v25

    :goto_f
    new-instance v3, Landroid/media/MediaCodec$BufferInfo;

    invoke-direct {v3}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    const/4 v5, 0x0

    iput v5, v3, Landroid/media/MediaCodec$BufferInfo;->offset:I

    iput v6, v3, Landroid/media/MediaCodec$BufferInfo;->size:I

    add-long v5, v10, v25

    iput-wide v5, v3, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    invoke-virtual {v2}, Landroid/media/MediaExtractor;->getSampleFlags()I

    move-result v5

    const/4 v6, 0x1

    and-int/2addr v5, v6

    if-eqz v5, :cond_1e

    iput v6, v3, Landroid/media/MediaCodec$BufferInfo;->flags:I

    :cond_1e
    iget-object v5, v1, Lcom/moba/unityplugin/images2mp4/VideoComposer;->mReadBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v5

    if-eqz v5, :cond_1f

    const/4 v5, 0x4

    new-array v5, v5, [Ljava/lang/Object;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/4 v7, 0x0

    aput-object v6, v5, v7

    iget v6, v3, Landroid/media/MediaCodec$BufferInfo;->size:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/4 v7, 0x1

    aput-object v6, v5, v7

    move-object v6, v8

    iget-wide v7, v3, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    const/4 v8, 0x2

    aput-object v7, v5, v8

    iget v7, v3, Landroid/media/MediaCodec$BufferInfo;->flags:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/4 v8, 0x3

    aput-object v7, v5, v8

    const-string/jumbo v7, "write sample track: %d, size: %d, pts: %d flag: %d"

    invoke-static {v7, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v9, v5}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_10

    :cond_1f
    move-object v6, v8

    :goto_10
    iget-object v5, v1, Lcom/moba/unityplugin/images2mp4/VideoComposer;->mMuxer:Landroid/media/MediaMuxer;

    iget-object v7, v1, Lcom/moba/unityplugin/images2mp4/VideoComposer;->mReadBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v5, v0, v7, v3}, Landroid/media/MediaMuxer;->writeSampleData(ILjava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V

    invoke-virtual {v2}, Landroid/media/MediaExtractor;->advance()Z

    move-object v8, v6

    move/from16 v5, v16

    move-object/from16 v6, v22

    move-object/from16 v7, v23

    move/from16 v3, v24

    goto/16 :goto_c

    :catchall_6
    move-exception v0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_20

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "join, MediaMuxer Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_20
    const/4 v3, 0x0

    return v3
.end method
