.class public Lnet/sourceforge/jaad/aac/Decoder;
.super Ljava/lang/Object;
.source "Decoder.java"

# interfaces
.implements Lnet/sourceforge/jaad/aac/syntax/SyntaxConstants;


# instance fields
.field private _in:Lnet/sourceforge/jaad/aac/syntax/IBitStream;

.field private adifHeader:Lnet/sourceforge/jaad/aac/transport/ADIFHeader;

.field private final config:Lnet/sourceforge/jaad/aac/DecoderConfig;

.field private final filterBank:Lnet/sourceforge/jaad/aac/filterbank/FilterBank;

.field private final syntacticElements:Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;


# direct methods
.method public constructor <init>([B)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Lnet/sourceforge/jaad/aac/DecoderConfig;->parseMP4DecoderSpecificInfo([B)Lnet/sourceforge/jaad/aac/DecoderConfig;

    move-result-object p1

    iput-object p1, p0, Lnet/sourceforge/jaad/aac/Decoder;->config:Lnet/sourceforge/jaad/aac/DecoderConfig;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lnet/sourceforge/jaad/aac/DecoderConfig;->getProfile()Lnet/sourceforge/jaad/aac/Profile;

    move-result-object v0

    invoke-static {v0}, Lnet/sourceforge/jaad/aac/Decoder;->canDecode(Lnet/sourceforge/jaad/aac/Profile;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;

    invoke-direct {v0, p1}, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;-><init>(Lnet/sourceforge/jaad/aac/DecoderConfig;)V

    iput-object v0, p0, Lnet/sourceforge/jaad/aac/Decoder;->syntacticElements:Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;

    new-instance v0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;

    invoke-virtual {p1}, Lnet/sourceforge/jaad/aac/DecoderConfig;->isSmallFrameUsed()Z

    move-result v1

    invoke-virtual {p1}, Lnet/sourceforge/jaad/aac/DecoderConfig;->getChannelConfiguration()Lnet/sourceforge/jaad/aac/ChannelConfiguration;

    move-result-object v2

    invoke-virtual {v2}, Lnet/sourceforge/jaad/aac/ChannelConfiguration;->getChannelCount()I

    move-result v2

    invoke-direct {v0, v1, v2}, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;-><init>(ZI)V

    iput-object v0, p0, Lnet/sourceforge/jaad/aac/Decoder;->filterBank:Lnet/sourceforge/jaad/aac/filterbank/FilterBank;

    new-instance v0, Lnet/sourceforge/jaad/aac/syntax/BitStream;

    invoke-direct {v0}, Lnet/sourceforge/jaad/aac/syntax/BitStream;-><init>()V

    iput-object v0, p0, Lnet/sourceforge/jaad/aac/Decoder;->_in:Lnet/sourceforge/jaad/aac/syntax/IBitStream;

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    invoke-virtual {p1}, Lnet/sourceforge/jaad/aac/DecoderConfig;->getProfile()Lnet/sourceforge/jaad/aac/Profile;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "profile: {0}"

    invoke-static {v2, v1}, Lorg/jcodec/common/logging/Logger;->debug(Ljava/lang/String;[Ljava/lang/Object;)V

    new-array v1, v0, [Ljava/lang/Object;

    invoke-virtual {p1}, Lnet/sourceforge/jaad/aac/DecoderConfig;->getSampleFrequency()Lnet/sourceforge/jaad/aac/SampleFrequency;

    move-result-object v2

    invoke-virtual {v2}, Lnet/sourceforge/jaad/aac/SampleFrequency;->getFrequency()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v3

    const-string/jumbo v2, "sf: {0}"

    invoke-static {v2, v1}, Lorg/jcodec/common/logging/Logger;->debug(Ljava/lang/String;[Ljava/lang/Object;)V

    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {p1}, Lnet/sourceforge/jaad/aac/DecoderConfig;->getChannelConfiguration()Lnet/sourceforge/jaad/aac/ChannelConfiguration;

    move-result-object p1

    invoke-virtual {p1}, Lnet/sourceforge/jaad/aac/ChannelConfiguration;->getDescription()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v3

    const-string p1, "channels: {0}"

    invoke-static {p1, v0}, Lorg/jcodec/common/logging/Logger;->debug(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_0
    new-instance v0, Lnet/sourceforge/jaad/aac/AACException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "unsupported profile: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lnet/sourceforge/jaad/aac/DecoderConfig;->getProfile()Lnet/sourceforge/jaad/aac/Profile;

    move-result-object p1

    invoke-virtual {p1}, Lnet/sourceforge/jaad/aac/Profile;->getDescription()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lnet/sourceforge/jaad/aac/AACException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "illegal MP4 decoder specific info"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static canDecode(Lnet/sourceforge/jaad/aac/Profile;)Z
    .locals 0

    invoke-virtual {p0}, Lnet/sourceforge/jaad/aac/Profile;->isDecodingSupported()Z

    move-result p0

    return p0
.end method

.method private decode(Lnet/sourceforge/jaad/aac/SampleBuffer;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/Decoder;->_in:Lnet/sourceforge/jaad/aac/syntax/IBitStream;

    invoke-static {v0}, Lnet/sourceforge/jaad/aac/transport/ADIFHeader;->isPresent(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/Decoder;->_in:Lnet/sourceforge/jaad/aac/syntax/IBitStream;

    invoke-static {v0}, Lnet/sourceforge/jaad/aac/transport/ADIFHeader;->readHeader(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)Lnet/sourceforge/jaad/aac/transport/ADIFHeader;

    move-result-object v0

    iput-object v0, p0, Lnet/sourceforge/jaad/aac/Decoder;->adifHeader:Lnet/sourceforge/jaad/aac/transport/ADIFHeader;

    invoke-virtual {v0}, Lnet/sourceforge/jaad/aac/transport/ADIFHeader;->getFirstPCE()Lnet/sourceforge/jaad/aac/syntax/PCE;

    move-result-object v0

    iget-object v1, p0, Lnet/sourceforge/jaad/aac/Decoder;->config:Lnet/sourceforge/jaad/aac/DecoderConfig;

    invoke-virtual {v0}, Lnet/sourceforge/jaad/aac/syntax/PCE;->getProfile()Lnet/sourceforge/jaad/aac/Profile;

    move-result-object v2

    invoke-virtual {v1, v2}, Lnet/sourceforge/jaad/aac/DecoderConfig;->setProfile(Lnet/sourceforge/jaad/aac/Profile;)V

    iget-object v1, p0, Lnet/sourceforge/jaad/aac/Decoder;->config:Lnet/sourceforge/jaad/aac/DecoderConfig;

    invoke-virtual {v0}, Lnet/sourceforge/jaad/aac/syntax/PCE;->getSampleFrequency()Lnet/sourceforge/jaad/aac/SampleFrequency;

    move-result-object v2

    invoke-virtual {v1, v2}, Lnet/sourceforge/jaad/aac/DecoderConfig;->setSampleFrequency(Lnet/sourceforge/jaad/aac/SampleFrequency;)V

    iget-object v1, p0, Lnet/sourceforge/jaad/aac/Decoder;->config:Lnet/sourceforge/jaad/aac/DecoderConfig;

    invoke-virtual {v0}, Lnet/sourceforge/jaad/aac/syntax/PCE;->getChannelCount()I

    move-result v0

    invoke-static {v0}, Lnet/sourceforge/jaad/aac/ChannelConfiguration;->forInt(I)Lnet/sourceforge/jaad/aac/ChannelConfiguration;

    move-result-object v0

    invoke-virtual {v1, v0}, Lnet/sourceforge/jaad/aac/DecoderConfig;->setChannelConfiguration(Lnet/sourceforge/jaad/aac/ChannelConfiguration;)V

    :cond_0
    iget-object v0, p0, Lnet/sourceforge/jaad/aac/Decoder;->config:Lnet/sourceforge/jaad/aac/DecoderConfig;

    invoke-virtual {v0}, Lnet/sourceforge/jaad/aac/DecoderConfig;->getProfile()Lnet/sourceforge/jaad/aac/Profile;

    move-result-object v0

    invoke-static {v0}, Lnet/sourceforge/jaad/aac/Decoder;->canDecode(Lnet/sourceforge/jaad/aac/Profile;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/Decoder;->syntacticElements:Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;

    invoke-virtual {v0}, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->startNewFrame()V

    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lnet/sourceforge/jaad/aac/Decoder;->syntacticElements:Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;

    iget-object v2, p0, Lnet/sourceforge/jaad/aac/Decoder;->_in:Lnet/sourceforge/jaad/aac/syntax/IBitStream;

    invoke-virtual {v1, v2}, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->decode(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)V

    iget-object v1, p0, Lnet/sourceforge/jaad/aac/Decoder;->syntacticElements:Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;

    iget-object v2, p0, Lnet/sourceforge/jaad/aac/Decoder;->filterBank:Lnet/sourceforge/jaad/aac/filterbank/FilterBank;

    invoke-virtual {v1, v2}, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->process(Lnet/sourceforge/jaad/aac/filterbank/FilterBank;)V

    iget-object v1, p0, Lnet/sourceforge/jaad/aac/Decoder;->syntacticElements:Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;

    invoke-virtual {v1, p1}, Lnet/sourceforge/jaad/aac/syntax/SyntacticElements;->sendToOutput(Lnet/sourceforge/jaad/aac/SampleBuffer;)V
    :try_end_0
    .catch Lnet/sourceforge/jaad/aac/AACException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v1

    new-array v3, v0, [B

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Lnet/sourceforge/jaad/aac/SampleBuffer;->setData([BIIII)V

    invoke-static {v1}, Lnet/sourceforge/jaad/aac/AACException;->wrap(Ljava/lang/Exception;)Lnet/sourceforge/jaad/aac/AACException;

    move-result-object p1

    throw p1

    :catch_1
    move-exception v1

    new-array v3, v0, [B

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Lnet/sourceforge/jaad/aac/SampleBuffer;->setData([BIIII)V

    throw v1

    :cond_1
    new-instance p1, Lnet/sourceforge/jaad/aac/AACException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "unsupported profile: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lnet/sourceforge/jaad/aac/Decoder;->config:Lnet/sourceforge/jaad/aac/DecoderConfig;

    invoke-virtual {v1}, Lnet/sourceforge/jaad/aac/DecoderConfig;->getProfile()Lnet/sourceforge/jaad/aac/Profile;

    move-result-object v1

    invoke-virtual {v1}, Lnet/sourceforge/jaad/aac/Profile;->getDescription()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Lnet/sourceforge/jaad/aac/AACException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public decodeFrame([BLnet/sourceforge/jaad/aac/SampleBuffer;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    if-eqz p1, :cond_0

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/Decoder;->_in:Lnet/sourceforge/jaad/aac/syntax/IBitStream;

    invoke-interface {v0, p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->setData([B)V

    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "bits left "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/Decoder;->_in:Lnet/sourceforge/jaad/aac/syntax/IBitStream;

    invoke-interface {v0}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->getBitsLeft()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lorg/jcodec/common/logging/Logger;->debug(Ljava/lang/String;)V

    :try_start_0
    invoke-direct {p0, p2}, Lnet/sourceforge/jaad/aac/Decoder;->decode(Lnet/sourceforge/jaad/aac/SampleBuffer;)V
    :try_end_0
    .catch Lnet/sourceforge/jaad/aac/AACException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Lnet/sourceforge/jaad/aac/AACException;->isEndOfStream()Z

    move-result p2

    if-eqz p2, :cond_1

    const-string/jumbo p1, "unexpected end of frame"

    invoke-static {p1}, Lorg/jcodec/common/logging/Logger;->warn(Ljava/lang/String;)V

    :goto_0
    return-void

    :cond_1
    throw p1
.end method

.method public getConfig()Lnet/sourceforge/jaad/aac/DecoderConfig;
    .locals 1

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/Decoder;->config:Lnet/sourceforge/jaad/aac/DecoderConfig;

    return-object v0
.end method
