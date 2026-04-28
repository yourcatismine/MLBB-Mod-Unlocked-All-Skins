.class public Lnet/sourceforge/jaad/aac/syntax/ICSInfo;
.super Ljava/lang/Object;
.source "ICSInfo.java"

# interfaces
.implements Lnet/sourceforge/jaad/aac/syntax/SyntaxConstants;
.implements Lnet/sourceforge/jaad/aac/syntax/ScaleFactorBands;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;,
        Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;
    }
.end annotation


# static fields
.field public static final CURRENT:I = 0x1

.field public static final PREVIOUS:I = 0x0

.field public static final WINDOW_SHAPE_KAISER:I = 0x1

.field public static final WINDOW_SHAPE_SINE:I


# instance fields
.field private final frameLength:I

.field private icPredict:Lnet/sourceforge/jaad/aac/tools/ICPrediction;

.field private ltPredict1:Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;

.field private ltPredict2:Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;

.field ltpData1Present:Z

.field ltpData2Present:Z

.field private maxSFB:I

.field private predictionDataPresent:Z

.field private swbCount:I

.field private swbOffsets:[I

.field private windowCount:I

.field private windowGroupCount:I

.field private windowGroupLength:[I

.field private windowSequence:Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;

.field private windowShape:[I


# direct methods
.method public constructor <init>(I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->frameLength:I

    const/4 p1, 0x2

    new-array p1, p1, [I

    iput-object p1, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->windowShape:[I

    sget-object p1, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;->ONLY_LONG_SEQUENCE:Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;

    iput-object p1, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->windowSequence:Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;

    const/16 p1, 0x8

    new-array p1, p1, [I

    iput-object p1, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->windowGroupLength:[I

    const/4 p1, 0x0

    iput-boolean p1, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->ltpData1Present:Z

    iput-boolean p1, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->ltpData2Present:Z

    return-void
.end method

.method private readPredictionData(Lnet/sourceforge/jaad/aac/syntax/IBitStream;Lnet/sourceforge/jaad/aac/Profile;Lnet/sourceforge/jaad/aac/SampleFrequency;Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    sget-object v0, Lnet/sourceforge/jaad/aac/Profile;->AAC_MAIN:Lnet/sourceforge/jaad/aac/Profile;

    if-ne v0, p2, :cond_1

    iget-object p2, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->icPredict:Lnet/sourceforge/jaad/aac/tools/ICPrediction;

    if-nez p2, :cond_0

    new-instance p2, Lnet/sourceforge/jaad/aac/tools/ICPrediction;

    invoke-direct {p2}, Lnet/sourceforge/jaad/aac/tools/ICPrediction;-><init>()V

    iput-object p2, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->icPredict:Lnet/sourceforge/jaad/aac/tools/ICPrediction;

    :cond_0
    iget-object p2, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->icPredict:Lnet/sourceforge/jaad/aac/tools/ICPrediction;

    iget p4, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->maxSFB:I

    invoke-virtual {p2, p1, p4, p3}, Lnet/sourceforge/jaad/aac/tools/ICPrediction;->decode(Lnet/sourceforge/jaad/aac/syntax/IBitStream;ILnet/sourceforge/jaad/aac/SampleFrequency;)V

    goto :goto_0

    :cond_1
    sget-object p3, Lnet/sourceforge/jaad/aac/Profile;->AAC_LTP:Lnet/sourceforge/jaad/aac/Profile;

    if-ne p3, p2, :cond_5

    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result p3

    iput-boolean p3, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->ltpData1Present:Z

    if-eqz p3, :cond_3

    iget-object p3, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->ltPredict1:Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;

    if-nez p3, :cond_2

    new-instance p3, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;

    iget v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->frameLength:I

    invoke-direct {p3, v0}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;-><init>(I)V

    iput-object p3, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->ltPredict1:Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;

    :cond_2
    iget-object p3, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->ltPredict1:Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;

    invoke-virtual {p3, p1, p0, p2}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->decode(Lnet/sourceforge/jaad/aac/syntax/IBitStream;Lnet/sourceforge/jaad/aac/syntax/ICSInfo;Lnet/sourceforge/jaad/aac/Profile;)V

    :cond_3
    if-eqz p4, :cond_7

    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result p3

    iput-boolean p3, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->ltpData2Present:Z

    if-eqz p3, :cond_7

    iget-object p3, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->ltPredict2:Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;

    if-nez p3, :cond_4

    new-instance p3, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;

    iget p4, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->frameLength:I

    invoke-direct {p3, p4}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;-><init>(I)V

    iput-object p3, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->ltPredict2:Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;

    :cond_4
    iget-object p3, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->ltPredict2:Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;

    invoke-virtual {p3, p1, p0, p2}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->decode(Lnet/sourceforge/jaad/aac/syntax/IBitStream;Lnet/sourceforge/jaad/aac/syntax/ICSInfo;Lnet/sourceforge/jaad/aac/Profile;)V

    goto :goto_0

    :cond_5
    sget-object p3, Lnet/sourceforge/jaad/aac/Profile;->ER_AAC_LTP:Lnet/sourceforge/jaad/aac/Profile;

    if-ne p3, p2, :cond_8

    if-nez p4, :cond_7

    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result p3

    iput-boolean p3, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->ltpData1Present:Z

    if-eqz p3, :cond_7

    iget-object p3, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->ltPredict1:Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;

    if-nez p3, :cond_6

    new-instance p3, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;

    iget p4, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->frameLength:I

    invoke-direct {p3, p4}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;-><init>(I)V

    iput-object p3, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->ltPredict1:Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;

    :cond_6
    iget-object p3, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->ltPredict1:Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;

    invoke-virtual {p3, p1, p0, p2}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->decode(Lnet/sourceforge/jaad/aac/syntax/IBitStream;Lnet/sourceforge/jaad/aac/syntax/ICSInfo;Lnet/sourceforge/jaad/aac/Profile;)V

    :cond_7
    :goto_0
    return-void

    :cond_8
    new-instance p1, Lnet/sourceforge/jaad/aac/AACException;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string/jumbo p4, "unexpected profile for LTP: "

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lnet/sourceforge/jaad/aac/AACException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static windowSequenceFromInt(I)Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    invoke-static {}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;->values()[Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;

    move-result-object v0

    array-length v1, v0

    if-ge p0, v1, :cond_0

    aget-object p0, v0, p0

    return-object p0

    :cond_0
    new-instance p0, Lnet/sourceforge/jaad/aac/AACException;

    const-string/jumbo v0, "unknown window sequence type"

    invoke-direct {p0, v0}, Lnet/sourceforge/jaad/aac/AACException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public decode(Lnet/sourceforge/jaad/aac/syntax/IBitStream;Lnet/sourceforge/jaad/aac/DecoderConfig;Z)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    invoke-virtual {p2}, Lnet/sourceforge/jaad/aac/DecoderConfig;->getSampleFrequency()Lnet/sourceforge/jaad/aac/SampleFrequency;

    move-result-object v0

    sget-object v1, Lnet/sourceforge/jaad/aac/SampleFrequency;->SAMPLE_FREQUENCY_NONE:Lnet/sourceforge/jaad/aac/SampleFrequency;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->skipBit()V

    const/4 v1, 0x2

    invoke-interface {p1, v1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v1

    invoke-static {v1}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->windowSequenceFromInt(I)Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;

    move-result-object v1

    iput-object v1, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->windowSequence:Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;

    iget-object v1, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->windowShape:[I

    const/4 v2, 0x1

    aget v3, v1, v2

    const/4 v4, 0x0

    aput v3, v1, v4

    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBit()I

    move-result v3

    aput v3, v1, v2

    iput v2, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->windowGroupCount:I

    iget-object v1, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->windowGroupLength:[I

    aput v2, v1, v4

    iget-object v1, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->windowSequence:Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;

    sget-object v3, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;->EIGHT_SHORT_SEQUENCE:Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;

    invoke-virtual {v1, v3}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 p2, 0x4

    invoke-interface {p1, p2}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result p2

    iput p2, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->maxSFB:I

    const/4 p2, 0x0

    :goto_0
    const/4 p3, 0x7

    if-ge p2, p3, :cond_1

    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result p3

    if-eqz p3, :cond_0

    iget-object p3, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->windowGroupLength:[I

    iget v1, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->windowGroupCount:I

    sub-int/2addr v1, v2

    aget v3, p3, v1

    add-int/2addr v3, v2

    aput v3, p3, v1

    goto :goto_1

    :cond_0
    iget p3, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->windowGroupCount:I

    add-int/2addr p3, v2

    iput p3, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->windowGroupCount:I

    iget-object v1, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->windowGroupLength:[I

    sub-int/2addr p3, v2

    aput v2, v1, p3

    :goto_1
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_1
    const/16 p1, 0x8

    iput p1, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->windowCount:I

    sget-object p1, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->SWB_OFFSET_SHORT_WINDOW:[[I

    invoke-virtual {v0}, Lnet/sourceforge/jaad/aac/SampleFrequency;->getIndex()I

    move-result p2

    aget-object p1, p1, p2

    iput-object p1, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->swbOffsets:[I

    sget-object p1, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->SWB_SHORT_WINDOW_COUNT:[I

    invoke-virtual {v0}, Lnet/sourceforge/jaad/aac/SampleFrequency;->getIndex()I

    move-result p2

    aget p1, p1, p2

    iput p1, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->swbCount:I

    iput-boolean v4, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->predictionDataPresent:Z

    goto :goto_2

    :cond_2
    const/4 v1, 0x6

    invoke-interface {p1, v1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v1

    iput v1, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->maxSFB:I

    iput v2, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->windowCount:I

    sget-object v1, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->SWB_OFFSET_LONG_WINDOW:[[I

    invoke-virtual {v0}, Lnet/sourceforge/jaad/aac/SampleFrequency;->getIndex()I

    move-result v2

    aget-object v1, v1, v2

    iput-object v1, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->swbOffsets:[I

    sget-object v1, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->SWB_LONG_WINDOW_COUNT:[I

    invoke-virtual {v0}, Lnet/sourceforge/jaad/aac/SampleFrequency;->getIndex()I

    move-result v2

    aget v1, v1, v2

    iput v1, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->swbCount:I

    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result v1

    iput-boolean v1, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->predictionDataPresent:Z

    if-eqz v1, :cond_3

    invoke-virtual {p2}, Lnet/sourceforge/jaad/aac/DecoderConfig;->getProfile()Lnet/sourceforge/jaad/aac/Profile;

    move-result-object p2

    invoke-direct {p0, p1, p2, v0, p3}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->readPredictionData(Lnet/sourceforge/jaad/aac/syntax/IBitStream;Lnet/sourceforge/jaad/aac/Profile;Lnet/sourceforge/jaad/aac/SampleFrequency;Z)V

    :cond_3
    :goto_2
    return-void

    :cond_4
    new-instance p1, Lnet/sourceforge/jaad/aac/AACException;

    const-string p2, "invalid sample frequency"

    invoke-direct {p1, p2}, Lnet/sourceforge/jaad/aac/AACException;-><init>(Ljava/lang/String;)V

    goto :goto_4

    :goto_3
    throw p1

    :goto_4
    goto :goto_3
.end method

.method public getICPrediction()Lnet/sourceforge/jaad/aac/tools/ICPrediction;
    .locals 1

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->icPredict:Lnet/sourceforge/jaad/aac/tools/ICPrediction;

    return-object v0
.end method

.method public getLTPrediction1()Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;
    .locals 1

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->ltPredict1:Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;

    return-object v0
.end method

.method public getLTPrediction2()Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;
    .locals 1

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->ltPredict2:Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;

    return-object v0
.end method

.method public getMaxSFB()I
    .locals 1

    iget v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->maxSFB:I

    return v0
.end method

.method public getSWBCount()I
    .locals 1

    iget v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->swbCount:I

    return v0
.end method

.method public getSWBOffsetMax()I
    .locals 2

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->swbOffsets:[I

    iget v1, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->swbCount:I

    aget v0, v0, v1

    return v0
.end method

.method public getSWBOffsets()[I
    .locals 1

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->swbOffsets:[I

    return-object v0
.end method

.method public getWindowCount()I
    .locals 1

    iget v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->windowCount:I

    return v0
.end method

.method public getWindowGroupCount()I
    .locals 1

    iget v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->windowGroupCount:I

    return v0
.end method

.method public getWindowGroupLength(I)I
    .locals 1

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->windowGroupLength:[I

    aget p1, v0, p1

    return p1
.end method

.method public getWindowSequence()Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;
    .locals 1

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->windowSequence:Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;

    return-object v0
.end method

.method public getWindowShape(I)I
    .locals 1

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->windowShape:[I

    aget p1, v0, p1

    return p1
.end method

.method public isEightShortFrame()Z
    .locals 2

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->windowSequence:Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;

    sget-object v1, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;->EIGHT_SHORT_SEQUENCE:Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;

    invoke-virtual {v0, v1}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public isICPredictionPresent()Z
    .locals 1

    iget-boolean v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->predictionDataPresent:Z

    return v0
.end method

.method public isLTPrediction1Present()Z
    .locals 1

    iget-boolean v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->ltpData1Present:Z

    return v0
.end method

.method public isLTPrediction2Present()Z
    .locals 1

    iget-boolean v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->ltpData2Present:Z

    return v0
.end method

.method public setData(Lnet/sourceforge/jaad/aac/syntax/ICSInfo;)V
    .locals 4

    iget-object v0, p1, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->windowSequence:Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;

    invoke-virtual {v0}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;->name()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;->valueOf(Ljava/lang/String;)Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;

    move-result-object v0

    iput-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->windowSequence:Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->windowShape:[I

    const/4 v1, 0x1

    aget v2, v0, v1

    const/4 v3, 0x0

    aput v2, v0, v3

    iget-object v2, p1, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->windowShape:[I

    aget v2, v2, v1

    aput v2, v0, v1

    iget v0, p1, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->maxSFB:I

    iput v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->maxSFB:I

    iget-boolean v0, p1, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->predictionDataPresent:Z

    iput-boolean v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->predictionDataPresent:Z

    if-eqz v0, :cond_0

    iget-object v0, p1, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->icPredict:Lnet/sourceforge/jaad/aac/tools/ICPrediction;

    iput-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->icPredict:Lnet/sourceforge/jaad/aac/tools/ICPrediction;

    :cond_0
    iget-boolean v0, p1, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->ltpData1Present:Z

    iput-boolean v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->ltpData1Present:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->ltPredict1:Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;

    iget-object v1, p1, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->ltPredict1:Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;

    invoke-virtual {v0, v1}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->copy(Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;)V

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->ltPredict2:Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;

    iget-object v1, p1, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->ltPredict2:Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;

    invoke-virtual {v0, v1}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->copy(Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;)V

    :cond_1
    iget v0, p1, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->windowCount:I

    iput v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->windowCount:I

    iget v0, p1, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->windowGroupCount:I

    iput v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->windowGroupCount:I

    iget-object v0, p1, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->windowGroupLength:[I

    array-length v1, v0

    invoke-static {v0, v1}, Lorg/jcodec/platform/Platform;->copyOfInt([II)[I

    move-result-object v0

    iput-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->windowGroupLength:[I

    iget v0, p1, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->swbCount:I

    iput v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->swbCount:I

    iget-object p1, p1, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->swbOffsets:[I

    array-length v0, p1

    invoke-static {p1, v0}, Lorg/jcodec/platform/Platform;->copyOfInt([II)[I

    move-result-object p1

    iput-object p1, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->swbOffsets:[I

    return-void
.end method

.method public unsetPredictionSFB(I)V
    .locals 1

    iget-boolean v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->predictionDataPresent:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->icPredict:Lnet/sourceforge/jaad/aac/tools/ICPrediction;

    invoke-virtual {v0, p1}, Lnet/sourceforge/jaad/aac/tools/ICPrediction;->setPredictionUnused(I)V

    :cond_0
    iget-boolean v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->ltpData1Present:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->ltPredict1:Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;

    invoke-virtual {v0, p1}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->setPredictionUnused(I)V

    :cond_1
    iget-boolean v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->ltpData2Present:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->ltPredict2:Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;

    invoke-virtual {v0, p1}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->setPredictionUnused(I)V

    :cond_2
    return-void
.end method
