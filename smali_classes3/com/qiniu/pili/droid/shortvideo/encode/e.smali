.class public Lcom/qiniu/pili/droid/shortvideo/encode/e;
.super Lcom/qiniu/pili/droid/shortvideo/encode/d;
.source "HWVideoEncoder.java"

# interfaces
.implements Lcom/qiniu/pili/droid/shortvideo/encode/a$a;


# instance fields
.field private q:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

.field private r:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;


# direct methods
.method public constructor <init>(Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;)V
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/encode/d;-><init>()V

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/e;->q:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    invoke-super {p0, p0}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->a(Lcom/qiniu/pili/droid/shortvideo/encode/a$a;)V

    return-void
.end method


# virtual methods
.method public a(Landroid/media/MediaFormat;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/e;->r:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/encode/a$a;->a(Landroid/media/MediaFormat;)V

    :cond_0
    return-void
.end method

.method public a(Landroid/view/Surface;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/e;->r:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/encode/a$a;->a(Landroid/view/Surface;)V

    :cond_0
    return-void
.end method

.method public a(Lcom/qiniu/pili/droid/shortvideo/encode/a$a;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/e;->r:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

    return-void
.end method

.method public a(Ljava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/e;->r:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1, p2}, Lcom/qiniu/pili/droid/shortvideo/encode/a$a;->a(Ljava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V

    :cond_0
    return-void
.end method

.method public a(Z)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/e;->r:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/encode/a$a;->a(Z)V

    :cond_0
    return-void
.end method

.method public declared-synchronized a(J)Z
    .locals 5

    const-string v0, "input frame: "

    monitor-enter p0

    :try_start_0
    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/u/l;->a()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/pili/droid/shortvideo/encode/e;->c()Ljava/lang/String;

    move-result-object p2

    const-string/jumbo v0, "stop is marked, not accepting anymore frames."

    invoke-virtual {p1, p2, v0}, Lcom/qiniu/droid/shortvideo/u/e;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v2

    :cond_0
    :try_start_1
    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/d;->l:Landroid/media/MediaCodec;

    if-nez v1, :cond_1

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/pili/droid/shortvideo/encode/e;->c()Ljava/lang/String;

    move-result-object p2

    const-string v0, "encoder is null."

    invoke-virtual {p1, p2, v0}, Lcom/qiniu/droid/shortvideo/u/e;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return v2

    :cond_1
    :try_start_2
    invoke-virtual {p0, p1, p2}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->b(J)J

    move-result-wide p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const-wide/16 v3, 0x0

    cmp-long v1, p1, v3

    if-gez v1, :cond_2

    monitor-exit p0

    return v2

    :cond_2
    :try_start_3
    invoke-virtual {p0}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->g()V

    sget-object v1, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/pili/droid/shortvideo/encode/e;->c()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/a;->h:I

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " timestampNs:"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, v2, p1}, Lcom/qiniu/droid/shortvideo/u/e;->a(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    monitor-exit p0

    const/4 p1, 0x1

    return p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public b(Z)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/e;->r:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/encode/a$a;->b(Z)V

    :cond_0
    return-void
.end method

.method protected c()Ljava/lang/String;
    .locals 1

    const-string v0, "HWVideoEncoder"

    return-object v0
.end method

.method protected j()Landroid/media/MediaFormat;
    .locals 9

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/e;->q:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->getVideoEncodingWidth()I

    move-result v0

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/e;->q:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->getVideoEncodingHeight()I

    move-result v1

    const-string/jumbo v2, "video/avc"

    invoke-static {v2, v0, v1}, Landroid/media/MediaFormat;->createVideoFormat(Ljava/lang/String;II)Landroid/media/MediaFormat;

    move-result-object v0

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/e;->q:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->getIFrameInterval()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x3f800000    # 1.0f

    mul-float v1, v1, v2

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/encode/e;->q:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    invoke-virtual {v2}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->getVideoEncodingFps()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    const-string v2, "color-format"

    const v3, 0x7f000789

    invoke-virtual {v0, v2, v3}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/encode/e;->q:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    invoke-virtual {v2}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->getEncodingBitrate()I

    move-result v2

    int-to-double v2, v2

    iget-object v4, p0, Lcom/qiniu/pili/droid/shortvideo/encode/e;->q:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    invoke-virtual {v4}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->IsConstFrameRateEnabled()Z

    move-result v4

    const-wide/high16 v5, 0x3ff0000000000000L    # 1.0

    if-eqz v4, :cond_0

    move-wide v7, v5

    goto :goto_0

    :cond_0
    iget-wide v7, p0, Lcom/qiniu/pili/droid/shortvideo/encode/a;->g:D

    :goto_0
    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v2, v2, v7

    double-to-int v2, v2

    const-string v3, "bitrate"

    invoke-virtual {v0, v3, v2}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/encode/e;->q:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    invoke-virtual {v2}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->getVideoEncodingFps()I

    move-result v2

    int-to-double v2, v2

    iget-object v4, p0, Lcom/qiniu/pili/droid/shortvideo/encode/e;->q:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    invoke-virtual {v4}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->IsConstFrameRateEnabled()Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_1

    :cond_1
    iget-wide v5, p0, Lcom/qiniu/pili/droid/shortvideo/encode/a;->g:D

    :goto_1
    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v2, v2, v5

    double-to-int v2, v2

    const-string v3, "frame-rate"

    invoke-virtual {v0, v3, v2}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    const-string v2, "i-frame-interval"

    invoke-virtual {v0, v2, v1}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/e;->q:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->getProfileMode()Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$ProfileMode;

    move-result-object v1

    invoke-static {v1}, Lcom/qiniu/droid/shortvideo/u/g;->a(Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$ProfileMode;)I

    move-result v1

    const-string v2, "profile"

    invoke-virtual {v0, v2, v1}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    const-string v1, "level"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/e;->q:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->getBitrateMode()Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$BitrateMode;

    move-result-object v1

    sget-object v3, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$BitrateMode;->BITRATE_PRIORITY:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$BitrateMode;

    if-ne v1, v3, :cond_2

    const/4 v2, 0x2

    goto :goto_2

    :cond_2
    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/e;->q:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->getBitrateMode()Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$BitrateMode;

    move-result-object v1

    sget-object v3, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$BitrateMode;->CONSTANT_QUALITY_PRIORITY:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$BitrateMode;

    if-ne v1, v3, :cond_3

    const/4 v2, 0x0

    :cond_3
    :goto_2
    const-string v1, "bitrate-mode"

    invoke-virtual {v0, v1, v2}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    return-object v0
.end method

.method protected k()Lcom/qiniu/pili/droid/shortvideo/encode/d$a;
    .locals 1

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/encode/d$a;->a:Lcom/qiniu/pili/droid/shortvideo/encode/d$a;

    return-object v0
.end method

.method protected l()Ljava/lang/String;
    .locals 1

    const-string/jumbo v0, "video/avc"

    return-object v0
.end method
