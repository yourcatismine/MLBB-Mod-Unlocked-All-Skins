.class public Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;
.super Ljava/lang/Object;
.source "SyntacticElements.java"

# interfaces
.implements Lnet/sourceforge/jaad/aac/syntax/SyntaxConstants;


# instance fields
.field private bitsRead:I

.field private final cces:[Lnet/sourceforge/jaad/aac/syntax/CCE;

.field private config:Lnet/sourceforge/jaad/aac/DecoderConfig;

.field private curCCE:I

.field private curDSE:I

.field private curElem:I

.field private curFIL:I

.field private data:[[F

.field private final dses:[Lnet/sourceforge/jaad/aac/syntax/DSE;

.field private final elements:[Lnet/sourceforge/jaad/aac/syntax/Element;

.field private final fils:[Lnet/sourceforge/jaad/aac/syntax/FIL;

.field private pce:Lnet/sourceforge/jaad/aac/syntax/PCE;

.field private psPresent:Z

.field private sbrPresent:Z


# direct methods
.method public constructor <init>(Lnet/sourceforge/jaad/aac/DecoderConfig;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->config:Lnet/sourceforge/jaad/aac/DecoderConfig;

    new-instance p1, Lnet/sourceforge/jaad/aac/syntax/PCE;

    invoke-direct {p1}, Lnet/sourceforge/jaad/aac/syntax/PCE;-><init>()V

    iput-object p1, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->pce:Lnet/sourceforge/jaad/aac/syntax/PCE;

    const/16 p1, 0x40

    new-array p1, p1, [Lnet/sourceforge/jaad/aac/syntax/Element;

    iput-object p1, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->elements:[Lnet/sourceforge/jaad/aac/syntax/Element;

    const/16 p1, 0x10

    new-array v0, p1, [Lnet/sourceforge/jaad/aac/syntax/CCE;

    iput-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->cces:[Lnet/sourceforge/jaad/aac/syntax/CCE;

    new-array v0, p1, [Lnet/sourceforge/jaad/aac/syntax/DSE;

    iput-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->dses:[Lnet/sourceforge/jaad/aac/syntax/DSE;

    new-array p1, p1, [Lnet/sourceforge/jaad/aac/syntax/FIL;

    iput-object p1, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->fils:[Lnet/sourceforge/jaad/aac/syntax/FIL;

    invoke-virtual {p0}, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->startNewFrame()V

    return-void
.end method

.method private decodeCCE(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    iget v0, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->curCCE:I

    const/16 v1, 0x10

    if-eq v0, v1, :cond_1

    iget-object v1, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->cces:[Lnet/sourceforge/jaad/aac/syntax/CCE;

    aget-object v2, v1, v0

    if-nez v2, :cond_0

    new-instance v2, Lnet/sourceforge/jaad/aac/syntax/CCE;

    iget-object v3, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->config:Lnet/sourceforge/jaad/aac/DecoderConfig;

    invoke-virtual {v3}, Lnet/sourceforge/jaad/aac/DecoderConfig;->getFrameLength()I

    move-result v3

    invoke-direct {v2, v3}, Lnet/sourceforge/jaad/aac/syntax/CCE;-><init>(I)V

    aput-object v2, v1, v0

    :cond_0
    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->cces:[Lnet/sourceforge/jaad/aac/syntax/CCE;

    iget v1, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->curCCE:I

    aget-object v0, v0, v1

    iget-object v1, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->config:Lnet/sourceforge/jaad/aac/DecoderConfig;

    invoke-virtual {v0, p1, v1}, Lnet/sourceforge/jaad/aac/syntax/CCE;->decode(Lnet/sourceforge/jaad/aac/syntax/IBitStream;Lnet/sourceforge/jaad/aac/DecoderConfig;)V

    iget p1, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->curCCE:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->curCCE:I

    return-void

    :cond_1
    new-instance p1, Lnet/sourceforge/jaad/aac/AACException;

    const-string/jumbo v0, "too much CCE elements"

    invoke-direct {p1, v0}, Lnet/sourceforge/jaad/aac/AACException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private decodeCPE(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)Lnet/sourceforge/jaad/aac/syntax/Element;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->elements:[Lnet/sourceforge/jaad/aac/syntax/Element;

    iget v1, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->curElem:I

    aget-object v2, v0, v1

    if-nez v2, :cond_0

    new-instance v2, Lnet/sourceforge/jaad/aac/syntax/CPE;

    iget-object v3, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->config:Lnet/sourceforge/jaad/aac/DecoderConfig;

    invoke-virtual {v3}, Lnet/sourceforge/jaad/aac/DecoderConfig;->getFrameLength()I

    move-result v3

    invoke-direct {v2, v3}, Lnet/sourceforge/jaad/aac/syntax/CPE;-><init>(I)V

    aput-object v2, v0, v1

    :cond_0
    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->elements:[Lnet/sourceforge/jaad/aac/syntax/Element;

    iget v1, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->curElem:I

    aget-object v0, v0, v1

    check-cast v0, Lnet/sourceforge/jaad/aac/syntax/CPE;

    iget-object v1, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->config:Lnet/sourceforge/jaad/aac/DecoderConfig;

    invoke-virtual {v0, p1, v1}, Lnet/sourceforge/jaad/aac/syntax/CPE;->decode(Lnet/sourceforge/jaad/aac/syntax/IBitStream;Lnet/sourceforge/jaad/aac/DecoderConfig;)V

    iget p1, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->curElem:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->curElem:I

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->elements:[Lnet/sourceforge/jaad/aac/syntax/Element;

    add-int/lit8 p1, p1, -0x1

    aget-object p1, v0, p1

    return-object p1
.end method

.method private decodeDSE(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    iget v0, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->curDSE:I

    const/16 v1, 0x10

    if-eq v0, v1, :cond_1

    iget-object v1, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->dses:[Lnet/sourceforge/jaad/aac/syntax/DSE;

    aget-object v2, v1, v0

    if-nez v2, :cond_0

    new-instance v2, Lnet/sourceforge/jaad/aac/syntax/DSE;

    invoke-direct {v2}, Lnet/sourceforge/jaad/aac/syntax/DSE;-><init>()V

    aput-object v2, v1, v0

    :cond_0
    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->dses:[Lnet/sourceforge/jaad/aac/syntax/DSE;

    iget v1, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->curDSE:I

    aget-object v0, v0, v1

    invoke-virtual {v0, p1}, Lnet/sourceforge/jaad/aac/syntax/DSE;->decode(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)V

    iget p1, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->curDSE:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->curDSE:I

    return-void

    :cond_1
    new-instance p1, Lnet/sourceforge/jaad/aac/AACException;

    const-string/jumbo v0, "too much CCE elements"

    invoke-direct {p1, v0}, Lnet/sourceforge/jaad/aac/AACException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private decodeFIL(Lnet/sourceforge/jaad/aac/syntax/IBitStream;Lnet/sourceforge/jaad/aac/syntax/Element;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    iget v0, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->curFIL:I

    const/16 v1, 0x10

    if-eq v0, v1, :cond_2

    iget-object v1, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->fils:[Lnet/sourceforge/jaad/aac/syntax/FIL;

    aget-object v2, v1, v0

    if-nez v2, :cond_0

    new-instance v2, Lnet/sourceforge/jaad/aac/syntax/FIL;

    iget-object v3, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->config:Lnet/sourceforge/jaad/aac/DecoderConfig;

    invoke-virtual {v3}, Lnet/sourceforge/jaad/aac/DecoderConfig;->isSBRDownSampled()Z

    move-result v3

    invoke-direct {v2, v3}, Lnet/sourceforge/jaad/aac/syntax/FIL;-><init>(Z)V

    aput-object v2, v1, v0

    :cond_0
    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->fils:[Lnet/sourceforge/jaad/aac/syntax/FIL;

    iget v1, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->curFIL:I

    aget-object v2, v0, v1

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->config:Lnet/sourceforge/jaad/aac/DecoderConfig;

    invoke-virtual {v0}, Lnet/sourceforge/jaad/aac/DecoderConfig;->getSampleFrequency()Lnet/sourceforge/jaad/aac/SampleFrequency;

    move-result-object v5

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->config:Lnet/sourceforge/jaad/aac/DecoderConfig;

    invoke-virtual {v0}, Lnet/sourceforge/jaad/aac/DecoderConfig;->isSBREnabled()Z

    move-result v6

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->config:Lnet/sourceforge/jaad/aac/DecoderConfig;

    invoke-virtual {v0}, Lnet/sourceforge/jaad/aac/DecoderConfig;->isSmallFrameUsed()Z

    move-result v7

    move-object v3, p1

    move-object v4, p2

    invoke-virtual/range {v2 .. v7}, Lnet/sourceforge/jaad/aac/syntax/FIL;->decode(Lnet/sourceforge/jaad/aac/syntax/IBitStream;Lnet/sourceforge/jaad/aac/syntax/Element;Lnet/sourceforge/jaad/aac/SampleFrequency;ZZ)V

    iget p1, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->curFIL:I

    const/4 v0, 0x1

    add-int/2addr p1, v0

    iput p1, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->curFIL:I

    if-eqz p2, :cond_1

    invoke-virtual {p2}, Lnet/sourceforge/jaad/aac/syntax/Element;->isSBRPresent()Z

    move-result p1

    if-eqz p1, :cond_1

    iput-boolean v0, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->sbrPresent:Z

    iget-boolean p1, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->psPresent:Z

    if-nez p1, :cond_1

    invoke-virtual {p2}, Lnet/sourceforge/jaad/aac/syntax/Element;->getSBR()Lnet/sourceforge/jaad/aac/sbr/SBR;

    move-result-object p1

    invoke-virtual {p1}, Lnet/sourceforge/jaad/aac/sbr/SBR;->isPSUsed()Z

    move-result p1

    if-eqz p1, :cond_1

    iput-boolean v0, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->psPresent:Z

    :cond_1
    return-void

    :cond_2
    new-instance p1, Lnet/sourceforge/jaad/aac/AACException;

    const-string/jumbo p2, "too much FIL elements"

    invoke-direct {p1, p2}, Lnet/sourceforge/jaad/aac/AACException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private decodePCE(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->pce:Lnet/sourceforge/jaad/aac/syntax/PCE;

    invoke-virtual {v0, p1}, Lnet/sourceforge/jaad/aac/syntax/PCE;->decode(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)V

    iget-object p1, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->config:Lnet/sourceforge/jaad/aac/DecoderConfig;

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->pce:Lnet/sourceforge/jaad/aac/syntax/PCE;

    invoke-virtual {v0}, Lnet/sourceforge/jaad/aac/syntax/PCE;->getProfile()Lnet/sourceforge/jaad/aac/Profile;

    move-result-object v0

    invoke-virtual {p1, v0}, Lnet/sourceforge/jaad/aac/DecoderConfig;->setProfile(Lnet/sourceforge/jaad/aac/Profile;)V

    iget-object p1, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->config:Lnet/sourceforge/jaad/aac/DecoderConfig;

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->pce:Lnet/sourceforge/jaad/aac/syntax/PCE;

    invoke-virtual {v0}, Lnet/sourceforge/jaad/aac/syntax/PCE;->getSampleFrequency()Lnet/sourceforge/jaad/aac/SampleFrequency;

    move-result-object v0

    invoke-virtual {p1, v0}, Lnet/sourceforge/jaad/aac/DecoderConfig;->setSampleFrequency(Lnet/sourceforge/jaad/aac/SampleFrequency;)V

    iget-object p1, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->config:Lnet/sourceforge/jaad/aac/DecoderConfig;

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->pce:Lnet/sourceforge/jaad/aac/syntax/PCE;

    invoke-virtual {v0}, Lnet/sourceforge/jaad/aac/syntax/PCE;->getChannelCount()I

    move-result v0

    invoke-static {v0}, Lnet/sourceforge/jaad/aac/ChannelConfiguration;->forInt(I)Lnet/sourceforge/jaad/aac/ChannelConfiguration;

    move-result-object v0

    invoke-virtual {p1, v0}, Lnet/sourceforge/jaad/aac/DecoderConfig;->setChannelConfiguration(Lnet/sourceforge/jaad/aac/ChannelConfiguration;)V

    return-void
.end method

.method private decodeSCE_LFE(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)Lnet/sourceforge/jaad/aac/syntax/Element;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->elements:[Lnet/sourceforge/jaad/aac/syntax/Element;

    iget v1, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->curElem:I

    aget-object v2, v0, v1

    if-nez v2, :cond_0

    new-instance v2, Lnet/sourceforge/jaad/aac/syntax/SCE_LFE;

    iget-object v3, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->config:Lnet/sourceforge/jaad/aac/DecoderConfig;

    invoke-virtual {v3}, Lnet/sourceforge/jaad/aac/DecoderConfig;->getFrameLength()I

    move-result v3

    invoke-direct {v2, v3}, Lnet/sourceforge/jaad/aac/syntax/SCE_LFE;-><init>(I)V

    aput-object v2, v0, v1

    :cond_0
    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->elements:[Lnet/sourceforge/jaad/aac/syntax/Element;

    iget v1, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->curElem:I

    aget-object v0, v0, v1

    check-cast v0, Lnet/sourceforge/jaad/aac/syntax/SCE_LFE;

    iget-object v1, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->config:Lnet/sourceforge/jaad/aac/DecoderConfig;

    invoke-virtual {v0, p1, v1}, Lnet/sourceforge/jaad/aac/syntax/SCE_LFE;->decode(Lnet/sourceforge/jaad/aac/syntax/IBitStream;Lnet/sourceforge/jaad/aac/DecoderConfig;)V

    iget p1, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->curElem:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->curElem:I

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->elements:[Lnet/sourceforge/jaad/aac/syntax/Element;

    add-int/lit8 p1, p1, -0x1

    aget-object p1, v0, p1

    return-object p1
.end method

.method private processDependentCoupling(ZII[F[F)V
    .locals 8

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->cces:[Lnet/sourceforge/jaad/aac/syntax/CCE;

    array-length v3, v2

    if-ge v1, v3, :cond_5

    aget-object v2, v2, v1

    if-eqz v2, :cond_4

    invoke-virtual {v2}, Lnet/sourceforge/jaad/aac/syntax/CCE;->getCouplingPoint()I

    move-result v3

    if-ne v3, p3, :cond_4

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_1
    invoke-virtual {v2}, Lnet/sourceforge/jaad/aac/syntax/CCE;->getCoupledCount()I

    move-result v5

    if-gt v3, v5, :cond_4

    invoke-virtual {v2, v3}, Lnet/sourceforge/jaad/aac/syntax/CCE;->getCHSelect(I)I

    move-result v5

    invoke-virtual {v2, v3}, Lnet/sourceforge/jaad/aac/syntax/CCE;->isChannelPair(I)Z

    move-result v6

    const/4 v7, 0x1

    if-ne v6, p1, :cond_1

    invoke-virtual {v2, v3}, Lnet/sourceforge/jaad/aac/syntax/CCE;->getIDSelect(I)I

    move-result v6

    if-ne v6, p2, :cond_1

    if-eq v5, v7, :cond_0

    invoke-virtual {v2, v4, p4}, Lnet/sourceforge/jaad/aac/syntax/CCE;->applyDependentCoupling(I[F)V

    if-eqz v5, :cond_0

    add-int/lit8 v4, v4, 0x1

    :cond_0
    const/4 v6, 0x2

    if-eq v5, v6, :cond_3

    invoke-virtual {v2, v4, p5}, Lnet/sourceforge/jaad/aac/syntax/CCE;->applyDependentCoupling(I[F)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    :cond_1
    const/4 v6, 0x3

    if-ne v5, v6, :cond_2

    const/4 v5, 0x1

    goto :goto_2

    :cond_2
    const/4 v5, 0x0

    :goto_2
    add-int/2addr v5, v7

    add-int/2addr v4, v5

    :cond_3
    :goto_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_5
    return-void
.end method

.method private processIndependentCoupling(ZI[F[F)V
    .locals 9

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->cces:[Lnet/sourceforge/jaad/aac/syntax/CCE;

    array-length v3, v2

    if-ge v1, v3, :cond_5

    aget-object v2, v2, v1

    if-eqz v2, :cond_4

    invoke-virtual {v2}, Lnet/sourceforge/jaad/aac/syntax/CCE;->getCouplingPoint()I

    move-result v3

    const/4 v4, 0x2

    if-ne v3, v4, :cond_4

    const/4 v3, 0x0

    const/4 v5, 0x0

    :goto_1
    invoke-virtual {v2}, Lnet/sourceforge/jaad/aac/syntax/CCE;->getCoupledCount()I

    move-result v6

    if-gt v3, v6, :cond_4

    invoke-virtual {v2, v3}, Lnet/sourceforge/jaad/aac/syntax/CCE;->getCHSelect(I)I

    move-result v6

    invoke-virtual {v2, v3}, Lnet/sourceforge/jaad/aac/syntax/CCE;->isChannelPair(I)Z

    move-result v7

    const/4 v8, 0x1

    if-ne v7, p1, :cond_1

    invoke-virtual {v2, v3}, Lnet/sourceforge/jaad/aac/syntax/CCE;->getIDSelect(I)I

    move-result v7

    if-ne v7, p2, :cond_1

    if-eq v6, v8, :cond_0

    invoke-virtual {v2, v5, p3}, Lnet/sourceforge/jaad/aac/syntax/CCE;->applyIndependentCoupling(I[F)V

    if-eqz v6, :cond_0

    add-int/lit8 v5, v5, 0x1

    :cond_0
    if-eq v6, v4, :cond_3

    invoke-virtual {v2, v5, p4}, Lnet/sourceforge/jaad/aac/syntax/CCE;->applyIndependentCoupling(I[F)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    :cond_1
    const/4 v7, 0x3

    if-ne v6, v7, :cond_2

    const/4 v6, 0x1

    goto :goto_2

    :cond_2
    const/4 v6, 0x0

    :goto_2
    add-int/2addr v6, v8

    add-int/2addr v5, v6

    :cond_3
    :goto_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_5
    return-void
.end method

.method private processPair(Lnet/sourceforge/jaad/aac/syntax/CPE;Lnet/sourceforge/jaad/aac/filterbank/FilterBank;ILnet/sourceforge/jaad/aac/Profile;Lnet/sourceforge/jaad/aac/SampleFrequency;)V
    .locals 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    move-object/from16 v15, p2

    move-object/from16 v14, p4

    move-object/from16 v8, p5

    invoke-virtual/range {p1 .. p1}, Lnet/sourceforge/jaad/aac/syntax/CPE;->getLeftChannel()Lnet/sourceforge/jaad/aac/syntax/ICStream;

    move-result-object v13

    invoke-virtual/range {p1 .. p1}, Lnet/sourceforge/jaad/aac/syntax/CPE;->getRightChannel()Lnet/sourceforge/jaad/aac/syntax/ICStream;

    move-result-object v12

    invoke-virtual {v13}, Lnet/sourceforge/jaad/aac/syntax/ICStream;->getInfo()Lnet/sourceforge/jaad/aac/syntax/ICSInfo;

    move-result-object v11

    invoke-virtual {v12}, Lnet/sourceforge/jaad/aac/syntax/ICStream;->getInfo()Lnet/sourceforge/jaad/aac/syntax/ICSInfo;

    move-result-object v10

    invoke-virtual {v11}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getLTPrediction1()Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;

    move-result-object v9

    invoke-virtual/range {p1 .. p1}, Lnet/sourceforge/jaad/aac/syntax/CPE;->isCommonWindow()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {v11}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getLTPrediction2()Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;

    move-result-object v0

    goto :goto_0

    :cond_0
    invoke-virtual {v10}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getLTPrediction1()Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;

    move-result-object v0

    :goto_0
    move-object v5, v0

    invoke-virtual/range {p1 .. p1}, Lnet/sourceforge/jaad/aac/syntax/CPE;->getElementInstanceTag()I

    move-result v4

    invoke-virtual {v13}, Lnet/sourceforge/jaad/aac/syntax/ICStream;->getInvQuantData()[F

    move-result-object v3

    invoke-virtual {v12}, Lnet/sourceforge/jaad/aac/syntax/ICStream;->getInvQuantData()[F

    move-result-object v2

    invoke-virtual/range {p1 .. p1}, Lnet/sourceforge/jaad/aac/syntax/CPE;->isCommonWindow()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual/range {p1 .. p1}, Lnet/sourceforge/jaad/aac/syntax/CPE;->isMSMaskPresent()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {v7, v3, v2}, Lnet/sourceforge/jaad/aac/tools/MS;->process(Lnet/sourceforge/jaad/aac/syntax/CPE;[F[F)V

    :cond_1
    sget-object v0, Lnet/sourceforge/jaad/aac/Profile;->AAC_MAIN:Lnet/sourceforge/jaad/aac/Profile;

    invoke-virtual {v14, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {v11}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->isICPredictionPresent()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {v11}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getICPrediction()Lnet/sourceforge/jaad/aac/tools/ICPrediction;

    move-result-object v0

    invoke-virtual {v0, v13, v3, v8}, Lnet/sourceforge/jaad/aac/tools/ICPrediction;->process(Lnet/sourceforge/jaad/aac/syntax/ICStream;[FLnet/sourceforge/jaad/aac/SampleFrequency;)V

    :cond_2
    invoke-virtual {v10}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->isICPredictionPresent()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {v10}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getICPrediction()Lnet/sourceforge/jaad/aac/tools/ICPrediction;

    move-result-object v0

    invoke-virtual {v0, v12, v2, v8}, Lnet/sourceforge/jaad/aac/tools/ICPrediction;->process(Lnet/sourceforge/jaad/aac/syntax/ICStream;[FLnet/sourceforge/jaad/aac/SampleFrequency;)V

    :cond_3
    invoke-static {v7, v3, v2}, Lnet/sourceforge/jaad/aac/tools/IS;->process(Lnet/sourceforge/jaad/aac/syntax/CPE;[F[F)V

    invoke-static/range {p4 .. p4}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->isLTPProfile(Lnet/sourceforge/jaad/aac/Profile;)Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-virtual {v11}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->isLTPrediction1Present()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-virtual {v9, v13, v3, v15, v8}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->process(Lnet/sourceforge/jaad/aac/syntax/ICStream;[FLnet/sourceforge/jaad/aac/filterbank/FilterBank;Lnet/sourceforge/jaad/aac/SampleFrequency;)V

    :cond_4
    invoke-virtual/range {p1 .. p1}, Lnet/sourceforge/jaad/aac/syntax/CPE;->isCommonWindow()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-virtual {v11}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->isLTPrediction2Present()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-virtual {v5, v12, v2, v15, v8}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->process(Lnet/sourceforge/jaad/aac/syntax/ICStream;[FLnet/sourceforge/jaad/aac/filterbank/FilterBank;Lnet/sourceforge/jaad/aac/SampleFrequency;)V

    goto :goto_1

    :cond_5
    invoke-virtual {v10}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->isLTPrediction1Present()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-virtual {v5, v12, v2, v15, v8}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->process(Lnet/sourceforge/jaad/aac/syntax/ICStream;[FLnet/sourceforge/jaad/aac/filterbank/FilterBank;Lnet/sourceforge/jaad/aac/SampleFrequency;)V

    :cond_6
    :goto_1
    const/4 v1, 0x1

    const/16 v16, 0x0

    move-object/from16 v0, p0

    move-object/from16 v17, v2

    move v2, v4

    move-object/from16 v18, v3

    move/from16 v3, v16

    move/from16 v16, v4

    move-object/from16 v4, v18

    move-object v7, v5

    move-object/from16 v5, v17

    invoke-direct/range {v0 .. v5}, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->processDependentCoupling(ZII[F[F)V

    invoke-virtual {v13}, Lnet/sourceforge/jaad/aac/syntax/ICStream;->isTNSDataPresent()Z

    move-result v0

    const/4 v5, 0x0

    if-eqz v0, :cond_7

    invoke-virtual {v13}, Lnet/sourceforge/jaad/aac/syntax/ICStream;->getTNS()Lnet/sourceforge/jaad/aac/tools/TNS;

    move-result-object v0

    move-object/from16 v4, v18

    invoke-virtual {v0, v13, v4, v8, v5}, Lnet/sourceforge/jaad/aac/tools/TNS;->process(Lnet/sourceforge/jaad/aac/syntax/ICStream;[FLnet/sourceforge/jaad/aac/SampleFrequency;Z)V

    goto :goto_2

    :cond_7
    move-object/from16 v4, v18

    :goto_2
    invoke-virtual {v12}, Lnet/sourceforge/jaad/aac/syntax/ICStream;->isTNSDataPresent()Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-virtual {v12}, Lnet/sourceforge/jaad/aac/syntax/ICStream;->getTNS()Lnet/sourceforge/jaad/aac/tools/TNS;

    move-result-object v0

    move-object/from16 v3, v17

    invoke-virtual {v0, v12, v3, v8, v5}, Lnet/sourceforge/jaad/aac/tools/TNS;->process(Lnet/sourceforge/jaad/aac/syntax/ICStream;[FLnet/sourceforge/jaad/aac/SampleFrequency;Z)V

    goto :goto_3

    :cond_8
    move-object/from16 v3, v17

    :goto_3
    const/4 v1, 0x1

    const/4 v8, 0x1

    move-object/from16 v0, p0

    move/from16 v2, v16

    move-object/from16 v17, v3

    move v3, v8

    move-object v8, v4

    move-object/from16 v18, v7

    const/4 v7, 0x0

    move-object/from16 v5, v17

    invoke-direct/range {v0 .. v5}, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->processDependentCoupling(ZII[F[F)V

    invoke-virtual {v11}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getWindowSequence()Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;

    move-result-object v0

    invoke-virtual {v11, v1}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getWindowShape(I)I

    move-result v2

    invoke-virtual {v11, v7}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getWindowShape(I)I

    move-result v3

    iget-object v4, v6, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->data:[[F

    aget-object v4, v4, p3

    move-object v5, v8

    move-object/from16 v8, p2

    move-object/from16 v19, v9

    move-object v9, v0

    move-object v0, v10

    move v10, v2

    move-object v2, v11

    move v11, v3

    move-object v3, v12

    move-object v12, v5

    move-object/from16 v20, v13

    move-object v13, v4

    move-object v4, v14

    move/from16 v14, p3

    invoke-virtual/range {v8 .. v14}, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->process(Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;II[F[FI)V

    invoke-virtual {v0}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getWindowSequence()Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;

    move-result-object v9

    invoke-virtual {v0, v1}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getWindowShape(I)I

    move-result v10

    invoke-virtual {v0, v7}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getWindowShape(I)I

    move-result v11

    iget-object v8, v6, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->data:[[F

    add-int/lit8 v14, p3, 0x1

    aget-object v13, v8, v14

    move-object/from16 v8, p2

    move-object/from16 v12, v17

    move/from16 p5, v14

    invoke-virtual/range {v8 .. v14}, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->process(Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;II[F[FI)V

    invoke-static/range {p4 .. p4}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->isLTPProfile(Lnet/sourceforge/jaad/aac/Profile;)Z

    move-result v8

    if-eqz v8, :cond_9

    iget-object v8, v6, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->data:[[F

    aget-object v8, v8, p3

    invoke-virtual/range {p2 .. p3}, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->getOverlap(I)[F

    move-result-object v9

    move-object/from16 v10, v19

    invoke-virtual {v10, v8, v9, v4}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->updateState([F[FLnet/sourceforge/jaad/aac/Profile;)V

    iget-object v8, v6, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->data:[[F

    move/from16 v9, p5

    aget-object v8, v8, v9

    invoke-virtual {v15, v9}, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->getOverlap(I)[F

    move-result-object v10

    move-object/from16 v11, v18

    invoke-virtual {v11, v8, v10, v4}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->updateState([F[FLnet/sourceforge/jaad/aac/Profile;)V

    goto :goto_4

    :cond_9
    move/from16 v9, p5

    :goto_4
    iget-object v4, v6, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->data:[[F

    aget-object v8, v4, p3

    aget-object v4, v4, v9

    move/from16 v10, v16

    invoke-direct {v6, v1, v10, v8, v4}, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->processIndependentCoupling(ZI[F[F)V

    invoke-virtual/range {v20 .. v20}, Lnet/sourceforge/jaad/aac/syntax/ICStream;->isGainControlPresent()Z

    move-result v4

    if-eqz v4, :cond_a

    invoke-virtual/range {v20 .. v20}, Lnet/sourceforge/jaad/aac/syntax/ICStream;->getGainControl()Lnet/sourceforge/jaad/aac/gain/GainControl;

    move-result-object v4

    invoke-virtual {v2, v1}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getWindowShape(I)I

    move-result v8

    invoke-virtual {v2, v7}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getWindowShape(I)I

    move-result v10

    invoke-virtual {v2}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getWindowSequence()Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;

    move-result-object v2

    invoke-virtual {v4, v5, v8, v10, v2}, Lnet/sourceforge/jaad/aac/gain/GainControl;->process([FIILnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;)V

    :cond_a
    invoke-virtual {v3}, Lnet/sourceforge/jaad/aac/syntax/ICStream;->isGainControlPresent()Z

    move-result v2

    if-eqz v2, :cond_b

    invoke-virtual {v3}, Lnet/sourceforge/jaad/aac/syntax/ICStream;->getGainControl()Lnet/sourceforge/jaad/aac/gain/GainControl;

    move-result-object v2

    invoke-virtual {v0, v1}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getWindowShape(I)I

    move-result v1

    invoke-virtual {v0, v7}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getWindowShape(I)I

    move-result v3

    invoke-virtual {v0}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getWindowSequence()Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;

    move-result-object v0

    move-object/from16 v4, v17

    invoke-virtual {v2, v4, v1, v3, v0}, Lnet/sourceforge/jaad/aac/gain/GainControl;->process([FIILnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;)V

    :cond_b
    iget-boolean v0, v6, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->sbrPresent:Z

    if-eqz v0, :cond_d

    iget-object v0, v6, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->config:Lnet/sourceforge/jaad/aac/DecoderConfig;

    invoke-virtual {v0}, Lnet/sourceforge/jaad/aac/DecoderConfig;->isSBREnabled()Z

    move-result v0

    if-eqz v0, :cond_d

    iget-object v0, v6, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->data:[[F

    aget-object v0, v0, p3

    array-length v0, v0

    iget-object v1, v6, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->config:Lnet/sourceforge/jaad/aac/DecoderConfig;

    invoke-virtual {v1}, Lnet/sourceforge/jaad/aac/DecoderConfig;->getFrameLength()I

    move-result v1

    if-ne v0, v1, :cond_c

    const-string v0, "SBR data present, but buffer has normal size!"

    invoke-static {v0}, Lorg/jcodec/common/logging/Logger;->warn(Ljava/lang/String;)V

    :cond_c
    invoke-virtual/range {p1 .. p1}, Lnet/sourceforge/jaad/aac/syntax/CPE;->getSBR()Lnet/sourceforge/jaad/aac/sbr/SBR;

    move-result-object v0

    iget-object v1, v6, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->data:[[F

    aget-object v2, v1, p3

    aget-object v1, v1, v9

    invoke-virtual {v0, v2, v1, v7}, Lnet/sourceforge/jaad/aac/sbr/SBR;->_process([F[FZ)I

    :cond_d
    return-void
.end method

.method private processSingle(Lnet/sourceforge/jaad/aac/syntax/SCE_LFE;Lnet/sourceforge/jaad/aac/filterbank/FilterBank;ILnet/sourceforge/jaad/aac/Profile;Lnet/sourceforge/jaad/aac/SampleFrequency;)I
    .locals 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    move-object/from16 v6, p0

    move-object/from16 v14, p4

    move-object/from16 v7, p5

    invoke-virtual/range {p1 .. p1}, Lnet/sourceforge/jaad/aac/syntax/SCE_LFE;->getICStream()Lnet/sourceforge/jaad/aac/syntax/ICStream;

    move-result-object v15

    invoke-virtual {v15}, Lnet/sourceforge/jaad/aac/syntax/ICStream;->getInfo()Lnet/sourceforge/jaad/aac/syntax/ICSInfo;

    move-result-object v13

    invoke-virtual {v13}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getLTPrediction1()Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;

    move-result-object v12

    invoke-virtual/range {p1 .. p1}, Lnet/sourceforge/jaad/aac/syntax/SCE_LFE;->getElementInstanceTag()I

    move-result v11

    invoke-virtual {v15}, Lnet/sourceforge/jaad/aac/syntax/ICStream;->getInvQuantData()[F

    move-result-object v10

    sget-object v0, Lnet/sourceforge/jaad/aac/Profile;->AAC_MAIN:Lnet/sourceforge/jaad/aac/Profile;

    invoke-virtual {v14, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {v13}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->isICPredictionPresent()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {v13}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getICPrediction()Lnet/sourceforge/jaad/aac/tools/ICPrediction;

    move-result-object v0

    invoke-virtual {v0, v15, v10, v7}, Lnet/sourceforge/jaad/aac/tools/ICPrediction;->process(Lnet/sourceforge/jaad/aac/syntax/ICStream;[FLnet/sourceforge/jaad/aac/SampleFrequency;)V

    :cond_0
    invoke-static/range {p4 .. p4}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->isLTPProfile(Lnet/sourceforge/jaad/aac/Profile;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {v13}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->isLTPrediction1Present()Z

    move-result v0

    if-eqz v0, :cond_1

    move-object/from16 v9, p2

    invoke-virtual {v12, v15, v10, v9, v7}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->process(Lnet/sourceforge/jaad/aac/syntax/ICStream;[FLnet/sourceforge/jaad/aac/filterbank/FilterBank;Lnet/sourceforge/jaad/aac/SampleFrequency;)V

    goto :goto_0

    :cond_1
    move-object/from16 v9, p2

    :goto_0
    const/4 v1, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x0

    move-object/from16 v0, p0

    move v2, v11

    move-object v4, v10

    invoke-direct/range {v0 .. v5}, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->processDependentCoupling(ZII[F[F)V

    invoke-virtual {v15}, Lnet/sourceforge/jaad/aac/syntax/ICStream;->isTNSDataPresent()Z

    move-result v0

    const/4 v8, 0x0

    if-eqz v0, :cond_2

    invoke-virtual {v15}, Lnet/sourceforge/jaad/aac/syntax/ICStream;->getTNS()Lnet/sourceforge/jaad/aac/tools/TNS;

    move-result-object v0

    invoke-virtual {v0, v15, v10, v7, v8}, Lnet/sourceforge/jaad/aac/tools/TNS;->process(Lnet/sourceforge/jaad/aac/syntax/ICStream;[FLnet/sourceforge/jaad/aac/SampleFrequency;Z)V

    :cond_2
    const/4 v1, 0x0

    const/4 v3, 0x1

    const/4 v5, 0x0

    move-object/from16 v0, p0

    move v2, v11

    move-object v4, v10

    invoke-direct/range {v0 .. v5}, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->processDependentCoupling(ZII[F[F)V

    invoke-virtual {v13}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getWindowSequence()Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v13, v1}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getWindowShape(I)I

    move-result v2

    invoke-virtual {v13, v8}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getWindowShape(I)I

    move-result v3

    iget-object v4, v6, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->data:[[F

    aget-object v4, v4, p3

    move-object/from16 v7, p2

    const/4 v5, 0x0

    move-object v8, v0

    move v9, v2

    move-object v0, v10

    move v10, v3

    move v2, v11

    move-object v11, v0

    move-object v3, v12

    move-object v12, v4

    move-object v4, v13

    move/from16 v13, p3

    invoke-virtual/range {v7 .. v13}, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->process(Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;II[F[FI)V

    invoke-static/range {p4 .. p4}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->isLTPProfile(Lnet/sourceforge/jaad/aac/Profile;)Z

    move-result v7

    if-eqz v7, :cond_3

    iget-object v7, v6, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->data:[[F

    aget-object v7, v7, p3

    invoke-virtual/range {p2 .. p3}, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->getOverlap(I)[F

    move-result-object v8

    invoke-virtual {v3, v7, v8, v14}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$LTPrediction;->updateState([F[FLnet/sourceforge/jaad/aac/Profile;)V

    :cond_3
    iget-object v3, v6, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->data:[[F

    aget-object v3, v3, p3

    const/4 v7, 0x0

    invoke-direct {v6, v5, v2, v3, v7}, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->processIndependentCoupling(ZI[F[F)V

    invoke-virtual {v15}, Lnet/sourceforge/jaad/aac/syntax/ICStream;->isGainControlPresent()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-virtual {v15}, Lnet/sourceforge/jaad/aac/syntax/ICStream;->getGainControl()Lnet/sourceforge/jaad/aac/gain/GainControl;

    move-result-object v2

    invoke-virtual {v4, v1}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getWindowShape(I)I

    move-result v3

    invoke-virtual {v4, v5}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getWindowShape(I)I

    move-result v7

    invoke-virtual {v4}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getWindowSequence()Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;

    move-result-object v4

    invoke-virtual {v2, v0, v3, v7, v4}, Lnet/sourceforge/jaad/aac/gain/GainControl;->process([FIILnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;)V

    :cond_4
    iget-boolean v0, v6, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->sbrPresent:Z

    if-eqz v0, :cond_7

    iget-object v0, v6, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->config:Lnet/sourceforge/jaad/aac/DecoderConfig;

    invoke-virtual {v0}, Lnet/sourceforge/jaad/aac/DecoderConfig;->isSBREnabled()Z

    move-result v0

    if-eqz v0, :cond_7

    iget-object v0, v6, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->data:[[F

    aget-object v0, v0, p3

    array-length v0, v0

    iget-object v2, v6, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->config:Lnet/sourceforge/jaad/aac/DecoderConfig;

    invoke-virtual {v2}, Lnet/sourceforge/jaad/aac/DecoderConfig;->getFrameLength()I

    move-result v2

    if-ne v0, v2, :cond_5

    const-string v0, "SBR data present, but buffer has normal size!"

    invoke-static {v0}, Lorg/jcodec/common/logging/Logger;->warn(Ljava/lang/String;)V

    :cond_5
    invoke-virtual/range {p1 .. p1}, Lnet/sourceforge/jaad/aac/syntax/SCE_LFE;->getSBR()Lnet/sourceforge/jaad/aac/sbr/SBR;

    move-result-object v0

    invoke-virtual {v0}, Lnet/sourceforge/jaad/aac/sbr/SBR;->isPSUsed()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-virtual/range {p1 .. p1}, Lnet/sourceforge/jaad/aac/syntax/SCE_LFE;->getSBR()Lnet/sourceforge/jaad/aac/sbr/SBR;

    move-result-object v0

    iget-object v2, v6, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->data:[[F

    aget-object v3, v2, p3

    add-int/lit8 v1, p3, 0x1

    aget-object v1, v2, v1

    invoke-virtual {v0, v3, v1, v5}, Lnet/sourceforge/jaad/aac/sbr/SBR;->_process([F[FZ)I

    const/4 v1, 0x2

    goto :goto_1

    :cond_6
    invoke-virtual/range {p1 .. p1}, Lnet/sourceforge/jaad/aac/syntax/SCE_LFE;->getSBR()Lnet/sourceforge/jaad/aac/sbr/SBR;

    move-result-object v0

    iget-object v2, v6, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->data:[[F

    aget-object v2, v2, p3

    invoke-virtual {v0, v2, v5}, Lnet/sourceforge/jaad/aac/sbr/SBR;->process([FZ)I

    :cond_7
    :goto_1
    return v1
.end method


# virtual methods
.method public decode(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->getPosition()I

    move-result v0

    iget-object v1, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->config:Lnet/sourceforge/jaad/aac/DecoderConfig;

    invoke-virtual {v1}, Lnet/sourceforge/jaad/aac/DecoderConfig;->getProfile()Lnet/sourceforge/jaad/aac/Profile;

    move-result-object v1

    invoke-virtual {v1}, Lnet/sourceforge/jaad/aac/Profile;->isErrorResilientProfile()Z

    move-result v1

    if-nez v1, :cond_1

    const/4 v1, 0x0

    :goto_0
    move-object v2, v1

    :goto_1
    const/4 v3, 0x3

    invoke-interface {p1, v3}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v3

    const/4 v4, 0x7

    if-eq v3, v4, :cond_0

    packed-switch v3, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    const-string v3, "FIL"

    invoke-static {v3}, Lorg/jcodec/common/logging/Logger;->debug(Ljava/lang/String;)V

    invoke-direct {p0, p1, v2}, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->decodeFIL(Lnet/sourceforge/jaad/aac/syntax/IBitStream;Lnet/sourceforge/jaad/aac/syntax/Element;)V

    goto :goto_0

    :pswitch_1
    const-string v2, "PCE"

    invoke-static {v2}, Lorg/jcodec/common/logging/Logger;->debug(Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->decodePCE(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)V

    goto :goto_0

    :pswitch_2
    const-string v2, "DSE"

    invoke-static {v2}, Lorg/jcodec/common/logging/Logger;->debug(Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->decodeDSE(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)V

    goto :goto_0

    :pswitch_3
    const-string v2, "CCE"

    invoke-static {v2}, Lorg/jcodec/common/logging/Logger;->debug(Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->decodeCCE(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)V

    goto :goto_0

    :pswitch_4
    const-string v2, "CPE"

    invoke-static {v2}, Lorg/jcodec/common/logging/Logger;->debug(Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->decodeCPE(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)Lnet/sourceforge/jaad/aac/syntax/Element;

    move-result-object v2

    goto :goto_1

    :pswitch_5
    const-string v2, "SCE"

    invoke-static {v2}, Lorg/jcodec/common/logging/Logger;->debug(Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->decodeSCE_LFE(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)Lnet/sourceforge/jaad/aac/syntax/Element;

    move-result-object v2

    goto :goto_1

    :cond_0
    const-string v1, "END"

    invoke-static {v1}, Lorg/jcodec/common/logging/Logger;->debug(Ljava/lang/String;)V

    goto :goto_2

    :cond_1
    iget-object v1, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->config:Lnet/sourceforge/jaad/aac/DecoderConfig;

    invoke-virtual {v1}, Lnet/sourceforge/jaad/aac/DecoderConfig;->getChannelConfiguration()Lnet/sourceforge/jaad/aac/ChannelConfiguration;

    move-result-object v1

    sget-object v2, Lnet/sourceforge/jaad/aac/ChannelConfiguration;->CHANNEL_CONFIG_MONO:Lnet/sourceforge/jaad/aac/ChannelConfiguration;

    if-ne v2, v1, :cond_2

    invoke-direct {p0, p1}, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->decodeSCE_LFE(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)Lnet/sourceforge/jaad/aac/syntax/Element;

    goto :goto_2

    :cond_2
    sget-object v2, Lnet/sourceforge/jaad/aac/ChannelConfiguration;->CHANNEL_CONFIG_STEREO:Lnet/sourceforge/jaad/aac/ChannelConfiguration;

    if-ne v2, v1, :cond_3

    invoke-direct {p0, p1}, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->decodeCPE(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)Lnet/sourceforge/jaad/aac/syntax/Element;

    goto :goto_2

    :cond_3
    sget-object v2, Lnet/sourceforge/jaad/aac/ChannelConfiguration;->CHANNEL_CONFIG_STEREO_PLUS_CENTER:Lnet/sourceforge/jaad/aac/ChannelConfiguration;

    if-ne v2, v1, :cond_4

    invoke-direct {p0, p1}, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->decodeSCE_LFE(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)Lnet/sourceforge/jaad/aac/syntax/Element;

    invoke-direct {p0, p1}, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->decodeCPE(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)Lnet/sourceforge/jaad/aac/syntax/Element;

    goto :goto_2

    :cond_4
    sget-object v2, Lnet/sourceforge/jaad/aac/ChannelConfiguration;->CHANNEL_CONFIG_STEREO_PLUS_CENTER_PLUS_REAR_MONO:Lnet/sourceforge/jaad/aac/ChannelConfiguration;

    if-ne v2, v1, :cond_5

    invoke-direct {p0, p1}, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->decodeSCE_LFE(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)Lnet/sourceforge/jaad/aac/syntax/Element;

    invoke-direct {p0, p1}, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->decodeCPE(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)Lnet/sourceforge/jaad/aac/syntax/Element;

    invoke-direct {p0, p1}, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->decodeSCE_LFE(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)Lnet/sourceforge/jaad/aac/syntax/Element;

    goto :goto_2

    :cond_5
    sget-object v2, Lnet/sourceforge/jaad/aac/ChannelConfiguration;->CHANNEL_CONFIG_FIVE:Lnet/sourceforge/jaad/aac/ChannelConfiguration;

    if-ne v2, v1, :cond_6

    invoke-direct {p0, p1}, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->decodeSCE_LFE(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)Lnet/sourceforge/jaad/aac/syntax/Element;

    invoke-direct {p0, p1}, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->decodeCPE(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)Lnet/sourceforge/jaad/aac/syntax/Element;

    invoke-direct {p0, p1}, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->decodeCPE(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)Lnet/sourceforge/jaad/aac/syntax/Element;

    goto :goto_2

    :cond_6
    sget-object v2, Lnet/sourceforge/jaad/aac/ChannelConfiguration;->CHANNEL_CONFIG_FIVE_PLUS_ONE:Lnet/sourceforge/jaad/aac/ChannelConfiguration;

    if-ne v2, v1, :cond_7

    invoke-direct {p0, p1}, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->decodeSCE_LFE(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)Lnet/sourceforge/jaad/aac/syntax/Element;

    invoke-direct {p0, p1}, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->decodeCPE(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)Lnet/sourceforge/jaad/aac/syntax/Element;

    invoke-direct {p0, p1}, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->decodeCPE(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)Lnet/sourceforge/jaad/aac/syntax/Element;

    invoke-direct {p0, p1}, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->decodeSCE_LFE(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)Lnet/sourceforge/jaad/aac/syntax/Element;

    goto :goto_2

    :cond_7
    sget-object v2, Lnet/sourceforge/jaad/aac/ChannelConfiguration;->CHANNEL_CONFIG_SEVEN_PLUS_ONE:Lnet/sourceforge/jaad/aac/ChannelConfiguration;

    if-ne v2, v1, :cond_8

    invoke-direct {p0, p1}, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->decodeSCE_LFE(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)Lnet/sourceforge/jaad/aac/syntax/Element;

    invoke-direct {p0, p1}, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->decodeCPE(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)Lnet/sourceforge/jaad/aac/syntax/Element;

    invoke-direct {p0, p1}, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->decodeCPE(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)Lnet/sourceforge/jaad/aac/syntax/Element;

    invoke-direct {p0, p1}, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->decodeCPE(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)Lnet/sourceforge/jaad/aac/syntax/Element;

    invoke-direct {p0, p1}, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->decodeSCE_LFE(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)Lnet/sourceforge/jaad/aac/syntax/Element;

    :goto_2
    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->byteAlign()V

    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->getPosition()I

    move-result p1

    sub-int/2addr p1, v0

    iput p1, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->bitsRead:I

    return-void

    :cond_8
    new-instance p1, Lnet/sourceforge/jaad/aac/AACException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "unsupported channel configuration for error resilience: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Lnet/sourceforge/jaad/aac/AACException;-><init>(Ljava/lang/String;)V

    goto :goto_4

    :goto_3
    throw p1

    :goto_4
    goto :goto_3

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_5
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public process(Lnet/sourceforge/jaad/aac/filterbank/FilterBank;)V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->config:Lnet/sourceforge/jaad/aac/DecoderConfig;

    invoke-virtual {v0}, Lnet/sourceforge/jaad/aac/DecoderConfig;->getProfile()Lnet/sourceforge/jaad/aac/Profile;

    move-result-object v0

    iget-object v1, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->config:Lnet/sourceforge/jaad/aac/DecoderConfig;

    invoke-virtual {v1}, Lnet/sourceforge/jaad/aac/DecoderConfig;->getSampleFrequency()Lnet/sourceforge/jaad/aac/SampleFrequency;

    move-result-object v7

    iget-object v1, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->config:Lnet/sourceforge/jaad/aac/DecoderConfig;

    invoke-virtual {v1}, Lnet/sourceforge/jaad/aac/DecoderConfig;->getChannelConfiguration()Lnet/sourceforge/jaad/aac/ChannelConfiguration;

    move-result-object v1

    invoke-virtual {v1}, Lnet/sourceforge/jaad/aac/ChannelConfiguration;->getChannelCount()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    iget-boolean v3, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->psPresent:Z

    if-eqz v3, :cond_0

    add-int/lit8 v1, v1, 0x1

    :cond_0
    move v8, v1

    iget-boolean v1, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->sbrPresent:Z

    const/4 v3, 0x2

    if-eqz v1, :cond_1

    const/4 v1, 0x2

    goto :goto_0

    :cond_1
    const/4 v1, 0x1

    :goto_0
    iget-object v4, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->data:[[F

    const/4 v5, 0x0

    if-eqz v4, :cond_2

    array-length v4, v4

    if-ne v8, v4, :cond_2

    iget-object v4, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->config:Lnet/sourceforge/jaad/aac/DecoderConfig;

    invoke-virtual {v4}, Lnet/sourceforge/jaad/aac/DecoderConfig;->getFrameLength()I

    move-result v4

    mul-int v4, v4, v1

    iget-object v6, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->data:[[F

    aget-object v6, v6, v5

    array-length v6, v6

    if-eq v4, v6, :cond_3

    :cond_2
    iget-object v4, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->config:Lnet/sourceforge/jaad/aac/DecoderConfig;

    invoke-virtual {v4}, Lnet/sourceforge/jaad/aac/DecoderConfig;->getFrameLength()I

    move-result v4

    mul-int v1, v1, v4

    new-array v3, v3, [I

    aput v1, v3, v2

    aput v8, v3, v5

    sget-object v1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[F

    iput-object v1, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->data:[[F

    :cond_3
    const/4 v9, 0x0

    const/4 v10, 0x0

    :goto_1
    iget-object v1, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->elements:[Lnet/sourceforge/jaad/aac/syntax/Element;

    array-length v2, v1

    if-ge v9, v2, :cond_8

    if-ge v10, v8, :cond_8

    aget-object v1, v1, v9

    if-nez v1, :cond_4

    goto :goto_2

    :cond_4
    instance-of v2, v1, Lnet/sourceforge/jaad/aac/syntax/SCE_LFE;

    if-eqz v2, :cond_5

    move-object v2, v1

    check-cast v2, Lnet/sourceforge/jaad/aac/syntax/SCE_LFE;

    move-object v1, p0

    move-object v3, p1

    move v4, v10

    move-object v5, v0

    move-object v6, v7

    invoke-direct/range {v1 .. v6}, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->processSingle(Lnet/sourceforge/jaad/aac/syntax/SCE_LFE;Lnet/sourceforge/jaad/aac/filterbank/FilterBank;ILnet/sourceforge/jaad/aac/Profile;Lnet/sourceforge/jaad/aac/SampleFrequency;)I

    move-result v1

    add-int/2addr v10, v1

    goto :goto_2

    :cond_5
    instance-of v2, v1, Lnet/sourceforge/jaad/aac/syntax/CPE;

    if-eqz v2, :cond_6

    move-object v2, v1

    check-cast v2, Lnet/sourceforge/jaad/aac/syntax/CPE;

    move-object v1, p0

    move-object v3, p1

    move v4, v10

    move-object v5, v0

    move-object v6, v7

    invoke-direct/range {v1 .. v6}, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->processPair(Lnet/sourceforge/jaad/aac/syntax/CPE;Lnet/sourceforge/jaad/aac/filterbank/FilterBank;ILnet/sourceforge/jaad/aac/Profile;Lnet/sourceforge/jaad/aac/SampleFrequency;)V

    add-int/lit8 v10, v10, 0x2

    goto :goto_2

    :cond_6
    instance-of v2, v1, Lnet/sourceforge/jaad/aac/syntax/CCE;

    if-eqz v2, :cond_7

    check-cast v1, Lnet/sourceforge/jaad/aac/syntax/CCE;

    invoke-virtual {v1}, Lnet/sourceforge/jaad/aac/syntax/CCE;->process()V

    add-int/lit8 v10, v10, 0x1

    :cond_7
    :goto_2
    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    :cond_8
    return-void
.end method

.method public sendToOutput(Lnet/sourceforge/jaad/aac/SampleBuffer;)V
    .locals 14

    invoke-virtual {p1}, Lnet/sourceforge/jaad/aac/SampleBuffer;->isBigEndian()Z

    move-result v0

    iget-object v1, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->data:[[F

    array-length v5, v1

    iget-boolean v1, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->sbrPresent:Z

    const/4 v2, 0x2

    if-eqz v1, :cond_0

    iget-object v1, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->config:Lnet/sourceforge/jaad/aac/DecoderConfig;

    invoke-virtual {v1}, Lnet/sourceforge/jaad/aac/DecoderConfig;->isSBREnabled()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x2

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    :goto_0
    iget-object v3, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->config:Lnet/sourceforge/jaad/aac/DecoderConfig;

    invoke-virtual {v3}, Lnet/sourceforge/jaad/aac/DecoderConfig;->getFrameLength()I

    move-result v3

    mul-int v3, v3, v1

    iget-object v4, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->config:Lnet/sourceforge/jaad/aac/DecoderConfig;

    invoke-virtual {v4}, Lnet/sourceforge/jaad/aac/DecoderConfig;->getSampleFrequency()Lnet/sourceforge/jaad/aac/SampleFrequency;

    move-result-object v4

    invoke-virtual {v4}, Lnet/sourceforge/jaad/aac/SampleFrequency;->getFrequency()I

    move-result v4

    mul-int v4, v4, v1

    invoke-virtual {p1}, Lnet/sourceforge/jaad/aac/SampleBuffer;->getData()[B

    move-result-object v1

    array-length v6, v1

    mul-int v7, v5, v3

    mul-int/lit8 v7, v7, 0x2

    if-eq v6, v7, :cond_1

    new-array v1, v7, [B

    :cond_1
    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_1
    if-ge v7, v5, :cond_4

    iget-object v8, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->data:[[F

    aget-object v8, v8, v7

    const/4 v9, 0x0

    :goto_2
    if-ge v9, v3, :cond_3

    aget v10, v8, v9

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v10

    const/16 v11, 0x7fff

    invoke-static {v10, v11}, Ljava/lang/Math;->min(II)I

    move-result v10

    const/16 v11, -0x8000

    invoke-static {v10, v11}, Ljava/lang/Math;->max(II)I

    move-result v10

    int-to-short v10, v10

    mul-int v11, v9, v5

    add-int/2addr v11, v7

    mul-int/lit8 v11, v11, 0x2

    if-eqz v0, :cond_2

    shr-int/lit8 v12, v10, 0x8

    and-int/lit16 v12, v12, 0xff

    int-to-byte v12, v12

    aput-byte v12, v1, v11

    add-int/lit8 v11, v11, 0x1

    and-int/lit16 v10, v10, 0xff

    int-to-byte v10, v10

    aput-byte v10, v1, v11

    goto :goto_3

    :cond_2
    add-int/lit8 v12, v11, 0x1

    shr-int/lit8 v13, v10, 0x8

    and-int/lit16 v13, v13, 0xff

    int-to-byte v13, v13

    aput-byte v13, v1, v12

    and-int/lit16 v10, v10, 0xff

    int-to-byte v10, v10

    aput-byte v10, v1, v11

    :goto_3
    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    :cond_3
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_4
    const/16 v6, 0x10

    iget v7, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->bitsRead:I

    move-object v2, p1

    move-object v3, v1

    invoke-virtual/range {v2 .. v7}, Lnet/sourceforge/jaad/aac/SampleBuffer;->setData([BIIII)V

    return-void
.end method

.method public final startNewFrame()V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->curElem:I

    iput v0, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->curCCE:I

    iput v0, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->curDSE:I

    iput v0, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->curFIL:I

    iput-boolean v0, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->sbrPresent:Z

    iput-boolean v0, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->psPresent:Z

    iput v0, p0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->bitsRead:I

    return-void
.end method
