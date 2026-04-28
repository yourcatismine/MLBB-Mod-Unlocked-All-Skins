.class public Lorg/jcodec/containers/flv/FLVTool$InfoPacketProcessor;
.super Ljava/lang/Object;
.source "FLVTool.java"

# interfaces
.implements Lorg/jcodec/containers/flv/FLVTool$PacketProcessor;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/containers/flv/FLVTool;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "InfoPacketProcessor"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jcodec/containers/flv/FLVTool$InfoPacketProcessor$Factory;
    }
.end annotation


# instance fields
.field private checkOnly:Z

.field private prevAudioTag:Lorg/jcodec/containers/flv/FLVTag;

.field private prevVideoTag:Lorg/jcodec/containers/flv/FLVTag;

.field private streamType:Lorg/jcodec/containers/flv/FLVTag$Type;


# direct methods
.method public constructor <init>(ZLorg/jcodec/containers/flv/FLVTag$Type;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lorg/jcodec/containers/flv/FLVTool$InfoPacketProcessor;->checkOnly:Z

    iput-object p2, p0, Lorg/jcodec/containers/flv/FLVTool$InfoPacketProcessor;->streamType:Lorg/jcodec/containers/flv/FLVTag$Type;

    return-void
.end method

.method private dumpOnePacket(Lorg/jcodec/containers/flv/FLVTag;I)V
    .locals 5

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "T="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lorg/jcodec/containers/flv/FLVTag;->getType()Lorg/jcodec/containers/flv/FLVTag$Type;

    move-result-object v2

    invoke-direct {p0, v2}, Lorg/jcodec/containers/flv/FLVTool$InfoPacketProcessor;->typeString(Lorg/jcodec/containers/flv/FLVTag$Type;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v2, "|PTS="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lorg/jcodec/containers/flv/FLVTag;->getPts()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string/jumbo v2, "|DUR="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string/jumbo p2, "|"

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lorg/jcodec/containers/flv/FLVTag;->isKeyFrame()Z

    move-result p2

    if-eqz p2, :cond_0

    const-string p2, "K"

    goto :goto_0

    :cond_0
    const-string p2, " "

    :goto_0
    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo p2, "|POS="

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lorg/jcodec/containers/flv/FLVTag;->getPosition()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    invoke-virtual {p1}, Lorg/jcodec/containers/flv/FLVTag;->getTagHeader()Lorg/jcodec/containers/flv/FLVTag$TagHeader;

    move-result-object p2

    instance-of p2, p2, Lorg/jcodec/containers/flv/FLVTag$VideoTagHeader;

    const-string/jumbo v0, "|C="

    if-eqz p2, :cond_2

    invoke-virtual {p1}, Lorg/jcodec/containers/flv/FLVTag;->getTagHeader()Lorg/jcodec/containers/flv/FLVTag$TagHeader;

    move-result-object p2

    check-cast p2, Lorg/jcodec/containers/flv/FLVTag$VideoTagHeader;

    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Lorg/jcodec/containers/flv/FLVTag$VideoTagHeader;->getCodec()Lorg/jcodec/common/Codec;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string/jumbo v0, "|FT="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Lorg/jcodec/containers/flv/FLVTag$VideoTagHeader;->getFrameType()I

    move-result v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    instance-of v0, p2, Lorg/jcodec/containers/flv/FLVTag$AvcVideoTagHeader;

    if-eqz v0, :cond_4

    check-cast p2, Lorg/jcodec/containers/flv/FLVTag$AvcVideoTagHeader;

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "|PKT_TYPE="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Lorg/jcodec/containers/flv/FLVTag$AvcVideoTagHeader;->getAvcPacketType()B

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string/jumbo v2, "|COMP_OFF="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Lorg/jcodec/containers/flv/FLVTag$AvcVideoTagHeader;->getCompOffset()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    invoke-virtual {p2}, Lorg/jcodec/containers/flv/FLVTag$AvcVideoTagHeader;->getAvcPacketType()B

    move-result p2

    if-nez p2, :cond_4

    invoke-virtual {p1}, Lorg/jcodec/containers/flv/FLVTag;->getData()Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-static {p1}, Lorg/jcodec/containers/flv/FLVReader;->parseVideoTagHeader(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/flv/FLVTag$VideoTagHeader;

    invoke-static {p1}, Lorg/jcodec/codecs/h264/H264Utils;->parseAVCCFromBuffer(Ljava/nio/ByteBuffer;)Lorg/jcodec/codecs/h264/mp4/AvcCBox;

    move-result-object p1

    invoke-virtual {p1}, Lorg/jcodec/codecs/h264/mp4/AvcCBox;->getSpsList()Ljava/util/List;

    move-result-object p2

    invoke-static {p2}, Lorg/jcodec/codecs/h264/H264Utils;->readSPSFromBufferList(Ljava/util/List;)Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_1
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const-string v1, "]:"

    if-eqz v0, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v2}, Ljava/io/PrintStream;->println()V

    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "  SPS["

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->getSeqParameterSetId()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Lorg/jcodec/common/tools/ToJSON;->toJSON(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    invoke-virtual {p1}, Lorg/jcodec/codecs/h264/mp4/AvcCBox;->getPpsList()Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lorg/jcodec/codecs/h264/H264Utils;->readPPSFromBufferList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v0}, Ljava/io/PrintStream;->println()V

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "  PPS["

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;->getPicParameterSetId()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Lorg/jcodec/common/tools/ToJSON;->toJSON(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    goto :goto_2

    :cond_2
    invoke-virtual {p1}, Lorg/jcodec/containers/flv/FLVTag;->getTagHeader()Lorg/jcodec/containers/flv/FLVTag$TagHeader;

    move-result-object p2

    instance-of p2, p2, Lorg/jcodec/containers/flv/FLVTag$AudioTagHeader;

    if-eqz p2, :cond_3

    invoke-virtual {p1}, Lorg/jcodec/containers/flv/FLVTag;->getTagHeader()Lorg/jcodec/containers/flv/FLVTag$TagHeader;

    move-result-object p1

    check-cast p1, Lorg/jcodec/containers/flv/FLVTag$AudioTagHeader;

    invoke-virtual {p1}, Lorg/jcodec/containers/flv/FLVTag$AudioTagHeader;->getAudioFormat()Lorg/jcodec/common/AudioFormat;

    move-result-object p2

    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lorg/jcodec/containers/flv/FLVTag$AudioTagHeader;->getCodec()Lorg/jcodec/common/Codec;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string/jumbo p1, "|SR="

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Lorg/jcodec/common/AudioFormat;->getSampleRate()I

    move-result p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string/jumbo p1, "|SS="

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Lorg/jcodec/common/AudioFormat;->getSampleSizeInBits()I

    move-result p1

    shr-int/lit8 p1, p1, 0x3

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string/jumbo p1, "|CH="

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Lorg/jcodec/common/AudioFormat;->getChannels()I

    move-result p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    goto :goto_3

    :cond_3
    invoke-virtual {p1}, Lorg/jcodec/containers/flv/FLVTag;->getType()Lorg/jcodec/containers/flv/FLVTag$Type;

    move-result-object p2

    sget-object v0, Lorg/jcodec/containers/flv/FLVTag$Type;->SCRIPT:Lorg/jcodec/containers/flv/FLVTag$Type;

    if-ne p2, v0, :cond_4

    invoke-virtual {p1}, Lorg/jcodec/containers/flv/FLVTag;->getData()Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-static {p1}, Lorg/jcodec/containers/flv/FLVReader;->parseMetadata(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/flv/FLVMetadata;

    move-result-object p1

    if-eqz p1, :cond_4

    sget-object p2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {p2}, Ljava/io/PrintStream;->println()V

    sget-object p2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "  Metadata:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lorg/jcodec/common/tools/ToJSON;->toJSON(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    :cond_4
    :goto_3
    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {p1}, Ljava/io/PrintStream;->println()V

    return-void
.end method

.method private typeString(Lorg/jcodec/containers/flv/FLVTag$Type;)Ljava/lang/String;
    .locals 2

    invoke-virtual {p1}, Lorg/jcodec/containers/flv/FLVTag$Type;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public finish(Lorg/jcodec/containers/flv/FLVWriter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object p1, p0, Lorg/jcodec/containers/flv/FLVTool$InfoPacketProcessor;->prevVideoTag:Lorg/jcodec/containers/flv/FLVTag;

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    invoke-direct {p0, p1, v0}, Lorg/jcodec/containers/flv/FLVTool$InfoPacketProcessor;->dumpOnePacket(Lorg/jcodec/containers/flv/FLVTag;I)V

    :cond_0
    iget-object p1, p0, Lorg/jcodec/containers/flv/FLVTool$InfoPacketProcessor;->prevAudioTag:Lorg/jcodec/containers/flv/FLVTag;

    if-eqz p1, :cond_1

    invoke-direct {p0, p1, v0}, Lorg/jcodec/containers/flv/FLVTool$InfoPacketProcessor;->dumpOnePacket(Lorg/jcodec/containers/flv/FLVTag;I)V

    :cond_1
    return-void
.end method

.method public hasOutput()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public processPacket(Lorg/jcodec/containers/flv/FLVTag;Lorg/jcodec/containers/flv/FLVWriter;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-boolean p2, p0, Lorg/jcodec/containers/flv/FLVTool$InfoPacketProcessor;->checkOnly:Z

    const/4 v0, 0x1

    if-eqz p2, :cond_0

    return v0

    :cond_0
    invoke-virtual {p1}, Lorg/jcodec/containers/flv/FLVTag;->getType()Lorg/jcodec/containers/flv/FLVTag$Type;

    move-result-object p2

    sget-object v1, Lorg/jcodec/containers/flv/FLVTag$Type;->VIDEO:Lorg/jcodec/containers/flv/FLVTag$Type;

    if-ne p2, v1, :cond_3

    iget-object p2, p0, Lorg/jcodec/containers/flv/FLVTool$InfoPacketProcessor;->streamType:Lorg/jcodec/containers/flv/FLVTag$Type;

    sget-object v1, Lorg/jcodec/containers/flv/FLVTag$Type;->VIDEO:Lorg/jcodec/containers/flv/FLVTag$Type;

    if-eq p2, v1, :cond_1

    iget-object p2, p0, Lorg/jcodec/containers/flv/FLVTool$InfoPacketProcessor;->streamType:Lorg/jcodec/containers/flv/FLVTag$Type;

    if-nez p2, :cond_7

    :cond_1
    iget-object p2, p0, Lorg/jcodec/containers/flv/FLVTool$InfoPacketProcessor;->prevVideoTag:Lorg/jcodec/containers/flv/FLVTag;

    if-eqz p2, :cond_2

    invoke-virtual {p1}, Lorg/jcodec/containers/flv/FLVTag;->getPts()I

    move-result v1

    iget-object v2, p0, Lorg/jcodec/containers/flv/FLVTool$InfoPacketProcessor;->prevVideoTag:Lorg/jcodec/containers/flv/FLVTag;

    invoke-virtual {v2}, Lorg/jcodec/containers/flv/FLVTag;->getPts()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-direct {p0, p2, v1}, Lorg/jcodec/containers/flv/FLVTool$InfoPacketProcessor;->dumpOnePacket(Lorg/jcodec/containers/flv/FLVTag;I)V

    :cond_2
    iput-object p1, p0, Lorg/jcodec/containers/flv/FLVTool$InfoPacketProcessor;->prevVideoTag:Lorg/jcodec/containers/flv/FLVTag;

    goto :goto_0

    :cond_3
    invoke-virtual {p1}, Lorg/jcodec/containers/flv/FLVTag;->getType()Lorg/jcodec/containers/flv/FLVTag$Type;

    move-result-object p2

    sget-object v1, Lorg/jcodec/containers/flv/FLVTag$Type;->AUDIO:Lorg/jcodec/containers/flv/FLVTag$Type;

    if-ne p2, v1, :cond_6

    iget-object p2, p0, Lorg/jcodec/containers/flv/FLVTool$InfoPacketProcessor;->streamType:Lorg/jcodec/containers/flv/FLVTag$Type;

    sget-object v1, Lorg/jcodec/containers/flv/FLVTag$Type;->AUDIO:Lorg/jcodec/containers/flv/FLVTag$Type;

    if-eq p2, v1, :cond_4

    iget-object p2, p0, Lorg/jcodec/containers/flv/FLVTool$InfoPacketProcessor;->streamType:Lorg/jcodec/containers/flv/FLVTag$Type;

    if-nez p2, :cond_7

    :cond_4
    iget-object p2, p0, Lorg/jcodec/containers/flv/FLVTool$InfoPacketProcessor;->prevAudioTag:Lorg/jcodec/containers/flv/FLVTag;

    if-eqz p2, :cond_5

    invoke-virtual {p1}, Lorg/jcodec/containers/flv/FLVTag;->getPts()I

    move-result v1

    iget-object v2, p0, Lorg/jcodec/containers/flv/FLVTool$InfoPacketProcessor;->prevAudioTag:Lorg/jcodec/containers/flv/FLVTag;

    invoke-virtual {v2}, Lorg/jcodec/containers/flv/FLVTag;->getPts()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-direct {p0, p2, v1}, Lorg/jcodec/containers/flv/FLVTool$InfoPacketProcessor;->dumpOnePacket(Lorg/jcodec/containers/flv/FLVTag;I)V

    :cond_5
    iput-object p1, p0, Lorg/jcodec/containers/flv/FLVTool$InfoPacketProcessor;->prevAudioTag:Lorg/jcodec/containers/flv/FLVTag;

    goto :goto_0

    :cond_6
    const/4 p2, 0x0

    invoke-direct {p0, p1, p2}, Lorg/jcodec/containers/flv/FLVTool$InfoPacketProcessor;->dumpOnePacket(Lorg/jcodec/containers/flv/FLVTag;I)V

    :cond_7
    :goto_0
    return v0
.end method
