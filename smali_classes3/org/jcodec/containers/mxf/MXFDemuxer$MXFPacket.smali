.class public Lorg/jcodec/containers/mxf/MXFDemuxer$MXFPacket;
.super Lorg/jcodec/common/model/Packet;
.source "MXFDemuxer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/containers/mxf/MXFDemuxer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "MXFPacket"
.end annotation


# instance fields
.field private len:I

.field private offset:J


# direct methods
.method public constructor <init>(Ljava/nio/ByteBuffer;JIJJLorg/jcodec/common/model/Packet$FrameType;Lorg/jcodec/common/model/TapeTimecode;JI)V
    .locals 13

    move-object v12, p0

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

    move-wide/from16 v0, p11

    iput-wide v0, v12, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFPacket;->offset:J

    move/from16 v0, p13

    iput v0, v12, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFPacket;->len:I

    return-void
.end method


# virtual methods
.method public getLen()I
    .locals 1

    iget v0, p0, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFPacket;->len:I

    return v0
.end method

.method public getOffset()J
    .locals 2

    iget-wide v0, p0, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFPacket;->offset:J

    return-wide v0
.end method
