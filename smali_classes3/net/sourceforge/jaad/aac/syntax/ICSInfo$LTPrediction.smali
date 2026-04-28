.class public Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;
.super Ljava/lang/Object;
.source "ICSInfo.java"

# interfaces
.implements Lnet/sourceforge/jaad/aac/syntax/SyntaxConstants;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/sourceforge/jaad/aac/syntax/ICSInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "LTPrediction"
.end annotation


# static fields
.field private static final CODEBOOK:[F


# instance fields
.field private coef:I

.field private final frameLength:I

.field private lag:I

.field private lagUpdate:Z

.field private lastBand:I

.field private longUsed:[Z

.field private shortLag:[I

.field private shortLagPresent:[Z

.field private shortUsed:[Z

.field private final states:[I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x8

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    sput-object v0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->CODEBOOK:[F

    return-void

    :array_0
    .array-data 4
        0x3f1221d9
        0x3f32556d
        0x3f502108
        0x3f694b38
        0x3f7c2268    # 0.9849f
        0x3f88b0c0
        0x3f98e8b0
        0x3faf4cdb
    .end array-data
.end method

.method public constructor <init>(I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->frameLength:I

    mul-int/lit8 p1, p1, 0x4

    new-array p1, p1, [I

    iput-object p1, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->states:[I

    return-void
.end method

.method public static isLTPProfile(Lnet/sourceforge/jaad/aac/Profile;)Z
    .locals 1

    sget-object v0, Lnet/sourceforge/jaad/aac/Profile;->AAC_LTP:Lnet/sourceforge/jaad/aac/Profile;

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lnet/sourceforge/jaad/aac/Profile;->ER_AAC_LTP:Lnet/sourceforge/jaad/aac/Profile;

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lnet/sourceforge/jaad/aac/Profile;->AAC_LD:Lnet/sourceforge/jaad/aac/Profile;

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method


# virtual methods
.method public copy(Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;)V
    .locals 4

    iget-object v0, p1, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->states:[I

    iget-object v1, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->states:[I

    array-length v2, v1

    const/4 v3, 0x0

    invoke-static {v0, v3, v1, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget v0, p1, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->coef:I

    iput v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->coef:I

    iget v0, p1, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->lag:I

    iput v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->lag:I

    iget v0, p1, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->lastBand:I

    iput v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->lastBand:I

    iget-boolean v0, p1, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->lagUpdate:Z

    iput-boolean v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->lagUpdate:Z

    iget-object v0, p1, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->shortUsed:[Z

    array-length v1, v0

    invoke-static {v0, v1}, Lorg/jcodec/platform/Platform;->copyOfBool([ZI)[Z

    move-result-object v0

    iput-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->shortUsed:[Z

    iget-object v0, p1, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->shortLagPresent:[Z

    array-length v1, v0

    invoke-static {v0, v1}, Lorg/jcodec/platform/Platform;->copyOfBool([ZI)[Z

    move-result-object v0

    iput-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->shortLagPresent:[Z

    iget-object v0, p1, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->shortLag:[I

    array-length v1, v0

    invoke-static {v0, v1}, Lorg/jcodec/platform/Platform;->copyOfInt([II)[I

    move-result-object v0

    iput-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->shortLag:[I

    iget-object p1, p1, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->longUsed:[Z

    array-length v0, p1

    invoke-static {p1, v0}, Lorg/jcodec/platform/Platform;->copyOfBool([ZI)[Z

    move-result-object p1

    iput-object p1, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->longUsed:[Z

    return-void
.end method

.method public decode(Lnet/sourceforge/jaad/aac/syntax/IBitStream;Lnet/sourceforge/jaad/aac/syntax/ICSInfo;Lnet/sourceforge/jaad/aac/Profile;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    const/4 v0, 0x0

    iput v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->lag:I

    sget-object v1, Lnet/sourceforge/jaad/aac/Profile;->AAC_LD:Lnet/sourceforge/jaad/aac/Profile;

    invoke-virtual {p3, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_0

    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result p3

    iput-boolean p3, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->lagUpdate:Z

    if-eqz p3, :cond_1

    const/16 p3, 0xa

    invoke-interface {p1, p3}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result p3

    iput p3, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->lag:I

    goto :goto_0

    :cond_0
    const/16 p3, 0xb

    invoke-interface {p1, p3}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result p3

    iput p3, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->lag:I

    :cond_1
    :goto_0
    iget p3, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->lag:I

    iget v1, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->frameLength:I

    shl-int/lit8 v1, v1, 0x1

    if-gt p3, v1, :cond_5

    const/4 p3, 0x3

    invoke-interface {p1, p3}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result p3

    iput p3, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->coef:I

    invoke-virtual {p2}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getWindowCount()I

    move-result p3

    invoke-virtual {p2}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->isEightShortFrame()Z

    move-result v1

    if-eqz v1, :cond_3

    new-array p2, p3, [Z

    iput-object p2, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->shortUsed:[Z

    new-array p2, p3, [Z

    iput-object p2, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->shortLagPresent:[Z

    new-array p2, p3, [I

    iput-object p2, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->shortLag:[I

    :goto_1
    if-ge v0, p3, :cond_4

    iget-object p2, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->shortUsed:[Z

    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result v1

    aput-boolean v1, p2, v0

    if-eqz v1, :cond_2

    iget-object p2, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->shortLagPresent:[Z

    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result v1

    aput-boolean v1, p2, v0

    iget-object p2, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->shortLagPresent:[Z

    aget-boolean p2, p2, v0

    if-eqz p2, :cond_2

    iget-object p2, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->shortLag:[I

    const/4 v1, 0x4

    invoke-interface {p1, v1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v1

    aput v1, p2, v0

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_3
    invoke-virtual {p2}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getMaxSFB()I

    move-result p2

    const/16 p3, 0x28

    invoke-static {p2, p3}, Ljava/lang/Math;->min(II)I

    move-result p2

    iput p2, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->lastBand:I

    new-array p2, p2, [Z

    iput-object p2, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->longUsed:[Z

    :goto_2
    iget p2, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->lastBand:I

    if-ge v0, p2, :cond_4

    iget-object p2, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->longUsed:[Z

    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result p3

    aput-boolean p3, p2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_4
    return-void

    :cond_5
    new-instance p1, Lnet/sourceforge/jaad/aac/AACException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "LTP lag too large: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p3, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->lag:I

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lnet/sourceforge/jaad/aac/AACException;-><init>(Ljava/lang/String;)V

    goto :goto_4

    :goto_3
    throw p1

    :goto_4
    goto :goto_3
.end method

.method public process(Lnet/sourceforge/jaad/aac/syntax/ICStream;[FLnet/sourceforge/jaad/aac/filterbank/FilterBank;Lnet/sourceforge/jaad/aac/SampleFrequency;)V
    .locals 11

    invoke-virtual {p1}, Lnet/sourceforge/jaad/aac/syntax/ICStream;->getInfo()Lnet/sourceforge/jaad/aac/syntax/ICSInfo;

    move-result-object v0

    invoke-virtual {v0}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->isEightShortFrame()Z

    move-result v1

    if-nez v1, :cond_3

    iget v1, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->frameLength:I

    const/4 v2, 0x1

    shl-int/2addr v1, v2

    const/16 v3, 0x800

    new-array v8, v3, [F

    new-array v3, v3, [F

    const/4 v10, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v1, :cond_0

    iget-object v5, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->states:[I

    add-int v6, v1, v4

    iget v7, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->lag:I

    sub-int/2addr v6, v7

    aget v5, v5, v6

    int-to-float v5, v5

    sget-object v6, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->CODEBOOK:[F

    iget v7, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->coef:I

    aget v6, v6, v7

    mul-float v5, v5, v6

    aput v5, v8, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getWindowSequence()Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;

    move-result-object v5

    invoke-virtual {v0, v2}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getWindowShape(I)I

    move-result v6

    invoke-virtual {v0, v10}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getWindowShape(I)I

    move-result v7

    move-object v4, p3

    move-object v9, v3

    invoke-virtual/range {v4 .. v9}, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->processLTP(Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;II[F[F)V

    invoke-virtual {p1}, Lnet/sourceforge/jaad/aac/syntax/ICStream;->isTNSDataPresent()Z

    move-result p3

    if-eqz p3, :cond_1

    invoke-virtual {p1}, Lnet/sourceforge/jaad/aac/syntax/ICStream;->getTNS()Lnet/sourceforge/jaad/aac/tools/TNS;

    move-result-object p3

    invoke-virtual {p3, p1, v3, p4, v2}, Lnet/sourceforge/jaad/aac/tools/TNS;->process(Lnet/sourceforge/jaad/aac/syntax/ICStream;[FLnet/sourceforge/jaad/aac/SampleFrequency;Z)V

    :cond_1
    invoke-virtual {v0}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getSWBOffsets()[I

    move-result-object p1

    invoke-virtual {v0}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getSWBOffsetMax()I

    move-result p3

    :goto_1
    iget p4, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->lastBand:I

    if-ge v10, p4, :cond_3

    iget-object p4, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->longUsed:[Z

    aget-boolean p4, p4, v10

    if-eqz p4, :cond_2

    aget p4, p1, v10

    add-int/lit8 v0, v10, 0x1

    aget v0, p1, v0

    invoke-static {v0, p3}, Ljava/lang/Math;->min(II)I

    move-result v0

    :goto_2
    if-ge p4, v0, :cond_2

    aget v1, p2, p4

    aget v2, v3, p4

    add-float/2addr v1, v2

    aput v1, p2, p4

    add-int/lit8 p4, p4, 0x1

    goto :goto_2

    :cond_2
    add-int/lit8 v10, v10, 0x1

    goto :goto_1

    :cond_3
    return-void
.end method

.method public setPredictionUnused(I)V
    .locals 2

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->longUsed:[Z

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    aput-boolean v1, v0, p1

    :cond_0
    return-void
.end method

.method public updateState([F[FLnet/sourceforge/jaad/aac/Profile;)V
    .locals 4

    sget-object v0, Lnet/sourceforge/jaad/aac/Profile;->AAC_LD:Lnet/sourceforge/jaad/aac/Profile;

    invoke-virtual {p3, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p3

    const/4 v0, 0x0

    if-eqz p3, :cond_0

    :goto_0
    iget p3, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->frameLength:I

    if-ge v0, p3, :cond_1

    iget-object v1, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->states:[I

    add-int v2, v0, p3

    aget v2, v1, v2

    aput v2, v1, v0

    add-int v2, p3, v0

    mul-int/lit8 v3, p3, 0x2

    add-int/2addr v3, v0

    aget v3, v1, v3

    aput v3, v1, v2

    mul-int/lit8 p3, p3, 0x2

    add-int/2addr p3, v0

    aget v2, p1, v0

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    aput v2, v1, p3

    iget-object p3, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->states:[I

    iget v1, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->frameLength:I

    mul-int/lit8 v1, v1, 0x3

    add-int/2addr v1, v0

    aget v2, p2, v0

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    aput v2, p3, v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    :goto_1
    iget p3, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->frameLength:I

    if-ge v0, p3, :cond_1

    iget-object v1, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->states:[I

    add-int v2, v0, p3

    aget v2, v1, v2

    aput v2, v1, v0

    add-int/2addr p3, v0

    aget v2, p1, v0

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    aput v2, v1, p3

    iget-object p3, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->states:[I

    iget v1, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->frameLength:I

    mul-int/lit8 v1, v1, 0x2

    add-int/2addr v1, v0

    aget v2, p2, v0

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    aput v2, p3, v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1
    return-void
.end method
