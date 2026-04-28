.class public Lorg/jcodec/containers/flv/FLVTool;
.super Ljava/lang/Object;
.source "FLVTool.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jcodec/containers/flv/FLVTool$ShiftPtsProcessor;,
        Lorg/jcodec/containers/flv/FLVTool$InfoPacketProcessor;,
        Lorg/jcodec/containers/flv/FLVTool$FixPtsProcessor;,
        Lorg/jcodec/containers/flv/FLVTool$ClipPacketProcessor;,
        Lorg/jcodec/containers/flv/FLVTool$PacketProcessorFactory;,
        Lorg/jcodec/containers/flv/FLVTool$PacketProcessor;
    }
.end annotation


# static fields
.field private static final FLAG_MAX_PACKETS:Lorg/jcodec/common/tools/MainUtils$Flag;

.field private static processors:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/jcodec/containers/flv/FLVTool$PacketProcessorFactory;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lorg/jcodec/containers/flv/FLVTool;->processors:Ljava/util/Map;

    new-instance v1, Lorg/jcodec/containers/flv/FLVTool$ClipPacketProcessor$Factory;

    invoke-direct {v1}, Lorg/jcodec/containers/flv/FLVTool$ClipPacketProcessor$Factory;-><init>()V

    const-string v2, "clip"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/containers/flv/FLVTool;->processors:Ljava/util/Map;

    new-instance v1, Lorg/jcodec/containers/flv/FLVTool$FixPtsProcessor$Factory;

    invoke-direct {v1}, Lorg/jcodec/containers/flv/FLVTool$FixPtsProcessor$Factory;-><init>()V

    const-string v2, "fix_pts"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/containers/flv/FLVTool;->processors:Ljava/util/Map;

    new-instance v1, Lorg/jcodec/containers/flv/FLVTool$InfoPacketProcessor$Factory;

    invoke-direct {v1}, Lorg/jcodec/containers/flv/FLVTool$InfoPacketProcessor$Factory;-><init>()V

    const-string v2, "info"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/containers/flv/FLVTool;->processors:Ljava/util/Map;

    new-instance v1, Lorg/jcodec/containers/flv/FLVTool$ShiftPtsProcessor$Factory;

    invoke-direct {v1}, Lorg/jcodec/containers/flv/FLVTool$ShiftPtsProcessor$Factory;-><init>()V

    const-string/jumbo v2, "shift_pts"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lorg/jcodec/common/tools/MainUtils$Flag;

    const-string v1, "m"

    const-string v2, "Maximum number of packets to process"

    const-string v3, "max-packets"

    invoke-direct {v0, v3, v1, v2}, Lorg/jcodec/common/tools/MainUtils$Flag;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lorg/jcodec/containers/flv/FLVTool;->FLAG_MAX_PACKETS:Lorg/jcodec/common/tools/MainUtils$Flag;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static getProcessor(Ljava/lang/String;Lorg/jcodec/common/tools/MainUtils$Cmd;)Lorg/jcodec/containers/flv/FLVTool$PacketProcessor;
    .locals 1

    sget-object v0, Lorg/jcodec/containers/flv/FLVTool;->processors:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/jcodec/containers/flv/FLVTool$PacketProcessorFactory;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-interface {p0, p1}, Lorg/jcodec/containers/flv/FLVTool$PacketProcessorFactory;->newPacketProcessor(Lorg/jcodec/common/tools/MainUtils$Cmd;)Lorg/jcodec/containers/flv/FLVTool$PacketProcessor;

    move-result-object p0

    return-object p0
.end method

