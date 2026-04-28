.class public Lorg/jcodec/common/model/Packet;
.super Ljava/lang/Object;
.source "Packet.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jcodec/common/model/Packet$FrameType;
    }
.end annotation


# static fields
.field public static final FRAME_ASC:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Lorg/jcodec/common/model/Packet;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public data:Ljava/nio/ByteBuffer;

.field public displayOrder:I

.field public duration:J

.field public frameNo:J

.field public frameType:Lorg/jcodec/common/model/Packet$FrameType;

.field public pts:J

.field public tapeTimecode:Lorg/jcodec/common/model/TapeTimecode;

.field public timescale:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lorg/jcodec/common/model/Packet$1;

    invoke-direct {v0}, Lorg/jcodec/common/model/Packet$1;-><init>()V

    sput-object v0, Lorg/jcodec/common/model/Packet;->FRAME_ASC:Ljava/util/Comparator;

    return-void
.end method

.method public constructor <init>(Ljava/nio/ByteBuffer;JIJJLorg/jcodec/common/model/Packet$FrameType;Lorg/jcodec/common/model/TapeTimecode;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jcodec/common/model/Packet;->data:Ljava/nio/ByteBuffer;

    iput-wide p2, p0, Lorg/jcodec/common/model/Packet;->pts:J

    iput p4, p0, Lorg/jcodec/common/model/Packet;->timescale:I

    iput-wide p5, p0, Lorg/jcodec/common/model/Packet;->duration:J

    iput-wide p7, p0, Lorg/jcodec/common/model/Packet;->frameNo:J

    iput-object p9, p0, Lorg/jcodec/common/model/Packet;->frameType:Lorg/jcodec/common/model/Packet$FrameType;

    iput-object p10, p0, Lorg/jcodec/common/model/Packet;->tapeTimecode:Lorg/jcodec/common/model/TapeTimecode;

    iput p11, p0, Lorg/jcodec/common/model/Packet;->displayOrder:I

    return-void
.end method

.method public static createPacket(Ljava/nio/ByteBuffer;JIJJLorg/jcodec/common/model/Packet$FrameType;Lorg/jcodec/common/model/TapeTimecode;)Lorg/jcodec/common/model/Packet;
    .locals 13

    new-instance v12, Lorg/jcodec/common/model/Packet;

    const/4 v11, 0x0

    move-object v0, v12

    move-object v1, p0

    move-wide v2, p1

    move/from16 v4, p3

    move-wide/from16 v5, p4

    move-wide/from16 v7, p6

    move-object/from16 v9, p8

    move-object/from16 v10, p9

    invoke-direct/range {v0 .. v11}, Lorg/jcodec/common/model/Packet;-><init>(Ljava/nio/ByteBuffer;JIJJLorg/jcodec/common/model/Packet$FrameType;Lorg/jcodec/common/model/TapeTimecode;I)V

    return-object v12
.end method

.method public static createPacketWithData(Lorg/jcodec/common/model/Packet;Ljava/nio/ByteBuffer;)Lorg/jcodec/common/model/Packet;
    .locals 13

    new-instance v12, Lorg/jcodec/common/model/Packet;

    iget-wide v2, p0, Lorg/jcodec/common/model/Packet;->pts:J

    iget v4, p0, Lorg/jcodec/common/model/Packet;->timescale:I

    iget-wide v5, p0, Lorg/jcodec/common/model/Packet;->duration:J

    iget-wide v7, p0, Lorg/jcodec/common/model/Packet;->frameNo:J

    iget-object v9, p0, Lorg/jcodec/common/model/Packet;->frameType:Lorg/jcodec/common/model/Packet$FrameType;

    iget-object v10, p0, Lorg/jcodec/common/model/Packet;->tapeTimecode:Lorg/jcodec/common/model/TapeTimecode;

    iget v11, p0, Lorg/jcodec/common/model/Packet;->displayOrder:I

    move-object v0, v12

    move-object v1, p1

    invoke-direct/range {v0 .. v11}, Lorg/jcodec/common/model/Packet;-><init>(Ljava/nio/ByteBuffer;JIJJLorg/jcodec/common/model/Packet$FrameType;Lorg/jcodec/common/model/TapeTimecode;I)V

    return-object v12
.end method


# virtual methods
.method public getData()Ljava/nio/ByteBuffer;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/common/model/Packet;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method public getDisplayOrder()I
    .locals 1

    iget v0, p0, Lorg/jcodec/common/model/Packet;->displayOrder:I

    return v0
.end method

.method public getDuration()J
    .locals 2

    iget-wide v0, p0, Lorg/jcodec/common/model/Packet;->duration:J

    return-wide v0
.end method

.method public getDurationD()D
    .locals 4

    iget-wide v0, p0, Lorg/jcodec/common/model/Packet;->duration:J

    long-to-double v0, v0

    iget v2, p0, Lorg/jcodec/common/model/Packet;->timescale:I

    int-to-double v2, v2

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v0, v2

    return-wide v0
.end method

.method public getFrameNo()J
    .locals 2

    iget-wide v0, p0, Lorg/jcodec/common/model/Packet;->frameNo:J

    return-wide v0
.end method

.method public getFrameType()Lorg/jcodec/common/model/Packet$FrameType;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/common/model/Packet;->frameType:Lorg/jcodec/common/model/Packet$FrameType;

    return-object v0
.end method

.method public getPts()J
    .locals 2

    iget-wide v0, p0, Lorg/jcodec/common/model/Packet;->pts:J

    return-wide v0
.end method

.method public getPtsD()D
    .locals 4

    iget-wide v0, p0, Lorg/jcodec/common/model/Packet;->pts:J

    long-to-double v0, v0

    iget v2, p0, Lorg/jcodec/common/model/Packet;->timescale:I

    int-to-double v2, v2

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v0, v2

    return-wide v0
.end method

.method public getPtsR()Lorg/jcodec/common/model/RationalLarge;
    .locals 4

    iget-wide v0, p0, Lorg/jcodec/common/model/Packet;->pts:J

    iget v2, p0, Lorg/jcodec/common/model/Packet;->timescale:I

    int-to-long v2, v2

    invoke-static {v0, v1, v2, v3}, Lorg/jcodec/common/model/RationalLarge;->R(JJ)Lorg/jcodec/common/model/RationalLarge;

    move-result-object v0

    return-object v0
.end method

.method public getTapeTimecode()Lorg/jcodec/common/model/TapeTimecode;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/common/model/Packet;->tapeTimecode:Lorg/jcodec/common/model/TapeTimecode;

    return-object v0
.end method

.method public getTimescale()I
    .locals 1

    iget v0, p0, Lorg/jcodec/common/model/Packet;->timescale:I

    return v0
.end method

.method public isKeyFrame()Z
    .locals 2

    iget-object v0, p0, Lorg/jcodec/common/model/Packet;->frameType:Lorg/jcodec/common/model/Packet$FrameType;

    sget-object v1, Lorg/jcodec/common/model/Packet$FrameType;->KEY:Lorg/jcodec/common/model/Packet$FrameType;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public setData(Ljava/nio/ByteBuffer;)V
    .locals 0

    iput-object p1, p0, Lorg/jcodec/common/model/Packet;->data:Ljava/nio/ByteBuffer;

    return-void
.end method

.method public setDisplayOrder(I)V
    .locals 0

    iput p1, p0, Lorg/jcodec/common/model/Packet;->displayOrder:I

    return-void
.end method

.method public setDuration(J)V
    .locals 0

    iput-wide p1, p0, Lorg/jcodec/common/model/Packet;->duration:J

    return-void
.end method

.method public setFrameType(Lorg/jcodec/common/model/Packet$FrameType;)V
    .locals 0

    iput-object p1, p0, Lorg/jcodec/common/model/Packet;->frameType:Lorg/jcodec/common/model/Packet$FrameType;

    return-void
.end method

.method public setPts(J)V
    .locals 0

    iput-wide p1, p0, Lorg/jcodec/common/model/Packet;->pts:J

    return-void
.end method

.method public setTapeTimecode(Lorg/jcodec/common/model/TapeTimecode;)V
    .locals 0

    iput-object p1, p0, Lorg/jcodec/common/model/Packet;->tapeTimecode:Lorg/jcodec/common/model/TapeTimecode;

    return-void
.end method

.method public setTimescale(I)V
    .locals 0

    iput p1, p0, Lorg/jcodec/common/model/Packet;->timescale:I

    return-void
.end method
