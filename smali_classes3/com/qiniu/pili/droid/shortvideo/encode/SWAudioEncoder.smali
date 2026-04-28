.class public Lcom/qiniu/pili/droid/shortvideo/encode/SWAudioEncoder;
.super Lcom/qiniu/pili/droid/shortvideo/encode/f;
.source "SWAudioEncoder.java"


# instance fields
.field private mAudioEncoderId:J

.field private s:Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;


# direct methods
.method public constructor <init>(Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;)V
    .locals 2

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/encode/f;-><init>()V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/SWAudioEncoder;->mAudioEncoderId:J

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/SWAudioEncoder;->s:Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;

    return-void
.end method

.method private a(Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;[B)Landroid/media/MediaFormat;
    .locals 3

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;->getSamplerate()I

    move-result v0

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;->getChannels()I

    move-result v1

    const-string v2, "audio/mp4a-latm"

    invoke-static {v2, v0, v1}, Landroid/media/MediaFormat;->createAudioFormat(Ljava/lang/String;II)Landroid/media/MediaFormat;

    move-result-object v0

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;->getBitrate()I

    move-result p1

    const-string v1, "bitrate"

    invoke-virtual {v0, v1, p1}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    invoke-static {p2}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    const-string p2, "csd-0"

    invoke-virtual {v0, p2, p1}, Landroid/media/MediaFormat;->setByteBuffer(Ljava/lang/String;Ljava/nio/ByteBuffer;)V

    return-object v0
.end method

.method private n()Z
    .locals 3

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/SWAudioEncoder;->s:Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;->getSamplerate()I

    move-result v0

    const/4 v1, 0x1

    invoke-direct {p0, v1, v0}, Lcom/qiniu/pili/droid/shortvideo/encode/SWAudioEncoder;->nativeSetParam(II)Z

    move-result v0

    and-int/2addr v0, v1

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/SWAudioEncoder;->s:Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;->getChannels()I

    move-result v1

    const/4 v2, 0x2

    invoke-direct {p0, v2, v1}, Lcom/qiniu/pili/droid/shortvideo/encode/SWAudioEncoder;->nativeSetParam(II)Z

    move-result v1

    and-int/2addr v0, v1

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/SWAudioEncoder;->s:Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;->getBitrate()I

    move-result v1

    const/4 v2, 0x3

    invoke-direct {p0, v2, v1}, Lcom/qiniu/pili/droid/shortvideo/encode/SWAudioEncoder;->nativeSetParam(II)Z

    move-result v1

    and-int/2addr v0, v1

    return v0
.end method

.method private native nativeClose()Z
.end method

.method private native nativeEncode(Ljava/nio/ByteBuffer;[BIJ)Z
.end method

.method private native nativeInit()Z
.end method

.method private native nativeOpen()Z
.end method

.method private native nativeRelease()Z
.end method

.method private native nativeSetParam(II)Z
.end method

.method private onAudioFrameEncoded(IJ)V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "on frame encoded: size = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " bytes, ts = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "SWAudioEncoder"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/a;->k:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

    if-nez v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Landroid/media/MediaCodec$BufferInfo;

    invoke-direct {v0}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    const/4 v1, 0x0

    iput v1, v0, Landroid/media/MediaCodec$BufferInfo;->offset:I

    iput p1, v0, Landroid/media/MediaCodec$BufferInfo;->size:I

    iput-wide p2, v0, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/a;->k:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

    iget-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/encode/f;->n:Ljava/nio/ByteBuffer;

    invoke-interface {p1, p2, v0}, Lcom/qiniu/pili/droid/shortvideo/encode/a$a;->a(Ljava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V

    invoke-virtual {p0}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->h()V

    return-void
.end method

.method private onESDSEncoded([B)V
    .locals 3

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/SWAudioEncoder;->s:Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;

    invoke-direct {p0, v0, p1}, Lcom/qiniu/pili/droid/shortvideo/encode/SWAudioEncoder;->a(Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;[B)Landroid/media/MediaFormat;

    move-result-object p1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/a;->k:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/encode/a$a;->a(Landroid/media/MediaFormat;)V

    :cond_0
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "create format: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "SWAudioEncoder"

    invoke-virtual {v0, v1, p1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method a(Ljava/nio/ByteBuffer;[BIJ)Z
    .locals 0

    invoke-direct/range {p0 .. p5}, Lcom/qiniu/pili/droid/shortvideo/encode/SWAudioEncoder;->nativeEncode(Ljava/nio/ByteBuffer;[BIJ)Z

    move-result p1

    return p1
.end method

.method protected c()Ljava/lang/String;
    .locals 1

    const-string v0, "SWAudioEncoder"

    return-object v0
.end method

.method public f()J
    .locals 2

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method j()Z
    .locals 1

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/encode/SWAudioEncoder;->nativeClose()Z

    move-result v0

    return v0
.end method

.method k()Z
    .locals 1

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/encode/SWAudioEncoder;->nativeInit()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/encode/SWAudioEncoder;->n()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method l()Z
    .locals 1

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/encode/SWAudioEncoder;->nativeOpen()Z

    move-result v0

    return v0
.end method

.method m()Z
    .locals 1

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/encode/SWAudioEncoder;->nativeRelease()Z

    move-result v0

    return v0
.end method
