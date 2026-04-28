.class Lorg/jcodec/codecs/vpx/VP8Decoder$SegmentBasedAdjustments;
.super Ljava/lang/Object;
.source "VP8Decoder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/codecs/vpx/VP8Decoder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "SegmentBasedAdjustments"
.end annotation


# instance fields
.field private abs:I

.field private lf:[I

.field private qp:[I

.field private segmentProbs:[I


# direct methods
.method public constructor <init>([I[I[II)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jcodec/codecs/vpx/VP8Decoder$SegmentBasedAdjustments;->segmentProbs:[I

    iput-object p2, p0, Lorg/jcodec/codecs/vpx/VP8Decoder$SegmentBasedAdjustments;->qp:[I

    iput-object p3, p0, Lorg/jcodec/codecs/vpx/VP8Decoder$SegmentBasedAdjustments;->lf:[I

    iput p4, p0, Lorg/jcodec/codecs/vpx/VP8Decoder$SegmentBasedAdjustments;->abs:I

    return-void
.end method

.method static synthetic access$000(Lorg/jcodec/codecs/vpx/VP8Decoder$SegmentBasedAdjustments;)[I
    .locals 0

    iget-object p0, p0, Lorg/jcodec/codecs/vpx/VP8Decoder$SegmentBasedAdjustments;->segmentProbs:[I

    return-object p0
.end method

.method static synthetic access$100(Lorg/jcodec/codecs/vpx/VP8Decoder$SegmentBasedAdjustments;)[I
    .locals 0

    iget-object p0, p0, Lorg/jcodec/codecs/vpx/VP8Decoder$SegmentBasedAdjustments;->qp:[I

    return-object p0
.end method

.method static synthetic access$200(Lorg/jcodec/codecs/vpx/VP8Decoder$SegmentBasedAdjustments;)I
    .locals 0

    iget p0, p0, Lorg/jcodec/codecs/vpx/VP8Decoder$SegmentBasedAdjustments;->abs:I

    return p0
.end method

.method static synthetic access$300(Lorg/jcodec/codecs/vpx/VP8Decoder$SegmentBasedAdjustments;)[I
    .locals 0

    iget-object p0, p0, Lorg/jcodec/codecs/vpx/VP8Decoder$SegmentBasedAdjustments;->lf:[I

    return-object p0
.end method
