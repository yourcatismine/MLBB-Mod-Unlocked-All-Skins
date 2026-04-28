.class public Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;
.super Ljava/lang/Object;
.source "MPEG4DecodingContext.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;
    }
.end annotation


# static fields
.field public static final B_VOP:I = 0x2

.field private static final GRPOFVOP_START_CODE:I = 0x1b3

.field public static final I_VOP:I = 0x0

.field public static final N_VOP:I = 0x4

.field public static final P_VOP:I = 0x1

.field private static final SPRITE_GMC:I = 0x2

.field private static final SPRITE_STATIC:I = 0x1

.field public static final S_VOP:I = 0x3

.field private static final USERDATA_START_CODE:I = 0x1b2

.field private static final VIDOBJLAY_AR_EXTPAR:I = 0xf

.field private static final VIDOBJLAY_SHAPE_BINARY:I = 0x1

.field private static final VIDOBJLAY_SHAPE_BINARY_ONLY:I = 0x2

.field private static final VIDOBJLAY_SHAPE_GRAYSCALE:I = 0x3

.field private static final VIDOBJLAY_SHAPE_RECTANGULAR:I = 0x0

.field private static final VIDOBJLAY_START_CODE:I = 0x120

.field private static final VIDOBJLAY_START_CODE_MASK:I = 0xf

.field private static final VIDOBJ_START_CODE:I = 0x100

.field private static final VIDOBJ_START_CODE_MASK:I = 0x1f

.field private static final VISOBJSEQ_START_CODE:I = 0x1b0

.field private static final VISOBJSEQ_STOP_CODE:I = 0x1b1

.field private static final VISOBJ_START_CODE:I = 0x1b5

.field private static final VISOBJ_TYPE_VIDEO:I = 0x1

.field private static final VLC_CODE:I = 0x0

.field private static final VLC_LEN:I = 0x1

.field private static final VOP_START_CODE:I = 0x1b6


# instance fields
.field public alternateVerticalScan:Z

.field public bframeTs:I

.field public bsVersion:I

.field public cartoonMode:Z

.field public codingType:I

.field complexityEstimationDisable:Z

.field estimation:Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;

.field public fcodeBackward:I

.field public fcodeForward:I

