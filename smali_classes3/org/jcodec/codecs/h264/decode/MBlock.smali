.class public Lorg/jcodec/codecs/h264/decode/MBlock;
.super Ljava/lang/Object;
.source "MBlock.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jcodec/codecs/h264/decode/MBlock$IPCM;,
        Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;,
        Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;,
        Lorg/jcodec/codecs/h264/decode/MBlock$PB16x16;
    }
.end annotation


# instance fields
.field public _cbp:I

.field public ac:[[[I

.field public chromaPredictionMode:I

.field public curMbType:Lorg/jcodec/codecs/h264/io/model/MBType;

.field public dc:[I

.field public dc1:[I

.field public dc2:[I

.field public fieldDecoding:Z

.field public ipcm:Lorg/jcodec/codecs/h264/decode/MBlock$IPCM;

.field public luma16x16Mode:I

.field public lumaModes:[I

.field public mbIdx:I

.field public mbQPDelta:I

.field public mbType:I

.field public nCoeff:[I

.field public partPreds:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

.field public pb168x168:Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;

.field public pb16x16:Lorg/jcodec/codecs/h264/decode/MBlock$PB16x16;

.field public pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

.field public prevMbType:Lorg/jcodec/codecs/h264/io/model/MBType;

.field public skipped:Z

.field public transform8x8Used:Z

.field public x:Lorg/jcodec/codecs/h264/H264Utils$MvList;


# direct methods
.method public constructor <init>(Lorg/jcodec/common/model/ColorSpace;)V
    .locals 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lorg/jcodec/codecs/h264/H264Utils$MvList;

    const/16 v1, 0x10

    invoke-direct {v0, v1}, Lorg/jcodec/codecs/h264/H264Utils$MvList;-><init>(I)V

    iput-object v0, p0, Lorg/jcodec/codecs/h264/decode/MBlock;->x:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    const/4 v0, 0x4

    new-array v0, v0, [Lorg/jcodec/codecs/h264/H264Const$PartPred;

    iput-object v0, p0, Lorg/jcodec/codecs/h264/decode/MBlock;->partPreds:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    new-instance v0, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    invoke-direct {v0}, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;-><init>()V

    iput-object v0, p0, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    new-instance v0, Lorg/jcodec/codecs/h264/decode/MBlock$PB16x16;

    invoke-direct {v0}, Lorg/jcodec/codecs/h264/decode/MBlock$PB16x16;-><init>()V

    iput-object v0, p0, Lorg/jcodec/codecs/h264/decode/MBlock;->pb16x16:Lorg/jcodec/codecs/h264/decode/MBlock$PB16x16;

    new-instance v0, Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;

    invoke-direct {v0}, Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;-><init>()V

    iput-object v0, p0, Lorg/jcodec/codecs/h264/decode/MBlock;->pb168x168:Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;

    new-array v0, v1, [I

    iput-object v0, p0, Lorg/jcodec/codecs/h264/decode/MBlock;->dc:[I

    const/4 v0, 0x3

    new-array v0, v0, [[[I

    const/4 v2, 0x2

    new-array v3, v2, [I

    fill-array-data v3, :array_0

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v4, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [[I

    const/4 v4, 0x0

    aput-object v3, v0, v4

    new-array v3, v2, [I

    fill-array-data v3, :array_1

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v4, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [[I

    const/4 v4, 0x1

    aput-object v3, v0, v4

    new-array v3, v2, [I

    fill-array-data v3, :array_2

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v5, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [[I

    aput-object v3, v0, v2

    iput-object v0, p0, Lorg/jcodec/codecs/h264/decode/MBlock;->ac:[[[I

    new-array v0, v1, [I

    iput-object v0, p0, Lorg/jcodec/codecs/h264/decode/MBlock;->lumaModes:[I

    new-array v0, v1, [I

    iput-object v0, p0, Lorg/jcodec/codecs/h264/decode/MBlock;->nCoeff:[I

    iget-object v0, p1, Lorg/jcodec/common/model/ColorSpace;->compWidth:[I

    aget v0, v0, v4

    shr-int v0, v1, v0

    iget-object v3, p1, Lorg/jcodec/common/model/ColorSpace;->compHeight:[I

    aget v3, v3, v4

    shr-int/2addr v0, v3

    new-array v0, v0, [I

    iput-object v0, p0, Lorg/jcodec/codecs/h264/decode/MBlock;->dc1:[I

    iget-object v0, p1, Lorg/jcodec/common/model/ColorSpace;->compWidth:[I

    aget v0, v0, v2

    shr-int v0, v1, v0

    iget-object v1, p1, Lorg/jcodec/common/model/ColorSpace;->compHeight:[I

    aget v1, v1, v2

    shr-int/2addr v0, v1

    new-array v0, v0, [I

    iput-object v0, p0, Lorg/jcodec/codecs/h264/decode/MBlock;->dc2:[I

    new-instance v0, Lorg/jcodec/codecs/h264/decode/MBlock$IPCM;

    invoke-direct {v0, p1}, Lorg/jcodec/codecs/h264/decode/MBlock$IPCM;-><init>(Lorg/jcodec/common/model/ColorSpace;)V

    iput-object v0, p0, Lorg/jcodec/codecs/h264/decode/MBlock;->ipcm:Lorg/jcodec/codecs/h264/decode/MBlock$IPCM;

    return-void

    nop

    :array_0
    .array-data 4
        0x10
        0x40
    .end array-data

    :array_1
    .array-data 4
        0x4
        0x10
    .end array-data

    :array_2
    .array-data 4
        0x4
        0x10
    .end array-data
.end method


# virtual methods
.method public cbp(II)V
    .locals 0

    and-int/lit8 p1, p1, 0xf

    shl-int/lit8 p2, p2, 0x4

    or-int/2addr p1, p2

    iput p1, p0, Lorg/jcodec/codecs/h264/decode/MBlock;->_cbp:I

    return-void
.end method

.method public cbpChroma()I
    .locals 1

    iget v0, p0, Lorg/jcodec/codecs/h264/decode/MBlock;->_cbp:I

    shr-int/lit8 v0, v0, 0x4

    return v0
.end method

.method public cbpLuma()I
    .locals 1

    iget v0, p0, Lorg/jcodec/codecs/h264/decode/MBlock;->_cbp:I

    and-int/lit8 v0, v0, 0xf

    return v0
.end method

.method public clear()V
    .locals 6

    const/4 v0, 0x0

    iput v0, p0, Lorg/jcodec/codecs/h264/decode/MBlock;->chromaPredictionMode:I

    iput v0, p0, Lorg/jcodec/codecs/h264/decode/MBlock;->mbQPDelta:I

    iget-object v1, p0, Lorg/jcodec/codecs/h264/decode/MBlock;->dc:[I

    invoke-static {v1, v0}, Ljava/util/Arrays;->fill([II)V

    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Lorg/jcodec/codecs/h264/decode/MBlock;->ac:[[[I

    array-length v2, v2

    if-ge v1, v2, :cond_2

    const/4 v2, 0x0

    :goto_1
    iget-object v3, p0, Lorg/jcodec/codecs/h264/decode/MBlock;->ac:[[[I

    aget-object v3, v3, v1

    array-length v3, v3

    if-ge v2, v3, :cond_1

    const/4 v3, 0x0

    :goto_2
    iget-object v4, p0, Lorg/jcodec/codecs/h264/decode/MBlock;->ac:[[[I

    aget-object v4, v4, v1

    aget-object v4, v4, v2

    array-length v5, v4

    if-ge v3, v5, :cond_0

    aput v0, v4, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    iput-boolean v0, p0, Lorg/jcodec/codecs/h264/decode/MBlock;->transform8x8Used:Z

    iget-object v1, p0, Lorg/jcodec/codecs/h264/decode/MBlock;->lumaModes:[I

    invoke-static {v1, v0}, Ljava/util/Arrays;->fill([II)V

    iget-object v1, p0, Lorg/jcodec/codecs/h264/decode/MBlock;->dc1:[I

    invoke-static {v1, v0}, Ljava/util/Arrays;->fill([II)V

    iget-object v1, p0, Lorg/jcodec/codecs/h264/decode/MBlock;->dc2:[I

    invoke-static {v1, v0}, Ljava/util/Arrays;->fill([II)V

    iget-object v1, p0, Lorg/jcodec/codecs/h264/decode/MBlock;->nCoeff:[I

    invoke-static {v1, v0}, Ljava/util/Arrays;->fill([II)V

    iput v0, p0, Lorg/jcodec/codecs/h264/decode/MBlock;->_cbp:I

    iput v0, p0, Lorg/jcodec/codecs/h264/decode/MBlock;->mbType:I

    iget-object v1, p0, Lorg/jcodec/codecs/h264/decode/MBlock;->pb16x16:Lorg/jcodec/codecs/h264/decode/MBlock$PB16x16;

    invoke-virtual {v1}, Lorg/jcodec/codecs/h264/decode/MBlock$PB16x16;->clean()V

    iget-object v1, p0, Lorg/jcodec/codecs/h264/decode/MBlock;->pb168x168:Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;

    invoke-virtual {v1}, Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;->clean()V

    iget-object v1, p0, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    invoke-virtual {v1}, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->clean()V

    iget-object v1, p0, Lorg/jcodec/codecs/h264/decode/MBlock;->curMbType:Lorg/jcodec/codecs/h264/io/model/MBType;

    sget-object v2, Lorg/jcodec/codecs/h264/io/model/MBType;->I_PCM:Lorg/jcodec/codecs/h264/io/model/MBType;

    if-ne v1, v2, :cond_3

    iget-object v1, p0, Lorg/jcodec/codecs/h264/decode/MBlock;->ipcm:Lorg/jcodec/codecs/h264/decode/MBlock$IPCM;

    invoke-virtual {v1}, Lorg/jcodec/codecs/h264/decode/MBlock$IPCM;->clean()V

    :cond_3
    iput v0, p0, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    iput-boolean v0, p0, Lorg/jcodec/codecs/h264/decode/MBlock;->fieldDecoding:Z

    const/4 v1, 0x0

    iput-object v1, p0, Lorg/jcodec/codecs/h264/decode/MBlock;->prevMbType:Lorg/jcodec/codecs/h264/io/model/MBType;

    iput v0, p0, Lorg/jcodec/codecs/h264/decode/MBlock;->luma16x16Mode:I

    iput-boolean v0, p0, Lorg/jcodec/codecs/h264/decode/MBlock;->skipped:Z

    iput-object v1, p0, Lorg/jcodec/codecs/h264/decode/MBlock;->curMbType:Lorg/jcodec/codecs/h264/io/model/MBType;

    iget-object v2, p0, Lorg/jcodec/codecs/h264/decode/MBlock;->x:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    invoke-virtual {v2}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->clear()V

    iget-object v2, p0, Lorg/jcodec/codecs/h264/decode/MBlock;->partPreds:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    const/4 v3, 0x3

    aput-object v1, v2, v3

    const/4 v3, 0x2

    aput-object v1, v2, v3

    const/4 v3, 0x1

    aput-object v1, v2, v3

    aput-object v1, v2, v0

    return-void
.end method