.method public static main1([Ljava/lang/String;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    array-length v0, p0

    const/4 v1, 0x1

    if-ge v0, v1, :cond_0

    invoke-static {}, Lorg/jcodec/containers/flv/FLVTool;->printGenericHelp()V

    return-void

    :cond_0
    const/4 v0, 0x0

    aget-object v2, p0, v0

    sget-object v3, Lorg/jcodec/containers/flv/FLVTool;->processors:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jcodec/containers/flv/FLVTool$PacketProcessorFactory;

    if-nez v3, :cond_1

    sget-object p0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unknown command: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    invoke-static {}, Lorg/jcodec/containers/flv/FLVTool;->printGenericHelp()V

    return-void

    :cond_1
    array-length v4, p0

    invoke-static {p0, v1, v4}, Lorg/jcodec/platform/Platform;->copyOfRangeO([Ljava/lang/Object;II)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    invoke-interface {v3}, Lorg/jcodec/containers/flv/FLVTool$PacketProcessorFactory;->getFlags()[Lorg/jcodec/common/tools/MainUtils$Flag;

    move-result-object v4

    invoke-static {p0, v4}, Lorg/jcodec/common/tools/MainUtils;->parseArguments([Ljava/lang/String;[Lorg/jcodec/common/tools/MainUtils$Flag;)Lorg/jcodec/common/tools/MainUtils$Cmd;

    move-result-object p0

    iget-object v4, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->args:[Ljava/lang/String;

    array-length v4, v4

    if-ge v4, v1, :cond_2

    invoke-interface {v3}, Lorg/jcodec/containers/flv/FLVTool$PacketProcessorFactory;->getFlags()[Lorg/jcodec/common/tools/MainUtils$Flag;

    move-result-object p0

    const-string v0, "file in"

    const-string v1, "?file out"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-static {v2, p0, v0}, Lorg/jcodec/common/tools/MainUtils;->printHelpCmd(Ljava/lang/String;[Lorg/jcodec/common/tools/MainUtils$Flag;Ljava/util/List;)V

    return-void

    :cond_2
    invoke-interface {v3, p0}, Lorg/jcodec/containers/flv/FLVTool$PacketProcessorFactory;->newPacketProcessor(Lorg/jcodec/common/tools/MainUtils$Cmd;)Lorg/jcodec/containers/flv/FLVTool$PacketProcessor;

    move-result-object v2

    sget-object v3, Lorg/jcodec/containers/flv/FLVTool;->FLAG_MAX_PACKETS:Lorg/jcodec/common/tools/MainUtils$Flag;

    const v4, 0x7fffffff

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {p0, v3, v4}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getIntegerFlagD(Lorg/jcodec/common/tools/MainUtils$Flag;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const/4 v4, 0x0

    :try_start_0
    new-instance v5, Ljava/io/File;

    invoke-virtual {p0, v0}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getArg(I)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v5}, Lorg/jcodec/common/io/NIOUtils;->readableChannel(Ljava/io/File;)Lorg/jcodec/common/io/FileChannelWrapper;

    move-result-object v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-interface {v2}, Lorg/jcodec/containers/flv/FLVTool$PacketProcessor;->hasOutput()Z

    move-result v6

    if-eqz v6, :cond_3

    new-instance v6, Ljava/io/File;

    invoke-virtual {p0, v1}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getArg(I)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v6, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v6}, Lorg/jcodec/common/io/NIOUtils;->writableChannel(Ljava/io/File;)Lorg/jcodec/common/io/FileChannelWrapper;

    move-result-object v4

    :cond_3
    new-instance p0, Lorg/jcodec/containers/flv/FLVReader;

    invoke-direct {p0, v5}, Lorg/jcodec/containers/flv/FLVReader;-><init>(Lorg/jcodec/common/io/SeekableByteChannel;)V

    new-instance v1, Lorg/jcodec/containers/flv/FLVWriter;

    invoke-direct {v1, v4}, Lorg/jcodec/containers/flv/FLVWriter;-><init>(Lorg/jcodec/common/io/SeekableByteChannel;)V

    :goto_0
    if-ge v0, v3, :cond_5

    invoke-virtual {p0}, Lorg/jcodec/containers/flv/FLVReader;->readNextPacket()Lorg/jcodec/containers/flv/FLVTag;

    move-result-object v6

    if-eqz v6, :cond_5

    invoke-interface {v2, v6, v1}, Lorg/jcodec/containers/flv/FLVTool$PacketProcessor;->processPacket(Lorg/jcodec/containers/flv/FLVTag;Lorg/jcodec/containers/flv/FLVWriter;)Z

    move-result v6

    if-nez v6, :cond_4

    goto :goto_1

    :cond_4
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_5
    :goto_1
    invoke-interface {v2, v1}, Lorg/jcodec/containers/flv/FLVTool$PacketProcessor;->finish(Lorg/jcodec/containers/flv/FLVWriter;)V

    invoke-interface {v2}, Lorg/jcodec/containers/flv/FLVTool$PacketProcessor;->hasOutput()Z

    move-result p0

    if-eqz p0, :cond_6

    invoke-virtual {v1}, Lorg/jcodec/containers/flv/FLVWriter;->finish()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_6
    invoke-static {v5}, Lorg/jcodec/common/io/IOUtils;->closeQuietly(Ljava/io/Closeable;)V

    invoke-static {v4}, Lorg/jcodec/common/io/IOUtils;->closeQuietly(Ljava/io/Closeable;)V

    return-void

    :catchall_0
    move-exception p0

    move-object v0, v4

    move-object v4, v5

    goto :goto_2

    :catchall_1
    move-exception p0

    move-object v0, v4

    :goto_2
    invoke-static {v4}, Lorg/jcodec/common/io/IOUtils;->closeQuietly(Ljava/io/Closeable;)V

    invoke-static {v0}, Lorg/jcodec/common/io/IOUtils;->closeQuietly(Ljava/io/Closeable;)V

    goto :goto_4

    :goto_3
    throw p0

    :goto_4
    goto :goto_3
.end method

.method private static printGenericHelp()V
    .locals 4

    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Syntax: <command> [flags] <file in> [file out]\nWhere command is: ["

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Lorg/jcodec/containers/flv/FLVTool;->processors:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/String;

    invoke-interface {v2, v3}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    const-string v3, ", "

    invoke-static {v2, v3}, Lorg/jcodec/common/StringUtils;->joinS([Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "]."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void
.end method
