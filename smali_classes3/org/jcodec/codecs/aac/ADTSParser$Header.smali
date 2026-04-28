.class public Lorg/jcodec/codecs/aac/ADTSParser$Header;
.super Ljava/lang/Object;
.source "ADTSParser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/codecs/aac/ADTSParser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Header"
.end annotation


# instance fields
.field private chanConfig:I

.field private crcAbsent:I

.field private numAACFrames:I

.field private objectType:I

.field private samples:I

.field private samplingIndex:I

.field private size:I


# direct methods
.method public constructor <init>(IIIIII)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lorg/jcodec/codecs/aac/ADTSParser$Header;->objectType:I

    iput p2, p0, Lorg/jcodec/codecs/aac/ADTSParser$Header;->chanConfig:I

    iput p3, p0, Lorg/jcodec/codecs/aac/ADTSParser$Header;->crcAbsent:I

    iput p4, p0, Lorg/jcodec/codecs/aac/ADTSParser$Header;->numAACFrames:I

    iput p5, p0, Lorg/jcodec/codecs/aac/ADTSParser$Header;->samplingIndex:I

    iput p6, p0, Lorg/jcodec/codecs/aac/ADTSParser$Header;->size:I

    return-void
.end method


# virtual methods
.method public getChanConfig()I
    .locals 1

    iget v0, p0, Lorg/jcodec/codecs/aac/ADTSParser$Header;->chanConfig:I

    return v0
.end method

.method public getCrcAbsent()I
    .locals 1

    iget v0, p0, Lorg/jcodec/codecs/aac/ADTSParser$Header;->crcAbsent:I

    return v0
.end method

.method public getNumAACFrames()I
    .locals 1

    iget v0, p0, Lorg/jcodec/codecs/aac/ADTSParser$Header;->numAACFrames:I

    return v0
.end method

.method public getObjectType()I
    .locals 1

    iget v0, p0, Lorg/jcodec/codecs/aac/ADTSParser$Header;->objectType:I

    return v0
.end method

.method public getSampleRate()I
    .locals 2

    sget-object v0, Lorg/jcodec/codecs/aac/AACConts;->AAC_SAMPLE_RATES:[I

    iget v1, p0, Lorg/jcodec/codecs/aac/ADTSParser$Header;->samplingIndex:I

    aget v0, v0, v1

    return v0
.end method

.method public getSamples()I
    .locals 1

    iget v0, p0, Lorg/jcodec/codecs/aac/ADTSParser$Header;->samples:I

    return v0
.end method

.method public getSamplingIndex()I
    .locals 1

    iget v0, p0, Lorg/jcodec/codecs/aac/ADTSParser$Header;->samplingIndex:I

    return v0
.end method

.method public getSize()I
    .locals 1

    iget v0, p0, Lorg/jcodec/codecs/aac/ADTSParser$Header;->size:I

    return v0
.end method
