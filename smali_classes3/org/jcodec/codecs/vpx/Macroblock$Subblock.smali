.class public Lorg/jcodec/codecs/vpx/Macroblock$Subblock;
.super Ljava/lang/Object;
.source "Macroblock.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/codecs/vpx/Macroblock;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Subblock"
.end annotation


# instance fields
.field public _predict:[I

.field private col:I

.field public mode:I

.field private plane:Lorg/jcodec/codecs/vpx/VP8Util$PLANE;

.field public residue:[I

.field private row:I

.field private self:Lorg/jcodec/codecs/vpx/Macroblock;

.field public someValuePresent:Z

.field private tokens:[I

.field public val:[I


# direct methods
.method public constructor <init>(Lorg/jcodec/codecs/vpx/Macroblock;IILorg/jcodec/codecs/vpx/VP8Util$PLANE;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->self:Lorg/jcodec/codecs/vpx/Macroblock;

    iput p2, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->row:I

    iput p3, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->col:I

    iput-object p4, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->plane:Lorg/jcodec/codecs/vpx/VP8Util$PLANE;

    const/16 p1, 0x10

    new-array p1, p1, [I

    iput-object p1, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->tokens:[I

    return-void
.end method

.method private DCTextra(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;[I)I
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    :cond_0
    aget v2, p2, v1

    invoke-virtual {p1, v2}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readBit(I)I

    move-result v2

    add-int/2addr v2, v0

    add-int/2addr v0, v2

    add-int/lit8 v1, v1, 0x1

    aget v2, p2, v1

    if-gtz v2, :cond_0

    return v0
.end method

.method static synthetic access$000(Lorg/jcodec/codecs/vpx/Macroblock$Subblock;)[I
    .locals 0

    iget-object p0, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->tokens:[I

    return-object p0
.end method

.method private decodeToken(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;I)I
    .locals 3

    const/4 v0, 0x5

    if-ne p2, v0, :cond_0

    sget-object v1, Lorg/jcodec/codecs/vpx/VP8Util$SubblockConstants;->Pcat1:[I

    invoke-direct {p0, p1, v1}, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->DCTextra(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;[I)I

    move-result v1

    add-int/2addr v1, v0

    goto :goto_0

    :cond_0
    move v1, p2

    :goto_0
    const/4 v0, 0x6

    const/4 v2, 0x7

    if-ne p2, v0, :cond_1

    sget-object v0, Lorg/jcodec/codecs/vpx/VP8Util$SubblockConstants;->Pcat2:[I

    invoke-direct {p0, p1, v0}, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->DCTextra(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;[I)I

    move-result v0

    add-int/lit8 v1, v0, 0x7

    :cond_1
    const/16 v0, 0xb

    if-ne p2, v2, :cond_2

    sget-object v1, Lorg/jcodec/codecs/vpx/VP8Util$SubblockConstants;->Pcat3:[I

    invoke-direct {p0, p1, v1}, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->DCTextra(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;[I)I

    move-result v1

    add-int/2addr v1, v0

    :cond_2
    const/16 v2, 0x8

    if-ne p2, v2, :cond_3

    sget-object v1, Lorg/jcodec/codecs/vpx/VP8Util$SubblockConstants;->Pcat4:[I

    invoke-direct {p0, p1, v1}, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->DCTextra(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;[I)I

    move-result v1

    add-int/lit8 v1, v1, 0x13

    :cond_3
    const/16 v2, 0x9

    if-ne p2, v2, :cond_4

    sget-object v1, Lorg/jcodec/codecs/vpx/VP8Util$SubblockConstants;->Pcat5:[I

    invoke-direct {p0, p1, v1}, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->DCTextra(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;[I)I

    move-result v1

    add-int/lit8 v1, v1, 0x23

    :cond_4
    const/16 v2, 0xa

    if-ne p2, v2, :cond_5

    sget-object v1, Lorg/jcodec/codecs/vpx/VP8Util$SubblockConstants;->Pcat6:[I

    invoke-direct {p0, p1, v1}, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->DCTextra(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;[I)I

    move-result v1

    add-int/lit8 v1, v1, 0x43

    :cond_5
    if-eqz p2, :cond_6

    if-eq p2, v0, :cond_6

    invoke-virtual {p1}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readBitEq()I

    move-result p1

    if-lez p1, :cond_6

    neg-int v1, v1

    :cond_6
    return v1
.end method

.method private getAboveRightLowestRow([[Lorg/jcodec/codecs/vpx/Macroblock;)[I
    .locals 7

    sget-object v0, Lorg/jcodec/codecs/vpx/VP8Util$PLANE;->Y1:Lorg/jcodec/codecs/vpx/VP8Util$PLANE;

    iget-object v1, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->plane:Lorg/jcodec/codecs/vpx/VP8Util$PLANE;

    invoke-virtual {v0, v1}, Lorg/jcodec/codecs/vpx/VP8Util$PLANE;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    iget v0, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->row:I

    const/16 v1, 0xf

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x3

    if-nez v0, :cond_0

    iget v5, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->col:I

    if-ge v5, v4, :cond_0

    iget-object v0, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->self:Lorg/jcodec/codecs/vpx/Macroblock;

    iget v0, v0, Lorg/jcodec/codecs/vpx/Macroblock;->Rrow:I

    sub-int/2addr v0, v3

    aget-object p1, p1, v0

    iget-object v0, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->self:Lorg/jcodec/codecs/vpx/Macroblock;

    iget v0, v0, Lorg/jcodec/codecs/vpx/Macroblock;->column:I

    aget-object p1, p1, v0

    iget-object p1, p1, Lorg/jcodec/codecs/vpx/Macroblock;->ySubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object p1, p1, v4

    iget v0, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->col:I

    add-int/2addr v0, v3

    aget-object p1, p1, v0

    iget-object p1, p1, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->val:[I

    goto :goto_1

    :cond_0
    if-lez v0, :cond_1

    iget v5, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->col:I

    if-ge v5, v4, :cond_1

    iget-object p1, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->self:Lorg/jcodec/codecs/vpx/Macroblock;

    iget-object p1, p1, Lorg/jcodec/codecs/vpx/Macroblock;->ySubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    iget v0, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->row:I

    sub-int/2addr v0, v3

    aget-object p1, p1, v0

    iget v0, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->col:I

    add-int/2addr v0, v3

    aget-object p1, p1, v0

    iget-object p1, p1, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->val:[I

    goto :goto_1

    :cond_1
    if-nez v0, :cond_5

    iget v0, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->col:I

    if-ne v0, v4, :cond_5

    iget-object v0, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->self:Lorg/jcodec/codecs/vpx/Macroblock;

    iget v0, v0, Lorg/jcodec/codecs/vpx/Macroblock;->Rrow:I

    sub-int/2addr v0, v3

    aget-object v0, p1, v0

    iget-object v5, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->self:Lorg/jcodec/codecs/vpx/Macroblock;

    iget v5, v5, Lorg/jcodec/codecs/vpx/Macroblock;->column:I

    add-int/2addr v5, v3

    aget-object v0, v0, v5

    iget v5, v0, Lorg/jcodec/codecs/vpx/Macroblock;->column:I

    aget-object v6, p1, v2

    array-length v6, v6

    sub-int/2addr v6, v3

    if-ge v5, v6, :cond_2

    iget-object p1, v0, Lorg/jcodec/codecs/vpx/Macroblock;->ySubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object p1, p1, v4

    aget-object p1, p1, v2

    iget-object p1, p1, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->val:[I

    goto :goto_1

    :cond_2
    const/16 v5, 0x10

    new-array v5, v5, [I

    iget v0, v0, Lorg/jcodec/codecs/vpx/Macroblock;->Rrow:I

    if-nez v0, :cond_3

    const/16 p1, 0x7f

    goto :goto_0

    :cond_3
    iget-object v0, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->self:Lorg/jcodec/codecs/vpx/Macroblock;

    iget v0, v0, Lorg/jcodec/codecs/vpx/Macroblock;->Rrow:I

    sub-int/2addr v0, v3

    aget-object p1, p1, v0

    iget-object v0, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->self:Lorg/jcodec/codecs/vpx/Macroblock;

    iget v0, v0, Lorg/jcodec/codecs/vpx/Macroblock;->column:I

    aget-object p1, p1, v0

    iget-object p1, p1, Lorg/jcodec/codecs/vpx/Macroblock;->ySubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object p1, p1, v4

    aget-object p1, p1, v4

    iget-object p1, p1, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->val:[I

    aget p1, p1, v1

    :goto_0
    invoke-static {v5, p1}, Ljava/util/Arrays;->fill([II)V

    move-object p1, v5

    :goto_1
    if-nez p1, :cond_4

    sget-object p1, Lorg/jcodec/codecs/vpx/VP8Util;->PRED_BLOCK_127:[I

    :cond_4
    const/4 v0, 0x4

    new-array v0, v0, [I

    const/16 v5, 0xc

    aget v5, p1, v5

    aput v5, v0, v2

    const/16 v2, 0xd

    aget v2, p1, v2

    aput v2, v0, v3

    const/16 v2, 0xe

    aget v2, p1, v2

    const/4 v3, 0x2

    aput v2, v0, v3

    aget p1, p1, v1

    aput p1, v0, v4

    return-object v0

    :cond_5
    iget-object v0, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->self:Lorg/jcodec/codecs/vpx/Macroblock;

    iget-object v0, v0, Lorg/jcodec/codecs/vpx/Macroblock;->ySubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v0, v0, v2

    aget-object v0, v0, v4

    invoke-direct {v0, p1}, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->getAboveRightLowestRow([[Lorg/jcodec/codecs/vpx/Macroblock;)[I

    move-result-object p1

    return-object p1

    :cond_6
    new-instance p1, Lorg/jcodec/api/NotImplementedException;

    const-string v0, "Decoder.getAboveRight: not implemented for Y2 and chroma planes"

    invoke-direct {p1, v0}, Lorg/jcodec/api/NotImplementedException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public decodeSubBlock(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;[[[[IIIZ)V
    .locals 9

    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->someValuePresent:Z

    const/4 v1, 0x1

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    const/16 v5, 0x10

    const/16 v6, 0xb

    if-eq v2, v6, :cond_7

    add-int v2, v3, p5

    if-ge v2, v5, :cond_7

    aget-object v5, p2, p4

    sget-object v7, Lorg/jcodec/codecs/vpx/VP8Util$SubblockConstants;->vp8CoefBands:[I

    aget v7, v7, v2

    aget-object v5, v5, v7

    aget-object p3, v5, p3

    if-nez v4, :cond_0

    sget-object v4, Lorg/jcodec/codecs/vpx/VP8Util$SubblockConstants;->vp8CoefTree:[I

    invoke-virtual {p1, v4, p3}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readTree([I[I)I

    move-result p3

    goto :goto_1

    :cond_0
    sget-object v4, Lorg/jcodec/codecs/vpx/VP8Util$SubblockConstants;->vp8CoefTree:[I

    invoke-virtual {p1, v4, p3, v1}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readTreeSkip([I[II)I

    move-result p3

    :goto_1
    invoke-direct {p0, p1, p3}, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->decodeToken(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;I)I

    move-result v4

    if-eq v4, v1, :cond_4

    const/4 v5, -0x1

    if-ne v4, v5, :cond_1

    goto :goto_3

    :cond_1
    if-gt v4, v1, :cond_3

    if-ge v4, v5, :cond_2

    goto :goto_2

    :cond_2
    const/4 v5, 0x0

    if-nez v4, :cond_5

    const/4 v7, 0x1

    goto :goto_5

    :cond_3
    :goto_2
    const/4 v5, 0x2

    goto :goto_4

    :cond_4
    :goto_3
    const/4 v5, 0x1

    :cond_5
    :goto_4
    const/4 v7, 0x0

    :goto_5
    if-eq p3, v6, :cond_6

    iget-object v6, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->tokens:[I

    sget-object v8, Lorg/jcodec/codecs/vpx/VP8Util$SubblockConstants;->vp8defaultZigZag1d:[I

    aget v2, v8, v2

    aput v4, v6, v2

    :cond_6
    add-int/lit8 v3, v3, 0x1

    move v2, p3

    move p3, v5

    move v4, v7

    goto :goto_0

    :cond_7
    :goto_6
    if-ge v0, v5, :cond_9

    iget-object p1, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->tokens:[I

    aget p1, p1, v0

    if-eqz p1, :cond_8

    iput-boolean v1, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->someValuePresent:Z

    :cond_8
    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    :cond_9
    return-void
.end method

.method public dequantSubblock(IILjava/lang/Integer;)V
    .locals 4

    const/16 v0, 0x10

    new-array v1, v0, [I

    iget-object v2, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->tokens:[I

    const/4 v3, 0x0

    aget v2, v2, v3

    mul-int v2, v2, p1

    aput v2, v1, v3

    const/4 p1, 0x1

    :goto_0
    if-ge p1, v0, :cond_0

    iget-object v2, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->tokens:[I

    aget v2, v2, p1

    mul-int v2, v2, p2

    aput v2, v1, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_0
    if-eqz p3, :cond_1

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p1

    aput p1, v1, v3

    :cond_1
    invoke-static {v1}, Lorg/jcodec/codecs/vpx/VP8DCT;->decodeDCT([I)[I

    move-result-object p1

    iput-object p1, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->residue:[I

    return-void
.end method

.method public getAbove(Lorg/jcodec/codecs/vpx/VP8Util$PLANE;[[Lorg/jcodec/codecs/vpx/Macroblock;)Lorg/jcodec/codecs/vpx/Macroblock$Subblock;
    .locals 4

    iget v0, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->row:I

    if-lez v0, :cond_2

    sget-object v0, Lorg/jcodec/codecs/vpx/VP8Util$PLANE;->Y1:Lorg/jcodec/codecs/vpx/VP8Util$PLANE;

    iget-object v1, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->plane:Lorg/jcodec/codecs/vpx/VP8Util$PLANE;

    invoke-virtual {v0, v1}, Lorg/jcodec/codecs/vpx/VP8Util$PLANE;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p1, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->self:Lorg/jcodec/codecs/vpx/Macroblock;

    iget-object p1, p1, Lorg/jcodec/codecs/vpx/Macroblock;->ySubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    iget p2, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->row:I

    add-int/lit8 p2, p2, -0x1

    aget-object p1, p1, p2

    iget p2, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->col:I

    aget-object p1, p1, p2

    return-object p1

    :cond_0
    sget-object v0, Lorg/jcodec/codecs/vpx/VP8Util$PLANE;->U:Lorg/jcodec/codecs/vpx/VP8Util$PLANE;

    iget-object v1, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->plane:Lorg/jcodec/codecs/vpx/VP8Util$PLANE;

    invoke-virtual {v0, v1}, Lorg/jcodec/codecs/vpx/VP8Util$PLANE;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object p1, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->self:Lorg/jcodec/codecs/vpx/Macroblock;

    iget-object p1, p1, Lorg/jcodec/codecs/vpx/Macroblock;->uSubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    iget p2, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->row:I

    add-int/lit8 p2, p2, -0x1

    aget-object p1, p1, p2

    iget p2, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->col:I

    aget-object p1, p1, p2

    return-object p1

    :cond_1
    sget-object v0, Lorg/jcodec/codecs/vpx/VP8Util$PLANE;->V:Lorg/jcodec/codecs/vpx/VP8Util$PLANE;

    iget-object v1, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->plane:Lorg/jcodec/codecs/vpx/VP8Util$PLANE;

    invoke-virtual {v0, v1}, Lorg/jcodec/codecs/vpx/VP8Util$PLANE;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object p1, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->self:Lorg/jcodec/codecs/vpx/Macroblock;

    iget-object p1, p1, Lorg/jcodec/codecs/vpx/Macroblock;->vSubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    iget p2, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->row:I

    add-int/lit8 p2, p2, -0x1

    aget-object p1, p1, p2

    iget p2, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->col:I

    aget-object p1, p1, p2

    return-object p1

    :cond_2
    iget v0, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->col:I

    iget-object v1, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->self:Lorg/jcodec/codecs/vpx/Macroblock;

    iget v1, v1, Lorg/jcodec/codecs/vpx/Macroblock;->Rrow:I

    add-int/lit8 v1, v1, -0x1

    aget-object v1, p2, v1

    iget-object v2, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->self:Lorg/jcodec/codecs/vpx/Macroblock;

    iget v2, v2, Lorg/jcodec/codecs/vpx/Macroblock;->column:I

    aget-object v1, v1, v2

    sget-object v2, Lorg/jcodec/codecs/vpx/VP8Util$PLANE;->Y2:Lorg/jcodec/codecs/vpx/VP8Util$PLANE;

    if-ne p1, v2, :cond_3

    :goto_0
    iget v2, v1, Lorg/jcodec/codecs/vpx/Macroblock;->lumaMode:I

    const/4 v3, 0x4

    if-ne v2, v3, :cond_3

    iget v2, v1, Lorg/jcodec/codecs/vpx/Macroblock;->Rrow:I

    add-int/lit8 v2, v2, -0x1

    aget-object v2, p2, v2

    iget v1, v1, Lorg/jcodec/codecs/vpx/Macroblock;->column:I

    aget-object v1, v2, v1

    goto :goto_0

    :cond_3
    invoke-virtual {v1, v0, p1}, Lorg/jcodec/codecs/vpx/Macroblock;->getBottomSubblock(ILorg/jcodec/codecs/vpx/VP8Util$PLANE;)Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    move-result-object p1

    return-object p1
.end method

.method public getLeft(Lorg/jcodec/codecs/vpx/VP8Util$PLANE;[[Lorg/jcodec/codecs/vpx/Macroblock;)Lorg/jcodec/codecs/vpx/Macroblock$Subblock;
    .locals 4

    iget v0, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->col:I

    if-lez v0, :cond_2

    sget-object v0, Lorg/jcodec/codecs/vpx/VP8Util$PLANE;->Y1:Lorg/jcodec/codecs/vpx/VP8Util$PLANE;

    iget-object v1, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->plane:Lorg/jcodec/codecs/vpx/VP8Util$PLANE;

    invoke-virtual {v0, v1}, Lorg/jcodec/codecs/vpx/VP8Util$PLANE;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p1, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->self:Lorg/jcodec/codecs/vpx/Macroblock;

    iget-object p1, p1, Lorg/jcodec/codecs/vpx/Macroblock;->ySubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    iget p2, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->row:I

    aget-object p1, p1, p2

    iget p2, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->col:I

    add-int/lit8 p2, p2, -0x1

    aget-object p1, p1, p2

    return-object p1

    :cond_0
    sget-object v0, Lorg/jcodec/codecs/vpx/VP8Util$PLANE;->U:Lorg/jcodec/codecs/vpx/VP8Util$PLANE;

    iget-object v1, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->plane:Lorg/jcodec/codecs/vpx/VP8Util$PLANE;

    invoke-virtual {v0, v1}, Lorg/jcodec/codecs/vpx/VP8Util$PLANE;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object p1, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->self:Lorg/jcodec/codecs/vpx/Macroblock;

    iget-object p1, p1, Lorg/jcodec/codecs/vpx/Macroblock;->uSubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    iget p2, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->row:I

    aget-object p1, p1, p2

    iget p2, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->col:I

    add-int/lit8 p2, p2, -0x1

    aget-object p1, p1, p2

    return-object p1

    :cond_1
    sget-object v0, Lorg/jcodec/codecs/vpx/VP8Util$PLANE;->V:Lorg/jcodec/codecs/vpx/VP8Util$PLANE;

    iget-object v1, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->plane:Lorg/jcodec/codecs/vpx/VP8Util$PLANE;

    invoke-virtual {v0, v1}, Lorg/jcodec/codecs/vpx/VP8Util$PLANE;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object p1, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->self:Lorg/jcodec/codecs/vpx/Macroblock;

    iget-object p1, p1, Lorg/jcodec/codecs/vpx/Macroblock;->vSubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    iget p2, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->row:I

    aget-object p1, p1, p2

    iget p2, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->col:I

    add-int/lit8 p2, p2, -0x1

    aget-object p1, p1, p2

    return-object p1

    :cond_2
    iget v0, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->row:I

    iget-object v1, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->self:Lorg/jcodec/codecs/vpx/Macroblock;

    iget v1, v1, Lorg/jcodec/codecs/vpx/Macroblock;->Rrow:I

    aget-object v1, p2, v1

    iget-object v2, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->self:Lorg/jcodec/codecs/vpx/Macroblock;

    iget v2, v2, Lorg/jcodec/codecs/vpx/Macroblock;->column:I

    add-int/lit8 v2, v2, -0x1

    aget-object v1, v1, v2

    sget-object v2, Lorg/jcodec/codecs/vpx/VP8Util$PLANE;->Y2:Lorg/jcodec/codecs/vpx/VP8Util$PLANE;

    if-ne p1, v2, :cond_3

    :goto_0
    iget v2, v1, Lorg/jcodec/codecs/vpx/Macroblock;->lumaMode:I

    const/4 v3, 0x4

    if-ne v2, v3, :cond_3

    iget v2, v1, Lorg/jcodec/codecs/vpx/Macroblock;->Rrow:I

    aget-object v2, p2, v2

    iget v1, v1, Lorg/jcodec/codecs/vpx/Macroblock;->column:I

    add-int/lit8 v1, v1, -0x1

    aget-object v1, v2, v1

    goto :goto_0

    :cond_3
    invoke-virtual {v1, v0, p1}, Lorg/jcodec/codecs/vpx/Macroblock;->getRightSubBlock(ILorg/jcodec/codecs/vpx/VP8Util$PLANE;)Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    move-result-object p1

    return-object p1
.end method

.method public predict([[Lorg/jcodec/codecs/vpx/Macroblock;)V
    .locals 11

    iget-object v0, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->plane:Lorg/jcodec/codecs/vpx/VP8Util$PLANE;

    invoke-virtual {p0, v0, p1}, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->getAbove(Lorg/jcodec/codecs/vpx/VP8Util$PLANE;[[Lorg/jcodec/codecs/vpx/Macroblock;)Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    move-result-object v0

    iget-object v1, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->plane:Lorg/jcodec/codecs/vpx/VP8Util$PLANE;

    invoke-virtual {p0, v1, p1}, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->getLeft(Lorg/jcodec/codecs/vpx/VP8Util$PLANE;[[Lorg/jcodec/codecs/vpx/Macroblock;)Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    move-result-object v1

    const/4 v2, 0x4

    new-array v3, v2, [I

    new-array v2, v2, [I

    iget-object v4, v0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->val:[I

    if-eqz v4, :cond_0

    goto :goto_0

    :cond_0
    sget-object v4, Lorg/jcodec/codecs/vpx/VP8Util;->PRED_BLOCK_127:[I

    :goto_0
    const/16 v5, 0xc

    aget v5, v4, v5

    const/4 v6, 0x0

    aput v5, v3, v6

    const/16 v5, 0xd

    aget v5, v4, v5

    const/4 v7, 0x1

    aput v5, v3, v7

    const/16 v5, 0xe

    aget v5, v4, v5

    const/4 v8, 0x2

    aput v5, v3, v8

    const/16 v5, 0xf

    aget v4, v4, v5

    const/4 v9, 0x3

    aput v4, v3, v9

    iget-object v4, v1, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->val:[I

    if-eqz v4, :cond_1

    goto :goto_1

    :cond_1
    iget v4, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->mode:I

    invoke-static {v4}, Lorg/jcodec/codecs/vpx/VP8Util;->pickDefaultPrediction(I)[I

    move-result-object v4

    :goto_1
    aget v10, v4, v9

    aput v10, v2, v6

    const/4 v10, 0x7

    aget v10, v4, v10

    aput v10, v2, v7

    const/16 v10, 0xb

    aget v10, v4, v10

    aput v10, v2, v8

    aget v4, v4, v5

    aput v4, v2, v9

    iget-object v4, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->plane:Lorg/jcodec/codecs/vpx/VP8Util$PLANE;

    invoke-virtual {v0, v4, p1}, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->getLeft(Lorg/jcodec/codecs/vpx/VP8Util$PLANE;[[Lorg/jcodec/codecs/vpx/Macroblock;)Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    move-result-object v4

    iget-object v1, v1, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->val:[I

    const/16 v8, 0x7f

    if-nez v1, :cond_2

    iget-object v1, v0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->val:[I

    if-nez v1, :cond_2

    goto :goto_3

    :cond_2
    iget-object v0, v0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->val:[I

    if-nez v0, :cond_3

    goto :goto_3

    :cond_3
    iget-object v0, v4, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->val:[I

    if-eqz v0, :cond_4

    aget v0, v0, v5

    goto :goto_2

    :cond_4
    iget v0, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->mode:I

    invoke-static {v0}, Lorg/jcodec/codecs/vpx/VP8Util;->pickDefaultPrediction(I)[I

    move-result-object v0

    aget v0, v0, v5

    :goto_2
    move v8, v0

    :goto_3
    invoke-direct {p0, p1}, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->getAboveRightLowestRow([[Lorg/jcodec/codecs/vpx/Macroblock;)[I

    move-result-object p1

    iget v0, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->mode:I

    packed-switch v0, :pswitch_data_0

    new-instance p1, Lorg/jcodec/api/NotSupportedException;

    new-array v0, v7, [Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "TODO: unknowwn mode: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->mode:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v6

    invoke-direct {p1, v0}, Lorg/jcodec/api/NotSupportedException;-><init>([Ljava/lang/String;)V

    throw p1

    :pswitch_0
    invoke-static {v2}, Lorg/jcodec/codecs/vpx/VP8Util;->predictHU([I)[I

    move-result-object p1

    iput-object p1, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->_predict:[I

    goto :goto_4

    :pswitch_1
    invoke-static {v3, v2, v8}, Lorg/jcodec/codecs/vpx/VP8Util;->predictHD([I[II)[I

    move-result-object p1

    iput-object p1, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->_predict:[I

    goto :goto_4

    :pswitch_2
    invoke-static {v3, p1}, Lorg/jcodec/codecs/vpx/VP8Util;->predictVL([I[I)[I

    move-result-object p1

    iput-object p1, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->_predict:[I

    goto :goto_4

    :pswitch_3
    invoke-static {v3, v2, v8}, Lorg/jcodec/codecs/vpx/VP8Util;->predictVR([I[II)[I

    move-result-object p1

    iput-object p1, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->_predict:[I

    goto :goto_4

    :pswitch_4
    invoke-static {v3, v2, v8}, Lorg/jcodec/codecs/vpx/VP8Util;->predictRD([I[II)[I

    move-result-object p1

    iput-object p1, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->_predict:[I

    goto :goto_4

    :pswitch_5
    invoke-static {v3, p1}, Lorg/jcodec/codecs/vpx/VP8Util;->predictLD([I[I)[I

    move-result-object p1

    iput-object p1, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->_predict:[I

    goto :goto_4

    :pswitch_6
    invoke-static {v2, v8}, Lorg/jcodec/codecs/vpx/VP8Util;->predictHE([II)[I

    move-result-object p1

    iput-object p1, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->_predict:[I

    goto :goto_4

    :pswitch_7
    invoke-static {v3, v8, p1}, Lorg/jcodec/codecs/vpx/VP8Util;->predictVE([II[I)[I

    move-result-object p1

    iput-object p1, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->_predict:[I

    goto :goto_4

    :pswitch_8
    invoke-static {v3, v2, v8}, Lorg/jcodec/codecs/vpx/VP8Util;->predictTM([I[II)[I

    move-result-object p1

    iput-object p1, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->_predict:[I

    goto :goto_4

    :pswitch_9
    invoke-static {v3, v2}, Lorg/jcodec/codecs/vpx/VP8Util;->predictDC([I[I)[I

    move-result-object p1

    iput-object p1, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->_predict:[I

    :goto_4
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public reconstruct()V
    .locals 9

    iget-object v0, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->val:[I

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->_predict:[I

    :goto_0
    const/16 v1, 0x10

    new-array v1, v1, [I

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_1
    const/4 v4, 0x4

    if-ge v3, v4, :cond_2

    const/4 v5, 0x0

    :goto_2
    if-ge v5, v4, :cond_1

    iget-object v6, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->residue:[I

    mul-int/lit8 v7, v3, 0x4

    add-int/2addr v7, v5

    aget v6, v6, v7

    aget v8, v0, v7

    add-int/2addr v6, v8

    invoke-static {v6}, Lorg/jcodec/codecs/vpx/VP8Util$QuantizationParams;->clip255(I)I

    move-result v6

    aput v6, v1, v7

    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_2
    iput-object v1, p0, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->val:[I

    return-void
.end method
