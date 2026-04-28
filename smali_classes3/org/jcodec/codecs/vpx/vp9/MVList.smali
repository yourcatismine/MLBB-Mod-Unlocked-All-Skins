.class public Lorg/jcodec/codecs/vpx/vp9/MVList;
.super Ljava/lang/Object;
.source "MVList.java"


# static fields
.field private static HI_MASK:J = 0x0L

.field private static HI_MASK_NEG:J = 0x0L

.field private static LO_MASK:J = 0x7fffffffL

.field private static LO_MASK_NEG:J


# direct methods
.method static constructor <clinit>()V
    .locals 9

    const/16 v0, 0x1f

    const-wide/32 v1, 0x7fffffff

    shl-long v3, v1, v0

    sput-wide v3, Lorg/jcodec/codecs/vpx/vp9/MVList;->HI_MASK:J

    const-wide/high16 v5, -0x4000000000000000L    # -2.0

    or-long/2addr v3, v5

    const-wide/16 v7, -0x1

    xor-long/2addr v3, v7

    sput-wide v3, Lorg/jcodec/codecs/vpx/vp9/MVList;->HI_MASK_NEG:J

    or-long/2addr v1, v5

    xor-long/2addr v1, v7

    sput-wide v1, Lorg/jcodec/codecs/vpx/vp9/MVList;->LO_MASK_NEG:J

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static add(JI)J
    .locals 5

    const/16 v0, 0x3e

    shr-long v0, p0, v0

    const-wide/16 v2, 0x3

    and-long/2addr v0, v2

    const-wide/16 v2, 0x2

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    return-wide p0

    :cond_0
    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_1

    sget-wide v0, Lorg/jcodec/codecs/vpx/vp9/MVList;->LO_MASK_NEG:J

    and-long/2addr p0, v0

    const-wide/high16 v0, 0x4000000000000000L    # 2.0

    or-long/2addr p0, v0

    int-to-long v0, p2

    sget-wide v2, Lorg/jcodec/codecs/vpx/vp9/MVList;->LO_MASK:J

    :goto_0
    and-long/2addr v0, v2

    or-long/2addr p0, v0

    return-wide p0

    :cond_1
    sget-wide v0, Lorg/jcodec/codecs/vpx/vp9/MVList;->HI_MASK_NEG:J

    and-long/2addr p0, v0

    const-wide/high16 v0, -0x8000000000000000L

    or-long/2addr p0, v0

    int-to-long v0, p2

    const/16 p2, 0x1f

    shl-long/2addr v0, p2

    sget-wide v2, Lorg/jcodec/codecs/vpx/vp9/MVList;->HI_MASK:J

    goto :goto_0
.end method

.method public static addUniq(JI)J
    .locals 5

    const/16 v0, 0x3e

    shr-long v0, p0, v0

    const-wide/16 v2, 0x3

    and-long/2addr v0, v2

    const-wide/16 v2, 0x2

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    return-wide p0

    :cond_0
    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_1

    sget-wide v0, Lorg/jcodec/codecs/vpx/vp9/MVList;->LO_MASK_NEG:J

    and-long/2addr p0, v0

    const-wide/high16 v0, 0x4000000000000000L    # 2.0

    or-long/2addr p0, v0

    int-to-long v0, p2

    sget-wide v2, Lorg/jcodec/codecs/vpx/vp9/MVList;->LO_MASK:J

    :goto_0
    and-long/2addr v0, v2

    or-long/2addr p0, v0

    return-wide p0

    :cond_1
    sget-wide v0, Lorg/jcodec/codecs/vpx/vp9/MVList;->LO_MASK:J

    and-long/2addr v0, p0

    long-to-int v1, v0

    if-eq v1, p2, :cond_2

    sget-wide v0, Lorg/jcodec/codecs/vpx/vp9/MVList;->HI_MASK_NEG:J

    and-long/2addr p0, v0

    const-wide/high16 v0, -0x8000000000000000L

    or-long/2addr p0, v0

    int-to-long v0, p2

    const/16 p2, 0x1f

    shl-long/2addr v0, p2

    sget-wide v2, Lorg/jcodec/codecs/vpx/vp9/MVList;->HI_MASK:J

    goto :goto_0

    :cond_2
    return-wide p0
.end method

.method public static create(II)J
    .locals 4

    int-to-long v0, p1

    const/16 p1, 0x1f

    shl-long/2addr v0, p1

    const-wide/high16 v2, -0x8000000000000000L

    or-long/2addr v0, v2

    int-to-long p0, p0

    sget-wide v2, Lorg/jcodec/codecs/vpx/vp9/MVList;->LO_MASK:J

    and-long/2addr p0, v2

    or-long/2addr p0, v0

    return-wide p0
.end method

.method public static get(JI)I
    .locals 2

    if-nez p2, :cond_0

    sget-wide v0, Lorg/jcodec/codecs/vpx/vp9/MVList;->LO_MASK:J

    :goto_0
    and-long/2addr p0, v0

    long-to-int p1, p0

    return p1

    :cond_0
    const/16 p2, 0x1f

    shr-long/2addr p0, p2

    sget-wide v0, Lorg/jcodec/codecs/vpx/vp9/MVList;->LO_MASK:J

    goto :goto_0
.end method

.method public static set(JII)J
    .locals 6

    const/16 v0, 0x3e

    shr-long v1, p0, v0

    const-wide/16 v3, 0x3

    and-long/2addr v1, v3

    add-int/lit8 v3, p2, 0x1

    int-to-long v3, v3

    cmp-long v5, v3, v1

    if-lez v5, :cond_0

    move-wide v1, v3

    :cond_0
    if-nez p2, :cond_1

    shl-long v0, v1, v0

    sget-wide v2, Lorg/jcodec/codecs/vpx/vp9/MVList;->LO_MASK_NEG:J

    and-long/2addr p0, v2

    or-long/2addr p0, v0

    int-to-long p2, p3

    sget-wide v0, Lorg/jcodec/codecs/vpx/vp9/MVList;->LO_MASK:J

    :goto_0
    and-long/2addr p2, v0

    or-long/2addr p0, p2

    return-wide p0

    :cond_1
    shl-long v0, v1, v0

    sget-wide v2, Lorg/jcodec/codecs/vpx/vp9/MVList;->HI_MASK_NEG:J

    and-long/2addr p0, v2

    or-long/2addr p0, v0

    int-to-long p2, p3

    const/16 v0, 0x1f

    shl-long/2addr p2, v0

    sget-wide v0, Lorg/jcodec/codecs/vpx/vp9/MVList;->HI_MASK:J

    goto :goto_0
.end method

.method public static size(J)I
    .locals 2

    const/16 v0, 0x3e

    shr-long/2addr p0, v0

    const-wide/16 v0, 0x3

    and-long/2addr p0, v0

    long-to-int p1, p0

    return p1
.end method
