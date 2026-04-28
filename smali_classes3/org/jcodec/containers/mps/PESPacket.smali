.class public Lorg/jcodec/containers/mps/PESPacket;
.super Ljava/lang/Object;
.source "PESPacket.java"


# instance fields
.field public data:Ljava/nio/ByteBuffer;

.field public dts:J

.field public length:I

.field public pos:J

.field public pts:J

.field public streamId:I


# direct methods
.method public constructor <init>(Ljava/nio/ByteBuffer;JIIJJ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jcodec/containers/mps/PESPacket;->data:Ljava/nio/ByteBuffer;

    iput-wide p2, p0, Lorg/jcodec/containers/mps/PESPacket;->pts:J

    iput p4, p0, Lorg/jcodec/containers/mps/PESPacket;->streamId:I

    iput p5, p0, Lorg/jcodec/containers/mps/PESPacket;->length:I

    iput-wide p6, p0, Lorg/jcodec/containers/mps/PESPacket;->pos:J

    iput-wide p8, p0, Lorg/jcodec/containers/mps/PESPacket;->dts:J

    return-void
.end method
