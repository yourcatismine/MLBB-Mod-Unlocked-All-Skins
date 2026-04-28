.class public abstract Lorg/jcodec/containers/mps/MTSUtils$TSReader;
.super Ljava/lang/Object;
.source "MTSUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/containers/mps/MTSUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "TSReader"
.end annotation


# static fields
.field public static final BUFFER_SIZE:I = 0x17800

.field private static final TS_PKT_SIZE:I = 0xbc

.field private static final TS_SYNC_MARKER:I = 0x47


# instance fields
.field private flush:Z


# direct methods
.method public constructor <init>(Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lorg/jcodec/containers/mps/MTSUtils$TSReader;->flush:Z

    return-void
.end method


# virtual methods
.method protected onPkt(IZLjava/nio/ByteBuffer;JZLjava/nio/ByteBuffer;)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method

.method public readTsFile(Lorg/jcodec/common/io/SeekableByteChannel;)V
    .locals 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p1

    const-wide/16 v1, 0x0

    invoke-interface {v0, v1, v2}, Lorg/jcodec/common/io/SeekableByteChannel;->setPosition(J)Lorg/jcodec/common/io/SeekableByteChannel;

    const v1, 0x17800

    invoke-static {v1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    :goto_0
    invoke-interface/range {p1 .. p1}, Lorg/jcodec/common/io/SeekableByteChannel;->position()J

    move-result-wide v2

    invoke-interface {v0, v1}, Lorg/jcodec/common/io/SeekableByteChannel;->read(Ljava/nio/ByteBuffer;)I

    move-result v4

    const/16 v5, 0xbc

    if-lt v4, v5, :cond_7

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    move-wide v6, v2

    :cond_0
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v4

    if-lt v4, v5, :cond_5

    invoke-static {v1, v5}, Lorg/jcodec/common/io/NIOUtils;->read(Ljava/nio/ByteBuffer;I)Ljava/nio/ByteBuffer;

    move-result-object v11

    invoke-virtual {v11}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v15

    const-wide/16 v8, 0xbc

    add-long/2addr v6, v8

    invoke-virtual {v11}, Ljava/nio/ByteBuffer;->get()B

    move-result v4

    and-int/lit16 v4, v4, 0xff

    const/16 v8, 0x47

    invoke-static {v8, v4}, Lorg/jcodec/common/Assert;->assertEquals(II)V

    invoke-virtual {v11}, Ljava/nio/ByteBuffer;->get()B

    move-result v4

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v4, v4, 0x8

    invoke-virtual {v11}, Ljava/nio/ByteBuffer;->get()B

    move-result v8

    and-int/lit16 v8, v8, 0xff

    or-int/2addr v4, v8

    and-int/lit16 v9, v4, 0x1fff

    shr-int/lit8 v4, v4, 0xe

    const/4 v8, 0x1

    and-int/2addr v4, v8

    invoke-virtual {v11}, Ljava/nio/ByteBuffer;->get()B

    move-result v10

    and-int/lit16 v10, v10, 0xff

    and-int/lit8 v10, v10, 0x20

    if-eqz v10, :cond_1

    invoke-virtual {v11}, Ljava/nio/ByteBuffer;->get()B

    move-result v10

    and-int/lit16 v10, v10, 0xff

    invoke-static {v11, v10}, Lorg/jcodec/common/io/NIOUtils;->skip(Ljava/nio/ByteBuffer;I)I

    :cond_1
    const/4 v10, 0x0

    if-ne v4, v8, :cond_2

    invoke-static {v11, v10}, Lorg/jcodec/common/io/NIOUtils;->getRel(Ljava/nio/ByteBuffer;I)B

    move-result v12

    add-int/lit8 v12, v12, 0x2

    invoke-static {v11, v12}, Lorg/jcodec/common/io/NIOUtils;->getRel(Ljava/nio/ByteBuffer;I)B

    move-result v12

    const/16 v13, 0x80

    and-int/2addr v12, v13

    if-ne v12, v13, :cond_2

    const/4 v14, 0x1

    goto :goto_1

    :cond_2
    const/4 v14, 0x0

    :goto_1
    if-eqz v14, :cond_3

    invoke-virtual {v11}, Ljava/nio/ByteBuffer;->get()B

    move-result v12

    and-int/lit16 v12, v12, 0xff

    invoke-static {v11, v12}, Lorg/jcodec/common/io/NIOUtils;->skip(Ljava/nio/ByteBuffer;I)I

    :cond_3
    if-ne v4, v8, :cond_4

    const/4 v10, 0x1

    :cond_4
    invoke-virtual {v11}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v4

    int-to-long v12, v4

    sub-long v12, v6, v12

    move-object/from16 v8, p0

    invoke-virtual/range {v8 .. v15}, Lorg/jcodec/containers/mps/MTSUtils$TSReader;->onPkt(IZLjava/nio/ByteBuffer;JZLjava/nio/ByteBuffer;)Z

    move-result v4

    if-nez v4, :cond_0

    return-void

    :cond_5
    move-object/from16 v4, p0

    iget-boolean v5, v4, Lorg/jcodec/containers/mps/MTSUtils$TSReader;->flush:Z

    if-eqz v5, :cond_6

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    invoke-interface {v0, v2, v3}, Lorg/jcodec/common/io/SeekableByteChannel;->setPosition(J)Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-interface {v0, v1}, Lorg/jcodec/common/io/SeekableByteChannel;->write(Ljava/nio/ByteBuffer;)I

    :cond_6
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    goto/16 :goto_0

    :cond_7
    move-object/from16 v4, p0

    return-void
.end method
