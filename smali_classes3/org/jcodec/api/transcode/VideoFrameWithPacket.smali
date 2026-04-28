.class public Lorg/jcodec/api/transcode/VideoFrameWithPacket;
.super Ljava/lang/Object;
.source "VideoFrameWithPacket.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Lorg/jcodec/api/transcode/VideoFrameWithPacket;",
        ">;"
    }
.end annotation


# instance fields
.field private frame:Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;

.field private packet:Lorg/jcodec/common/model/Packet;


# direct methods
.method public constructor <init>(Lorg/jcodec/common/model/Packet;Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jcodec/api/transcode/VideoFrameWithPacket;->packet:Lorg/jcodec/common/model/Packet;

    iput-object p2, p0, Lorg/jcodec/api/transcode/VideoFrameWithPacket;->frame:Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;

    return-void
.end method


# virtual methods
.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    check-cast p1, Lorg/jcodec/api/transcode/VideoFrameWithPacket;

    invoke-virtual {p0, p1}, Lorg/jcodec/api/transcode/VideoFrameWithPacket;->compareTo(Lorg/jcodec/api/transcode/VideoFrameWithPacket;)I

    move-result p1

    return p1
.end method

.method public compareTo(Lorg/jcodec/api/transcode/VideoFrameWithPacket;)I
    .locals 5

    const/4 v0, -0x1

    if-nez p1, :cond_0

    return v0

    :cond_0
    iget-object v1, p0, Lorg/jcodec/api/transcode/VideoFrameWithPacket;->packet:Lorg/jcodec/common/model/Packet;

    invoke-virtual {v1}, Lorg/jcodec/common/model/Packet;->getPts()J

    move-result-wide v1

    iget-object p1, p1, Lorg/jcodec/api/transcode/VideoFrameWithPacket;->packet:Lorg/jcodec/common/model/Packet;

    invoke-virtual {p1}, Lorg/jcodec/common/model/Packet;->getPts()J

    move-result-wide v3

    cmp-long p1, v1, v3

    if-lez p1, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    cmp-long p1, v1, v3

    if-nez p1, :cond_2

    const/4 v0, 0x0

    :cond_2
    :goto_0
    return v0
.end method

.method public getFrame()Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/api/transcode/VideoFrameWithPacket;->frame:Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;

    return-object v0
.end method

.method public getPacket()Lorg/jcodec/common/model/Packet;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/api/transcode/VideoFrameWithPacket;->packet:Lorg/jcodec/common/model/Packet;

    return-object v0
.end method
