.class public Lnet/sourceforge/jaad/aac/syntax/PCE;
.super Lnet/sourceforge/jaad/aac/syntax/Element;
.source "PCE.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/sourceforge/jaad/aac/syntax/PCE$CCE;,
        Lnet/sourceforge/jaad/aac/syntax/PCE$TaggedElement;
    }
.end annotation


# static fields
.field private static final MAX_ASSOC_DATA_ELEMENTS:I = 0x8

.field private static final MAX_BACK_CHANNEL_ELEMENTS:I = 0x10

.field private static final MAX_FRONT_CHANNEL_ELEMENTS:I = 0x10

.field private static final MAX_LFE_CHANNEL_ELEMENTS:I = 0x4

.field private static final MAX_SIDE_CHANNEL_ELEMENTS:I = 0x10

.field private static final MAX_VALID_CC_ELEMENTS:I = 0x10


# instance fields
.field private final assocDataElementTags:[I

.field private assocDataElementsCount:I

.field private backChannelElementsCount:I

.field private final backElements:[Lnet/sourceforge/jaad/aac/syntax/PCE$TaggedElement;

.field private final ccElements:[Lnet/sourceforge/jaad/aac/syntax/PCE$CCE;

.field private commentFieldData:[B

.field private frontChannelElementsCount:I

.field private final frontElements:[Lnet/sourceforge/jaad/aac/syntax/PCE$TaggedElement;

.field private lfeChannelElementsCount:I

.field private final lfeElementTags:[I

.field private matrixMixdownIDX:I

.field private matrixMixdownIDXPresent:Z

.field private monoMixdown:Z

.field private monoMixdownElementNumber:I

.field private profile:Lnet/sourceforge/jaad/aac/Profile;

.field private pseudoSurround:Z

.field private sampleFrequency:Lnet/sourceforge/jaad/aac/SampleFrequency;

.field private sideChannelElementsCount:I

.field private final sideElements:[Lnet/sourceforge/jaad/aac/syntax/PCE$TaggedElement;

.field private stereoMixdown:Z

.field private stereoMixdownElementNumber:I

.field private validCCElementsCount:I


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Lnet/sourceforge/jaad/aac/syntax/Element;-><init>()V

    const/16 v0, 0x10

    new-array v1, v0, [Lnet/sourceforge/jaad/aac/syntax/PCE$TaggedElement;

    iput-object v1, p0, Lnet/sourceforge/jaad/aac/syntax/PCE;->frontElements:[Lnet/sourceforge/jaad/aac/syntax/PCE$TaggedElement;

    new-array v1, v0, [Lnet/sourceforge/jaad/aac/syntax/PCE$TaggedElement;

    iput-object v1, p0, Lnet/sourceforge/jaad/aac/syntax/PCE;->sideElements:[Lnet/sourceforge/jaad/aac/syntax/PCE$TaggedElement;

    new-array v1, v0, [Lnet/sourceforge/jaad/aac/syntax/PCE$TaggedElement;

    iput-object v1, p0, Lnet/sourceforge/jaad/aac/syntax/PCE;->backElements:[Lnet/sourceforge/jaad/aac/syntax/PCE$TaggedElement;

    const/4 v1, 0x4

    new-array v1, v1, [I

    iput-object v1, p0, Lnet/sourceforge/jaad/aac/syntax/PCE;->lfeElementTags:[I

    const/16 v1, 0x8

    new-array v1, v1, [I

    iput-object v1, p0, Lnet/sourceforge/jaad/aac/syntax/PCE;->assocDataElementTags:[I

    new-array v0, v0, [Lnet/sourceforge/jaad/aac/syntax/PCE$CCE;

    iput-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/PCE;->ccElements:[Lnet/sourceforge/jaad/aac/syntax/PCE$CCE;

    sget-object v0, Lnet/sourceforge/jaad/aac/SampleFrequency;->SAMPLE_FREQUENCY_NONE:Lnet/sourceforge/jaad/aac/SampleFrequency;

    iput-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/PCE;->sampleFrequency:Lnet/sourceforge/jaad/aac/SampleFrequency;

    return-void
.end method

.method private readTaggedElementArray([Lnet/sourceforge/jaad/aac/syntax/PCE$TaggedElement;Lnet/sourceforge/jaad/aac/syntax/IBitStream;I)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p3, :cond_0

    new-instance v1, Lnet/sourceforge/jaad/aac/syntax/PCE$TaggedElement;

    invoke-interface {p2}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result v2

    const/4 v3, 0x4

    invoke-interface {p2, v3}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v3

    invoke-direct {v1, v2, v3}, Lnet/sourceforge/jaad/aac/syntax/PCE$TaggedElement;-><init>(ZI)V

    aput-object v1, p1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public decode(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lnet/sourceforge/jaad/aac/syntax/PCE;->readElementInstanceTag(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)V

    const/4 v0, 0x2

    invoke-interface {p1, v0}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v1

    invoke-static {v1}, Lnet/sourceforge/jaad/aac/Profile;->forInt(I)Lnet/sourceforge/jaad/aac/Profile;

    move-result-object v1

    iput-object v1, p0, Lnet/sourceforge/jaad/aac/syntax/PCE;->profile:Lnet/sourceforge/jaad/aac/Profile;

    const/4 v1, 0x4

    invoke-interface {p1, v1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v2

    invoke-static {v2}, Lnet/sourceforge/jaad/aac/SampleFrequency;->forInt(I)Lnet/sourceforge/jaad/aac/SampleFrequency;

    move-result-object v2

    iput-object v2, p0, Lnet/sourceforge/jaad/aac/syntax/PCE;->sampleFrequency:Lnet/sourceforge/jaad/aac/SampleFrequency;

    invoke-interface {p1, v1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v2

    iput v2, p0, Lnet/sourceforge/jaad/aac/syntax/PCE;->frontChannelElementsCount:I

    invoke-interface {p1, v1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v2

    iput v2, p0, Lnet/sourceforge/jaad/aac/syntax/PCE;->sideChannelElementsCount:I

    invoke-interface {p1, v1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v2

    iput v2, p0, Lnet/sourceforge/jaad/aac/syntax/PCE;->backChannelElementsCount:I

    invoke-interface {p1, v0}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v2

    iput v2, p0, Lnet/sourceforge/jaad/aac/syntax/PCE;->lfeChannelElementsCount:I

    const/4 v2, 0x3

    invoke-interface {p1, v2}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v2

    iput v2, p0, Lnet/sourceforge/jaad/aac/syntax/PCE;->assocDataElementsCount:I

    invoke-interface {p1, v1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v2

    iput v2, p0, Lnet/sourceforge/jaad/aac/syntax/PCE;->validCCElementsCount:I

    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result v2

    iput-boolean v2, p0, Lnet/sourceforge/jaad/aac/syntax/PCE;->monoMixdown:Z

    if-eqz v2, :cond_0

    const-string v2, "mono mixdown present, but not yet supported"

    invoke-static {v2}, Lorg/jcodec/common/logging/Logger;->warn(Ljava/lang/String;)V

    invoke-interface {p1, v1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v2

    iput v2, p0, Lnet/sourceforge/jaad/aac/syntax/PCE;->monoMixdownElementNumber:I

    :cond_0
    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result v2

    iput-boolean v2, p0, Lnet/sourceforge/jaad/aac/syntax/PCE;->stereoMixdown:Z

    if-eqz v2, :cond_1

    const-string/jumbo v2, "stereo mixdown present, but not yet supported"

    invoke-static {v2}, Lorg/jcodec/common/logging/Logger;->warn(Ljava/lang/String;)V

    invoke-interface {p1, v1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v2

    iput v2, p0, Lnet/sourceforge/jaad/aac/syntax/PCE;->stereoMixdownElementNumber:I

    :cond_1
    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result v2

    iput-boolean v2, p0, Lnet/sourceforge/jaad/aac/syntax/PCE;->matrixMixdownIDXPresent:Z

    if-eqz v2, :cond_2

    const-string v2, "matrix mixdown present, but not yet supported"

    invoke-static {v2}, Lorg/jcodec/common/logging/Logger;->warn(Ljava/lang/String;)V

    invoke-interface {p1, v0}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v0

    iput v0, p0, Lnet/sourceforge/jaad/aac/syntax/PCE;->matrixMixdownIDX:I

    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result v0

    iput-boolean v0, p0, Lnet/sourceforge/jaad/aac/syntax/PCE;->pseudoSurround:Z

    :cond_2
    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/PCE;->frontElements:[Lnet/sourceforge/jaad/aac/syntax/PCE$TaggedElement;

    iget v2, p0, Lnet/sourceforge/jaad/aac/syntax/PCE;->frontChannelElementsCount:I

    invoke-direct {p0, v0, p1, v2}, Lnet/sourceforge/jaad/aac/syntax/PCE;->readTaggedElementArray([Lnet/sourceforge/jaad/aac/syntax/PCE$TaggedElement;Lnet/sourceforge/jaad/aac/syntax/IBitStream;I)V

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/PCE;->sideElements:[Lnet/sourceforge/jaad/aac/syntax/PCE$TaggedElement;

    iget v2, p0, Lnet/sourceforge/jaad/aac/syntax/PCE;->sideChannelElementsCount:I

    invoke-direct {p0, v0, p1, v2}, Lnet/sourceforge/jaad/aac/syntax/PCE;->readTaggedElementArray([Lnet/sourceforge/jaad/aac/syntax/PCE$TaggedElement;Lnet/sourceforge/jaad/aac/syntax/IBitStream;I)V

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/PCE;->backElements:[Lnet/sourceforge/jaad/aac/syntax/PCE$TaggedElement;

    iget v2, p0, Lnet/sourceforge/jaad/aac/syntax/PCE;->backChannelElementsCount:I

    invoke-direct {p0, v0, p1, v2}, Lnet/sourceforge/jaad/aac/syntax/PCE;->readTaggedElementArray([Lnet/sourceforge/jaad/aac/syntax/PCE$TaggedElement;Lnet/sourceforge/jaad/aac/syntax/IBitStream;I)V

    const/4 v0, 0x0

    const/4 v2, 0x0

    :goto_0
    iget v3, p0, Lnet/sourceforge/jaad/aac/syntax/PCE;->lfeChannelElementsCount:I

    if-ge v2, v3, :cond_3

    iget-object v3, p0, Lnet/sourceforge/jaad/aac/syntax/PCE;->lfeElementTags:[I

    invoke-interface {p1, v1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v4

    aput v4, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    const/4 v2, 0x0

    :goto_1
    iget v3, p0, Lnet/sourceforge/jaad/aac/syntax/PCE;->assocDataElementsCount:I

    if-ge v2, v3, :cond_4

    iget-object v3, p0, Lnet/sourceforge/jaad/aac/syntax/PCE;->assocDataElementTags:[I

    invoke-interface {p1, v1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v4

    aput v4, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_4
    const/4 v2, 0x0

    :goto_2
    iget v3, p0, Lnet/sourceforge/jaad/aac/syntax/PCE;->validCCElementsCount:I

    if-ge v2, v3, :cond_5

    iget-object v3, p0, Lnet/sourceforge/jaad/aac/syntax/PCE;->ccElements:[Lnet/sourceforge/jaad/aac/syntax/PCE$CCE;

    new-instance v4, Lnet/sourceforge/jaad/aac/syntax/PCE$CCE;

    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result v5

    invoke-interface {p1, v1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v6

    invoke-direct {v4, v5, v6}, Lnet/sourceforge/jaad/aac/syntax/PCE$CCE;-><init>(ZI)V

    aput-object v4, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_5
    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->byteAlign()V

    const/16 v1, 0x8

    invoke-interface {p1, v1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v2

    new-array v3, v2, [B

    iput-object v3, p0, Lnet/sourceforge/jaad/aac/syntax/PCE;->commentFieldData:[B

    :goto_3
    if-ge v0, v2, :cond_6

    iget-object v3, p0, Lnet/sourceforge/jaad/aac/syntax/PCE;->commentFieldData:[B

    invoke-interface {p1, v1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v4

    int-to-byte v4, v4

    aput-byte v4, v3, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    :cond_6
    return-void
.end method

.method public getChannelCount()I
    .locals 2

    iget v0, p0, Lnet/sourceforge/jaad/aac/syntax/PCE;->frontChannelElementsCount:I

    iget v1, p0, Lnet/sourceforge/jaad/aac/syntax/PCE;->sideChannelElementsCount:I

    add-int/2addr v0, v1

    iget v1, p0, Lnet/sourceforge/jaad/aac/syntax/PCE;->backChannelElementsCount:I

    add-int/2addr v0, v1

    iget v1, p0, Lnet/sourceforge/jaad/aac/syntax/PCE;->lfeChannelElementsCount:I

    add-int/2addr v0, v1

    iget v1, p0, Lnet/sourceforge/jaad/aac/syntax/PCE;->assocDataElementsCount:I

    add-int/2addr v0, v1

    return v0
.end method

.method public getProfile()Lnet/sourceforge/jaad/aac/Profile;
    .locals 1

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/PCE;->profile:Lnet/sourceforge/jaad/aac/Profile;

    return-object v0
.end method

.method public getSampleFrequency()Lnet/sourceforge/jaad/aac/SampleFrequency;
    .locals 1

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/PCE;->sampleFrequency:Lnet/sourceforge/jaad/aac/SampleFrequency;

    return-object v0
.end method
