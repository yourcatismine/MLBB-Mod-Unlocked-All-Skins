.class public Lorg/jcodec/codecs/vpx/vp9/DecodingContext;
.super Ljava/lang/Object;
.source "DecodingContext.java"


# instance fields
.field private allowHighPrecisionMv:I

.field private baseQIdx:I

.field private bitDepth:I

.field private coefProbs:[[[[[[I

.field private colorSpace:I

.field private compFixedRef:I

.field private compModeProb:[I

.field private compRefProb:[I

.field private compVarRef0:I

.field private compVarRef1:I

.field private deltaQUvAc:I

.field private deltaQUvDc:I

.field private deltaQYDc:I

.field private errorResilientMode:I

.field private featureData:[[I

.field private featureEnabled:[[I

.field private frameContextIdx:I

.field private frameHeight:I

.field private frameIsIntra:I

.field private frameParallelDecodingMode:I

.field private frameToShowMapIdx:I

.field private frameType:I

.field private frameWidth:I

.field private interModeProbs:[[I

.field private interpFilterProbs:[[I

.field private interpolationFilter:I

.field private intraOnly:I

.field private isInterProb:[I

.field private loopFilterModeDeltas:[I

.field private loopFilterRefDeltas:[I

.field private lossless:Z

.field private miCols:I

.field private miRows:I

.field private mvBitsProb:[[I

.field private mvClass0BitProb:[I

.field private mvClass0FrProbs:[[[I

.field private mvClass0HpProb:[I

.field private mvClassProbs:[[I

.field private mvFrProbs:[[I

.field private mvHpProb:[I

.field private mvJointProbs:[I

.field private mvSignProb:[I

.field private partitionProbs:[[I

.field private profile:I

.field private refFrameHeight:[I

.field private refFrameIdx:[I

.field private refFrameSignBias:[I

.field private refFrameWidth:[I

.field private referenceMode:I

.field private refreshFrameContext:I

.field private refreshFrameFlags:I

.field private renderHeight:I

.field private renderWidth:I

.field private resetFrameContext:I

.field private sb64Cols:I

.field private sb64Rows:I

.field private segmentationEnabled:I

.field private segmentationPredProb:[I

.field private segmentationTreeProbs:[I

.field private showExistingFrame:I

.field private showFrame:I

.field private singleRefProb:[[I

.field private skipProb:[I

.field private subsamplingX:I

.field private subsamplingY:I

.field private tileColsLog2:I

.field private tileRowsLog2:I

.field private txMode:I

.field private txProbs16x16:[[I

.field private txProbs32x32:[[I

.field private txProbs8x8:[[I

.field private yModeProbs:[[I


# direct methods
.method public constructor <init>()V
    .locals 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x4

    new-array v1, v0, [I

    iput-object v1, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->refFrameWidth:[I

    new-array v1, v0, [I

    iput-object v1, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->refFrameHeight:[I

    const/4 v1, 0x3

    new-array v2, v1, [I

    iput-object v2, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->refFrameIdx:[I

    new-array v2, v1, [I

    iput-object v2, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->refFrameSignBias:[I

    new-array v2, v0, [I

    iput-object v2, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->loopFilterRefDeltas:[I

    const/4 v2, 0x2

    new-array v3, v2, [I

    iput-object v3, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->loopFilterModeDeltas:[I

    const/4 v3, 0x7

    new-array v3, v3, [I

    iput-object v3, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->segmentationTreeProbs:[I

    new-array v3, v1, [I

    iput-object v3, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->segmentationPredProb:[I

    new-array v3, v2, [I

    fill-array-data v3, :array_0

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v4, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [[I

    iput-object v3, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->featureEnabled:[[I

    new-array v3, v2, [I

    fill-array-data v3, :array_1

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v4, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [[I

    iput-object v3, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->featureData:[[I

    new-array v3, v2, [I

    fill-array-data v3, :array_2

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v4, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [[I

    iput-object v3, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->txProbs8x8:[[I

    new-array v3, v2, [I

    fill-array-data v3, :array_3

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v4, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [[I

    iput-object v3, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->txProbs16x16:[[I

    new-array v3, v2, [I

    fill-array-data v3, :array_4

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v4, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [[I

    iput-object v3, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->txProbs32x32:[[I

    new-array v3, v1, [I

    iput-object v3, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->skipProb:[I

    new-array v3, v2, [I

    fill-array-data v3, :array_5

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v4, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [[I

    iput-object v3, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->interModeProbs:[[I

    new-array v3, v2, [I

    fill-array-data v3, :array_6

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v4, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [[I

    iput-object v3, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->interpFilterProbs:[[I

    new-array v0, v0, [I

    iput-object v0, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->isInterProb:[I

    const/4 v0, 0x5

    new-array v3, v0, [I

    iput-object v3, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->compModeProb:[I

    new-array v3, v2, [I

    fill-array-data v3, :array_7

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v4, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [[I

    iput-object v3, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->singleRefProb:[[I

    new-array v0, v0, [I

    iput-object v0, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->compRefProb:[I

    new-array v0, v2, [I

    fill-array-data v0, :array_8

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v3, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[I

    iput-object v0, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->yModeProbs:[[I

    new-array v0, v2, [I

    fill-array-data v0, :array_9

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v3, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[I

    iput-object v0, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->partitionProbs:[[I

    new-array v0, v1, [I

    iput-object v0, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->mvJointProbs:[I

    new-array v0, v2, [I

    iput-object v0, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->mvSignProb:[I

    new-array v0, v2, [I

    fill-array-data v0, :array_a

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v3, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[I

    iput-object v0, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->mvClassProbs:[[I

    new-array v0, v2, [I

    iput-object v0, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->mvClass0BitProb:[I

    new-array v0, v2, [I

    fill-array-data v0, :array_b

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v3, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[I

    iput-object v0, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->mvBitsProb:[[I

    new-array v0, v1, [I

    fill-array-data v0, :array_c

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[[I

    iput-object v0, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->mvClass0FrProbs:[[[I

    new-array v0, v2, [I

    fill-array-data v0, :array_d

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[I

    iput-object v0, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->mvFrProbs:[[I

    new-array v0, v2, [I

    iput-object v0, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->mvClass0HpProb:[I

    new-array v0, v2, [I

    iput-object v0, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->mvHpProb:[I

    return-void

    nop

    :array_0
    .array-data 4
        0x8
        0x4
    .end array-data

    :array_1
    .array-data 4
        0x8
        0x4
    .end array-data

    :array_2
    .array-data 4
        0x2
        0x1
    .end array-data

    :array_3
    .array-data 4
        0x2
        0x2
    .end array-data

    :array_4
    .array-data 4
        0x2
        0x3
    .end array-data

    :array_5
    .array-data 4
        0x7
        0x3
    .end array-data

    :array_6
    .array-data 4
        0x4
        0x2
    .end array-data

    :array_7
    .array-data 4
        0x5
        0x2
    .end array-data

    :array_8
    .array-data 4
        0x4
        0x9
    .end array-data

    :array_9
    .array-data 4
        0x10
        0x3
    .end array-data

    :array_a
    .array-data 4
        0x2
        0xa
    .end array-data

    :array_b
    .array-data 4
        0x2
        0xa
    .end array-data

    :array_c
    .array-data 4
        0x2
        0x2
        0x3
    .end array-data

    :array_d
    .array-data 4
        0x2
        0x3
    .end array-data
.end method

.method public static createFromHeaders(Ljava/nio/ByteBuffer;)Lorg/jcodec/codecs/vpx/vp9/DecodingContext;
    .locals 1

    new-instance v0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;

    invoke-direct {v0}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;-><init>()V

    invoke-direct {v0, p0}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->readHeaders(Ljava/nio/ByteBuffer;)V

    return-object v0
.end method

.method private decodeTermSubexp(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;)I
    .locals 2

    invoke-virtual {p1}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readBitEq()I

    move-result v0

    const/4 v1, 0x4

    if-nez v0, :cond_0

    invoke-virtual {p1, v1}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->decodeInt(I)I

    move-result p1

    return p1

    :cond_0
    invoke-virtual {p1}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readBitEq()I

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p1, v1}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->decodeInt(I)I

    move-result p1

    add-int/lit8 p1, p1, 0x10

    return p1

    :cond_1
    invoke-virtual {p1}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readBitEq()I

    move-result v0

    if-nez v0, :cond_2

    const/4 v0, 0x5

    invoke-virtual {p1, v0}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->decodeInt(I)I

    move-result p1

    add-int/lit8 p1, p1, 0x20

    return p1

    :cond_2
    const/4 v0, 0x7

    invoke-virtual {p1, v0}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->decodeInt(I)I

    move-result v0

    const/16 v1, 0x41

    if-ge v0, v1, :cond_3

    add-int/lit8 v0, v0, 0x40

    return v0

    :cond_3
    invoke-virtual {p1}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readBitEq()I

    move-result p1

    shl-int/lit8 v0, v0, 0x1

    add-int/lit8 v0, v0, -0x1

    add-int/2addr v0, p1

    return v0
.end method

.method private diffUpdateProb(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;I)I
    .locals 2

    const/16 v0, 0xfc

    invoke-virtual {p1, v0}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readBit(I)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    invoke-direct {p0, p1}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->decodeTermSubexp(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;)I

    move-result p1

    invoke-direct {p0, p1, p2}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->invRemapProb(II)I

    move-result p2

    :cond_0
    return p2
.end method

.method private frameReferenceMode(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;)V
    .locals 6

    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x1

    const/4 v3, 0x0

    :cond_0
    :goto_0
    const/4 v4, 0x3

    if-ge v2, v4, :cond_1

    iget-object v4, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->refFrameSignBias:[I

    add-int/lit8 v2, v2, 0x1

    aget v5, v4, v2

    aget v4, v4, v1

    if-eq v5, v4, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_1
    if-ne v3, v1, :cond_4

    invoke-virtual {p1}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readBitEq()I

    move-result v2

    if-nez v2, :cond_2

    iput v0, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->referenceMode:I

    goto :goto_2

    :cond_2
    invoke-virtual {p1}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readBitEq()I

    move-result p1

    if-nez p1, :cond_3

    iput v1, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->referenceMode:I

    goto :goto_1

    :cond_3
    const/4 p1, 0x2

    iput p1, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->referenceMode:I

    :goto_1
    invoke-direct {p0}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->setupCompoundReferenceMode()V

    goto :goto_2

    :cond_4
    iput v0, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->referenceMode:I

    :goto_2
    return-void
.end method

.method private frameReferenceModeProbs(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;)V
    .locals 6

    iget v0, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->referenceMode:I

    const/4 v1, 0x2

    const/4 v2, 0x5

    const/4 v3, 0x0

    if-ne v0, v1, :cond_0

    const/4 v0, 0x0

    :goto_0
    if-ge v0, v2, :cond_0

    iget-object v1, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->compModeProb:[I

    aget v4, v1, v0

    invoke-direct {p0, p1, v4}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->diffUpdateProb(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;I)I

    move-result v4

    aput v4, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    iget v0, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->referenceMode:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v0, 0x0

    :goto_1
    if-ge v0, v2, :cond_1

    iget-object v4, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->singleRefProb:[[I

    aget-object v4, v4, v0

    aget v5, v4, v3

    invoke-direct {p0, p1, v5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->diffUpdateProb(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;I)I

    move-result v5

    aput v5, v4, v3

    iget-object v4, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->singleRefProb:[[I

    aget-object v4, v4, v0

    aget v5, v4, v1

    invoke-direct {p0, p1, v5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->diffUpdateProb(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;I)I

    move-result v5

    aput v5, v4, v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1
    iget v0, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->referenceMode:I

    if-eqz v0, :cond_2

    :goto_2
    if-ge v3, v2, :cond_2

    iget-object v0, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->compRefProb:[I

    aget v1, v0, v3

    invoke-direct {p0, p1, v1}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->diffUpdateProb(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;I)I

    move-result v1

    aput v1, v0, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_2
    return-void
.end method

.method private static frame_sync_code(Lorg/jcodec/common/io/BitReader;)V
    .locals 1

    const/16 v0, 0x18

    invoke-virtual {p0, v0}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    return-void
.end method

.method private invRecenterNonneg(II)I
    .locals 1

    mul-int/lit8 v0, p2, 0x2

    if-le p1, v0, :cond_0

    return p1

    :cond_0
    and-int/lit8 v0, p1, 0x1

    if-eqz v0, :cond_1

    add-int/lit8 p1, p1, 0x1

    shr-int/lit8 p1, p1, 0x1

    sub-int/2addr p2, p1

    return p2

    :cond_1
    shr-int/lit8 p1, p1, 0x1

    add-int/2addr p2, p1

    return p2
.end method

.method private invRemapProb(II)I
    .locals 2

    sget-object v0, Lorg/jcodec/codecs/vpx/vp9/Consts;->INV_REMAP_TABLE:[I

    aget p1, v0, p1

    add-int/lit8 p2, p2, -0x1

    shl-int/lit8 v0, p2, 0x1

    const/16 v1, 0xff

    if-gt v0, v1, :cond_0

    invoke-direct {p0, p1, p2}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->invRecenterNonneg(II)I

    move-result p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_0
    rsub-int p2, p2, 0xfe

    invoke-direct {p0, p1, p2}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->invRecenterNonneg(II)I

    move-result p1

    rsub-int p1, p1, 0xff

    :goto_0
    return p1
.end method

.method private mvProbs(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;)V
    .locals 8

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x3

    if-ge v1, v2, :cond_0

    iget-object v2, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->mvJointProbs:[I

    aget v3, v2, v1

    invoke-direct {p0, p1, v3}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->updateMvProb(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;I)I

    move-result v3

    aput v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_1
    const/4 v3, 0x2

    if-ge v1, v3, :cond_3

    iget-object v3, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->mvSignProb:[I

    aget v4, v3, v1

    invoke-direct {p0, p1, v4}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->updateMvProb(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;I)I

    move-result v4

    aput v4, v3, v1

    const/4 v3, 0x0

    :goto_2
    const/16 v4, 0xa

    if-ge v3, v4, :cond_1

    iget-object v4, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->mvClassProbs:[[I

    aget-object v4, v4, v1

    aget v5, v4, v3

    invoke-direct {p0, p1, v5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->updateMvProb(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;I)I

    move-result v5

    aput v5, v4, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_1
    iget-object v3, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->mvClass0BitProb:[I

    aget v5, v3, v1

    invoke-direct {p0, p1, v5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->updateMvProb(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;I)I

    move-result v5

    aput v5, v3, v1

    const/4 v3, 0x0

    :goto_3
    if-ge v3, v4, :cond_2

    iget-object v5, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->mvBitsProb:[[I

    aget-object v5, v5, v1

    aget v6, v5, v3

    invoke-direct {p0, p1, v6}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->updateMvProb(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;I)I

    move-result v6

    aput v6, v5, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_3
    const/4 v1, 0x0

    :goto_4
    if-ge v1, v3, :cond_7

    const/4 v4, 0x0

    :goto_5
    if-ge v4, v3, :cond_5

    const/4 v5, 0x0

    :goto_6
    if-ge v5, v2, :cond_4

    iget-object v6, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->mvClass0FrProbs:[[[I

    aget-object v6, v6, v1

    aget-object v6, v6, v4

    aget v7, v6, v5

    invoke-direct {p0, p1, v7}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->updateMvProb(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;I)I

    move-result v7

    aput v7, v6, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_6

    :cond_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_5

    :cond_5
    const/4 v4, 0x0

    :goto_7
    if-ge v4, v2, :cond_6

    iget-object v5, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->mvFrProbs:[[I

    aget-object v5, v5, v1

    aget v6, v5, v4

    invoke-direct {p0, p1, v6}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->updateMvProb(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;I)I

    move-result v6

    aput v6, v5, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_7

    :cond_6
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :cond_7
    iget v1, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->allowHighPrecisionMv:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_8

    :goto_8
    if-ge v0, v3, :cond_8

    iget-object v1, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->mvClass0HpProb:[I

    aget v2, v1, v0

    invoke-direct {p0, p1, v2}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->updateMvProb(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;I)I

    move-result v2

    aput v2, v1, v0

    iget-object v1, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->mvHpProb:[I

    aget v2, v1, v0

    invoke-direct {p0, p1, v2}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->updateMvProb(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;I)I

    move-result v2

    aput v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_8

    :cond_8
    return-void
.end method

.method private readCoefProbs(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;)V
    .locals 13

    sget-object v0, Lorg/jcodec/codecs/vpx/vp9/Consts;->tx_mode_to_biggest_tx_size:[I

    iget v1, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->txMode:I

    aget v0, v0, v1

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-gt v2, v0, :cond_6

    invoke-virtual {p1}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readBitEq()I

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_5

    const/4 v3, 0x0

    :goto_1
    const/4 v4, 0x2

    if-ge v3, v4, :cond_5

    const/4 v5, 0x0

    :goto_2
    if-ge v5, v4, :cond_4

    const/4 v6, 0x0

    :goto_3
    const/4 v7, 0x6

    if-ge v6, v7, :cond_3

    const/4 v8, 0x3

    if-nez v6, :cond_0

    const/4 v7, 0x3

    :cond_0
    const/4 v9, 0x0

    :goto_4
    if-ge v9, v7, :cond_2

    const/4 v10, 0x0

    :goto_5
    if-ge v10, v8, :cond_1

    iget-object v11, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->coefProbs:[[[[[[I

    aget-object v11, v11, v2

    aget-object v11, v11, v3

    aget-object v11, v11, v5

    aget-object v11, v11, v6

    aget-object v11, v11, v9

    aget v12, v11, v10

    invoke-direct {p0, p1, v12}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->diffUpdateProb(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;I)I

    move-result v12

    aput v12, v11, v10

    add-int/lit8 v10, v10, 0x1

    goto :goto_5

    :cond_1
    add-int/lit8 v9, v9, 0x1

    goto :goto_4

    :cond_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    :cond_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :cond_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_5
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_6
    return-void
.end method

.method private readColorConfig(Lorg/jcodec/common/io/BitReader;)V
    .locals 4

    iget v0, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->profile:I

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-lt v0, v1, :cond_1

    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v0

    if-ne v0, v2, :cond_0

    const/16 v0, 0xc

    goto :goto_0

    :cond_0
    const/16 v0, 0xa

    :goto_0
    iput v0, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->bitDepth:I

    goto :goto_1

    :cond_1
    const/16 v0, 0x8

    iput v0, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->bitDepth:I

    :goto_1
    const/4 v0, 0x3

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v1

    const/4 v3, 0x7

    if-eq v1, v3, :cond_4

    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    iget v1, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->profile:I

    if-eq v1, v2, :cond_3

    if-ne v1, v0, :cond_2

    goto :goto_2

    :cond_2
    iput v2, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->subsamplingX:I

    iput v2, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->subsamplingY:I

    goto :goto_3

    :cond_3
    :goto_2
    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v0

    iput v0, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->subsamplingX:I

    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v0

    iput v0, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->subsamplingY:I

    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    goto :goto_3

    :cond_4
    iget v1, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->profile:I

    if-eq v1, v2, :cond_5

    if-ne v1, v0, :cond_6

    :cond_5
    const/4 v0, 0x0

    iput v0, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->subsamplingX:I

    iput v0, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->subsamplingY:I

    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    :cond_6
    :goto_3
    return-void
.end method

.method private readCompressedHeader(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;)V
    .locals 6

    sget-object v0, Lorg/jcodec/codecs/vpx/vp9/Consts;->tx_mode_to_biggest_tx_size:[I

    iget v1, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->txMode:I

    aget v0, v0, v1

    const/4 v1, 0x1

    add-int/2addr v0, v1

    const/4 v2, 0x6

    new-array v3, v2, [I

    const/4 v4, 0x5

    const/4 v5, 0x3

    aput v5, v3, v4

    const/4 v4, 0x4

    aput v2, v3, v4

    aput v2, v3, v5

    const/4 v2, 0x2

    aput v2, v3, v2

    aput v2, v3, v1

    const/4 v1, 0x0

    aput v0, v3, v1

    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v0, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[[[[[I

    iput-object v0, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->coefProbs:[[[[[[I

    invoke-direct {p0, p1}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->readTxMode(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;)V

    iget v0, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->txMode:I

    if-ne v0, v4, :cond_0

    invoke-direct {p0, p1}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->readTxModeProbs(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;)V

    :cond_0
    invoke-direct {p0, p1}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->readCoefProbs(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;)V

    invoke-direct {p0, p1}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->readSkipProb(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;)V

    iget v0, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->frameIsIntra:I

    if-nez v0, :cond_2

    invoke-direct {p0, p1}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->readInterModeProbs(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;)V

    iget v0, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->interpolationFilter:I

    if-ne v0, v5, :cond_1

    invoke-direct {p0, p1}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->readInterpFilterProbs(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;)V

    :cond_1
    invoke-direct {p0, p1}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->readIsInterProbs(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;)V

    invoke-direct {p0, p1}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->frameReferenceMode(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;)V

    invoke-direct {p0, p1}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->frameReferenceModeProbs(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;)V

    invoke-direct {p0, p1}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->readYModeProbs(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;)V

    invoke-direct {p0, p1}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->readPartitionProbs(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;)V

    invoke-direct {p0, p1}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->mvProbs(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;)V

    :cond_2
    return-void
.end method

.method private static readDeltaQ(Lorg/jcodec/common/io/BitReader;)I
    .locals 2

    invoke-virtual {p0}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x5

    invoke-virtual {p0, v0}, Lorg/jcodec/common/io/BitReader;->readNBitSigned(I)I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private readFrameSize(Lorg/jcodec/common/io/BitReader;)V
    .locals 2

    const/16 v0, 0x10

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->frameWidth:I

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result p1

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->frameHeight:I

    invoke-virtual {p0}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->computeImageSize()V

    return-void
.end method

.method private readFrameSizeWithRefs(Lorg/jcodec/common/io/BitReader;)V
    .locals 4

    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x3

    if-ge v0, v1, :cond_1

    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_0

    iget-object v2, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->refFrameWidth:[I

    iget-object v3, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->refFrameIdx:[I

    aget v3, v3, v0

    aget v2, v2, v3

    iput v2, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->frameWidth:I

    iget-object v2, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->refFrameHeight:[I

    aget v2, v2, v3

    iput v2, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->frameHeight:I

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    if-ne v0, v1, :cond_2

    invoke-direct {p0, p1}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->readFrameSize(Lorg/jcodec/common/io/BitReader;)V

    goto :goto_2

    :cond_2
    invoke-virtual {p0}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->computeImageSize()V

    :goto_2
    invoke-direct {p0, p1}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->readRenderSize(Lorg/jcodec/common/io/BitReader;)V

    return-void
.end method

.method private readHeaders(Ljava/nio/ByteBuffer;)V
    .locals 8

    invoke-static {p1}, Lorg/jcodec/common/io/BitReader;->createBitReader(Ljava/nio/ByteBuffer;)Lorg/jcodec/common/io/BitReader;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    invoke-virtual {v0}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v2

    invoke-virtual {v0}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v3

    const/4 v4, 0x1

    shl-int/2addr v3, v4

    or-int/2addr v2, v3

    iput v2, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->profile:I

    const/4 v3, 0x3

    if-ne v2, v3, :cond_0

    invoke-virtual {v0}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    :cond_0
    invoke-virtual {v0}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v2

    iput v2, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->showExistingFrame:I

    if-ne v2, v4, :cond_1

    invoke-virtual {v0, v3}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v2

    iput v2, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->frameToShowMapIdx:I

    :cond_1
    invoke-virtual {v0}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v2

    iput v2, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->frameType:I

    invoke-virtual {v0}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v2

    iput v2, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->showFrame:I

    invoke-virtual {v0}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v2

    iput v2, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->errorResilientMode:I

    iget v2, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->frameType:I

    const/4 v5, 0x0

    if-nez v2, :cond_2

    invoke-static {v0}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->frame_sync_code(Lorg/jcodec/common/io/BitReader;)V

    invoke-direct {p0, v0}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->readColorConfig(Lorg/jcodec/common/io/BitReader;)V

    invoke-direct {p0, v0}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->readFrameSize(Lorg/jcodec/common/io/BitReader;)V

    invoke-direct {p0, v0}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->readRenderSize(Lorg/jcodec/common/io/BitReader;)V

    const/16 v2, 0xff

    iput v2, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->refreshFrameFlags:I

    iput v4, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->frameIsIntra:I

    goto :goto_2

    :cond_2
    iput v5, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->intraOnly:I

    iget v2, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->showFrame:I

    if-nez v2, :cond_3

    invoke-virtual {v0}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v2

    iput v2, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->intraOnly:I

    :cond_3
    iput v5, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->resetFrameContext:I

    iget v2, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->errorResilientMode:I

    if-nez v2, :cond_4

    invoke-virtual {v0, v1}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v2

    iput v2, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->resetFrameContext:I

    :cond_4
    iget v2, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->intraOnly:I

    const/16 v6, 0x8

    if-ne v2, v4, :cond_6

    invoke-static {v0}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->frame_sync_code(Lorg/jcodec/common/io/BitReader;)V

    iget v2, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->profile:I

    if-lez v2, :cond_5

    invoke-direct {p0, v0}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->readColorConfig(Lorg/jcodec/common/io/BitReader;)V

    goto :goto_0

    :cond_5
    iput v4, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->colorSpace:I

    iput v4, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->subsamplingX:I

    iput v4, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->subsamplingY:I

    iput v6, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->bitDepth:I

    :goto_0
    invoke-virtual {v0, v6}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v2

    iput v2, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->refreshFrameFlags:I

    invoke-direct {p0, v0}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->readFrameSize(Lorg/jcodec/common/io/BitReader;)V

    invoke-direct {p0, v0}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->readRenderSize(Lorg/jcodec/common/io/BitReader;)V

    goto :goto_2

    :cond_6
    invoke-virtual {v0, v6}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    const/4 v2, 0x0

    :goto_1
    if-ge v2, v3, :cond_7

    iget-object v4, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->refFrameIdx:[I

    invoke-virtual {v0, v3}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v6

    aput v6, v4, v2

    iget-object v4, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->refFrameSignBias:[I

    add-int/lit8 v6, v2, 0x0

    invoke-virtual {v0}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v7

    aput v7, v4, v6

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_7
    invoke-direct {p0, v0}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->readFrameSizeWithRefs(Lorg/jcodec/common/io/BitReader;)V

    invoke-virtual {v0}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v2

    iput v2, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->allowHighPrecisionMv:I

    invoke-direct {p0, v0}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->readInterpolationFilter(Lorg/jcodec/common/io/BitReader;)V

    :goto_2
    iput v5, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->refreshFrameContext:I

    iget v2, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->errorResilientMode:I

    if-nez v2, :cond_8

    invoke-virtual {v0}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v2

    iput v2, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->refreshFrameContext:I

    invoke-virtual {v0}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v2

    iput v2, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->frameParallelDecodingMode:I

    :cond_8
    invoke-virtual {v0, v1}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v1

    iput v1, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->frameContextIdx:I

    invoke-direct {p0, v0}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->readLoopFilterParams(Lorg/jcodec/common/io/BitReader;)V

    invoke-direct {p0, v0}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->readQuantizationParams(Lorg/jcodec/common/io/BitReader;)V

    invoke-direct {p0, v0}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->readSegmentationParams(Lorg/jcodec/common/io/BitReader;)V

    invoke-direct {p0, v0}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->readTileInfo(Lorg/jcodec/common/io/BitReader;)V

    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v1

    invoke-virtual {v0}, Lorg/jcodec/common/io/BitReader;->terminate()V

    invoke-static {p1, v1}, Lorg/jcodec/common/io/NIOUtils;->read(Ljava/nio/ByteBuffer;I)Ljava/nio/ByteBuffer;

    move-result-object p1

    new-instance v0, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;

    invoke-direct {v0, p1, v5}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;-><init>(Ljava/nio/ByteBuffer;I)V

    invoke-direct {p0, v0}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->readCompressedHeader(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;)V

    return-void
.end method

.method private readInterModeProbs(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;)V
    .locals 5

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x7

    if-ge v1, v2, :cond_1

    const/4 v2, 0x0

    :goto_1
    const/4 v3, 0x3

    if-ge v2, v3, :cond_0

    iget-object v3, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->interModeProbs:[[I

    aget-object v3, v3, v1

    aget v4, v3, v2

    invoke-direct {p0, p1, v4}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->diffUpdateProb(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;I)I

    move-result v4

    aput v4, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private readInterpFilterProbs(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;)V
    .locals 5

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x4

    if-ge v1, v2, :cond_1

    const/4 v2, 0x0

    :goto_1
    const/4 v3, 0x2

    if-ge v2, v3, :cond_0

    iget-object v3, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->interpFilterProbs:[[I

    aget-object v3, v3, v1

    aget v4, v3, v2

    invoke-direct {p0, p1, v4}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->diffUpdateProb(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;I)I

    move-result v4

    aput v4, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private readInterpolationFilter(Lorg/jcodec/common/io/BitReader;)V
    .locals 2

    const/4 v0, 0x3

    iput v0, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->interpolationFilter:I

    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lorg/jcodec/codecs/vpx/vp9/Consts;->LITERAL_TO_FILTER_TYPE:[I

    const/4 v1, 0x2

    invoke-virtual {p1, v1}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result p1

    aget p1, v0, p1

    iput p1, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->interpolationFilter:I

    :cond_0
    return-void
.end method

.method private readIsInterProbs(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;)V
    .locals 3

    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x4

    if-ge v0, v1, :cond_0

    iget-object v1, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->isInterProb:[I

    aget v2, v1, v0

    invoke-direct {p0, p1, v2}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->diffUpdateProb(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;I)I

    move-result v2

    aput v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private readLoopFilterParams(Lorg/jcodec/common/io/BitReader;)V
    .locals 6

    const/4 v0, 0x6

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    const/4 v1, 0x3

    invoke-virtual {p1, v1}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_3

    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v1

    if-ne v1, v2, :cond_3

    const/4 v1, 0x0

    const/4 v3, 0x0

    :goto_0
    const/4 v4, 0x4

    if-ge v3, v4, :cond_1

    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v4

    if-ne v4, v2, :cond_0

    iget-object v4, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->loopFilterRefDeltas:[I

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v5

    aput v5, v4, v3

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    const/4 v3, 0x2

    if-ge v1, v3, :cond_3

    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v3

    if-ne v3, v2, :cond_2

    iget-object v3, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->loopFilterModeDeltas:[I

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v4

    aput v4, v3, v1

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_3
    return-void
.end method

.method private readPartitionProbs(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;)V
    .locals 5

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0x10

    if-ge v1, v2, :cond_1

    const/4 v2, 0x0

    :goto_1
    const/4 v3, 0x3

    if-ge v2, v3, :cond_0

    iget-object v3, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->partitionProbs:[[I

    aget-object v3, v3, v1

    aget v4, v3, v2

    invoke-direct {p0, p1, v4}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->diffUpdateProb(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;I)I

    move-result v4

    aput v4, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private static readProb(Lorg/jcodec/common/io/BitReader;)I
    .locals 2

    invoke-virtual {p0}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result p0

    return p0

    :cond_0
    const/16 p0, 0xff

    return p0
.end method

.method private readQuantizationParams(Lorg/jcodec/common/io/BitReader;)V
    .locals 1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v0

    iput v0, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->baseQIdx:I

    invoke-static {p1}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->readDeltaQ(Lorg/jcodec/common/io/BitReader;)I

    move-result v0

    iput v0, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->deltaQYDc:I

    invoke-static {p1}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->readDeltaQ(Lorg/jcodec/common/io/BitReader;)I

    move-result v0

    iput v0, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->deltaQUvDc:I

    invoke-static {p1}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->readDeltaQ(Lorg/jcodec/common/io/BitReader;)I

    move-result p1

    iput p1, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->deltaQUvAc:I

    iget v0, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->baseQIdx:I

    if-nez v0, :cond_0

    iget v0, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->deltaQYDc:I

    if-nez v0, :cond_0

    iget v0, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->deltaQUvDc:I

    if-nez v0, :cond_0

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-boolean p1, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->lossless:Z

    return-void
.end method

.method private readRenderSize(Lorg/jcodec/common/io/BitReader;)V
    .locals 3

    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    const/16 v0, 0x10

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v2

    add-int/2addr v2, v1

    iput v2, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->renderWidth:I

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result p1

    add-int/2addr p1, v1

    iput p1, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->renderHeight:I

    goto :goto_0

    :cond_0
    iget p1, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->frameWidth:I

    iput p1, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->renderWidth:I

    iget p1, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->frameHeight:I

    iput p1, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->renderHeight:I

    :goto_0
    return-void
.end method

.method private readSegmentationParams(Lorg/jcodec/common/io/BitReader;)V
    .locals 6

    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v0

    iput v0, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->segmentationEnabled:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_6

    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v0

    const/4 v2, 0x0

    if-ne v0, v1, :cond_2

    const/4 v0, 0x0

    :goto_0
    const/4 v3, 0x7

    if-ge v0, v3, :cond_0

    iget-object v3, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->segmentationTreeProbs:[I

    invoke-static {p1}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->readProb(Lorg/jcodec/common/io/BitReader;)I

    move-result v4

    aput v4, v3, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v0

    const/4 v3, 0x0

    :goto_1
    const/4 v4, 0x3

    if-ge v3, v4, :cond_2

    iget-object v4, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->segmentationPredProb:[I

    if-ne v0, v1, :cond_1

    invoke-static {p1}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->readProb(Lorg/jcodec/common/io/BitReader;)I

    move-result v5

    goto :goto_2

    :cond_1
    const/16 v5, 0xff

    :goto_2
    aput v5, v4, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_2
    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v0

    if-ne v0, v1, :cond_6

    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    const/4 v0, 0x0

    :goto_3
    const/16 v3, 0x8

    if-ge v0, v3, :cond_6

    const/4 v3, 0x0

    :goto_4
    const/4 v4, 0x4

    if-ge v3, v4, :cond_5

    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v4

    if-ne v4, v1, :cond_4

    iget-object v4, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->featureEnabled:[[I

    aget-object v4, v4, v0

    aput v1, v4, v3

    sget-object v4, Lorg/jcodec/codecs/vpx/vp9/Consts;->SEGMENTATION_FEATURE_BITS:[I

    aget v4, v4, v3

    invoke-virtual {p1, v4}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v4

    sget-object v5, Lorg/jcodec/codecs/vpx/vp9/Consts;->SEGMENTATION_FEATURE_SIGNED:[I

    aget v5, v5, v3

    if-ne v5, v1, :cond_3

    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v5

    if-ne v5, v1, :cond_3

    mul-int/lit8 v4, v4, -0x1

    :cond_3
    iget-object v5, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->featureData:[[I

    aget-object v5, v5, v0

    aput v4, v5, v3

    :cond_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    :cond_5
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    :cond_6
    return-void
.end method

.method private readSkipProb(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;)V
    .locals 3

    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x3

    if-ge v0, v1, :cond_0

    iget-object v1, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->skipProb:[I

    aget v2, v1, v0

    invoke-direct {p0, p1, v2}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->diffUpdateProb(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;I)I

    move-result v2

    aput v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private readTileInfo(Lorg/jcodec/common/io/BitReader;)V
    .locals 3

    invoke-virtual {p0}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->calc_min_log2_tile_cols()I

    move-result v0

    invoke-virtual {p0}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->calc_max_log2_tile_cols()I

    move-result v1

    iput v0, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->tileColsLog2:I

    :goto_0
    iget v0, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->tileColsLog2:I

    const/4 v2, 0x1

    if-ge v0, v1, :cond_0

    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v0

    if-ne v0, v2, :cond_0

    iget v0, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->tileColsLog2:I

    add-int/2addr v0, v2

    iput v0, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->tileColsLog2:I

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v0

    iput v0, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->tileRowsLog2:I

    if-ne v0, v2, :cond_1

    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result p1

    iget v0, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->tileRowsLog2:I

    add-int/2addr v0, p1

    iput v0, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->tileRowsLog2:I

    :cond_1
    return-void
.end method

.method private readTxMode(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;)V
    .locals 2

    iget-boolean v0, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->lossless:Z

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    iput p1, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->txMode:I

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    invoke-virtual {p1, v0}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->decodeInt(I)I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->decodeInt(I)I

    :cond_1
    :goto_0
    return-void
.end method

.method private readTxModeProbs(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;)V
    .locals 6

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x2

    if-ge v1, v2, :cond_0

    iget-object v2, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->txProbs8x8:[[I

    aget-object v2, v2, v1

    aget v3, v2, v0

    invoke-direct {p0, p1, v3}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->diffUpdateProb(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;I)I

    move-result v3

    aput v3, v2, v0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_1
    if-ge v1, v2, :cond_2

    const/4 v3, 0x0

    :goto_2
    if-ge v3, v2, :cond_1

    iget-object v4, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->txProbs16x16:[[I

    aget-object v4, v4, v1

    aget v5, v4, v3

    invoke-direct {p0, p1, v5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->diffUpdateProb(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;I)I

    move-result v5

    aput v5, v4, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    :goto_3
    if-ge v1, v2, :cond_4

    const/4 v3, 0x0

    :goto_4
    const/4 v4, 0x3

    if-ge v3, v4, :cond_3

    iget-object v4, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->txProbs32x32:[[I

    aget-object v4, v4, v1

    aget v5, v4, v3

    invoke-direct {p0, p1, v5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->diffUpdateProb(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;I)I

    move-result v5

    aput v5, v4, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_4
    return-void
.end method

.method private readYModeProbs(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;)V
    .locals 5

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x4

    if-ge v1, v2, :cond_1

    const/4 v2, 0x0

    :goto_1
    const/16 v3, 0x9

    if-ge v2, v3, :cond_0

    iget-object v3, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->yModeProbs:[[I

    aget-object v3, v3, v1

    aget v4, v3, v2

    invoke-direct {p0, p1, v4}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->diffUpdateProb(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;I)I

    move-result v4

    aput v4, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private setupCompoundReferenceMode()V
    .locals 6

    iget-object v0, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->refFrameSignBias:[I

    const/4 v1, 0x0

    aget v2, v0, v1

    const/4 v3, 0x2

    aget v4, v0, v3

    const/4 v5, 0x1

    if-ne v2, v4, :cond_0

    iput v5, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->compFixedRef:I

    iput v1, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->compVarRef0:I

    iput v3, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->compVarRef1:I

    goto :goto_0

    :cond_0
    aget v0, v0, v5

    if-ne v2, v0, :cond_1

    iput v3, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->compFixedRef:I

    iput v1, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->compVarRef0:I

    iput v5, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->compVarRef1:I

    goto :goto_0

    :cond_1
    iput v1, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->compFixedRef:I

    iput v3, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->compVarRef0:I

    iput v5, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->compVarRef1:I

    :goto_0
    return-void
.end method

.method private updateMvProb(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;I)I
    .locals 2

    const/16 v0, 0xfc

    invoke-virtual {p1, v0}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readBit(I)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    const/4 p2, 0x7

    invoke-virtual {p1, p2}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->decodeInt(I)I

    move-result p1

    shl-int/2addr p1, v1

    or-int/lit8 p2, p1, 0x1

    :cond_0
    return p2
.end method


# virtual methods
.method calc_max_log2_tile_cols()I
    .locals 4

    const/4 v0, 0x1

    const/4 v1, 0x1

    :goto_0
    iget v2, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->sb64Cols:I

    shr-int/2addr v2, v1

    const/4 v3, 0x4

    if-lt v2, v3, :cond_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    sub-int/2addr v1, v0

    return v1
.end method

.method calc_min_log2_tile_cols()I
    .locals 3

    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0x40

    shl-int/2addr v1, v0

    iget v2, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->sb64Cols:I

    if-ge v1, v2, :cond_0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return v0
.end method

.method computeImageSize()V
    .locals 2

    iget v0, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->frameWidth:I

    add-int/lit8 v0, v0, 0x7

    shr-int/lit8 v0, v0, 0x3

    iput v0, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->miCols:I

    iget v1, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->frameHeight:I

    add-int/lit8 v1, v1, 0x7

    shr-int/lit8 v1, v1, 0x3

    iput v1, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->miRows:I

    add-int/lit8 v0, v0, 0x7

    shr-int/lit8 v0, v0, 0x3

    iput v0, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->sb64Cols:I

    add-int/lit8 v1, v1, 0x7

    shr-int/lit8 v0, v1, 0x3

    iput v0, p0, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->sb64Rows:I

    return-void
.end method

.method public getAbove4x4MVs()[J
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getAboveCompound()[Z
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getAboveInterpFilters()[I
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getAboveIntraModes()[I
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getAboveLeftMVs()[[J
    .locals 2

    const/4 v0, 0x0

    move-object v1, v0

    check-cast v1, [[J

    return-object v0
.end method

.method public getAboveLumaModes()[I
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getAboveMVs()[[J
    .locals 2

    const/4 v0, 0x0

    move-object v1, v0

    check-cast v1, [[J

    return-object v0
.end method

.method public getAboveNonzeroContext()[[I
    .locals 2

    const/4 v0, 0x0

    move-object v1, v0

    check-cast v1, [[I

    return-object v0
.end method

.method public getAbovePartitionSizes()[I
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getAboveSegIdPredicted()[Z
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getBitDepth()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getCompFixedRef()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getCompVarRef(I)I
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public getInterpFilter()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getLeft4x4MVs()[J
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getLeftCompound()[Z
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getLeftInterpFilters()[I
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getLeftIntraModes()[I
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getLeftLumaModes()[I
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getLeftMVs()[[J
    .locals 2

    const/4 v0, 0x0

    move-object v1, v0

    check-cast v1, [[J

    return-object v0
.end method

.method public getLeftNonzeroContext()[[I
    .locals 2

    const/4 v0, 0x0

    move-object v1, v0

    check-cast v1, [[I

    return-object v0
.end method

.method public getLeftPartitionSizes()[I
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getLeftSegIdPredicted()[Z
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getMiFrameHeight()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getMiFrameWidth()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getPrevFrameMv()[[J
    .locals 2

    const/4 v0, 0x0

    move-object v1, v0

    check-cast v1, [[J

    return-object v0
.end method

.method public getPrevSegmentIds()[[I
    .locals 2

    const/4 v0, 0x0

    move-object v1, v0

    check-cast v1, [[I

    return-object v0
.end method

.method public getRefMode()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getRefs()[[[I
    .locals 2

    const/4 v0, 0x0

    move-object v1, v0

    check-cast v1, [[[I

    return-object v0
.end method

.method public getScan(III)[I
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public getSegmentFeature(II)I
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public getSkippedBlockes()[[Z
    .locals 2

    const/4 v0, 0x0

    move-object v1, v0

    check-cast v1, [[Z

    return-object v0
.end method

.method public getSubX()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getSubY()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getTileHeight()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getTileStart()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getTileWidth()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getTokenCache()[I
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getTxMode()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getTxSizes()[[I
    .locals 2

    const/4 v0, 0x0

    move-object v1, v0

    check-cast v1, [[I

    return-object v0
.end method

.method public getTxType(III)I
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public isAllowHpMv()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public isKeyIntraFrame()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public isSegmentFeatureActive(II)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public isSegmentMapConditionalUpdate()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public isSegmentationEnabled()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public isUpdateSegmentMap()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public isUsePrevFrameMvs()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public refFrameSignBias(I)I
    .locals 0

    const/4 p1, 0x0

    return p1
.end method
