.class public Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Muxer;
.super Lcom/qiniu/pili/droid/shortvideo/muxer/c;
.source "FFMP4Muxer.java"


# instance fields
.field private f:J


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/muxer/c;-><init>()V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Muxer;->f:J

    return-void
.end method

.method private native addAudioStream(JIIIII)I
.end method

.method private native addAudioStream2(JJ)I
.end method

.method private native addVideoStream(JIIIIIII)I
.end method

.method private native addVideoStream2(JIIJ)I
.end method

.method private native closeFile(J)I
.end method

.method private native createFile(Ljava/lang/String;)J
.end method

.method private native setESDSHeader(JLjava/nio/ByteBuffer;I)I
.end method

.method private native setSPSPPSHeader(JLjava/nio/ByteBuffer;I)I
.end method

.method private native start(J)I
.end method

.method private native writeAudioFrame(JLjava/nio/ByteBuffer;IJI)I
.end method

.method private native writeAudioFrame2(JLjava/nio/ByteBuffer;IJIII)I
.end method

.method private native writeVideoFrame(JLjava/nio/ByteBuffer;IZJJ)I
.end method

.method private native writeVideoFrame2(JLjava/nio/ByteBuffer;IZJJII)I
.end method


# virtual methods
.method public declared-synchronized a(ILjava/nio/ByteBuffer;IZJJIII)V
    .locals 14

    move-object v13, p0

    move v0, p1

    monitor-enter p0

    :try_start_0
    iget-wide v2, v13, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Muxer;->f:J

    const-wide/16 v4, 0x0

    cmp-long v1, v2, v4

    if-eqz v1, :cond_3

    const-wide/16 v4, -0x1

    cmp-long v1, v2, v4

    if-nez v1, :cond_0

    goto :goto_1

    :cond_0
    iget v1, v13, Lcom/qiniu/pili/droid/shortvideo/muxer/c;->b:I

    if-ne v1, v0, :cond_1

    move-object v1, p0

    move-object/from16 v4, p2

    move/from16 v5, p3

    move/from16 v6, p4

    move-wide/from16 v7, p5

    move-wide/from16 v9, p7

    move/from16 v11, p10

    move/from16 v12, p11

    invoke-direct/range {v1 .. v12}, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Muxer;->writeVideoFrame2(JLjava/nio/ByteBuffer;IZJJII)I

    goto :goto_0

    :cond_1
    iget v1, v13, Lcom/qiniu/pili/droid/shortvideo/muxer/c;->c:I

    if-ne v1, v0, :cond_2

    move-object v1, p0

    move-object/from16 v4, p2

    move/from16 v5, p3

    move-wide/from16 v6, p5

    move/from16 v8, p9

    move/from16 v9, p10

    move/from16 v10, p11

    invoke-direct/range {v1 .. v10}, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Muxer;->writeAudioFrame2(JLjava/nio/ByteBuffer;IJIII)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_2
    :goto_0
    monitor-exit p0

    return-void

    :cond_3
    :goto_1
    :try_start_1
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->o:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "FFMP4Muxer"

    const-string/jumbo v2, "write failed, mMediaMuxer == null or trackIndex < 0 !"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized a(ILjava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V
    .locals 11

    monitor-enter p0

    :try_start_0
    iget-wide v1, p0, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Muxer;->f:J

    const-wide/16 v3, 0x0

    cmp-long v0, v1, v3

    if-eqz v0, :cond_4

    const-wide/16 v3, -0x1

    cmp-long v0, v1, v3

    if-nez v0, :cond_0

    goto :goto_2

    :cond_0
    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/muxer/c;->b:I

    if-ne v0, p1, :cond_2

    iget p1, p3, Landroid/media/MediaCodec$BufferInfo;->flags:I

    const/4 v0, 0x1

    and-int/2addr p1, v0

    if-eqz p1, :cond_1

    const/4 v6, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    const/4 v6, 0x0

    :goto_0
    iget-wide v2, p0, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Muxer;->f:J

    iget v5, p3, Landroid/media/MediaCodec$BufferInfo;->size:I

    iget-wide v9, p3, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    move-object v1, p0

    move-object v4, p2

    move-wide v7, v9

    invoke-direct/range {v1 .. v10}, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Muxer;->writeVideoFrame(JLjava/nio/ByteBuffer;IZJJ)I

    goto :goto_1

    :cond_2
    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/muxer/c;->c:I

    if-ne v0, p1, :cond_3

    iget v4, p3, Landroid/media/MediaCodec$BufferInfo;->size:I

    iget-wide v5, p3, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    const/16 v7, 0x480

    move-object v0, p0

    move-object v3, p2

    invoke-direct/range {v0 .. v7}, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Muxer;->writeAudioFrame(JLjava/nio/ByteBuffer;IJI)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_3
    :goto_1
    monitor-exit p0

    return-void

    :cond_4
    :goto_2
    :try_start_1
    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->o:Lcom/qiniu/droid/shortvideo/u/e;

    const-string p2, "FFMP4Muxer"

    const-string/jumbo p3, "write failed, mMediaMuxer == null or trackIndex < 0 !"

    invoke-virtual {p1, p2, p3}, Lcom/qiniu/droid/shortvideo/u/e;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized a(Ljava/lang/String;Landroid/media/MediaFormat;Landroid/media/MediaFormat;I)Z
    .locals 23

    move-object/from16 v11, p0

    move-object/from16 v0, p1

    move-object/from16 v12, p2

    move-object/from16 v13, p3

    const-string v14, "addTrack audio track: "

    const-string v15, "addTrack video track: "

    const-string/jumbo v10, "video format error : no "

    const-string/jumbo v9, "write audio csd from format: "

    const-string/jumbo v8, "write video csd from format: "

    const-string v7, "audio format : "

    const-string/jumbo v1, "video format : "

    const-string v2, "delete existed file: "

    monitor-enter p0

    :try_start_0
    sget-object v3, Lcom/qiniu/droid/shortvideo/u/e;->o:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v4, "FFMP4Muxer"

    const-string/jumbo v5, "start +"

    invoke-virtual {v3, v4, v5}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    sget-object v3, Lcom/qiniu/droid/shortvideo/u/e;->o:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v4, "FFMP4Muxer"

    invoke-virtual {v3, v4, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :cond_0
    const/16 v16, 0x0

    :try_start_1
    iput-object v0, v11, Lcom/qiniu/pili/droid/shortvideo/muxer/c;->a:Ljava/lang/String;

    invoke-direct/range {p0 .. p1}, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Muxer;->createFile(Ljava/lang/String;)J

    move-result-wide v2

    iput-wide v2, v11, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Muxer;->f:J

    const-wide/16 v4, -0x1

    cmp-long v0, v2, v4

    if-nez v0, :cond_1

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->o:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "FFMP4Muxer"

    const-string v2, "muxer create failed!"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->o:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "FFMP4Muxer"

    const-string/jumbo v2, "start -"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    monitor-exit p0

    return v16

    :cond_1
    if-eqz v12, :cond_6

    :try_start_3
    sget-object v2, Lcom/qiniu/droid/shortvideo/u/e;->o:Lcom/qiniu/droid/shortvideo/u/e;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    const-string v3, "FFMP4Muxer"
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :try_start_5
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v3, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v1, "width"

    invoke-virtual {v12, v1}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v4

    const-string v1, "height"

    invoke-virtual {v12, v1}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v5

    const-string v1, "bitrate"

    invoke-virtual {v12, v1}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v1, "bitrate"

    invoke-virtual {v12, v1}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v1

    move v6, v1

    goto :goto_0

    :cond_2
    const v1, 0xfa000

    const v6, 0xfa000

    :goto_0
    const-string v1, "i-frame-interval"

    invoke-virtual {v12, v1}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    const-string v1, "i-frame-interval"

    invoke-virtual {v12, v1}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v1

    goto :goto_1

    :cond_3
    const/4 v1, 0x1

    :goto_1
    const-string v2, "frame-rate"

    invoke-virtual {v12, v2}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4

    const-string v2, "frame-rate"

    invoke-virtual {v12, v2}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v2

    move/from16 v17, v2

    goto :goto_2

    :cond_4
    const/16 v2, 0x1e

    const/16 v17, 0x1e

    :goto_2
    mul-int v18, v1, v17

    const/16 v19, 0x0

    iget-wide v2, v11, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Muxer;->f:J

    move-object/from16 v1, p0

    move-object v0, v7

    move/from16 v7, v18

    move-object/from16 v20, v8

    move/from16 v8, v17

    move-object/from16 v21, v9

    move/from16 v9, v19

    move-object/from16 v22, v10

    move/from16 v10, p4

    invoke-direct/range {v1 .. v10}, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Muxer;->addVideoStream(JIIIIIII)I

    move-result v1

    iput v1, v11, Lcom/qiniu/pili/droid/shortvideo/muxer/c;->b:I

    if-gez v1, :cond_5

    const/4 v1, 0x0

    goto :goto_3

    :cond_5
    const/4 v1, 0x1

    :goto_3
    sget-object v2, Lcom/qiniu/droid/shortvideo/u/e;->o:Lcom/qiniu/droid/shortvideo/u/e;
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :try_start_6
    const-string v3, "FFMP4Muxer"
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    :try_start_7
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v5, v11, Lcom/qiniu/pili/droid/shortvideo/muxer/c;->b:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    move v9, v1

    goto :goto_4

    :cond_6
    move-object v0, v7

    move-object/from16 v20, v8

    move-object/from16 v21, v9

    move-object/from16 v22, v10

    const/4 v9, 0x1

    :goto_4
    if-eqz v13, :cond_c

    sget-object v1, Lcom/qiniu/droid/shortvideo/u/e;->o:Lcom/qiniu/droid/shortvideo/u/e;
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_0
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    :try_start_8
    const-string v2, "FFMP4Muxer"
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    :try_start_9
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v0, "sample-rate"

    invoke-virtual {v13, v0}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    const-string/jumbo v0, "sample-rate"

    invoke-virtual {v13, v0}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v0

    move v4, v0

    goto :goto_5

    :cond_7
    const v0, 0xac44

    const v4, 0xac44

    :goto_5
    const-string v0, "channel-count"

    invoke-virtual {v13, v0}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8

    const-string v0, "channel-count"

    invoke-virtual {v13, v0}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v0
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_0
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    move v5, v0

    goto :goto_6

    :cond_8
    const/4 v5, 0x1

    :goto_6
    :try_start_a
    const-string v0, "bit-width"
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    :try_start_b
    invoke-virtual {v13, v0}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_9

    invoke-virtual {v13, v0}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v0

    move v6, v0

    goto :goto_7

    :cond_9
    const/16 v0, 0x10

    const/16 v6, 0x10

    :goto_7
    const-string v0, "bitrate"

    invoke-virtual {v13, v0}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a

    const-string v0, "bitrate"

    invoke-virtual {v13, v0}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v0

    if-lez v0, :cond_a

    move v7, v0

    goto :goto_8

    :cond_a
    const v0, 0xfa00

    const v7, 0xfa00

    :goto_8
    const/4 v8, 0x0

    iget-wide v2, v11, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Muxer;->f:J

    move-object/from16 v1, p0

    invoke-direct/range {v1 .. v8}, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Muxer;->addAudioStream(JIIIII)I

    move-result v0

    iput v0, v11, Lcom/qiniu/pili/droid/shortvideo/muxer/c;->c:I

    if-gez v0, :cond_b

    const/4 v9, 0x0

    :cond_b
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->o:Lcom/qiniu/droid/shortvideo/u/e;
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_0
    .catchall {:try_start_b .. :try_end_b} :catchall_0

    :try_start_c
    const-string v1, "FFMP4Muxer"
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_1

    :try_start_d
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, v11, Lcom/qiniu/pili/droid/shortvideo/muxer/c;->c:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_c
    if-eqz v9, :cond_11

    iget-wide v0, v11, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Muxer;->f:J

    invoke-direct {v11, v0, v1}, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Muxer;->start(J)I

    if-eqz v12, :cond_10

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->o:Lcom/qiniu/droid/shortvideo/u/e;
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_0
    .catchall {:try_start_d .. :try_end_d} :catchall_0

    :try_start_e
    const-string v1, "FFMP4Muxer"
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_1

    :try_start_f
    new-instance v2, Ljava/lang/StringBuilder;

    move-object/from16 v3, v20

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "csd-0"

    invoke-virtual {v12, v0}, Landroid/media/MediaFormat;->getByteBuffer(Ljava/lang/String;)Ljava/nio/ByteBuffer;

    move-result-object v0

    const-string v1, "csd-1"

    invoke-virtual {v12, v1}, Landroid/media/MediaFormat;->getByteBuffer(Ljava/lang/String;)Ljava/nio/ByteBuffer;

    move-result-object v1

    if-eqz v0, :cond_e

    if-nez v1, :cond_d

    goto :goto_9

    :cond_d
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v2

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v3

    add-int/2addr v2, v3

    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    invoke-virtual {v2, v1}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    iget-wide v0, v11, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Muxer;->f:J

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v3

    invoke-direct {v11, v0, v1, v2, v3}, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Muxer;->setSPSPPSHeader(JLjava/nio/ByteBuffer;I)I

    goto :goto_b

    :cond_e
    :goto_9
    sget-object v1, Lcom/qiniu/droid/shortvideo/u/e;->o:Lcom/qiniu/droid/shortvideo/u/e;
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_0
    .catchall {:try_start_f .. :try_end_f} :catchall_0

    :try_start_10
    const-string v2, "FFMP4Muxer"

    if-nez v0, :cond_f

    const-string v0, "csd-0"

    goto :goto_a

    :cond_f
    const-string v0, "csd-1"
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_1

    :goto_a
    move-object/from16 v3, v22

    :try_start_11
    invoke-virtual {v3, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_11} :catch_0
    .catchall {:try_start_11 .. :try_end_11} :catchall_0

    :try_start_12
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->o:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "FFMP4Muxer"

    const-string/jumbo v2, "start -"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_1

    monitor-exit p0

    return v16

    :cond_10
    :goto_b
    if-eqz v13, :cond_11

    :try_start_13
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->o:Lcom/qiniu/droid/shortvideo/u/e;
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_13} :catch_0
    .catchall {:try_start_13 .. :try_end_13} :catchall_0

    :try_start_14
    const-string v1, "FFMP4Muxer"
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_1

    :try_start_15
    new-instance v2, Ljava/lang/StringBuilder;

    move-object/from16 v3, v21

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "csd-0"

    invoke-virtual {v13, v0}, Landroid/media/MediaFormat;->getByteBuffer(Ljava/lang/String;)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1

    invoke-static {v1}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    iget-wide v2, v11, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Muxer;->f:J

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v0

    invoke-direct {v11, v2, v3, v1, v0}, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Muxer;->setESDSHeader(JLjava/nio/ByteBuffer;I)I
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_15} :catch_0
    .catchall {:try_start_15 .. :try_end_15} :catchall_0

    :cond_11
    :try_start_16
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->o:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "FFMP4Muxer"

    const-string/jumbo v2, "start -"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_1

    monitor-exit p0

    return v9

    :catchall_0
    move-exception v0

    goto :goto_c

    :catch_0
    move-exception v0

    :try_start_17
    sget-object v1, Lcom/qiniu/droid/shortvideo/u/e;->o:Lcom/qiniu/droid/shortvideo/u/e;
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_0

    :try_start_18
    const-string v2, "FFMP4Muxer"
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_1

    :try_start_19
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_0

    :try_start_1a
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->o:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "FFMP4Muxer"

    const-string/jumbo v2, "start -"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_1

    monitor-exit p0

    return v16

    :goto_c
    :try_start_1b
    sget-object v1, Lcom/qiniu/droid/shortvideo/u/e;->o:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v2, "FFMP4Muxer"

    const-string/jumbo v3, "start -"

    invoke-virtual {v1, v2, v3}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    throw v0
    :try_end_1b
    .catchall {:try_start_1b .. :try_end_1b} :catchall_1

    :catchall_1
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized a(Ljava/lang/String;Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Demuxer;)Z
    .locals 10

    const-string v0, "delete existed file: "

    monitor-enter p0

    :try_start_0
    sget-object v1, Lcom/qiniu/droid/shortvideo/u/e;->o:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v2, "FFMP4Muxer"

    const-string/jumbo v3, "start +"

    invoke-virtual {v1, v2, v3}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    sget-object v1, Lcom/qiniu/droid/shortvideo/u/e;->o:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "FFMP4Muxer"

    invoke-virtual {v1, v2, v0}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :cond_0
    const/4 v0, 0x0

    if-nez p2, :cond_1

    :try_start_1
    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->o:Lcom/qiniu/droid/shortvideo/u/e;

    const-string p2, "FFMP4Muxer"

    const-string v1, "muxer create failed, demuxer is null"

    invoke-virtual {p1, p2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->o:Lcom/qiniu/droid/shortvideo/u/e;

    const-string p2, "FFMP4Muxer"

    const-string/jumbo v1, "start -"

    invoke-virtual {p1, p2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    monitor-exit p0

    return v0

    :cond_1
    :try_start_3
    invoke-direct {p0, p1}, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Muxer;->createFile(Ljava/lang/String;)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Muxer;->f:J

    const-wide/16 v3, -0x1

    cmp-long p1, v1, v3

    if-nez p1, :cond_2

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->o:Lcom/qiniu/droid/shortvideo/u/e;

    const-string p2, "FFMP4Muxer"

    const-string v1, "muxer create failed!"

    invoke-virtual {p1, p2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->o:Lcom/qiniu/droid/shortvideo/u/e;

    const-string p2, "FFMP4Muxer"

    const-string/jumbo v1, "start -"

    invoke-virtual {p1, p2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    monitor-exit p0

    return v0

    :cond_2
    :try_start_5
    invoke-virtual {p2}, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Demuxer;->i()I

    move-result p1

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/muxer/c;->b:I

    invoke-virtual {p2}, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Demuxer;->c()I

    move-result p1

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/muxer/c;->c:I

    iget p1, p0, Lcom/qiniu/pili/droid/shortvideo/muxer/c;->b:I

    const/4 v1, -0x1

    const/4 v2, 0x1

    if-ltz p1, :cond_3

    invoke-virtual {p2}, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Demuxer;->g()I

    move-result v6

    invoke-virtual {p2}, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Demuxer;->h()I

    move-result v7

    invoke-virtual {p2}, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Demuxer;->f()J

    move-result-wide v8

    iget-wide v4, p0, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Muxer;->f:J

    move-object v3, p0

    invoke-direct/range {v3 .. v9}, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Muxer;->addVideoStream2(JIIJ)I

    move-result p1

    if-gez p1, :cond_4

    const/4 v2, 0x0

    goto :goto_0

    :cond_3
    const/4 p1, -0x1

    :cond_4
    :goto_0
    iget v3, p0, Lcom/qiniu/pili/droid/shortvideo/muxer/c;->c:I

    if-ltz v3, :cond_5

    invoke-virtual {p2}, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Demuxer;->b()J

    move-result-wide v3

    iget-wide v5, p0, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Muxer;->f:J

    invoke-direct {p0, v5, v6, v3, v4}, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Muxer;->addAudioStream2(JJ)I

    move-result v1

    if-gez v1, :cond_5

    const/4 v2, 0x0

    :cond_5
    if-eqz v2, :cond_7

    iget-wide v3, p0, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Muxer;->f:J

    invoke-direct {p0, v3, v4}, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Muxer;->start(J)I

    const/16 v3, 0x400

    if-ltz p1, :cond_6

    invoke-static {v3}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v4

    invoke-virtual {p2, p1, v4}, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Demuxer;->b(Ljava/nio/ByteBuffer;I)I

    move-result v4

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    iget-wide v5, p0, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Muxer;->f:J

    invoke-direct {p0, v5, v6, p1, v4}, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Muxer;->setSPSPPSHeader(JLjava/nio/ByteBuffer;I)I

    :cond_6
    if-ltz v1, :cond_7

    invoke-static {v3}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v1

    invoke-virtual {p2, p1, v1}, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Demuxer;->a(Ljava/nio/ByteBuffer;I)I

    move-result p2

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    iget-wide v3, p0, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Muxer;->f:J

    invoke-direct {p0, v3, v4, p1, p2}, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Muxer;->setESDSHeader(JLjava/nio/ByteBuffer;I)I
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :cond_7
    :try_start_6
    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->o:Lcom/qiniu/droid/shortvideo/u/e;

    const-string p2, "FFMP4Muxer"

    const-string/jumbo v0, "start -"

    invoke-virtual {p1, p2, v0}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    monitor-exit p0

    return v2

    :catchall_0
    move-exception p1

    goto :goto_1

    :catch_0
    move-exception p1

    :try_start_7
    sget-object p2, Lcom/qiniu/droid/shortvideo/u/e;->o:Lcom/qiniu/droid/shortvideo/u/e;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    :try_start_8
    const-string v1, "FFMP4Muxer"
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    :try_start_9
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, v1, p1}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    :try_start_a
    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->o:Lcom/qiniu/droid/shortvideo/u/e;

    const-string p2, "FFMP4Muxer"

    const-string/jumbo v1, "start -"

    invoke-virtual {p1, p2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    monitor-exit p0

    return v0

    :goto_1
    :try_start_b
    sget-object p2, Lcom/qiniu/droid/shortvideo/u/e;->o:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v0, "FFMP4Muxer"

    const-string/jumbo v1, "start -"

    invoke-virtual {p2, v0, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    throw p1
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_1

    :catchall_1
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized c()Z
    .locals 5

    monitor-enter p0

    :try_start_0
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->o:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "FFMP4Muxer"

    const-string/jumbo v2, "stop +"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Muxer;->f:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_1

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    goto :goto_0

    :cond_0
    invoke-direct {p0, v0, v1}, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Muxer;->closeFile(J)I

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->o:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "FFMP4Muxer"

    const-string/jumbo v2, "stop -"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    const/4 v0, 0x1

    return v0

    :cond_1
    :goto_0
    monitor-exit p0

    const/4 v0, 0x0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
