.class Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;
.super Ljava/lang/Object;
.source "Mp3Bitstream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/codecs/mpa/Mp3Bitstream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Granule"
.end annotation


# instance fields
.field bigValues:I

.field blockType:I

.field count1tableSelect:I

.field globalGain:I

.field mixedBlockFlag:Z

.field part23Length:I

.field preflag:Z

.field region0Count:I

.field region1Count:I

.field scalefacCompress:I

.field scalefacScale:I

.field subblockGain:[I

.field tableSelect:[I

.field windowSwitchingFlag:Z


# direct methods
.method constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x3

    new-array v1, v0, [I

    iput-object v1, p0, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->tableSelect:[I

    new-array v0, v0, [I

    iput-object v0, p0, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->subblockGain:[I

    return-void
.end method
