.class public Lorg/jcodec/containers/flv/FLVTag;
.super Ljava/lang/Object;
.source "FLVTag.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jcodec/containers/flv/FLVTag$AacAudioTagHeader;,
        Lorg/jcodec/containers/flv/FLVTag$AudioTagHeader;,
        Lorg/jcodec/containers/flv/FLVTag$AvcVideoTagHeader;,
        Lorg/jcodec/containers/flv/FLVTag$VideoTagHeader;,
        Lorg/jcodec/containers/flv/FLVTag$TagHeader;,
        Lorg/jcodec/containers/flv/FLVTag$Type;
    }
.end annotation


# instance fields
.field private data:Ljava/nio/ByteBuffer;

.field private frameNo:J

.field private keyFrame:Z

.field private position:J

.field private prevPacketSize:I

.field private pts:I

.field private streamId:I

.field private tagHeader:Lorg/jcodec/containers/flv/FLVTag$TagHeader;

.field private type:Lorg/jcodec/containers/flv/FLVTag$Type;


# direct methods
.method public constructor <init>(Lorg/jcodec/containers/flv/FLVTag$Type;JLorg/jcodec/containers/flv/FLVTag$TagHeader;ILjava/nio/ByteBuffer;ZJII)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jcodec/containers/flv/FLVTag;->type:Lorg/jcodec/containers/flv/FLVTag$Type;

    iput-wide p2, p0, Lorg/jcodec/containers/flv/FLVTag;->position:J

    iput-object p4, p0, Lorg/jcodec/containers/flv/FLVTag;->tagHeader:Lorg/jcodec/containers/flv/FLVTag$TagHeader;

    iput p5, p0, Lorg/jcodec/containers/flv/FLVTag;->pts:I

    iput-object p6, p0, Lorg/jcodec/containers/flv/FLVTag;->data:Ljava/nio/ByteBuffer;

    iput-boolean p7, p0, Lorg/jcodec/containers/flv/FLVTag;->keyFrame:Z

    iput-wide p8, p0, Lorg/jcodec/containers/flv/FLVTag;->frameNo:J

    iput p10, p0, Lorg/jcodec/containers/flv/FLVTag;->streamId:I

    iput p11, p0, Lorg/jcodec/containers/flv/FLVTag;->prevPacketSize:I

    return-void
.end method


# virtual methods
.method public getData()Ljava/nio/ByteBuffer;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/containers/flv/FLVTag;->data:Ljava/nio/ByteBuffer;

    return-object v0
.end method

.method public getFrameNo()J
    .locals 2

    iget-wide v0, p0, Lorg/jcodec/containers/flv/FLVTag;->frameNo:J

    return-wide v0
.end method

.method public getPosition()J
    .locals 2

    iget-wide v0, p0, Lorg/jcodec/containers/flv/FLVTag;->position:J

    return-wide v0
.end method

.method public getPrevPacketSize()I
    .locals 1

    iget v0, p0, Lorg/jcodec/containers/flv/FLVTag;->prevPacketSize:I

    return v0
.end method

.method public getPts()I
    .locals 1

    iget v0, p0, Lorg/jcodec/containers/flv/FLVTag;->pts:I

    return v0
.end method

.method public getPtsD()D
    .locals 4

    iget v0, p0, Lorg/jcodec/containers/flv/FLVTag;->pts:I

    int-to-double v0, v0

    const-wide v2, 0x408f400000000000L    # 1000.0

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v0, v2

    return-wide v0
.end method

.method public getStreamId()I
    .locals 1

    iget v0, p0, Lorg/jcodec/containers/flv/FLVTag;->streamId:I

    return v0
.end method

.method public getTagHeader()Lorg/jcodec/containers/flv/FLVTag$TagHeader;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/containers/flv/FLVTag;->tagHeader:Lorg/jcodec/containers/flv/FLVTag$TagHeader;

    return-object v0
.end method

.method public getType()Lorg/jcodec/containers/flv/FLVTag$Type;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/containers/flv/FLVTag;->type:Lorg/jcodec/containers/flv/FLVTag$Type;

    return-object v0
.end method

.method public isKeyFrame()Z
    .locals 1

    iget-boolean v0, p0, Lorg/jcodec/containers/flv/FLVTag;->keyFrame:Z

    return v0
.end method

.method public setPrevPacketSize(I)V
    .locals 0

    iput p1, p0, Lorg/jcodec/containers/flv/FLVTag;->prevPacketSize:I

    return-void
.end method

.method public setPts(I)V
    .locals 0

    iput p1, p0, Lorg/jcodec/containers/flv/FLVTag;->pts:I

    return-void
.end method

.method public setStreamId(I)V
    .locals 0

    iput p1, p0, Lorg/jcodec/containers/flv/FLVTag;->streamId:I

    return-void
.end method
