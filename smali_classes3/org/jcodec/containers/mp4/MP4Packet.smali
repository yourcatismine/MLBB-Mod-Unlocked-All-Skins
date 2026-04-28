.class public Lorg/jcodec/containers/mp4/MP4Packet;
.super Lorg/jcodec/common/model/Packet;
.source "MP4Packet.java"


# instance fields
.field private entryNo:I

.field private fileOff:J

.field private mediaPts:J

.field private psync:Z

.field private size:I


# direct methods
.method public constructor <init>(Ljava/nio/ByteBuffer;JIJJLorg/jcodec/common/model/Packet$FrameType;Lorg/jcodec/common/model/TapeTimecode;IJIJIZ)V
    .locals 3

    move-object v0, p0

    invoke-direct/range {p0 .. p11}, Lorg/jcodec/common/model/Packet;-><init>(Ljava/nio/ByteBuffer;JIJJLorg/jcodec/common/model/Packet$FrameType;Lorg/jcodec/common/model/TapeTimecode;I)V

    move-wide v1, p12

    iput-wide v1, v0, Lorg/jcodec/containers/mp4/MP4Packet;->mediaPts:J

    move/from16 v1, p14

    iput v1, v0, Lorg/jcodec/containers/mp4/MP4Packet;->entryNo:I

    move-wide/from16 v1, p15

    iput-wide v1, v0, Lorg/jcodec/containers/mp4/MP4Packet;->fileOff:J

    move/from16 v1, p17

    iput v1, v0, Lorg/jcodec/containers/mp4/MP4Packet;->size:I

    move/from16 v1, p18

    iput-boolean v1, v0, Lorg/jcodec/containers/mp4/MP4Packet;->psync:Z

    return-void
.end method

.method public static createMP4Packet(Ljava/nio/ByteBuffer;JIJJLorg/jcodec/common/model/Packet$FrameType;Lorg/jcodec/common/model/TapeTimecode;IJI)Lorg/jcodec/containers/mp4/MP4Packet;
    .locals 20

    move-object/from16 v1, p0

    move-wide/from16 v2, p1

    move/from16 v4, p3

    move-wide/from16 v5, p4

    move-wide/from16 v7, p6

    move-object/from16 v9, p8

    move-object/from16 v10, p9

    move/from16 v11, p10

    move-wide/from16 v12, p11

    move/from16 v14, p13

    new-instance v19, Lorg/jcodec/containers/mp4/MP4Packet;

    move-object/from16 v0, v19

    const-wide/16 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    invoke-direct/range {v0 .. v18}, Lorg/jcodec/containers/mp4/MP4Packet;-><init>(Ljava/nio/ByteBuffer;JIJJLorg/jcodec/common/model/Packet$FrameType;Lorg/jcodec/common/model/TapeTimecode;IJIJIZ)V

    return-object v19
.end method

.method public static createMP4PacketWithData(Lorg/jcodec/containers/mp4/MP4Packet;Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/mp4/MP4Packet;
    .locals 14

    iget-wide v1, p0, Lorg/jcodec/containers/mp4/MP4Packet;->pts:J

    iget v3, p0, Lorg/jcodec/containers/mp4/MP4Packet;->timescale:I

    iget-wide v4, p0, Lorg/jcodec/containers/mp4/MP4Packet;->duration:J

    iget-wide v6, p0, Lorg/jcodec/containers/mp4/MP4Packet;->frameNo:J

    iget-object v8, p0, Lorg/jcodec/containers/mp4/MP4Packet;->frameType:Lorg/jcodec/common/model/Packet$FrameType;

    iget-object v9, p0, Lorg/jcodec/containers/mp4/MP4Packet;->tapeTimecode:Lorg/jcodec/common/model/TapeTimecode;

    iget v10, p0, Lorg/jcodec/containers/mp4/MP4Packet;->displayOrder:I

    iget-wide v11, p0, Lorg/jcodec/containers/mp4/MP4Packet;->mediaPts:J

    iget v13, p0, Lorg/jcodec/containers/mp4/MP4Packet;->entryNo:I

    move-object v0, p1

    invoke-static/range {v0 .. v13}, Lorg/jcodec/containers/mp4/MP4Packet;->createMP4Packet(Ljava/nio/ByteBuffer;JIJJLorg/jcodec/common/model/Packet$FrameType;Lorg/jcodec/common/model/TapeTimecode;IJI)Lorg/jcodec/containers/mp4/MP4Packet;

    move-result-object p0

    return-object p0
.end method

.method public static createMP4PacketWithTimecode(Lorg/jcodec/containers/mp4/MP4Packet;Lorg/jcodec/common/model/TapeTimecode;)Lorg/jcodec/containers/mp4/MP4Packet;
    .locals 14

    iget-object v0, p0, Lorg/jcodec/containers/mp4/MP4Packet;->data:Ljava/nio/ByteBuffer;

    iget-wide v1, p0, Lorg/jcodec/containers/mp4/MP4Packet;->pts:J

    iget v3, p0, Lorg/jcodec/containers/mp4/MP4Packet;->timescale:I

    iget-wide v4, p0, Lorg/jcodec/containers/mp4/MP4Packet;->duration:J

    iget-wide v6, p0, Lorg/jcodec/containers/mp4/MP4Packet;->frameNo:J

    iget-object v8, p0, Lorg/jcodec/containers/mp4/MP4Packet;->frameType:Lorg/jcodec/common/model/Packet$FrameType;

    iget v10, p0, Lorg/jcodec/containers/mp4/MP4Packet;->displayOrder:I

    iget-wide v11, p0, Lorg/jcodec/containers/mp4/MP4Packet;->mediaPts:J

    iget v13, p0, Lorg/jcodec/containers/mp4/MP4Packet;->entryNo:I

    move-object v9, p1

    invoke-static/range {v0 .. v13}, Lorg/jcodec/containers/mp4/MP4Packet;->createMP4Packet(Ljava/nio/ByteBuffer;JIJJLorg/jcodec/common/model/Packet$FrameType;Lorg/jcodec/common/model/TapeTimecode;IJI)Lorg/jcodec/containers/mp4/MP4Packet;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public getEntryNo()I
    .locals 1

    iget v0, p0, Lorg/jcodec/containers/mp4/MP4Packet;->entryNo:I

    return v0
.end method

.method public getFileOff()J
    .locals 2

    iget-wide v0, p0, Lorg/jcodec/containers/mp4/MP4Packet;->fileOff:J

    return-wide v0
.end method

.method public getMediaPts()J
    .locals 2

    iget-wide v0, p0, Lorg/jcodec/containers/mp4/MP4Packet;->mediaPts:J

    return-wide v0
.end method

.method public getSize()I
    .locals 1

    iget v0, p0, Lorg/jcodec/containers/mp4/MP4Packet;->size:I

    return v0
.end method

.method public isPsync()Z
    .locals 1

    iget-boolean v0, p0, Lorg/jcodec/containers/mp4/MP4Packet;->psync:Z

    return v0
.end method
