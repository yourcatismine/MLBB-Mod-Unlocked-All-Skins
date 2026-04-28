.class public abstract Lcom/qiniu/pili/droid/shortvideo/muxer/c;
.super Ljava/lang/Object;
.source "MP4MuxerCore.java"


# instance fields
.field protected a:Ljava/lang/String;

.field protected b:I

.field protected c:I

.field protected d:J

.field protected e:J


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/muxer/c;->b:I

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/muxer/c;->c:I

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/muxer/c;->d:J

    iput-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/muxer/c;->e:J

    return-void
.end method


# virtual methods
.method public a()I
    .locals 1

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/muxer/c;->c:I

    return v0
.end method

.method public abstract a(ILjava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V
.end method

.method public abstract a(Ljava/lang/String;Landroid/media/MediaFormat;Landroid/media/MediaFormat;I)Z
.end method

.method public b()I
    .locals 1

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/muxer/c;->b:I

    return v0
.end method

.method public abstract c()Z
.end method
