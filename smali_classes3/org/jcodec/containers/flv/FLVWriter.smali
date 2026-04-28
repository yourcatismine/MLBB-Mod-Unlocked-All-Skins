.class public Lorg/jcodec/containers/flv/FLVWriter;
.super Ljava/lang/Object;
.source "FLVWriter.java"


# static fields
.field private static final WRITE_BUFFER_SIZE:I = 0x100000


# instance fields
.field private out:Lorg/jcodec/common/io/SeekableByteChannel;

.field private startOfLastPacket:I

.field private writeBuf:Ljava/nio/ByteBuffer;


# direct methods
.method public constructor <init>(Lorg/jcodec/common/io/SeekableByteChannel;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x9

    iput v0, p0, Lorg/jcodec/containers/flv/FLVWriter;->startOfLastPacket:I

    iput-object p1, p0, Lorg/jcodec/containers/flv/FLVWriter;->out:Lorg/jcodec/common/io/SeekableByteChannel;

    const/high16 p1, 0x100000

    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    iput-object p1, p0, Lorg/jcodec/containers/flv/FLVWriter;->writeBuf:Ljava/nio/ByteBuffer;

    invoke-static {p1}, Lorg/jcodec/containers/flv/FLVWriter;->writeHeader(Ljava/nio/ByteBuffer;)V

    return-void
.end method

.method private static writeHeader(Ljava/nio/ByteBuffer;)V
    .locals 1

    const/16 v0, 0x46

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    const/16 v0, 0x4c

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    const/16 v0, 0x56

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    const/4 v0, 0x5

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    const/16 v0, 0x9

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    return-void
.end method

.method private writePacket(Ljava/nio/ByteBuffer;Lorg/jcodec/containers/flv/FLVTag;)Z
    .locals 6

    invoke-virtual {p2}, Lorg/jcodec/containers/flv/FLVTag;->getType()Lorg/jcodec/containers/flv/FLVTag$Type;

    move-result-object v0

    sget-object v1, Lorg/jcodec/containers/flv/FLVTag$Type;->VIDEO:Lorg/jcodec/containers/flv/FLVTag$Type;

    const/16 v2, 0x8

    if-ne v0, v1, :cond_0

    const/16 v0, 0x9

    goto :goto_0

    :cond_0
    invoke-virtual {p2}, Lorg/jcodec/containers/flv/FLVTag;->getType()Lorg/jcodec/containers/flv/FLVTag$Type;

    move-result-object v0

    sget-object v1, Lorg/jcodec/containers/flv/FLVTag$Type;->SCRIPT:Lorg/jcodec/containers/flv/FLVTag$Type;

    if-ne v0, v1, :cond_1

    const/16 v0, 0x12

    goto :goto_0

    :cond_1
    const/16 v0, 0x8

    :goto_0
    invoke-virtual {p2}, Lorg/jcodec/containers/flv/FLVTag;->getData()Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v3

    add-int/lit8 v4, v1, 0xf

    const/4 v5, 0x0

    if-ge v3, v4, :cond_2

    return v5

    :cond_2
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v3

    iget v4, p0, Lorg/jcodec/containers/flv/FLVWriter;->startOfLastPacket:I

    sub-int/2addr v3, v4

    invoke-virtual {p1, v3}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v3

    iput v3, p0, Lorg/jcodec/containers/flv/FLVWriter;->startOfLastPacket:I

    int-to-byte v0, v0

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    shr-int/lit8 v0, v1, 0x8

    int-to-short v0, v0

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    and-int/lit16 v0, v1, 0xff

    int-to-byte v0, v0

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    invoke-virtual {p2}, Lorg/jcodec/containers/flv/FLVTag;->getPts()I

    move-result v0

    shr-int/2addr v0, v2

    const v1, 0xffff

    and-int/2addr v0, v1

    int-to-short v0, v0

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    invoke-virtual {p2}, Lorg/jcodec/containers/flv/FLVTag;->getPts()I

    move-result v0

    and-int/lit16 v0, v0, 0xff

    int-to-byte v0, v0

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    invoke-virtual {p2}, Lorg/jcodec/containers/flv/FLVTag;->getPts()I

    move-result v0

    shr-int/lit8 v0, v0, 0x18

    and-int/lit16 v0, v0, 0xff

    int-to-byte v0, v0

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    invoke-virtual {p1, v5}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    invoke-virtual {p1, v5}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    invoke-virtual {p2}, Lorg/jcodec/containers/flv/FLVTag;->getData()Ljava/nio/ByteBuffer;

    move-result-object p2

    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object p2

    invoke-static {p1, p2}, Lorg/jcodec/common/io/NIOUtils;->write(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;)V

    const/4 p1, 0x1

    return p1
.end method


# virtual methods
.method public addPacket(Lorg/jcodec/containers/flv/FLVTag;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/containers/flv/FLVWriter;->writeBuf:Ljava/nio/ByteBuffer;

    invoke-direct {p0, v0, p1}, Lorg/jcodec/containers/flv/FLVWriter;->writePacket(Ljava/nio/ByteBuffer;Lorg/jcodec/containers/flv/FLVTag;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lorg/jcodec/containers/flv/FLVWriter;->writeBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    iget v0, p0, Lorg/jcodec/containers/flv/FLVWriter;->startOfLastPacket:I

    iget-object v1, p0, Lorg/jcodec/containers/flv/FLVWriter;->out:Lorg/jcodec/common/io/SeekableByteChannel;

    iget-object v2, p0, Lorg/jcodec/containers/flv/FLVWriter;->writeBuf:Ljava/nio/ByteBuffer;

    invoke-interface {v1, v2}, Lorg/jcodec/common/io/SeekableByteChannel;->write(Ljava/nio/ByteBuffer;)I

    move-result v1

    sub-int/2addr v0, v1

    iput v0, p0, Lorg/jcodec/containers/flv/FLVWriter;->startOfLastPacket:I

    iget-object v0, p0, Lorg/jcodec/containers/flv/FLVWriter;->writeBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    iget-object v0, p0, Lorg/jcodec/containers/flv/FLVWriter;->writeBuf:Ljava/nio/ByteBuffer;

    invoke-direct {p0, v0, p1}, Lorg/jcodec/containers/flv/FLVWriter;->writePacket(Ljava/nio/ByteBuffer;Lorg/jcodec/containers/flv/FLVTag;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "Unexpected"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    :goto_0
    return-void
.end method

.method public finish()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/containers/flv/FLVWriter;->writeBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    iget-object v0, p0, Lorg/jcodec/containers/flv/FLVWriter;->out:Lorg/jcodec/common/io/SeekableByteChannel;

    iget-object v1, p0, Lorg/jcodec/containers/flv/FLVWriter;->writeBuf:Ljava/nio/ByteBuffer;

    invoke-interface {v0, v1}, Lorg/jcodec/common/io/SeekableByteChannel;->write(Ljava/nio/ByteBuffer;)I

    return-void
.end method
