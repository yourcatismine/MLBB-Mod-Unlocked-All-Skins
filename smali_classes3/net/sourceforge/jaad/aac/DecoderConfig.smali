.class public Lnet/sourceforge/jaad/aac/DecoderConfig;
.super Ljava/lang/Object;
.source "DecoderConfig.java"

# interfaces
.implements Lnet/sourceforge/jaad/aac/syntax/SyntaxConstants;


# instance fields
.field private channelConfiguration:Lnet/sourceforge/jaad/aac/ChannelConfiguration;

.field private coreCoderDelay:I

.field private dependsOnCoreCoder:Z

.field private downSampledSBR:Z

.field private extProfile:Lnet/sourceforge/jaad/aac/Profile;

.field private extensionFlag:Z

.field private frameLengthFlag:Z

.field private profile:Lnet/sourceforge/jaad/aac/Profile;

.field private sampleFrequency:Lnet/sourceforge/jaad/aac/SampleFrequency;

.field private sbrEnabled:Z

.field private sbrPresent:Z

.field private scalefactorResilience:Z

.field private sectionDataResilience:Z

.field private spectralDataResilience:Z


# direct methods
.method private constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lnet/sourceforge/jaad/aac/Profile;->AAC_MAIN:Lnet/sourceforge/jaad/aac/Profile;

    iput-object v0, p0, Lnet/sourceforge/jaad/aac/DecoderConfig;->profile:Lnet/sourceforge/jaad/aac/Profile;

    sget-object v0, Lnet/sourceforge/jaad/aac/Profile;->UNKNOWN:Lnet/sourceforge/jaad/aac/Profile;

    iput-object v0, p0, Lnet/sourceforge/jaad/aac/DecoderConfig;->extProfile:Lnet/sourceforge/jaad/aac/Profile;

    sget-object v0, Lnet/sourceforge/jaad/aac/SampleFrequency;->SAMPLE_FREQUENCY_NONE:Lnet/sourceforge/jaad/aac/SampleFrequency;

    iput-object v0, p0, Lnet/sourceforge/jaad/aac/DecoderConfig;->sampleFrequency:Lnet/sourceforge/jaad/aac/SampleFrequency;

    sget-object v0, Lnet/sourceforge/jaad/aac/ChannelConfiguration;->CHANNEL_CONFIG_UNSUPPORTED:Lnet/sourceforge/jaad/aac/ChannelConfiguration;

    iput-object v0, p0, Lnet/sourceforge/jaad/aac/DecoderConfig;->channelConfiguration:Lnet/sourceforge/jaad/aac/ChannelConfiguration;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lnet/sourceforge/jaad/aac/DecoderConfig;->frameLengthFlag:Z

    iput-boolean v0, p0, Lnet/sourceforge/jaad/aac/DecoderConfig;->sbrPresent:Z

    iput-boolean v0, p0, Lnet/sourceforge/jaad/aac/DecoderConfig;->downSampledSBR:Z

    const/4 v1, 0x1

    iput-boolean v1, p0, Lnet/sourceforge/jaad/aac/DecoderConfig;->sbrEnabled:Z

    iput-boolean v0, p0, Lnet/sourceforge/jaad/aac/DecoderConfig;->sectionDataResilience:Z

    iput-boolean v0, p0, Lnet/sourceforge/jaad/aac/DecoderConfig;->scalefactorResilience:Z

    iput-boolean v0, p0, Lnet/sourceforge/jaad/aac/DecoderConfig;->spectralDataResilience:Z

    return-void
.end method

