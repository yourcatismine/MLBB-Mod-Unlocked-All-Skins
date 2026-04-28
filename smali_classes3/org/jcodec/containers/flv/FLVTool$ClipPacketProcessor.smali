.class public Lorg/jcodec/containers/flv/FLVTool$ClipPacketProcessor;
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
    name = "ClipPacketProcessor"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jcodec/containers/flv/FLVTool$ClipPacketProcessor$Factory;
    }
.end annotation


# static fields
.field private static final FLAG_FROM:Lorg/jcodec/common/tools/MainUtils$Flag;

.field private static final FLAG_TO:Lorg/jcodec/common/tools/MainUtils$Flag;

.field private static h264Config:Lorg/jcodec/containers/flv/FLVTag;


# instance fields
.field private copying:Z

.field private from:Ljava/lang/Double;

.field private to:Ljava/lang/Double;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lorg/jcodec/common/tools/MainUtils$Flag;

    const-string v1, "from"

    const-string v2, "From timestamp (in seconds, i.e 67.49)"

    invoke-direct {v0, v1, v2}, Lorg/jcodec/common/tools/MainUtils$Flag;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lorg/jcodec/containers/flv/FLVTool$ClipPacketProcessor;->FLAG_FROM:Lorg/jcodec/common/tools/MainUtils$Flag;

    new-instance v0, Lorg/jcodec/common/tools/MainUtils$Flag;

    const-string/jumbo v1, "to"

    const-string v2, "To timestamp"

    invoke-direct {v0, v1, v2}, Lorg/jcodec/common/tools/MainUtils$Flag;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lorg/jcodec/containers/flv/FLVTool$ClipPacketProcessor;->FLAG_TO:Lorg/jcodec/common/tools/MainUtils$Flag;

    return-void
.end method

