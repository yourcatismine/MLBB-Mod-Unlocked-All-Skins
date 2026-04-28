.class public Lcom/bytedance/bae/ByteAudioStreamFormat;
.super Ljava/lang/Object;
.source "ByteAudioStreamFormat.java"


# instance fields
.field public bitRateBps:I

.field public channelNum:I

.field public codecType:I

.field public frameSizeMs:I

.field public sampleRate:I


# direct methods
.method public constructor <init>(IIII)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x14

    iput v0, p0, Lcom/bytedance/bae/ByteAudioStreamFormat;->frameSizeMs:I

    iput p1, p0, Lcom/bytedance/bae/ByteAudioStreamFormat;->sampleRate:I

    iput p2, p0, Lcom/bytedance/bae/ByteAudioStreamFormat;->channelNum:I

    iput p3, p0, Lcom/bytedance/bae/ByteAudioStreamFormat;->codecType:I

    iput p4, p0, Lcom/bytedance/bae/ByteAudioStreamFormat;->bitRateBps:I

    return-void
.end method

.method private static create(IIII)Lcom/bytedance/bae/ByteAudioStreamFormat;
    .locals 1

    new-instance v0, Lcom/bytedance/bae/ByteAudioStreamFormat;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/bytedance/bae/ByteAudioStreamFormat;-><init>(IIII)V

    return-object v0
.end method


# virtual methods
.method public getBitRateBps()I
    .locals 1

    iget v0, p0, Lcom/bytedance/bae/ByteAudioStreamFormat;->bitRateBps:I

    return v0
.end method

.method public getChannelNum()I
    .locals 1

    iget v0, p0, Lcom/bytedance/bae/ByteAudioStreamFormat;->channelNum:I

    return v0
.end method

.method public getCodecType()I
    .locals 1

    iget v0, p0, Lcom/bytedance/bae/ByteAudioStreamFormat;->codecType:I

    return v0
.end method

.method public getFrameSizeMs()I
    .locals 1

    iget v0, p0, Lcom/bytedance/bae/ByteAudioStreamFormat;->frameSizeMs:I

    return v0
.end method

.method public getSampleRate()I
    .locals 1

    iget v0, p0, Lcom/bytedance/bae/ByteAudioStreamFormat;->sampleRate:I

    return v0
.end method

.method public setBitRateBps(I)V
    .locals 0

    iput p1, p0, Lcom/bytedance/bae/ByteAudioStreamFormat;->bitRateBps:I

    return-void
.end method

.method public setChannelNum(I)V
    .locals 0

    iput p1, p0, Lcom/bytedance/bae/ByteAudioStreamFormat;->channelNum:I

    return-void
.end method

.method public setCodecType(I)V
    .locals 1

    const/16 v0, 0x2710

    if-lt p1, v0, :cond_0

    const/16 v0, 0x2716

    if-gt p1, v0, :cond_0

    iput p1, p0, Lcom/bytedance/bae/ByteAudioStreamFormat;->codecType:I

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    iput p1, p0, Lcom/bytedance/bae/ByteAudioStreamFormat;->codecType:I

    :goto_0
    return-void
.end method

.method public setFrameSizeMs(I)V
    .locals 0

    iput p1, p0, Lcom/bytedance/bae/ByteAudioStreamFormat;->frameSizeMs:I

    return-void
.end method

.method public setSampleRate(I)V
    .locals 0

    iput p1, p0, Lcom/bytedance/bae/ByteAudioStreamFormat;->sampleRate:I

    return-void
.end method