.method public static parseMP4DecoderSpecificInfo([B)Lnet/sourceforge/jaad/aac/DecoderConfig;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    const-string v0, "profile not supported: "

    invoke-static {p0}, Lnet/sourceforge/jaad/aac/syntax/BitStream;->createBitStream([B)Lnet/sourceforge/jaad/aac/syntax/BitStream;

    move-result-object p0

    new-instance v1, Lnet/sourceforge/jaad/aac/DecoderConfig;

    invoke-direct {v1}, Lnet/sourceforge/jaad/aac/DecoderConfig;-><init>()V

    :try_start_0
    invoke-static {p0}, Lnet/sourceforge/jaad/aac/DecoderConfig;->readProfile(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)Lnet/sourceforge/jaad/aac/Profile;

    move-result-object v2

    iput-object v2, v1, Lnet/sourceforge/jaad/aac/DecoderConfig;->profile:Lnet/sourceforge/jaad/aac/Profile;

    const/4 v2, 0x4

    invoke-interface {p0, v2}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v3

    const/16 v4, 0xf

    if-ne v3, v4, :cond_0

    const/16 v3, 0x18

    invoke-interface {p0, v3}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v3

    invoke-static {v3}, Lnet/sourceforge/jaad/aac/SampleFrequency;->forFrequency(I)Lnet/sourceforge/jaad/aac/SampleFrequency;

    move-result-object v3

    iput-object v3, v1, Lnet/sourceforge/jaad/aac/DecoderConfig;->sampleFrequency:Lnet/sourceforge/jaad/aac/SampleFrequency;

    goto :goto_0

    :cond_0
    invoke-static {v3}, Lnet/sourceforge/jaad/aac/SampleFrequency;->forInt(I)Lnet/sourceforge/jaad/aac/SampleFrequency;

    move-result-object v3

    iput-object v3, v1, Lnet/sourceforge/jaad/aac/DecoderConfig;->sampleFrequency:Lnet/sourceforge/jaad/aac/SampleFrequency;

    :goto_0
    invoke-interface {p0, v2}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v3

    invoke-static {v3}, Lnet/sourceforge/jaad/aac/ChannelConfiguration;->forInt(I)Lnet/sourceforge/jaad/aac/ChannelConfiguration;

    move-result-object v3

    iput-object v3, v1, Lnet/sourceforge/jaad/aac/DecoderConfig;->channelConfiguration:Lnet/sourceforge/jaad/aac/ChannelConfiguration;

    iget-object v3, v1, Lnet/sourceforge/jaad/aac/DecoderConfig;->profile:Lnet/sourceforge/jaad/aac/Profile;

    sget-object v4, Lnet/sourceforge/jaad/aac/Profile;->AAC_SBR:Lnet/sourceforge/jaad/aac/Profile;

    const/4 v5, 0x0

    if-ne v4, v3, :cond_2

    iput-object v3, v1, Lnet/sourceforge/jaad/aac/DecoderConfig;->extProfile:Lnet/sourceforge/jaad/aac/Profile;

    const/4 v0, 0x1

    iput-boolean v0, v1, Lnet/sourceforge/jaad/aac/DecoderConfig;->sbrPresent:Z

    invoke-interface {p0, v2}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v2

    iget-object v3, v1, Lnet/sourceforge/jaad/aac/DecoderConfig;->sampleFrequency:Lnet/sourceforge/jaad/aac/SampleFrequency;

    invoke-virtual {v3}, Lnet/sourceforge/jaad/aac/SampleFrequency;->getIndex()I

    move-result v3

    if-ne v3, v2, :cond_1

    const/4 v5, 0x1

    :cond_1
    iput-boolean v5, v1, Lnet/sourceforge/jaad/aac/DecoderConfig;->downSampledSBR:Z

    invoke-static {v2}, Lnet/sourceforge/jaad/aac/SampleFrequency;->forInt(I)Lnet/sourceforge/jaad/aac/SampleFrequency;

    move-result-object v0

    iput-object v0, v1, Lnet/sourceforge/jaad/aac/DecoderConfig;->sampleFrequency:Lnet/sourceforge/jaad/aac/SampleFrequency;

    invoke-static {p0}, Lnet/sourceforge/jaad/aac/DecoderConfig;->readProfile(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)Lnet/sourceforge/jaad/aac/Profile;

    move-result-object v0

    iput-object v0, v1, Lnet/sourceforge/jaad/aac/DecoderConfig;->profile:Lnet/sourceforge/jaad/aac/Profile;

    goto/16 :goto_3

    :cond_2
    sget-object v2, Lnet/sourceforge/jaad/aac/Profile;->AAC_MAIN:Lnet/sourceforge/jaad/aac/Profile;

    if-eq v2, v3, :cond_4

    sget-object v2, Lnet/sourceforge/jaad/aac/Profile;->AAC_LC:Lnet/sourceforge/jaad/aac/Profile;

    if-eq v2, v3, :cond_4

    sget-object v2, Lnet/sourceforge/jaad/aac/Profile;->AAC_SSR:Lnet/sourceforge/jaad/aac/Profile;

    if-eq v2, v3, :cond_4

    sget-object v2, Lnet/sourceforge/jaad/aac/Profile;->AAC_LTP:Lnet/sourceforge/jaad/aac/Profile;

    if-eq v2, v3, :cond_4

    sget-object v2, Lnet/sourceforge/jaad/aac/Profile;->ER_AAC_LC:Lnet/sourceforge/jaad/aac/Profile;

    if-eq v2, v3, :cond_4

    sget-object v2, Lnet/sourceforge/jaad/aac/Profile;->ER_AAC_LTP:Lnet/sourceforge/jaad/aac/Profile;

    if-eq v2, v3, :cond_4

    sget-object v2, Lnet/sourceforge/jaad/aac/Profile;->ER_AAC_LD:Lnet/sourceforge/jaad/aac/Profile;

    if-ne v2, v3, :cond_3

    goto :goto_1

    :cond_3
    new-instance v1, Lnet/sourceforge/jaad/aac/AACException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Lnet/sourceforge/jaad/aac/Profile;->getIndex()I

    move-result v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lnet/sourceforge/jaad/aac/AACException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_4
    :goto_1
    invoke-interface {p0}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result v0

    iput-boolean v0, v1, Lnet/sourceforge/jaad/aac/DecoderConfig;->frameLengthFlag:Z

    if-nez v0, :cond_a

    invoke-interface {p0}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result v0

    iput-boolean v0, v1, Lnet/sourceforge/jaad/aac/DecoderConfig;->dependsOnCoreCoder:Z

    if-eqz v0, :cond_5

    const/16 v0, 0xe

    invoke-interface {p0, v0}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v0

    iput v0, v1, Lnet/sourceforge/jaad/aac/DecoderConfig;->coreCoderDelay:I

    goto :goto_2

    :cond_5
    iput v5, v1, Lnet/sourceforge/jaad/aac/DecoderConfig;->coreCoderDelay:I

    :goto_2
    invoke-interface {p0}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result v0

    iput-boolean v0, v1, Lnet/sourceforge/jaad/aac/DecoderConfig;->extensionFlag:Z

    if-eqz v0, :cond_7

    invoke-virtual {v3}, Lnet/sourceforge/jaad/aac/Profile;->isErrorResilientProfile()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-interface {p0}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result v0

    iput-boolean v0, v1, Lnet/sourceforge/jaad/aac/DecoderConfig;->sectionDataResilience:Z

    invoke-interface {p0}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result v0

    iput-boolean v0, v1, Lnet/sourceforge/jaad/aac/DecoderConfig;->scalefactorResilience:Z

    invoke-interface {p0}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result v0

    iput-boolean v0, v1, Lnet/sourceforge/jaad/aac/DecoderConfig;->spectralDataResilience:Z

    :cond_6
    invoke-interface {p0}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->skipBit()V

    :cond_7
    iget-object v0, v1, Lnet/sourceforge/jaad/aac/DecoderConfig;->channelConfiguration:Lnet/sourceforge/jaad/aac/ChannelConfiguration;

    sget-object v2, Lnet/sourceforge/jaad/aac/ChannelConfiguration;->CHANNEL_CONFIG_NONE:Lnet/sourceforge/jaad/aac/ChannelConfiguration;

    if-ne v0, v2, :cond_8

    const/4 v0, 0x3

    invoke-interface {p0, v0}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->skipBits(I)V

    new-instance v0, Lnet/sourceforge/jaad/aac/syntax/PCE;

    invoke-direct {v0}, Lnet/sourceforge/jaad/aac/syntax/PCE;-><init>()V

    invoke-virtual {v0, p0}, Lnet/sourceforge/jaad/aac/syntax/PCE;->decode(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)V

    invoke-virtual {v0}, Lnet/sourceforge/jaad/aac/syntax/PCE;->getProfile()Lnet/sourceforge/jaad/aac/Profile;

    move-result-object v2

    iput-object v2, v1, Lnet/sourceforge/jaad/aac/DecoderConfig;->profile:Lnet/sourceforge/jaad/aac/Profile;

    invoke-virtual {v0}, Lnet/sourceforge/jaad/aac/syntax/PCE;->getSampleFrequency()Lnet/sourceforge/jaad/aac/SampleFrequency;

    move-result-object v2

    iput-object v2, v1, Lnet/sourceforge/jaad/aac/DecoderConfig;->sampleFrequency:Lnet/sourceforge/jaad/aac/SampleFrequency;

    invoke-virtual {v0}, Lnet/sourceforge/jaad/aac/syntax/PCE;->getChannelCount()I

    move-result v0

    invoke-static {v0}, Lnet/sourceforge/jaad/aac/ChannelConfiguration;->forInt(I)Lnet/sourceforge/jaad/aac/ChannelConfiguration;

    move-result-object v0

    iput-object v0, v1, Lnet/sourceforge/jaad/aac/DecoderConfig;->channelConfiguration:Lnet/sourceforge/jaad/aac/ChannelConfiguration;

    :cond_8
    invoke-interface {p0}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->getBitsLeft()I

    move-result v0

    const/16 v2, 0xa

    if-le v0, v2, :cond_9

    invoke-static {p0, v1}, Lnet/sourceforge/jaad/aac/DecoderConfig;->readSyncExtension(Lnet/sourceforge/jaad/aac/syntax/IBitStream;Lnet/sourceforge/jaad/aac/DecoderConfig;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_9
    :goto_3
    invoke-interface {p0}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->destroy()V

    return-object v1

    :cond_a
    :try_start_1
    new-instance v0, Lnet/sourceforge/jaad/aac/AACException;

    const-string v1, "config uses 960-sample frames, not yet supported"

    invoke-direct {v0, v1}, Lnet/sourceforge/jaad/aac/AACException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception v0

    invoke-interface {p0}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->destroy()V

    throw v0
.end method

.method private static readProfile(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)Lnet/sourceforge/jaad/aac/Profile;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    const/4 v0, 0x5

    invoke-interface {p0, v0}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v0

    const/16 v1, 0x1f

    if-ne v0, v1, :cond_0

    const/4 v0, 0x6

    invoke-interface {p0, v0}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result p0

    add-int/lit8 v0, p0, 0x20

    :cond_0
    invoke-static {v0}, Lnet/sourceforge/jaad/aac/Profile;->forInt(I)Lnet/sourceforge/jaad/aac/Profile;

    move-result-object p0

    return-object p0
.end method

.method private static readSyncExtension(Lnet/sourceforge/jaad/aac/syntax/IBitStream;Lnet/sourceforge/jaad/aac/DecoderConfig;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    const/16 v0, 0xb

    invoke-interface {p0, v0}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v0

    const/16 v1, 0x2b7

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x5

    invoke-interface {p0, v0}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v0

    invoke-static {v0}, Lnet/sourceforge/jaad/aac/Profile;->forInt(I)Lnet/sourceforge/jaad/aac/Profile;

    move-result-object v0

    sget-object v1, Lnet/sourceforge/jaad/aac/Profile;->AAC_SBR:Lnet/sourceforge/jaad/aac/Profile;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p0}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result v1

    iput-boolean v1, p1, Lnet/sourceforge/jaad/aac/DecoderConfig;->sbrPresent:Z

    if-eqz v1, :cond_3

    iput-object v0, p1, Lnet/sourceforge/jaad/aac/DecoderConfig;->profile:Lnet/sourceforge/jaad/aac/Profile;

    const/4 v0, 0x4

    invoke-interface {p0, v0}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result p0

    iget-object v0, p1, Lnet/sourceforge/jaad/aac/DecoderConfig;->sampleFrequency:Lnet/sourceforge/jaad/aac/SampleFrequency;

    invoke-virtual {v0}, Lnet/sourceforge/jaad/aac/SampleFrequency;->getIndex()I

    move-result v0

    if-ne p0, v0, :cond_1

    const/4 v0, 0x1

    iput-boolean v0, p1, Lnet/sourceforge/jaad/aac/DecoderConfig;->downSampledSBR:Z

    :cond_1
    const/16 p1, 0xf

    if-eq p0, p1, :cond_2

    goto :goto_0

    :cond_2
    new-instance p0, Lnet/sourceforge/jaad/aac/AACException;

    const-string/jumbo p1, "sample rate specified explicitly, not supported yet!"

    invoke-direct {p0, p1}, Lnet/sourceforge/jaad/aac/AACException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3
    :goto_0
    return-void
.end method


# virtual methods
.method public getChannelConfiguration()Lnet/sourceforge/jaad/aac/ChannelConfiguration;
    .locals 1

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/DecoderConfig;->channelConfiguration:Lnet/sourceforge/jaad/aac/ChannelConfiguration;

    return-object v0
.end method

.method public getCoreCoderDelay()I
    .locals 1

    iget v0, p0, Lnet/sourceforge/jaad/aac/DecoderConfig;->coreCoderDelay:I

    return v0
.end method

.method public getExtObjectType()Lnet/sourceforge/jaad/aac/Profile;
    .locals 1

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/DecoderConfig;->extProfile:Lnet/sourceforge/jaad/aac/Profile;

    return-object v0
.end method

.method public getFrameLength()I
    .locals 1

    iget-boolean v0, p0, Lnet/sourceforge/jaad/aac/DecoderConfig;->frameLengthFlag:Z

    if-eqz v0, :cond_0

    const/16 v0, 0x3c0

    goto :goto_0

    :cond_0
    const/16 v0, 0x400

    :goto_0
    return v0
.end method

.method public getProfile()Lnet/sourceforge/jaad/aac/Profile;
    .locals 1

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/DecoderConfig;->profile:Lnet/sourceforge/jaad/aac/Profile;

    return-object v0
.end method

.method public getSampleFrequency()Lnet/sourceforge/jaad/aac/SampleFrequency;
    .locals 1

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/DecoderConfig;->sampleFrequency:Lnet/sourceforge/jaad/aac/SampleFrequency;

    return-object v0
.end method

.method public isDependsOnCoreCoder()Z
    .locals 1

    iget-boolean v0, p0, Lnet/sourceforge/jaad/aac/DecoderConfig;->dependsOnCoreCoder:Z

    return v0
.end method

.method public isSBRDownSampled()Z
    .locals 1

    iget-boolean v0, p0, Lnet/sourceforge/jaad/aac/DecoderConfig;->downSampledSBR:Z

    return v0
.end method

.method public isSBREnabled()Z
    .locals 1

    iget-boolean v0, p0, Lnet/sourceforge/jaad/aac/DecoderConfig;->sbrEnabled:Z

    return v0
.end method

.method public isSBRPresent()Z
    .locals 1

    iget-boolean v0, p0, Lnet/sourceforge/jaad/aac/DecoderConfig;->sbrPresent:Z

    return v0
.end method

.method public isScalefactorResilienceUsed()Z
    .locals 1

    iget-boolean v0, p0, Lnet/sourceforge/jaad/aac/DecoderConfig;->scalefactorResilience:Z

    return v0
.end method

.method public isSectionDataResilienceUsed()Z
    .locals 1

    iget-boolean v0, p0, Lnet/sourceforge/jaad/aac/DecoderConfig;->sectionDataResilience:Z

    return v0
.end method

.method public isSmallFrameUsed()Z
    .locals 1

    iget-boolean v0, p0, Lnet/sourceforge/jaad/aac/DecoderConfig;->frameLengthFlag:Z

    return v0
.end method

.method public isSpectralDataResilienceUsed()Z
    .locals 1

    iget-boolean v0, p0, Lnet/sourceforge/jaad/aac/DecoderConfig;->spectralDataResilience:Z

    return v0
.end method

.method public setChannelConfiguration(Lnet/sourceforge/jaad/aac/ChannelConfiguration;)V
    .locals 0

    iput-object p1, p0, Lnet/sourceforge/jaad/aac/DecoderConfig;->channelConfiguration:Lnet/sourceforge/jaad/aac/ChannelConfiguration;

    return-void
.end method

.method public setCoreCoderDelay(I)V
    .locals 0

    iput p1, p0, Lnet/sourceforge/jaad/aac/DecoderConfig;->coreCoderDelay:I

    return-void
.end method

.method public setDependsOnCoreCoder(Z)V
    .locals 0

    iput-boolean p1, p0, Lnet/sourceforge/jaad/aac/DecoderConfig;->dependsOnCoreCoder:Z

    return-void
.end method

.method public setExtObjectType(Lnet/sourceforge/jaad/aac/Profile;)V
    .locals 0

    iput-object p1, p0, Lnet/sourceforge/jaad/aac/DecoderConfig;->extProfile:Lnet/sourceforge/jaad/aac/Profile;

    return-void
.end method

.method public setProfile(Lnet/sourceforge/jaad/aac/Profile;)V
    .locals 0

    iput-object p1, p0, Lnet/sourceforge/jaad/aac/DecoderConfig;->profile:Lnet/sourceforge/jaad/aac/Profile;

    return-void
.end method

.method public setSBREnabled(Z)V
    .locals 0

    iput-boolean p1, p0, Lnet/sourceforge/jaad/aac/DecoderConfig;->sbrEnabled:Z

    return-void
.end method

.method public setSampleFrequency(Lnet/sourceforge/jaad/aac/SampleFrequency;)V
    .locals 0

    iput-object p1, p0, Lnet/sourceforge/jaad/aac/DecoderConfig;->sampleFrequency:Lnet/sourceforge/jaad/aac/SampleFrequency;

    return-void
.end method

.method public setSmallFrameUsed(Z)V
    .locals 0

    iput-boolean p1, p0, Lnet/sourceforge/jaad/aac/DecoderConfig;->frameLengthFlag:Z

    return-void
.end method
