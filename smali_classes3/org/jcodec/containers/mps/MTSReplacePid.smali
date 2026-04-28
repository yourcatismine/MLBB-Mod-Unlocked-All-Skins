.class public Lorg/jcodec/containers/mps/MTSReplacePid;
.super Lorg/jcodec/containers/mps/MTSUtils$TSReader;
.source "MTSReplacePid.java"


# instance fields
.field private pmtPids:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private replaceSpec:Lorg/jcodec/common/IntIntMap;


# direct methods
.method public constructor <init>(Lorg/jcodec/common/IntIntMap;)V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lorg/jcodec/containers/mps/MTSUtils$TSReader;-><init>(Z)V

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lorg/jcodec/containers/mps/MTSReplacePid;->pmtPids:Ljava/util/Set;

    iput-object p1, p0, Lorg/jcodec/containers/mps/MTSReplacePid;->replaceSpec:Lorg/jcodec/common/IntIntMap;

    return-void
.end method

.method public static main1([Ljava/lang/String;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    new-array v1, v0, [Lorg/jcodec/common/tools/MainUtils$Flag;

    invoke-static {p0, v1}, Lorg/jcodec/common/tools/MainUtils;->parseArguments([Ljava/lang/String;[Lorg/jcodec/common/tools/MainUtils$Flag;)Lorg/jcodec/common/tools/MainUtils$Cmd;

    move-result-object p0

    iget-object v1, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->args:[Ljava/lang/String;

    array-length v1, v1

    const/4 v2, 0x2

    if-ge v1, v2, :cond_0

    const-string p0, "pid_from:pid_to,[pid_from:pid_to...]"

    const-string v0, "file"

    filled-new-array {p0, v0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lorg/jcodec/common/tools/MainUtils;->printHelpNoFlags([Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-virtual {p0, v0}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getArg(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/jcodec/containers/mps/MTSReplacePid;->parseReplaceSpec(Ljava/lang/String;)Lorg/jcodec/common/IntIntMap;

    move-result-object v0

    const/4 v1, 0x0

    :try_start_0
    new-instance v2, Ljava/io/File;

    const/4 v3, 0x1

    invoke-virtual {p0, v3}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getArg(I)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v2, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v2}, Lorg/jcodec/common/io/NIOUtils;->rwChannel(Ljava/io/File;)Lorg/jcodec/common/io/FileChannelWrapper;

    move-result-object v1

    new-instance p0, Lorg/jcodec/containers/mps/MTSReplacePid;

    invoke-direct {p0, v0}, Lorg/jcodec/containers/mps/MTSReplacePid;-><init>(Lorg/jcodec/common/IntIntMap;)V

    invoke-virtual {p0, v1}, Lorg/jcodec/containers/mps/MTSReplacePid;->readTsFile(Lorg/jcodec/common/io/SeekableByteChannel;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {v1}, Lorg/jcodec/common/io/NIOUtils;->closeQuietly(Ljava/io/Closeable;)V

    return-void

    :catchall_0
    move-exception p0

    invoke-static {v1}, Lorg/jcodec/common/io/NIOUtils;->closeQuietly(Ljava/io/Closeable;)V

    throw p0
.end method

.method private static parseReplaceSpec(Ljava/lang/String;)Lorg/jcodec/common/IntIntMap;
    .locals 7

    new-instance v0, Lorg/jcodec/common/IntIntMap;

    invoke-direct {v0}, Lorg/jcodec/common/IntIntMap;-><init>()V

    const-string v1, ","

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_0

    aget-object v4, p0, v3

    const-string v5, ":"

    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    aget-object v5, v4, v2

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    const/4 v6, 0x1

    aget-object v4, v4, v6

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v0, v5, v4}, Lorg/jcodec/common/IntIntMap;->put(II)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private replacePid(Lorg/jcodec/common/IntIntMap;I)I
    .locals 3

    invoke-virtual {p1, p2}, Lorg/jcodec/common/IntIntMap;->contains(I)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1, p2}, Lorg/jcodec/common/IntIntMap;->get(I)I

    move-result p1

    goto :goto_0

    :cond_0
    move p1, p2

    :goto_0
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "["

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, "->"

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, "]"

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return p1
.end method

.method private replaceRefs(Lorg/jcodec/common/IntIntMap;ILjava/nio/ByteBuffer;Ljava/util/Set;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jcodec/common/IntIntMap;",
            "I",
            "Ljava/nio/ByteBuffer;",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p2, :cond_0

    invoke-static {p3}, Lorg/jcodec/containers/mps/psi/PATSection;->parsePAT(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/mps/psi/PATSection;

    move-result-object p1

    invoke-virtual {p1}, Lorg/jcodec/containers/mps/psi/PATSection;->getPrograms()Lorg/jcodec/common/IntIntMap;

    move-result-object p1

    invoke-virtual {p1}, Lorg/jcodec/common/IntIntMap;->values()[I

    move-result-object p1

    array-length p2, p1

    :goto_0
    if-ge v0, p2, :cond_2

    aget p3, p1, v0

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-interface {p4, p3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p4, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2

    sget-object p2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string p4, "PMT"

    invoke-static {p4}, Lorg/jcodec/common/tools/MainUtils;->bold(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p2, p4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    invoke-static {p3}, Lorg/jcodec/containers/mps/psi/PSISection;->parsePSI(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/mps/psi/PSISection;

    invoke-virtual {p3}, Ljava/nio/ByteBuffer;->getShort()S

    invoke-virtual {p3}, Ljava/nio/ByteBuffer;->getShort()S

    move-result p2

    and-int/lit16 p2, p2, 0xfff

    invoke-static {p3, p2}, Lorg/jcodec/common/io/NIOUtils;->skip(Ljava/nio/ByteBuffer;I)I

    :goto_1
    invoke-virtual {p3}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p2

    const/4 p4, 0x4

    if-le p2, p4, :cond_2

    invoke-virtual {p3}, Ljava/nio/ByteBuffer;->get()B

    move-result p2

    invoke-static {p2}, Lorg/jcodec/containers/mps/MTSStreamType;->fromTag(I)Lorg/jcodec/containers/mps/MTSStreamType;

    move-result-object p4

    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    if-nez p4, :cond_1

    const-string p4, "UNKNOWN"

    :cond_1
    invoke-virtual {v2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p4, "("

    invoke-virtual {v2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 p4, 0x1

    new-array p4, p4, [Ljava/lang/Object;

    invoke-static {p2}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p2

    aput-object p2, p4, v0

    const-string p2, "0x%02x"

    invoke-static {p2, p4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "):\t"

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    invoke-virtual {p3}, Ljava/nio/ByteBuffer;->getShort()S

    move-result p2

    const p4, 0xffff

    and-int/2addr p2, p4

    and-int/lit16 p4, p2, 0x1fff

    invoke-direct {p0, p1, p4}, Lorg/jcodec/containers/mps/MTSReplacePid;->replacePid(Lorg/jcodec/common/IntIntMap;I)I

    move-result p4

    invoke-virtual {p3}, Ljava/nio/ByteBuffer;->position()I

    move-result v1

    add-int/lit8 v1, v1, -0x2

    and-int/lit16 p4, p4, 0x1fff

    and-int/lit16 p2, p2, -0x2000

    or-int/2addr p2, p4

    int-to-short p2, p2

    invoke-virtual {p3, v1, p2}, Ljava/nio/ByteBuffer;->putShort(IS)Ljava/nio/ByteBuffer;

    invoke-virtual {p3}, Ljava/nio/ByteBuffer;->getShort()S

    move-result p2

    and-int/lit16 p2, p2, 0xfff

    invoke-static {p3, p2}, Lorg/jcodec/common/io/NIOUtils;->skip(Ljava/nio/ByteBuffer;I)I

    goto :goto_1

    :cond_2
    return-void
.end method


# virtual methods
.method public onPkt(IZLjava/nio/ByteBuffer;JZLjava/nio/ByteBuffer;)Z
    .locals 0

    const/4 p2, 0x1

    if-eqz p6, :cond_0

    iget-object p4, p0, Lorg/jcodec/containers/mps/MTSReplacePid;->replaceSpec:Lorg/jcodec/common/IntIntMap;

    iget-object p5, p0, Lorg/jcodec/containers/mps/MTSReplacePid;->pmtPids:Ljava/util/Set;

    invoke-direct {p0, p4, p1, p3, p5}, Lorg/jcodec/containers/mps/MTSReplacePid;->replaceRefs(Lorg/jcodec/common/IntIntMap;ILjava/nio/ByteBuffer;Ljava/util/Set;)V

    goto :goto_0

    :cond_0
    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string p3, "TS "

    invoke-virtual {p1, p3}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    invoke-virtual {p7}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result p3

    add-int/2addr p3, p2

    invoke-virtual {p1, p3}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result p3

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result p4

    add-int/2addr p4, p2

    iget-object p5, p0, Lorg/jcodec/containers/mps/MTSReplacePid;->replaceSpec:Lorg/jcodec/common/IntIntMap;

    and-int/lit16 p6, p3, 0x1fff

    invoke-direct {p0, p5, p6}, Lorg/jcodec/containers/mps/MTSReplacePid;->replacePid(Lorg/jcodec/common/IntIntMap;I)I

    move-result p5

    and-int/lit16 p3, p3, -0x2000

    or-int/2addr p3, p5

    int-to-short p3, p3

    invoke-virtual {p1, p4, p3}, Ljava/nio/ByteBuffer;->putShort(IS)Ljava/nio/ByteBuffer;

    :goto_0
    return p2
.end method
