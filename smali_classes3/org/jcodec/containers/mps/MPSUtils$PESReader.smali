.class public abstract Lorg/jcodec/containers/mps/MPSUtils$PESReader;
.super Ljava/lang/Object;
.source "MPSUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/containers/mps/MPSUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "PESReader"
.end annotation


# instance fields
.field private _pes:Z

.field private lenFieldLeft:I

.field private marker:I

.field private pesBuffer:Ljava/nio/ByteBuffer;

.field private pesFileStart:J

.field private pesLeft:I

.field private pesLen:I

.field private stream:I


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lorg/jcodec/containers/mps/MPSUtils$PESReader;->marker:I

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lorg/jcodec/containers/mps/MPSUtils$PESReader;->pesFileStart:J

    const/high16 v0, 0x200000

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, p0, Lorg/jcodec/containers/mps/MPSUtils$PESReader;->pesBuffer:Ljava/nio/ByteBuffer;

    return-void
.end method

.method private flushMarker()V
    .locals 2

    iget-object v0, p0, Lorg/jcodec/containers/mps/MPSUtils$PESReader;->pesBuffer:Ljava/nio/ByteBuffer;

    iget v1, p0, Lorg/jcodec/containers/mps/MPSUtils$PESReader;->marker:I

    ushr-int/lit8 v1, v1, 0x18

    int-to-byte v1, v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    iget-object v0, p0, Lorg/jcodec/containers/mps/MPSUtils$PESReader;->pesBuffer:Ljava/nio/ByteBuffer;

    iget v1, p0, Lorg/jcodec/containers/mps/MPSUtils$PESReader;->marker:I

    ushr-int/lit8 v1, v1, 0x10

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    iget-object v0, p0, Lorg/jcodec/containers/mps/MPSUtils$PESReader;->pesBuffer:Ljava/nio/ByteBuffer;

    iget v1, p0, Lorg/jcodec/containers/mps/MPSUtils$PESReader;->marker:I

    ushr-int/lit8 v1, v1, 0x8

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    iget-object v0, p0, Lorg/jcodec/containers/mps/MPSUtils$PESReader;->pesBuffer:Ljava/nio/ByteBuffer;

    iget v1, p0, Lorg/jcodec/containers/mps/MPSUtils$PESReader;->marker:I

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    return-void
.end method

.method private pes1(Ljava/nio/ByteBuffer;JII)V
    .locals 0

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    invoke-virtual/range {p0 .. p5}, Lorg/jcodec/containers/mps/MPSUtils$PESReader;->pes(Ljava/nio/ByteBuffer;JII)V

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    return-void
.end method