.method public constructor <init>(Ljava/lang/Double;Ljava/lang/Double;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/jcodec/containers/flv/FLVTool$ClipPacketProcessor;->copying:Z

    iput-object p1, p0, Lorg/jcodec/containers/flv/FLVTool$ClipPacketProcessor;->from:Ljava/lang/Double;

    iput-object p2, p0, Lorg/jcodec/containers/flv/FLVTool$ClipPacketProcessor;->to:Ljava/lang/Double;

    return-void
.end method

.method static synthetic access$000()Lorg/jcodec/common/tools/MainUtils$Flag;
    .locals 1

    sget-object v0, Lorg/jcodec/containers/flv/FLVTool$ClipPacketProcessor;->FLAG_FROM:Lorg/jcodec/common/tools/MainUtils$Flag;

    return-object v0
.end method

.method static synthetic access$100()Lorg/jcodec/common/tools/MainUtils$Flag;
    .locals 1

    sget-object v0, Lorg/jcodec/containers/flv/FLVTool$ClipPacketProcessor;->FLAG_TO:Lorg/jcodec/common/tools/MainUtils$Flag;

    return-object v0
.end method


# virtual methods
.method public finish(Lorg/jcodec/containers/flv/FLVWriter;)V
    .locals 0

    return-void
.end method

.method public hasOutput()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public processPacket(Lorg/jcodec/containers/flv/FLVTag;Lorg/jcodec/containers/flv/FLVWriter;)Z
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Lorg/jcodec/containers/flv/FLVTag;->getType()Lorg/jcodec/containers/flv/FLVTag$Type;

    move-result-object v0

    sget-object v1, Lorg/jcodec/containers/flv/FLVTag$Type;->VIDEO:Lorg/jcodec/containers/flv/FLVTag$Type;

    if-ne v0, v1, :cond_0

    invoke-virtual {p1}, Lorg/jcodec/containers/flv/FLVTag;->getTagHeader()Lorg/jcodec/containers/flv/FLVTag$TagHeader;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jcodec/containers/flv/FLVTag$TagHeader;->getCodec()Lorg/jcodec/common/Codec;

    move-result-object v0

    sget-object v1, Lorg/jcodec/common/Codec;->H264:Lorg/jcodec/common/Codec;

    if-ne v0, v1, :cond_0

    invoke-virtual {p1}, Lorg/jcodec/containers/flv/FLVTag;->getTagHeader()Lorg/jcodec/containers/flv/FLVTag$TagHeader;

    move-result-object v0

    check-cast v0, Lorg/jcodec/containers/flv/FLVTag$AvcVideoTagHeader;

    invoke-virtual {v0}, Lorg/jcodec/containers/flv/FLVTag$AvcVideoTagHeader;->getAvcPacketType()B

    move-result v0

    if-nez v0, :cond_0

    sput-object p1, Lorg/jcodec/containers/flv/FLVTool$ClipPacketProcessor;->h264Config:Lorg/jcodec/containers/flv/FLVTag;

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "GOT AVCC"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_0
    iget-boolean v0, p0, Lorg/jcodec/containers/flv/FLVTool$ClipPacketProcessor;->copying:Z

    const/4 v1, 0x1

    if-nez v0, :cond_2

    iget-object v0, p0, Lorg/jcodec/containers/flv/FLVTool$ClipPacketProcessor;->from:Ljava/lang/Double;

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Lorg/jcodec/containers/flv/FLVTag;->getPtsD()D

    move-result-wide v2

    iget-object v0, p0, Lorg/jcodec/containers/flv/FLVTool$ClipPacketProcessor;->from:Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v4

    cmpl-double v0, v2, v4

    if-lez v0, :cond_2

    :cond_1
    invoke-virtual {p1}, Lorg/jcodec/containers/flv/FLVTag;->getType()Lorg/jcodec/containers/flv/FLVTag$Type;

    move-result-object v0

    sget-object v2, Lorg/jcodec/containers/flv/FLVTag$Type;->VIDEO:Lorg/jcodec/containers/flv/FLVTag$Type;

    if-ne v0, v2, :cond_2

    invoke-virtual {p1}, Lorg/jcodec/containers/flv/FLVTag;->isKeyFrame()Z

    move-result v0

    if-eqz v0, :cond_2

    sget-object v0, Lorg/jcodec/containers/flv/FLVTool$ClipPacketProcessor;->h264Config:Lorg/jcodec/containers/flv/FLVTag;

    if-eqz v0, :cond_2

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Starting at packet: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lorg/jcodec/common/tools/ToJSON;->toJSON(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    iput-boolean v1, p0, Lorg/jcodec/containers/flv/FLVTool$ClipPacketProcessor;->copying:Z

    sget-object v0, Lorg/jcodec/containers/flv/FLVTool$ClipPacketProcessor;->h264Config:Lorg/jcodec/containers/flv/FLVTag;

    invoke-virtual {p1}, Lorg/jcodec/containers/flv/FLVTag;->getPts()I

    move-result v2

    invoke-virtual {v0, v2}, Lorg/jcodec/containers/flv/FLVTag;->setPts(I)V

    sget-object v0, Lorg/jcodec/containers/flv/FLVTool$ClipPacketProcessor;->h264Config:Lorg/jcodec/containers/flv/FLVTag;

    invoke-virtual {p2, v0}, Lorg/jcodec/containers/flv/FLVWriter;->addPacket(Lorg/jcodec/containers/flv/FLVTag;)V

    :cond_2
    iget-object v0, p0, Lorg/jcodec/containers/flv/FLVTool$ClipPacketProcessor;->to:Ljava/lang/Double;

    if-eqz v0, :cond_3

    invoke-virtual {p1}, Lorg/jcodec/containers/flv/FLVTag;->getPtsD()D

    move-result-wide v2

    iget-object v0, p0, Lorg/jcodec/containers/flv/FLVTool$ClipPacketProcessor;->to:Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v4

    cmpl-double v0, v2, v4

    if-ltz v0, :cond_3

    sget-object p2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Stopping at packet: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lorg/jcodec/common/tools/ToJSON;->toJSON(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    const/4 p1, 0x0

    return p1

    :cond_3
    iget-boolean v0, p0, Lorg/jcodec/containers/flv/FLVTool$ClipPacketProcessor;->copying:Z

    if-eqz v0, :cond_4

    invoke-virtual {p2, p1}, Lorg/jcodec/containers/flv/FLVWriter;->addPacket(Lorg/jcodec/containers/flv/FLVTag;)V

    :cond_4
    return v1
.end method
