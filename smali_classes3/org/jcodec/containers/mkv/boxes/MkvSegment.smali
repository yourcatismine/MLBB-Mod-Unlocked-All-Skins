.class public Lorg/jcodec/containers/mkv/boxes/MkvSegment;
.super Lorg/jcodec/containers/mkv/boxes/EbmlMaster;
.source "MkvSegment.java"


# static fields
.field public static final SEGMENT_ID:[B


# instance fields
.field headerSize:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x4

    new-array v0, v0, [B

    fill-array-data v0, :array_0

    sput-object v0, Lorg/jcodec/containers/mkv/boxes/MkvSegment;->SEGMENT_ID:[B

    return-void

    nop

    :array_0
    .array-data 1
        0x18t
        0x53t
        -0x80t
        0x67t
    .end array-data
.end method

.method public constructor <init>([B)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/jcodec/containers/mkv/boxes/EbmlMaster;-><init>([B)V

    const/4 p1, 0x0

    iput p1, p0, Lorg/jcodec/containers/mkv/boxes/MkvSegment;->headerSize:I

    return-void
.end method

.method public static createMkvSegment()Lorg/jcodec/containers/mkv/boxes/MkvSegment;
    .locals 2

    new-instance v0, Lorg/jcodec/containers/mkv/boxes/MkvSegment;

    sget-object v1, Lorg/jcodec/containers/mkv/boxes/MkvSegment;->SEGMENT_ID:[B

    invoke-direct {v0, v1}, Lorg/jcodec/containers/mkv/boxes/MkvSegment;-><init>([B)V

    return-object v0
.end method


# virtual methods
.method public getHeader()Ljava/nio/ByteBuffer;
    .locals 6

    invoke-virtual {p0}, Lorg/jcodec/containers/mkv/boxes/MkvSegment;->getHeaderSize()J

    move-result-wide v0

    const-wide/32 v2, 0x7fffffff

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "MkvSegment.getHeader: id.length "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lorg/jcodec/containers/mkv/boxes/MkvSegment;->id:[B

    array-length v4, v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "  Element.getEbmlSize("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lorg/jcodec/containers/mkv/boxes/MkvSegment;->dataLen:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "): "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lorg/jcodec/containers/mkv/boxes/MkvSegment;->dataLen:I

    int-to-long v4, v4

    invoke-static {v4, v5}, Lorg/jcodec/containers/mkv/util/EbmlUtil;->ebmlLength(J)I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " size: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lorg/jcodec/containers/mkv/boxes/MkvSegment;->dataLen:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_0
    long-to-int v1, v0

    invoke-static {v1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    iget-object v1, p0, Lorg/jcodec/containers/mkv/boxes/MkvSegment;->id:[B

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    invoke-virtual {p0}, Lorg/jcodec/containers/mkv/boxes/MkvSegment;->getDataLen()J

    move-result-wide v1

    invoke-static {v1, v2}, Lorg/jcodec/containers/mkv/util/EbmlUtil;->ebmlEncode(J)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    iget-object v1, p0, Lorg/jcodec/containers/mkv/boxes/MkvSegment;->children:Ljava/util/ArrayList;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lorg/jcodec/containers/mkv/boxes/MkvSegment;->children:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    iget-object v1, p0, Lorg/jcodec/containers/mkv/boxes/MkvSegment;->children:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jcodec/containers/mkv/boxes/EbmlBase;

    sget-object v3, Lorg/jcodec/containers/mkv/boxes/MkvSegment;->CLUSTER_ID:[B

    iget-object v4, v2, Lorg/jcodec/containers/mkv/boxes/EbmlBase;->type:Lorg/jcodec/containers/mkv/MKVType;

    iget-object v4, v4, Lorg/jcodec/containers/mkv/MKVType;->id:[B

    invoke-static {v3, v4}, Lorg/jcodec/platform/Platform;->arrayEqualsByte([B[B)Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {v2}, Lorg/jcodec/containers/mkv/boxes/EbmlBase;->getData()Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    goto :goto_0

    :cond_2
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    return-object v0
.end method

.method public getHeaderSize()J
    .locals 6

    iget-object v0, p0, Lorg/jcodec/containers/mkv/boxes/MkvSegment;->id:[B

    array-length v0, v0

    int-to-long v0, v0

    invoke-virtual {p0}, Lorg/jcodec/containers/mkv/boxes/MkvSegment;->getDataLen()J

    move-result-wide v2

    invoke-static {v2, v3}, Lorg/jcodec/containers/mkv/util/EbmlUtil;->ebmlLength(J)I

    move-result v2

    int-to-long v2, v2

    add-long/2addr v0, v2

    iget-object v2, p0, Lorg/jcodec/containers/mkv/boxes/MkvSegment;->children:Ljava/util/ArrayList;

    if-eqz v2, :cond_1

    iget-object v2, p0, Lorg/jcodec/containers/mkv/boxes/MkvSegment;->children:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    iget-object v2, p0, Lorg/jcodec/containers/mkv/boxes/MkvSegment;->children:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jcodec/containers/mkv/boxes/EbmlBase;

    sget-object v4, Lorg/jcodec/containers/mkv/boxes/MkvSegment;->CLUSTER_ID:[B

    iget-object v5, v3, Lorg/jcodec/containers/mkv/boxes/EbmlBase;->type:Lorg/jcodec/containers/mkv/MKVType;

    iget-object v5, v5, Lorg/jcodec/containers/mkv/MKVType;->id:[B

    invoke-static {v4, v5}, Lorg/jcodec/platform/Platform;->arrayEqualsByte([B[B)Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v3}, Lorg/jcodec/containers/mkv/boxes/EbmlBase;->size()J

    move-result-wide v3

    add-long/2addr v0, v3

    goto :goto_0

    :cond_1
    return-wide v0
.end method