.field public gmcWarps:[[I

.field public height:I

.field public horiz_mc_ref:I

.field public interMpegQuantMatrix:[S

.field interlacing:Z

.field public intraDCThreshold:I

.field public intraMpegQuantMatrix:[S

.field public lastNonBTime:I

.field public lastTimeBase:I

.field public mbHeight:I

.field public mbWidth:I

.field public newPredEnable:Z

.field private packedMode:Z

.field public pframeTs:I

.field public quant:I

.field public quantBits:I

.field public quantType:Z

.field public quarterPel:Z

.field public reducedResolutionEnable:Z

.field public rounding:Z

.field scalability:Z

.field public shape:I

.field spriteBrightnessChange:Z

.field public spriteEnable:I

.field public spriteWarpingPoints:I

.field public time:I

.field public timeBase:I

.field public timeIncrementBits:I

.field private timeIncrementResolution:I

.field timestampLSB:I

.field timestampMSB:I

.field public topFieldFirst:Z

.field public vert_mc_ref:I

.field volVersionId:I

.field public width:I


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x40

    new-array v1, v0, [S

    iput-object v1, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->intraMpegQuantMatrix:[S

    new-array v0, v0, [S

    iput-object v0, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->interMpegQuantMatrix:[S

    const/4 v0, 0x2

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[I

    iput-object v0, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->gmcWarps:[[I

    new-instance v0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;-><init>(Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$1;)V

    iput-object v0, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->estimation:Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;

    const v0, 0xffff

    iput v0, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->bsVersion:I

    return-void

    nop

    :array_0
    .array-data 4
        0x3
        0x2
    .end array-data
.end method

.method private calcSizes()V
    .locals 1

    iget v0, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->width:I

    add-int/lit8 v0, v0, 0xf

    div-int/lit8 v0, v0, 0x10

    iput v0, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->mbWidth:I

    iget v0, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->height:I

    add-int/lit8 v0, v0, 0xf

    div-int/lit8 v0, v0, 0x10

    iput v0, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->mbHeight:I

    return-void
.end method

.method public static getMatrix(Lorg/jcodec/common/io/BitReader;[S)V
    .locals 6

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    const/16 v3, 0x8

    invoke-virtual {p0, v3}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v3

    sget-object v4, Lorg/jcodec/codecs/mpeg4/MPEG4Consts;->SCAN_TABLES:[[S

    aget-object v4, v4, v0

    add-int/lit8 v5, v2, 0x1

    aget-short v2, v4, v2

    int-to-short v4, v3

    aput-short v4, p1, v2

    const/16 v2, 0x40

    if-eqz v3, :cond_1

    if-lt v5, v2, :cond_0

    goto :goto_1

    :cond_0
    move v1, v3

    move v2, v5

    goto :goto_0

    :cond_1
    :goto_1
    add-int/lit8 v5, v5, -0x1

    :goto_2
    if-ge v5, v2, :cond_2

    sget-object p0, Lorg/jcodec/codecs/mpeg4/MPEG4Consts;->SCAN_TABLES:[[S

    aget-object p0, p0, v0

    add-int/lit8 v3, v5, 0x1

    aget-short p0, p0, v5

    int-to-short v4, v1

    aput-short v4, p1, p0

    move v5, v3

    goto :goto_2

    :cond_2
    return-void
.end method

.method private getSpriteTrajectory(Lorg/jcodec/common/io/BitReader;)I
    .locals 5

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0xc

    if-ge v1, v2, :cond_1

    sget-object v2, Lorg/jcodec/codecs/mpeg4/MPEG4Consts;->SPRITE_TRAJECTORY_LEN:[[I

    aget-object v2, v2, v1

    const/4 v3, 0x1

    aget v2, v2, v3

    invoke-virtual {p1, v2}, Lorg/jcodec/common/io/BitReader;->checkNBit(I)I

    move-result v2

    sget-object v4, Lorg/jcodec/codecs/mpeg4/MPEG4Consts;->SPRITE_TRAJECTORY_LEN:[[I

    aget-object v4, v4, v1

    aget v4, v4, v0

    if-ne v2, v4, :cond_0

    sget-object v0, Lorg/jcodec/codecs/mpeg4/MPEG4Consts;->SPRITE_TRAJECTORY_LEN:[[I

    aget-object v0, v0, v1

    aget v0, v0, v3

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    return v1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, -0x1

    return p1
.end method

.method public static readFromHeaders(Ljava/nio/ByteBuffer;)Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;
    .locals 1

    new-instance v0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;

    invoke-direct {v0}, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;-><init>()V

    invoke-virtual {v0, p0}, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->readHeaders(Ljava/nio/ByteBuffer;)Z

    move-result p0

    if-eqz p0, :cond_0

    return-object v0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private readVolComplexityEstimationHeader(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;)V
    .locals 2

    const/4 v0, 0x2

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v0

    iput v0, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->method:I

    iget v0, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->method:I

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget v0, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->method:I

    if-ne v0, v1, :cond_2

    :cond_0
    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result v0

    iput-boolean v0, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->opaque:Z

    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result v0

    iput-boolean v0, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->transparent:Z

    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result v0

    iput-boolean v0, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->intraCae:Z

    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result v0

    iput-boolean v0, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->interCae:Z

    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result v0

    iput-boolean v0, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->noUpdate:Z

    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result v0

    iput-boolean v0, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->upsampling:Z

    :cond_1
    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result v0

    iput-boolean v0, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->intraBlocks:Z

    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result v0

    iput-boolean v0, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->interBlocks:Z

    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result v0

    iput-boolean v0, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->inter4vBlocks:Z

    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result v0

    iput-boolean v0, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->notCodedBlocks:Z

    :cond_2
    invoke-virtual {p1, v1}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result v0

    iput-boolean v0, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->dctCoefs:Z

    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result v0

    iput-boolean v0, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->dctLines:Z

    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result v0

    iput-boolean v0, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->vlcSymbols:Z

    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result v0

    iput-boolean v0, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->vlcBits:Z

    :cond_3
    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result v0

    if-nez v0, :cond_4

    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result v0

    iput-boolean v0, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->apm:Z

    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result v0

    iput-boolean v0, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->npm:Z

    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result v0

    iput-boolean v0, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->interpolateMcQ:Z

    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result v0

    iput-boolean v0, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->forwBackMcQ:Z

    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result v0

    iput-boolean v0, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->halfpel2:Z

    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result v0

    iput-boolean v0, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->halfpel4:Z

    :cond_4
    invoke-virtual {p1, v1}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    iget v0, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->method:I

    if-ne v0, v1, :cond_5

    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result v0

    if-nez v0, :cond_5

    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result v0

    iput-boolean v0, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->sadct:Z

    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result p1

    iput-boolean p1, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->quarterpel:Z

    :cond_5
    return-void
.end method

.method private readVopComplexityEstimationHeader(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;II)V
    .locals 3

    iget v0, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->method:I

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget v0, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->method:I

    if-ne v0, v1, :cond_46

    :cond_0
    const/16 v0, 0x8

    if-nez p4, :cond_d

    iget-boolean v2, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->opaque:Z

    if-eqz v2, :cond_1

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_1
    iget-boolean v2, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->transparent:Z

    if-eqz v2, :cond_2

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_2
    iget-boolean v2, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->intraCae:Z

    if-eqz v2, :cond_3

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_3
    iget-boolean v2, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->interCae:Z

    if-eqz v2, :cond_4

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_4
    iget-boolean v2, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->noUpdate:Z

    if-eqz v2, :cond_5

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_5
    iget-boolean v2, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->upsampling:Z

    if-eqz v2, :cond_6

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_6
    iget-boolean v2, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->intraBlocks:Z

    if-eqz v2, :cond_7

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_7
    iget-boolean v2, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->notCodedBlocks:Z

    if-eqz v2, :cond_8

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_8
    iget-boolean v2, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->dctCoefs:Z

    if-eqz v2, :cond_9

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_9
    iget-boolean v2, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->dctLines:Z

    if-eqz v2, :cond_a

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_a
    iget-boolean v2, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->vlcSymbols:Z

    if-eqz v2, :cond_b

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_b
    iget-boolean v2, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->vlcBits:Z

    if-eqz v2, :cond_c

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_c
    iget-boolean v2, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->sadct:Z

    if-eqz v2, :cond_d

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_d
    if-ne p4, v1, :cond_22

    iget-boolean v2, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->opaque:Z

    if-eqz v2, :cond_e

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_e
    iget-boolean v2, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->transparent:Z

    if-eqz v2, :cond_f

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_f
    iget-boolean v2, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->intraCae:Z

    if-eqz v2, :cond_10

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_10
    iget-boolean v2, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->interCae:Z

    if-eqz v2, :cond_11

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_11
    iget-boolean v2, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->noUpdate:Z

    if-eqz v2, :cond_12

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_12
    iget-boolean v2, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->upsampling:Z

    if-eqz v2, :cond_13

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_13
    iget-boolean v2, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->intraBlocks:Z

    if-eqz v2, :cond_14

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_14
    iget-boolean v2, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->notCodedBlocks:Z

    if-eqz v2, :cond_15

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_15
    iget-boolean v2, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->dctCoefs:Z

    if-eqz v2, :cond_16

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_16
    iget-boolean v2, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->dctLines:Z

    if-eqz v2, :cond_17

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_17
    iget-boolean v2, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->vlcSymbols:Z

    if-eqz v2, :cond_18

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_18
    iget-boolean v2, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->vlcBits:Z

    if-eqz v2, :cond_19

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_19
    iget-boolean v2, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->interBlocks:Z

    if-eqz v2, :cond_1a

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_1a
    iget-boolean v2, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->inter4vBlocks:Z

    if-eqz v2, :cond_1b

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_1b
    iget-boolean v2, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->apm:Z

    if-eqz v2, :cond_1c

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_1c
    iget-boolean v2, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->npm:Z

    if-eqz v2, :cond_1d

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_1d
    iget-boolean v2, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->forwBackMcQ:Z

    if-eqz v2, :cond_1e

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_1e
    iget-boolean v2, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->halfpel2:Z

    if-eqz v2, :cond_1f

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_1f
    iget-boolean v2, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->halfpel4:Z

    if-eqz v2, :cond_20

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_20
    iget-boolean v2, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->sadct:Z

    if-eqz v2, :cond_21

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_21
    iget-boolean v2, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->quarterpel:Z

    if-eqz v2, :cond_22

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_22
    const/4 v2, 0x2

    if-ne p4, v2, :cond_38

    iget-boolean v2, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->opaque:Z

    if-eqz v2, :cond_23

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_23
    iget-boolean v2, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->transparent:Z

    if-eqz v2, :cond_24

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_24
    iget-boolean v2, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->intraCae:Z

    if-eqz v2, :cond_25

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_25
    iget-boolean v2, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->interCae:Z

    if-eqz v2, :cond_26

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_26
    iget-boolean v2, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->noUpdate:Z

    if-eqz v2, :cond_27

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_27
    iget-boolean v2, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->upsampling:Z

    if-eqz v2, :cond_28

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_28
    iget-boolean v2, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->intraBlocks:Z

    if-eqz v2, :cond_29

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_29
    iget-boolean v2, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->notCodedBlocks:Z

    if-eqz v2, :cond_2a

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_2a
    iget-boolean v2, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->dctCoefs:Z

    if-eqz v2, :cond_2b

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_2b
    iget-boolean v2, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->dctLines:Z

    if-eqz v2, :cond_2c

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_2c
    iget-boolean v2, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->vlcSymbols:Z

    if-eqz v2, :cond_2d

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_2d
    iget-boolean v2, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->vlcBits:Z

    if-eqz v2, :cond_2e

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_2e
    iget-boolean v2, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->interBlocks:Z

    if-eqz v2, :cond_2f

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_2f
    iget-boolean v2, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->inter4vBlocks:Z

    if-eqz v2, :cond_30

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_30
    iget-boolean v2, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->apm:Z

    if-eqz v2, :cond_31

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_31
    iget-boolean v2, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->npm:Z

    if-eqz v2, :cond_32

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_32
    iget-boolean v2, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->forwBackMcQ:Z

    if-eqz v2, :cond_33

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_33
    iget-boolean v2, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->halfpel2:Z

    if-eqz v2, :cond_34

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_34
    iget-boolean v2, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->halfpel4:Z

    if-eqz v2, :cond_35

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_35
    iget-boolean v2, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->interpolateMcQ:Z

    if-eqz v2, :cond_36

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_36
    iget-boolean v2, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->sadct:Z

    if-eqz v2, :cond_37

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_37
    iget-boolean v2, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->quarterpel:Z

    if-eqz v2, :cond_38

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_38
    const/4 v2, 0x3

    if-ne p4, v2, :cond_46

    if-ne p3, v1, :cond_46

    iget-boolean p3, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->intraBlocks:Z

    if-eqz p3, :cond_39

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_39
    iget-boolean p3, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->notCodedBlocks:Z

    if-eqz p3, :cond_3a

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_3a
    iget-boolean p3, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->dctCoefs:Z

    if-eqz p3, :cond_3b

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_3b
    iget-boolean p3, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->dctLines:Z

    if-eqz p3, :cond_3c

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_3c
    iget-boolean p3, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->vlcSymbols:Z

    if-eqz p3, :cond_3d

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_3d
    iget-boolean p3, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->vlcBits:Z

    if-eqz p3, :cond_3e

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_3e
    iget-boolean p3, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->interBlocks:Z

    if-eqz p3, :cond_3f

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_3f
    iget-boolean p3, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->inter4vBlocks:Z

    if-eqz p3, :cond_40

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_40
    iget-boolean p3, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->apm:Z

    if-eqz p3, :cond_41

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_41
    iget-boolean p3, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->npm:Z

    if-eqz p3, :cond_42

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_42
    iget-boolean p3, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->forwBackMcQ:Z

    if-eqz p3, :cond_43

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_43
    iget-boolean p3, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->halfpel2:Z

    if-eqz p3, :cond_44

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_44
    iget-boolean p3, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->halfpel4:Z

    if-eqz p3, :cond_45

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_45
    iget-boolean p2, p2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;->interpolateMcQ:Z

    if-eqz p2, :cond_46

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_46
    return-void
.end method


# virtual methods
.method public getPackedMode()Z
    .locals 1

    iget-boolean v0, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->packedMode:Z

    return v0
.end method

.method public getTimeIncrementBits()I
    .locals 1

    iget v0, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->timeIncrementBits:I

    return v0
.end method

.method public getTimeIncrementResolution()I
    .locals 1

    iget v0, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->timeIncrementResolution:I

    return v0
.end method

.method public readHeaders(Ljava/nio/ByteBuffer;)Z
    .locals 11

    sget-object v0, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    :cond_0
    :goto_0
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    const/4 v1, 0x4

    const/4 v2, 0x0

    if-lt v0, v1, :cond_2c

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    :goto_1
    and-int/lit16 v3, v0, -0x100

    const/16 v4, 0x100

    if-eq v3, v4, :cond_1

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v3

    if-eqz v3, :cond_1

    shl-int/lit8 v0, v0, 0x8

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v3

    and-int/lit16 v3, v3, 0xff

    or-int/2addr v0, v3

    goto :goto_1

    :cond_1
    const/16 v3, 0x1b0

    if-ne v0, v3, :cond_2

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    goto :goto_0

    :cond_2
    const/16 v3, 0x1b1

    if-ne v0, v3, :cond_3

    goto :goto_0

    :cond_3
    const/16 v3, 0x1b5

    const/4 v5, 0x3

    const/16 v6, 0x8

    const/4 v7, 0x1

    if-ne v0, v3, :cond_7

    invoke-static {p1}, Lorg/jcodec/common/io/BitReader;->createBitReader(Ljava/nio/ByteBuffer;)Lorg/jcodec/common/io/BitReader;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-virtual {v0, v1}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    invoke-virtual {v0, v5}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_4
    invoke-virtual {v0, v1}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v1

    if-eq v1, v7, :cond_5

    return v2

    :cond_5
    invoke-virtual {v0}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-virtual {v0, v5}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    invoke-virtual {v0, v7}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    invoke-virtual {v0}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-virtual {v0, v6}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    invoke-virtual {v0, v6}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    invoke-virtual {v0, v6}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_6
    invoke-virtual {v0}, Lorg/jcodec/common/io/BitReader;->terminate()V

    goto :goto_0

    :cond_7
    and-int/lit8 v3, v0, -0x20

    if-ne v3, v4, :cond_8

    goto :goto_0

    :cond_8
    and-int/lit8 v3, v0, -0x10

    const/16 v8, 0x120

    const/4 v9, 0x6

    const/4 v10, 0x5

    if-ne v3, v8, :cond_23

    invoke-static {p1}, Lorg/jcodec/common/io/BitReader;->createBitReader(Ljava/nio/ByteBuffer;)Lorg/jcodec/common/io/BitReader;

    move-result-object v0

    invoke-virtual {v0, v7}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    invoke-virtual {v0, v6}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    invoke-virtual {v0}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result v3

    if-eqz v3, :cond_9

    invoke-virtual {v0, v1}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v3

    iput v3, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->volVersionId:I

    invoke-virtual {v0, v5}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    goto :goto_2

    :cond_9
    iput v7, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->volVersionId:I

    :goto_2
    invoke-virtual {v0, v1}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v3

    const/16 v4, 0xf

    if-ne v3, v4, :cond_a

    invoke-virtual {v0, v6}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    invoke-virtual {v0, v6}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    :cond_a
    invoke-virtual {v0}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result v3

    const/4 v6, 0x2

    if-eqz v3, :cond_b

    invoke-virtual {v0, v6}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    invoke-virtual {v0}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    invoke-virtual {v0}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result v3

    if-eqz v3, :cond_b

    invoke-virtual {v0, v4}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    invoke-virtual {v0, v7}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    invoke-virtual {v0, v4}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    invoke-virtual {v0, v7}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    invoke-virtual {v0, v4}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    invoke-virtual {v0, v7}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    invoke-virtual {v0, v5}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    const/16 v3, 0xb

    invoke-virtual {v0, v3}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    invoke-virtual {v0, v7}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    invoke-virtual {v0, v4}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    invoke-virtual {v0, v7}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_b
    invoke-virtual {v0, v6}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v3

    iput v3, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->shape:I

    if-ne v3, v5, :cond_c

    iget v3, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->volVersionId:I

    if-eq v3, v7, :cond_c

    invoke-virtual {v0, v1}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_c
    invoke-virtual {v0, v7}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    const/16 v3, 0x10

    invoke-virtual {v0, v3}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v3

    iput v3, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->timeIncrementResolution:I

    if-lez v3, :cond_d

    add-int/lit8 v3, v3, -0x1

    invoke-static {v3}, Lorg/jcodec/common/tools/MathUtil;->log2(I)I

    move-result v3

    add-int/2addr v3, v7

    invoke-static {v3, v7}, Ljava/lang/Math;->max(II)I

    move-result v3

    iput v3, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->timeIncrementBits:I

    goto :goto_3

    :cond_d
    iput v7, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->timeIncrementBits:I

    :goto_3
    invoke-virtual {v0, v7}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    invoke-virtual {v0}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result v3

    if-eqz v3, :cond_e

    iget v3, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->timeIncrementBits:I

    invoke-virtual {v0, v3}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_e
    iget v3, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->shape:I

    if-eq v3, v6, :cond_20

    const/16 v4, 0xd

    if-nez v3, :cond_f

    invoke-virtual {v0, v7}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    invoke-virtual {v0, v4}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v3

    iput v3, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->width:I

    invoke-virtual {v0, v7}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    invoke-virtual {v0, v4}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v3

    iput v3, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->height:I

    invoke-virtual {v0, v7}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    invoke-direct {p0}, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->calcSizes()V

    :cond_f
    invoke-virtual {v0}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result v3

    iput-boolean v3, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->interlacing:Z

    invoke-virtual {v0}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    iget v3, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->volVersionId:I

    if-ne v3, v7, :cond_10

    const/4 v3, 0x1

    goto :goto_4

    :cond_10
    const/4 v3, 0x2

    :goto_4
    invoke-virtual {v0, v3}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v3

    iput v3, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->spriteEnable:I

    if-eq v3, v7, :cond_11

    if-ne v3, v6, :cond_13

    :cond_11
    if-eq v3, v6, :cond_12

    invoke-virtual {v0, v4}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    invoke-virtual {v0, v7}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    invoke-virtual {v0, v4}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    invoke-virtual {v0, v7}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    invoke-virtual {v0, v4}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    invoke-virtual {v0, v7}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    invoke-virtual {v0, v4}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    invoke-virtual {v0, v7}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_12
    invoke-virtual {v0, v9}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v3

    iput v3, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->spriteWarpingPoints:I

    invoke-virtual {v0, v6}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    invoke-virtual {v0}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result v3

    iput-boolean v3, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->spriteBrightnessChange:Z

    iget v3, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->spriteEnable:I

    if-eq v3, v6, :cond_13

    invoke-virtual {v0, v7}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    :cond_13
    iget v3, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->volVersionId:I

    if-eq v3, v7, :cond_14

    iget v3, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->shape:I

    if-eqz v3, :cond_14

    invoke-virtual {v0, v7}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_14
    invoke-virtual {v0}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result v3

    if-eqz v3, :cond_15

    invoke-virtual {v0, v1}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v3

    iput v3, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->quantBits:I

    invoke-virtual {v0, v1}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    goto :goto_5

    :cond_15
    iput v10, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->quantBits:I

    :goto_5
    iget v3, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->shape:I

    if-ne v3, v5, :cond_16

    invoke-virtual {v0, v7}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    invoke-virtual {v0, v7}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    invoke-virtual {v0, v7}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_16
    invoke-virtual {v0}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result v3

    iput-boolean v3, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->quantType:Z

    if-eqz v3, :cond_19

    invoke-virtual {v0}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result v3

    if-eqz v3, :cond_17

    iget-object v3, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->intraMpegQuantMatrix:[S

    invoke-static {v0, v3}, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->getMatrix(Lorg/jcodec/common/io/BitReader;[S)V

    goto :goto_6

    :cond_17
    sget-object v3, Lorg/jcodec/codecs/mpeg4/MPEG4Consts;->DEFAULT_INTRA_MATRIX:[S

    iget-object v4, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->intraMpegQuantMatrix:[S

    array-length v8, v4

    invoke-static {v3, v2, v4, v2, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :goto_6
    invoke-virtual {v0}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result v3

    if-eqz v3, :cond_18

    iget-object v3, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->interMpegQuantMatrix:[S

    invoke-static {v0, v3}, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->getMatrix(Lorg/jcodec/common/io/BitReader;[S)V

    goto :goto_7

    :cond_18
    sget-object v3, Lorg/jcodec/codecs/mpeg4/MPEG4Consts;->DEFAULT_INTER_MATRIX:[S

    iget-object v4, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->interMpegQuantMatrix:[S

    array-length v8, v4

    invoke-static {v3, v2, v4, v2, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :goto_7
    iget v3, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->shape:I

    if-ne v3, v5, :cond_19

    return v2

    :cond_19
    iget v3, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->volVersionId:I

    if-eq v3, v7, :cond_1a

    invoke-virtual {v0}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result v3

    iput-boolean v3, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->quarterPel:Z

    goto :goto_8

    :cond_1a
    iput-boolean v2, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->quarterPel:Z

    :goto_8
    invoke-virtual {v0}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result v3

    iput-boolean v3, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->complexityEstimationDisable:Z

    if-nez v3, :cond_1b

    iget-object v3, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->estimation:Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;

    invoke-direct {p0, v0, v3}, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->readVolComplexityEstimationHeader(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;)V

    :cond_1b
    invoke-virtual {v0, v7}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    invoke-virtual {v0}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result v3

    if-eqz v3, :cond_1c

    invoke-virtual {v0, v7}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_1c
    iget v3, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->volVersionId:I

    if-eq v3, v7, :cond_1e

    invoke-virtual {v0}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result v3

    iput-boolean v3, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->newPredEnable:Z

    if-eqz v3, :cond_1d

    invoke-virtual {v0, v6}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    invoke-virtual {v0, v7}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_1d
    invoke-virtual {v0}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result v3

    iput-boolean v3, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->reducedResolutionEnable:Z

    goto :goto_9

    :cond_1e
    iput-boolean v2, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->newPredEnable:Z

    iput-boolean v2, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->reducedResolutionEnable:Z

    :goto_9
    invoke-virtual {v0}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result v3

    iput-boolean v3, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->scalability:Z

    if-eqz v3, :cond_22

    invoke-virtual {v0, v7}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    invoke-virtual {v0, v1}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    invoke-virtual {v0, v7}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    invoke-virtual {v0, v10}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    invoke-virtual {v0, v10}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    invoke-virtual {v0, v10}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    invoke-virtual {v0, v10}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    invoke-virtual {v0, v7}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    iget p1, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->shape:I

    if-ne p1, v7, :cond_1f

    invoke-virtual {v0, v7}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    invoke-virtual {v0, v7}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    invoke-virtual {v0, v10}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    invoke-virtual {v0, v10}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    invoke-virtual {v0, v10}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    invoke-virtual {v0, v10}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_1f
    return v2

    :cond_20
    iget v3, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->volVersionId:I

    if-eq v3, v7, :cond_21

    invoke-virtual {v0}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result v3

    iput-boolean v3, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->scalability:Z

    if-eqz v3, :cond_21

    invoke-virtual {v0, v1}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    invoke-virtual {v0, v10}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    invoke-virtual {v0, v10}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    invoke-virtual {v0, v10}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    invoke-virtual {v0, v10}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    return v2

    :cond_21
    invoke-virtual {v0, v7}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_22
    invoke-virtual {v0}, Lorg/jcodec/common/io/BitReader;->terminate()V

    goto/16 :goto_0

    :cond_23
    const/16 v3, 0x1b3

    if-ne v0, v3, :cond_24

    invoke-static {p1}, Lorg/jcodec/common/io/BitReader;->createBitReader(Ljava/nio/ByteBuffer;)Lorg/jcodec/common/io/BitReader;

    move-result-object v0

    invoke-virtual {v0, v10}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    invoke-virtual {v0, v9}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    invoke-virtual {v0, v7}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    invoke-virtual {v0, v9}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    invoke-virtual {v0, v7}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    invoke-virtual {v0, v7}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    invoke-virtual {v0}, Lorg/jcodec/common/io/BitReader;->terminate()V

    goto/16 :goto_0

    :cond_24
    const/16 v3, 0x1b6

    if-ne v0, v3, :cond_25

    return v7

    :cond_25
    const/16 v3, 0x1b2

    if-ne v0, v3, :cond_2b

    new-array v0, v4, [B

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v3

    aput-byte v3, v0, v2

    const/4 v3, 0x1

    :goto_a
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v4

    aput-byte v4, v0, v3

    if-eqz v4, :cond_26

    add-int/lit8 v3, v3, 0x1

    goto :goto_a

    :cond_26
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v4

    sub-int/2addr v4, v7

    invoke-virtual {p1, v4}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    new-instance v4, Ljava/lang/String;

    invoke-direct {v4, v0, v2, v3}, Ljava/lang/String;-><init>([BII)V

    const-string v3, "XviD"

    invoke-virtual {v4, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_28

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v3

    sub-int/2addr v3, v7

    aget-byte v0, v0, v3

    const/16 v3, 0x43

    if-ne v0, v3, :cond_27

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v7

    invoke-virtual {v4, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->bsVersion:I

    iput-boolean v7, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->cartoonMode:Z

    goto :goto_b

    :cond_27
    invoke-virtual {v4, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->bsVersion:I

    :cond_28
    :goto_b
    const-string v0, "DivX"

    invoke-virtual {v4, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "Build"

    invoke-virtual {v4, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v3, -0x1

    if-ne v0, v3, :cond_29

    const-string v0, "b"

    invoke-virtual {v4, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    :cond_29
    :try_start_0
    invoke-virtual {v4, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v1, v7

    invoke-virtual {v4, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v7

    invoke-virtual {v4, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x70

    if-ne v0, v1, :cond_2a

    const/4 v2, 0x1

    :cond_2a
    iput-boolean v2, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->packedMode:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_0

    :catch_0
    nop

    goto/16 :goto_0

    :cond_2b
    const-string v0, "Unknown"

    invoke-static {v0}, Lorg/jcodec/common/logging/Logger;->debug(Ljava/lang/String;)V

    goto/16 :goto_0

    :cond_2c
    return v2
.end method

.method public readVOPHeader(Lorg/jcodec/common/io/BitReader;)Z
    .locals 9

    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->rounding:Z

    const/4 v1, 0x2

    iput v1, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->quant:I

    invoke-virtual {p1, v1}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v2

    iput v2, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->codingType:I

    :goto_0
    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_0

    iget v2, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->timestampMSB:I

    add-int/2addr v2, v3

    iput v2, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->timestampMSB:I

    goto :goto_0

    :cond_0
    invoke-virtual {p1, v3}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    invoke-virtual {p0}, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->getTimeIncrementBits()I

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {p0}, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->getTimeIncrementBits()I

    move-result v2

    invoke-virtual {p1, v2}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v2

    iput v2, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->timestampLSB:I

    :cond_1
    invoke-virtual {p1, v3}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result v2

    if-nez v2, :cond_2

    return v0

    :cond_2
    iget-boolean v2, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->newPredEnable:Z

    const/4 v4, 0x3

    if-eqz v2, :cond_4

    invoke-virtual {p0}, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->getTimeIncrementBits()I

    move-result v2

    add-int/2addr v2, v4

    const/16 v5, 0xf

    invoke-static {v2, v5}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-virtual {p1, v2}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-virtual {p0}, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->getTimeIncrementBits()I

    move-result v2

    add-int/2addr v2, v4

    invoke-static {v2, v5}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-virtual {p1, v2}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    :cond_3
    invoke-virtual {p1, v3}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_4
    iget v2, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->shape:I

    if-eq v2, v1, :cond_6

    iget v2, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->codingType:I

    if-eq v2, v3, :cond_5

    if-ne v2, v4, :cond_6

    iget v2, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->spriteEnable:I

    if-ne v2, v1, :cond_6

    :cond_5
    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result v2

    iput-boolean v2, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->rounding:Z

    :cond_6
    iget-boolean v2, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->reducedResolutionEnable:Z

    if-eqz v2, :cond_8

    iget v2, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->shape:I

    if-nez v2, :cond_8

    iget v2, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->codingType:I

    if-eq v2, v3, :cond_7

    if-nez v2, :cond_8

    :cond_7
    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    :cond_8
    iget v2, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->shape:I

    if-eqz v2, :cond_b

    iget v2, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->spriteEnable:I

    if-ne v2, v3, :cond_9

    iget v2, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->codingType:I

    if-eqz v2, :cond_a

    :cond_9
    const/16 v2, 0xd

    invoke-virtual {p1, v2}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v5

    iput v5, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->width:I

    invoke-virtual {p1, v3}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    invoke-virtual {p1, v2}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v5

    iput v5, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->height:I

    invoke-virtual {p1, v3}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    invoke-virtual {p1, v2}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v5

    iput v5, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->horiz_mc_ref:I

    invoke-virtual {p1, v3}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    invoke-virtual {p1, v2}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v2

    iput v2, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->vert_mc_ref:I

    invoke-virtual {p1, v3}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    invoke-direct {p0}, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->calcSizes()V

    :cond_a
    invoke-virtual {p1, v3}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result v2

    if-eqz v2, :cond_b

    const/16 v2, 0x8

    invoke-virtual {p1, v2}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_b
    new-instance v2, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;

    const/4 v5, 0x0

    invoke-direct {v2, v5}, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;-><init>(Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$1;)V

    iget v5, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->shape:I

    if-eq v5, v1, :cond_d

    iget-boolean v5, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->complexityEstimationDisable:Z

    if-nez v5, :cond_c

    iget v5, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->spriteEnable:I

    iget v6, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->codingType:I

    invoke-direct {p0, p1, v2, v5, v6}, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->readVopComplexityEstimationHeader(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;II)V

    :cond_c
    sget-object v2, Lorg/jcodec/codecs/mpeg4/MPEG4Consts;->INTRA_DC_THRESHOLD_TABLE:[I

    invoke-virtual {p1, v4}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v5

    aget v2, v2, v5

    iput v2, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->intraDCThreshold:I

    iget-boolean v2, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->interlacing:Z

    if-eqz v2, :cond_d

    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result v2

    iput-boolean v2, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->topFieldFirst:Z

    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result v2

    iput-boolean v2, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->alternateVerticalScan:Z

    :cond_d
    iget v2, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->spriteEnable:I

    if-eq v2, v3, :cond_e

    if-ne v2, v1, :cond_13

    :cond_e
    iget v2, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->codingType:I

    if-ne v2, v4, :cond_13

    const/4 v2, 0x0

    :goto_1
    iget v5, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->spriteWarpingPoints:I

    if-ge v2, v5, :cond_13

    invoke-direct {p0, p1}, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->getSpriteTrajectory(Lorg/jcodec/common/io/BitReader;)I

    move-result v5

    if-lez v5, :cond_f

    invoke-virtual {p1, v5}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v6

    add-int/lit8 v7, v5, -0x1

    shr-int v7, v6, v7

    if-nez v7, :cond_10

    shl-int v5, v3, v5

    sub-int/2addr v5, v3

    xor-int/2addr v5, v6

    neg-int v6, v5

    goto :goto_2

    :cond_f
    const/4 v6, 0x0

    :cond_10
    :goto_2
    invoke-virtual {p1, v3}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    invoke-direct {p0, p1}, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->getSpriteTrajectory(Lorg/jcodec/common/io/BitReader;)I

    move-result v5

    if-lez v5, :cond_11

    invoke-virtual {p1, v5}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v7

    add-int/lit8 v8, v5, -0x1

    shr-int v8, v7, v8

    if-nez v8, :cond_12

    shl-int v5, v3, v5

    sub-int/2addr v5, v3

    xor-int/2addr v5, v7

    neg-int v7, v5

    goto :goto_3

    :cond_11
    const/4 v7, 0x0

    :cond_12
    :goto_3
    invoke-virtual {p1, v3}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    iget-object v5, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->gmcWarps:[[I

    aget-object v5, v5, v2

    aput v6, v5, v0

    aput v7, v5, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_13
    iget v0, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->quantBits:I

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v0

    iput v0, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->quant:I

    if-ge v0, v3, :cond_14

    iput v3, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->quant:I

    :cond_14
    iget v0, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->codingType:I

    if-eqz v0, :cond_15

    invoke-virtual {p1, v4}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v0

    iput v0, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->fcodeForward:I

    :cond_15
    iget v0, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->codingType:I

    if-ne v0, v1, :cond_16

    invoke-virtual {p1, v4}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v0

    iput v0, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->fcodeBackward:I

    :cond_16
    iget-boolean v0, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->scalability:Z

    if-nez v0, :cond_17

    iget v0, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->shape:I

    if-eqz v0, :cond_17

    iget v0, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->codingType:I

    if-eqz v0, :cond_17

    invoke-virtual {p1, v3}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_17
    iget p1, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->codingType:I

    if-eq p1, v1, :cond_18

    iget p1, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->timeBase:I

    iput p1, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->lastTimeBase:I

    iget v0, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->timestampMSB:I

    add-int/2addr p1, v0

    iput p1, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->timeBase:I

    invoke-virtual {p0}, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->getTimeIncrementResolution()I

    move-result v0

    mul-int p1, p1, v0

    iget v0, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->timestampLSB:I

    add-int/2addr p1, v0

    iput p1, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->time:I

    iget v0, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->lastNonBTime:I

    sub-int v0, p1, v0

    iput v0, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->pframeTs:I

    iput p1, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->lastNonBTime:I

    goto :goto_4

    :cond_18
    iget p1, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->lastTimeBase:I

    iget v0, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->timestampMSB:I

    add-int/2addr p1, v0

    invoke-virtual {p0}, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->getTimeIncrementResolution()I

    move-result v0

    mul-int p1, p1, v0

    iget v0, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->timestampLSB:I

    add-int/2addr p1, v0

    iput p1, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->time:I

    iget v0, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->pframeTs:I

    iget v1, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->lastNonBTime:I

    sub-int/2addr v1, p1

    sub-int/2addr v0, v1

    iput v0, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->bframeTs:I

    :goto_4
    return v3
.end method