# virtual methods
.method public analyseBuffer(Ljava/nio/ByteBuffer;J)V
    .locals 15

    move-object v6, p0

    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v7

    :cond_0
    :goto_0
    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v0

    if-eqz v0, :cond_7

    iget v0, v6, Lorg/jcodec/containers/mps/MPSUtils$PESReader;->pesLeft:I

    const-wide/16 v8, -0x1

    const/4 v10, -0x1

    const/4 v11, 0x0

    if-lez v0, :cond_1

    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    iget v1, v6, Lorg/jcodec/containers/mps/MPSUtils$PESReader;->pesLeft:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iget-object v1, v6, Lorg/jcodec/containers/mps/MPSUtils$PESReader;->pesBuffer:Ljava/nio/ByteBuffer;

    move-object/from16 v12, p1

    invoke-static {v12, v0}, Lorg/jcodec/common/io/NIOUtils;->read(Ljava/nio/ByteBuffer;I)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    iget v1, v6, Lorg/jcodec/containers/mps/MPSUtils$PESReader;->pesLeft:I

    sub-int/2addr v1, v0

    iput v1, v6, Lorg/jcodec/containers/mps/MPSUtils$PESReader;->pesLeft:I

    if-nez v1, :cond_0

    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    int-to-long v0, v0

    add-long v0, p2, v0

    int-to-long v2, v7

    sub-long/2addr v0, v2

    iget-object v2, v6, Lorg/jcodec/containers/mps/MPSUtils$PESReader;->pesBuffer:Ljava/nio/ByteBuffer;

    iget-wide v3, v6, Lorg/jcodec/containers/mps/MPSUtils$PESReader;->pesFileStart:J

    sub-long/2addr v0, v3

    long-to-int v5, v0

    iget v13, v6, Lorg/jcodec/containers/mps/MPSUtils$PESReader;->stream:I

    move-object v0, p0

    move-object v1, v2

    move-wide v2, v3

    move v4, v5

    move v5, v13

    invoke-direct/range {v0 .. v5}, Lorg/jcodec/containers/mps/MPSUtils$PESReader;->pes1(Ljava/nio/ByteBuffer;JII)V

    iput-wide v8, v6, Lorg/jcodec/containers/mps/MPSUtils$PESReader;->pesFileStart:J

    iput-boolean v11, v6, Lorg/jcodec/containers/mps/MPSUtils$PESReader;->_pes:Z

    iput v10, v6, Lorg/jcodec/containers/mps/MPSUtils$PESReader;->stream:I

    goto :goto_0

    :cond_1
    move-object/from16 v12, p1

    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    iget-boolean v1, v6, Lorg/jcodec/containers/mps/MPSUtils$PESReader;->_pes:Z

    if-eqz v1, :cond_2

    iget-object v1, v6, Lorg/jcodec/containers/mps/MPSUtils$PESReader;->pesBuffer:Ljava/nio/ByteBuffer;

    iget v2, v6, Lorg/jcodec/containers/mps/MPSUtils$PESReader;->marker:I

    ushr-int/lit8 v2, v2, 0x18

    int-to-byte v2, v2

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    :cond_2
    iget v1, v6, Lorg/jcodec/containers/mps/MPSUtils$PESReader;->marker:I

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v1, v0

    iput v1, v6, Lorg/jcodec/containers/mps/MPSUtils$PESReader;->marker:I

    const/16 v2, 0x1bb

    const-wide/16 v3, 0x4

    if-lt v1, v2, :cond_4

    const/16 v2, 0x1ef

    if-gt v1, v2, :cond_4

    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    int-to-long v0, v0

    add-long v0, p2, v0

    int-to-long v8, v7

    sub-long/2addr v0, v8

    sub-long v8, v0, v3

    iget-boolean v0, v6, Lorg/jcodec/containers/mps/MPSUtils$PESReader;->_pes:Z

    if-eqz v0, :cond_3

    iget-object v1, v6, Lorg/jcodec/containers/mps/MPSUtils$PESReader;->pesBuffer:Ljava/nio/ByteBuffer;

    iget-wide v2, v6, Lorg/jcodec/containers/mps/MPSUtils$PESReader;->pesFileStart:J

    sub-long v4, v8, v2

    long-to-int v4, v4

    iget v5, v6, Lorg/jcodec/containers/mps/MPSUtils$PESReader;->stream:I

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lorg/jcodec/containers/mps/MPSUtils$PESReader;->pes1(Ljava/nio/ByteBuffer;JII)V

    :cond_3
    iput-wide v8, v6, Lorg/jcodec/containers/mps/MPSUtils$PESReader;->pesFileStart:J

    const/4 v0, 0x1

    iput-boolean v0, v6, Lorg/jcodec/containers/mps/MPSUtils$PESReader;->_pes:Z

    iget v0, v6, Lorg/jcodec/containers/mps/MPSUtils$PESReader;->marker:I

    and-int/lit16 v0, v0, 0xff

    iput v0, v6, Lorg/jcodec/containers/mps/MPSUtils$PESReader;->stream:I

    const/4 v0, 0x2

    iput v0, v6, Lorg/jcodec/containers/mps/MPSUtils$PESReader;->lenFieldLeft:I

    iput v11, v6, Lorg/jcodec/containers/mps/MPSUtils$PESReader;->pesLen:I

    goto/16 :goto_0

    :cond_4
    const/16 v2, 0x1b9

    if-lt v1, v2, :cond_6

    const/16 v2, 0x1ff

    if-gt v1, v2, :cond_6

    iget-boolean v0, v6, Lorg/jcodec/containers/mps/MPSUtils$PESReader;->_pes:Z

    if-eqz v0, :cond_5

    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    int-to-long v0, v0

    add-long v0, p2, v0

    int-to-long v13, v7

    sub-long/2addr v0, v13

    sub-long/2addr v0, v3

    iget-object v2, v6, Lorg/jcodec/containers/mps/MPSUtils$PESReader;->pesBuffer:Ljava/nio/ByteBuffer;

    iget-wide v3, v6, Lorg/jcodec/containers/mps/MPSUtils$PESReader;->pesFileStart:J

    sub-long/2addr v0, v3

    long-to-int v5, v0

    iget v13, v6, Lorg/jcodec/containers/mps/MPSUtils$PESReader;->stream:I

    move-object v0, p0

    move-object v1, v2

    move-wide v2, v3

    move v4, v5

    move v5, v13

    invoke-direct/range {v0 .. v5}, Lorg/jcodec/containers/mps/MPSUtils$PESReader;->pes1(Ljava/nio/ByteBuffer;JII)V

    :cond_5
    iput-wide v8, v6, Lorg/jcodec/containers/mps/MPSUtils$PESReader;->pesFileStart:J

    iput-boolean v11, v6, Lorg/jcodec/containers/mps/MPSUtils$PESReader;->_pes:Z

    iput v10, v6, Lorg/jcodec/containers/mps/MPSUtils$PESReader;->stream:I

    goto/16 :goto_0

    :cond_6
    iget v1, v6, Lorg/jcodec/containers/mps/MPSUtils$PESReader;->lenFieldLeft:I

    if-lez v1, :cond_0

    iget v2, v6, Lorg/jcodec/containers/mps/MPSUtils$PESReader;->pesLen:I

    shl-int/lit8 v2, v2, 0x8

    or-int/2addr v0, v2

    iput v0, v6, Lorg/jcodec/containers/mps/MPSUtils$PESReader;->pesLen:I

    add-int/lit8 v1, v1, -0x1

    iput v1, v6, Lorg/jcodec/containers/mps/MPSUtils$PESReader;->lenFieldLeft:I

    if-nez v1, :cond_0

    iput v0, v6, Lorg/jcodec/containers/mps/MPSUtils$PESReader;->pesLeft:I

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lorg/jcodec/containers/mps/MPSUtils$PESReader;->flushMarker()V

    iput v10, v6, Lorg/jcodec/containers/mps/MPSUtils$PESReader;->marker:I

    goto/16 :goto_0

    :cond_7
    return-void
.end method

.method public finishRead()V
    .locals 8

    iget v0, p0, Lorg/jcodec/containers/mps/MPSUtils$PESReader;->pesLeft:I

    const/4 v1, 0x4

    if-gt v0, v1, :cond_0

    invoke-direct {p0}, Lorg/jcodec/containers/mps/MPSUtils$PESReader;->flushMarker()V

    iget-object v3, p0, Lorg/jcodec/containers/mps/MPSUtils$PESReader;->pesBuffer:Ljava/nio/ByteBuffer;

    iget-wide v4, p0, Lorg/jcodec/containers/mps/MPSUtils$PESReader;->pesFileStart:J

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->position()I

    move-result v6

    iget v7, p0, Lorg/jcodec/containers/mps/MPSUtils$PESReader;->stream:I

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Lorg/jcodec/containers/mps/MPSUtils$PESReader;->pes1(Ljava/nio/ByteBuffer;JII)V

    :cond_0
    return-void
.end method

.method protected abstract pes(Ljava/nio/ByteBuffer;JII)V
.end method
