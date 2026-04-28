.class public Lorg/jcodec/containers/mps/MPEGPacket;
.super Lorg/jcodec/common/model/Packet;
.source "MPEGPacket.java"


# instance fields
.field private gop:I

.field private offset:J

.field private seq:Ljava/nio/ByteBuffer;

.field private timecode:I


# direct methods
.method public constructor <init>(Ljava/nio/ByteBuffer;JIJJLorg/jcodec/common/model/Packet$FrameType;Lorg/jcodec/common/model/TapeTimecode;)V
    .locals 12

    const/4 v11, 0x0

    move-object v0, p0

    move-object v1, p1

    move-wide v2, p2

    move/from16 v4, p4

    move-wide/from16 v5, p5

    move-wide/from16 v7, p7

    move-object/from16 v9, p9

    move-object/from16 v10, p10

    invoke-direct/range {v0 .. v11}, Lorg/jcodec/common/model/Packet;-><init>(Ljava/nio/ByteBuffer;JIJJLorg/jcodec/common/model/Packet$FrameType;Lorg/jcodec/common/model/TapeTimecode;I)V

    return-void
.end method


# virtual methods
.method public getGOP()I
    .locals 1

    iget v0, p0, Lorg/jcodec/containers/mps/MPEGPacket;->gop:I

    return v0
.end method

.method public getOffset()J
    .locals 2

    iget-wide v0, p0, Lorg/jcodec/containers/mps/MPEGPacket;->offset:J

    return-wide v0
.end method

.method public getSeq()Ljava/nio/ByteBuffer;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/containers/mps/MPEGPacket;->seq:Ljava/nio/ByteBuffer;

    return-object v0
.end method

.method public getTimecode()I
    .locals 1

    iget v0, p0, Lorg/jcodec/containers/mps/MPEGPacket;->timecode:I

    return v0
.end method
