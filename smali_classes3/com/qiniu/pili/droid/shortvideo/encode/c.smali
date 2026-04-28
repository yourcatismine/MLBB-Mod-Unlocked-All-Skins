.class public Lcom/qiniu/pili/droid/shortvideo/encode/c;
.super Lcom/qiniu/pili/droid/shortvideo/encode/d;
.source "HWAudioEncoder.java"


# instance fields
.field private q:Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;


# direct methods
.method public constructor <init>(Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;)V
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/encode/d;-><init>()V

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/c;->q:Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;

    return-void
.end method


# virtual methods
.method protected c()Ljava/lang/String;
    .locals 1

    const-string v0, "HWAudioEncoder"

    return-object v0
.end method

.method protected j()Landroid/media/MediaFormat;
    .locals 3

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/c;->q:Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;->getSamplerate()I

    move-result v0

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/c;->q:Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;->getChannels()I

    move-result v1

    const-string v2, "audio/mp4a-latm"

    invoke-static {v2, v0, v1}, Landroid/media/MediaFormat;->createAudioFormat(Ljava/lang/String;II)Landroid/media/MediaFormat;

    move-result-object v0

    const-string v1, "aac-profile"

    const/4 v2, 0x2

    invoke-virtual {v0, v1, v2}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/c;->q:Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;->getSamplerate()I

    move-result v1

    const-string/jumbo v2, "sample-rate"

    invoke-virtual {v0, v2, v1}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/c;->q:Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;->getChannels()I

    move-result v1

    const-string v2, "channel-count"

    invoke-virtual {v0, v2, v1}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/c;->q:Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;->getBitrate()I

    move-result v1

    const-string v2, "bitrate"

    invoke-virtual {v0, v2, v1}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    const-string v1, "max-input-size"

    const/16 v2, 0x4000

    invoke-virtual {v0, v1, v2}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    return-object v0
.end method

.method protected k()Lcom/qiniu/pili/droid/shortvideo/encode/d$a;
    .locals 1

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/encode/d$a;->b:Lcom/qiniu/pili/droid/shortvideo/encode/d$a;

    return-object v0
.end method

.method protected l()Ljava/lang/String;
    .locals 1

    const-string v0, "audio/mp4a-latm"

    return-object v0
.end method
