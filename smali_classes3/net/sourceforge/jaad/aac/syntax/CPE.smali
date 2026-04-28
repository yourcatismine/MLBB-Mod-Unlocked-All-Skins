.class public Lnet/sourceforge/jaad/aac/syntax/CPE;
.super Lnet/sourceforge/jaad/aac/syntax/Element;
.source "CPE.java"

# interfaces
.implements Lnet/sourceforge/jaad/aac/syntax/SyntaxConstants;


# instance fields
.field private commonWindow:Z

.field icsL:Lnet/sourceforge/jaad/aac/syntax/ICStream;

.field icsR:Lnet/sourceforge/jaad/aac/syntax/ICStream;

.field private msMask:Lnet/sourceforge/jaad/aac/tools/MSMask;

.field private msUsed:[Z


# direct methods
.method constructor <init>(I)V
    .locals 1

    invoke-direct {p0}, Lnet/sourceforge/jaad/aac/syntax/Element;-><init>()V

    const/16 v0, 0x80

    new-array v0, v0, [Z

    iput-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/CPE;->msUsed:[Z

    new-instance v0, Lnet/sourceforge/jaad/aac/syntax/ICStream;

    invoke-direct {v0, p1}, Lnet/sourceforge/jaad/aac/syntax/ICStream;-><init>(I)V

    iput-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/CPE;->icsL:Lnet/sourceforge/jaad/aac/syntax/ICStream;

    new-instance v0, Lnet/sourceforge/jaad/aac/syntax/ICStream;

    invoke-direct {v0, p1}, Lnet/sourceforge/jaad/aac/syntax/ICStream;-><init>(I)V

    iput-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/CPE;->icsR:Lnet/sourceforge/jaad/aac/syntax/ICStream;

    return-void
.end method

.method public static msMaskFromInt(I)Lnet/sourceforge/jaad/aac/tools/MSMask;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    invoke-static {}, Lnet/sourceforge/jaad/aac/tools/MSMask;->values()[Lnet/sourceforge/jaad/aac/tools/MSMask;

    move-result-object v0

    array-length v1, v0

    if-ge p0, v1, :cond_0

    aget-object p0, v0, p0

    return-object p0

    :cond_0
    new-instance p0, Lnet/sourceforge/jaad/aac/AACException;

    const-string/jumbo v0, "unknown MS mask type"

    invoke-direct {p0, v0}, Lnet/sourceforge/jaad/aac/AACException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method decode(Lnet/sourceforge/jaad/aac/syntax/IBitStream;Lnet/sourceforge/jaad/aac/DecoderConfig;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    invoke-virtual {p2}, Lnet/sourceforge/jaad/aac/DecoderConfig;->getProfile()Lnet/sourceforge/jaad/aac/Profile;

    move-result-object v0

    invoke-virtual {p2}, Lnet/sourceforge/jaad/aac/DecoderConfig;->getSampleFrequency()Lnet/sourceforge/jaad/aac/SampleFrequency;

    move-result-object v1

    sget-object v2, Lnet/sourceforge/jaad/aac/SampleFrequency;->SAMPLE_FREQUENCY_NONE:Lnet/sourceforge/jaad/aac/SampleFrequency;

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    invoke-virtual {p0, p1}, Lnet/sourceforge/jaad/aac/syntax/CPE;->readElementInstanceTag(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)V

    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result v1

    iput-boolean v1, p0, Lnet/sourceforge/jaad/aac/syntax/CPE;->commonWindow:Z

    iget-object v1, p0, Lnet/sourceforge/jaad/aac/syntax/CPE;->icsL:Lnet/sourceforge/jaad/aac/syntax/ICStream;

    invoke-virtual {v1}, Lnet/sourceforge/jaad/aac/syntax/ICStream;->getInfo()Lnet/sourceforge/jaad/aac/syntax/ICSInfo;

    move-result-object v1

    iget-boolean v2, p0, Lnet/sourceforge/jaad/aac/syntax/CPE;->commonWindow:Z

    const/4 v3, 0x0

    if-eqz v2, :cond_3

    invoke-virtual {v1, p1, p2, v2}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->decode(Lnet/sourceforge/jaad/aac/syntax/IBitStream;Lnet/sourceforge/jaad/aac/DecoderConfig;Z)V

    iget-object v2, p0, Lnet/sourceforge/jaad/aac/syntax/CPE;->icsR:Lnet/sourceforge/jaad/aac/syntax/ICStream;

    invoke-virtual {v2}, Lnet/sourceforge/jaad/aac/syntax/ICStream;->getInfo()Lnet/sourceforge/jaad/aac/syntax/ICSInfo;

    move-result-object v2

    invoke-virtual {v2, v1}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->setData(Lnet/sourceforge/jaad/aac/syntax/ICSInfo;)V

    const/4 v2, 0x2

    invoke-interface {p1, v2}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v2

    invoke-static {v2}, Lnet/sourceforge/jaad/aac/syntax/CPE;->msMaskFromInt(I)Lnet/sourceforge/jaad/aac/tools/MSMask;

    move-result-object v2

    iput-object v2, p0, Lnet/sourceforge/jaad/aac/syntax/CPE;->msMask:Lnet/sourceforge/jaad/aac/tools/MSMask;

    sget-object v4, Lnet/sourceforge/jaad/aac/tools/MSMask;->TYPE_USED:Lnet/sourceforge/jaad/aac/tools/MSMask;

    invoke-virtual {v2, v4}, Lnet/sourceforge/jaad/aac/tools/MSMask;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getMaxSFB()I

    move-result v2

    invoke-virtual {v1}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getWindowGroupCount()I

    move-result v4

    :goto_0
    mul-int v5, v4, v2

    if-ge v3, v5, :cond_4

    iget-object v5, p0, Lnet/sourceforge/jaad/aac/syntax/CPE;->msUsed:[Z

    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result v6

    aput-boolean v6, v5, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lnet/sourceforge/jaad/aac/syntax/CPE;->msMask:Lnet/sourceforge/jaad/aac/tools/MSMask;

    sget-object v4, Lnet/sourceforge/jaad/aac/tools/MSMask;->TYPE_ALL_1:Lnet/sourceforge/jaad/aac/tools/MSMask;

    invoke-virtual {v2, v4}, Lnet/sourceforge/jaad/aac/tools/MSMask;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v2, p0, Lnet/sourceforge/jaad/aac/syntax/CPE;->msUsed:[Z

    const/4 v3, 0x1

    invoke-static {v2, v3}, Ljava/util/Arrays;->fill([ZZ)V

    goto :goto_1

    :cond_1
    iget-object v2, p0, Lnet/sourceforge/jaad/aac/syntax/CPE;->msMask:Lnet/sourceforge/jaad/aac/tools/MSMask;

    sget-object v4, Lnet/sourceforge/jaad/aac/tools/MSMask;->TYPE_ALL_0:Lnet/sourceforge/jaad/aac/tools/MSMask;

    invoke-virtual {v2, v4}, Lnet/sourceforge/jaad/aac/tools/MSMask;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p0, Lnet/sourceforge/jaad/aac/syntax/CPE;->msUsed:[Z

    invoke-static {v2, v3}, Ljava/util/Arrays;->fill([ZZ)V

    goto :goto_1

    :cond_2
    new-instance p1, Lnet/sourceforge/jaad/aac/AACException;

    const-string/jumbo p2, "reserved MS mask type used"

    invoke-direct {p1, p2}, Lnet/sourceforge/jaad/aac/AACException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3
    sget-object v2, Lnet/sourceforge/jaad/aac/tools/MSMask;->TYPE_ALL_0:Lnet/sourceforge/jaad/aac/tools/MSMask;

    iput-object v2, p0, Lnet/sourceforge/jaad/aac/syntax/CPE;->msMask:Lnet/sourceforge/jaad/aac/tools/MSMask;

    iget-object v2, p0, Lnet/sourceforge/jaad/aac/syntax/CPE;->msUsed:[Z

    invoke-static {v2, v3}, Ljava/util/Arrays;->fill([ZZ)V

    :cond_4
    :goto_1
    invoke-virtual {v0}, Lnet/sourceforge/jaad/aac/Profile;->isErrorResilientProfile()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-virtual {v1}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->isLTPrediction1Present()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result v2

    iput-boolean v2, v1, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->ltpData2Present:Z

    if-eqz v2, :cond_5

    invoke-virtual {v1}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getLTPrediction2()Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;

    move-result-object v2

    invoke-virtual {v2, p1, v1, v0}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->decode(Lnet/sourceforge/jaad/aac/syntax/IBitStream;Lnet/sourceforge/jaad/aac/syntax/ICSInfo;Lnet/sourceforge/jaad/aac/Profile;)V

    :cond_5
    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/CPE;->icsL:Lnet/sourceforge/jaad/aac/syntax/ICStream;

    iget-boolean v1, p0, Lnet/sourceforge/jaad/aac/syntax/CPE;->commonWindow:Z

    invoke-virtual {v0, p1, v1, p2}, Lnet/sourceforge/jaad/aac/syntax/ICStream;->decode(Lnet/sourceforge/jaad/aac/syntax/IBitStream;ZLnet/sourceforge/jaad/aac/DecoderConfig;)V

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/CPE;->icsR:Lnet/sourceforge/jaad/aac/syntax/ICStream;

    iget-boolean v1, p0, Lnet/sourceforge/jaad/aac/syntax/CPE;->commonWindow:Z

    invoke-virtual {v0, p1, v1, p2}, Lnet/sourceforge/jaad/aac/syntax/ICStream;->decode(Lnet/sourceforge/jaad/aac/syntax/IBitStream;ZLnet/sourceforge/jaad/aac/DecoderConfig;)V

    return-void

    :cond_6
    new-instance p1, Lnet/sourceforge/jaad/aac/AACException;

    const-string p2, "invalid sample frequency"

    invoke-direct {p1, p2}, Lnet/sourceforge/jaad/aac/AACException;-><init>(Ljava/lang/String;)V

    goto :goto_3

    :goto_2
    throw p1

    :goto_3
    goto :goto_2
.end method

.method public getLeftChannel()Lnet/sourceforge/jaad/aac/syntax/ICStream;
    .locals 1

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/CPE;->icsL:Lnet/sourceforge/jaad/aac/syntax/ICStream;

    return-object v0
.end method

.method public getMSMask()Lnet/sourceforge/jaad/aac/tools/MSMask;
    .locals 1

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/CPE;->msMask:Lnet/sourceforge/jaad/aac/tools/MSMask;

    return-object v0
.end method

.method public getRightChannel()Lnet/sourceforge/jaad/aac/syntax/ICStream;
    .locals 1

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/CPE;->icsR:Lnet/sourceforge/jaad/aac/syntax/ICStream;

    return-object v0
.end method

.method public isCommonWindow()Z
    .locals 1

    iget-boolean v0, p0, Lnet/sourceforge/jaad/aac/syntax/CPE;->commonWindow:Z

    return v0
.end method

.method public isMSMaskPresent()Z
    .locals 2

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/CPE;->msMask:Lnet/sourceforge/jaad/aac/tools/MSMask;

    sget-object v1, Lnet/sourceforge/jaad/aac/tools/MSMask;->TYPE_ALL_0:Lnet/sourceforge/jaad/aac/tools/MSMask;

    invoke-virtual {v0, v1}, Lnet/sourceforge/jaad/aac/tools/MSMask;->equals(Ljava/lang/Object;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public isMSUsed(I)Z
    .locals 1

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/CPE;->msUsed:[Z

    aget-boolean p1, v0, p1

    return p1
.end method
