.class public Lcom/qiniu/pili/droid/shortvideo/muxer/b;
.super Ljava/lang/Object;
.source "MP4Muxer.java"


# instance fields
.field private a:Lcom/qiniu/pili/droid/shortvideo/muxer/c;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Muxer;

    invoke-direct {v0}, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Muxer;-><init>()V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/muxer/b;->a:Lcom/qiniu/pili/droid/shortvideo/muxer/c;

    return-void
.end method


# virtual methods
.method public a()I
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/muxer/b;->a:Lcom/qiniu/pili/droid/shortvideo/muxer/c;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/muxer/c;->a()I

    move-result v0

    return v0
.end method

.method public declared-synchronized a(ILjava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/muxer/b;->a:Lcom/qiniu/pili/droid/shortvideo/muxer/c;

    invoke-virtual {v0, p1, p2, p3}, Lcom/qiniu/pili/droid/shortvideo/muxer/c;->a(ILjava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public a(Ljava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V
    .locals 1

    invoke-virtual {p0}, Lcom/qiniu/pili/droid/shortvideo/muxer/b;->a()I

    move-result v0

    invoke-virtual {p0, v0, p1, p2}, Lcom/qiniu/pili/droid/shortvideo/muxer/b;->a(ILjava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V

    return-void
.end method

.method public declared-synchronized a(Ljava/lang/String;Landroid/media/MediaFormat;Landroid/media/MediaFormat;)Z
    .locals 1

    monitor-enter p0

    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/qiniu/pili/droid/shortvideo/muxer/b;->a(Ljava/lang/String;Landroid/media/MediaFormat;Landroid/media/MediaFormat;I)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized a(Ljava/lang/String;Landroid/media/MediaFormat;Landroid/media/MediaFormat;I)Z
    .locals 3

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/muxer/b;->a:Lcom/qiniu/pili/droid/shortvideo/muxer/c;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/qiniu/pili/droid/shortvideo/muxer/c;->a(Ljava/lang/String;Landroid/media/MediaFormat;Landroid/media/MediaFormat;I)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->o:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "MP4Muxer"

    const-string v2, "MP4Muxer start failed, will switch to System Muxer"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->e(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/muxer/b;->a:Lcom/qiniu/pili/droid/shortvideo/muxer/c;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/muxer/c;->c()Z

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/muxer/a;

    invoke-direct {v0}, Lcom/qiniu/pili/droid/shortvideo/muxer/a;-><init>()V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/muxer/b;->a:Lcom/qiniu/pili/droid/shortvideo/muxer/c;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/qiniu/pili/droid/shortvideo/muxer/c;->a(Ljava/lang/String;Landroid/media/MediaFormat;Landroid/media/MediaFormat;I)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return p1

    :cond_0
    monitor-exit p0

    return v0

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public b()I
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/muxer/b;->a:Lcom/qiniu/pili/droid/shortvideo/muxer/c;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/muxer/c;->b()I

    move-result v0

    return v0
.end method

.method public b(Ljava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V
    .locals 1

    invoke-virtual {p0}, Lcom/qiniu/pili/droid/shortvideo/muxer/b;->b()I

    move-result v0

    invoke-virtual {p0, v0, p1, p2}, Lcom/qiniu/pili/droid/shortvideo/muxer/b;->a(ILjava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V

    return-void
.end method

.method public declared-synchronized c()Z
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/muxer/b;->a:Lcom/qiniu/pili/droid/shortvideo/muxer/c;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/muxer/c;->c()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
