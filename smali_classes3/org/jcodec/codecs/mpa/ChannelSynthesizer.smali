.class Lorg/jcodec/codecs/mpa/ChannelSynthesizer;
.super Ljava/lang/Object;
.source "ChannelSynthesizer.java"


# instance fields
.field private current:I

.field private pos:I

.field private scalefactor:F

.field private v:[[F


# direct methods
.method public constructor <init>(IF)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x2

    new-array p1, p1, [I

    fill-array-data p1, :array_0

    sget-object v0, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v0, p1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [[F

    iput-object p1, p0, Lorg/jcodec/codecs/mpa/ChannelSynthesizer;->v:[[F

    iput p2, p0, Lorg/jcodec/codecs/mpa/ChannelSynthesizer;->scalefactor:F

    const/16 p1, 0xf

    iput p1, p0, Lorg/jcodec/codecs/mpa/ChannelSynthesizer;->pos:I

    return-void

    :array_0
    .array-data 4
        0x2
        0x200
    .end array-data
.end method

.method private distributeSamples(I[F[F[F)V
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0x10

    if-ge v1, v2, :cond_0

    shl-int/lit8 v2, v1, 0x4

    add-int/2addr v2, p1

    aget v3, p4, v1

    aput v3, p2, v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    :goto_1
    const/16 v2, 0x11

    if-ge v1, v2, :cond_1

    shl-int/lit8 v2, v1, 0x4

    add-int/2addr v2, p1

    add-int/lit8 v3, v1, 0xf

    aget v3, p4, v3

    aput v3, p3, v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_1
    add-int/lit16 v1, p1, 0x100

    const/4 v2, 0x0

    aput v2, p2, v1

    add-int/lit8 v1, p1, 0x0

    aget v2, p4, v0

    neg-float v2, v2

    aput v2, p3, v1

    const/4 v1, 0x0

    :goto_2
    const/16 v2, 0xf

    if-ge v1, v2, :cond_2

    shl-int/lit8 v2, v1, 0x4

    add-int/lit16 v2, v2, 0x110

    add-int/2addr v2, p1

    rsub-int/lit8 v3, v1, 0xf

    aget v3, p4, v3

    neg-float v3, v3

    aput v3, p2, v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_2
    :goto_3
    if-ge v0, v2, :cond_3

    shl-int/lit8 p2, v0, 0x4

    add-int/lit16 p2, p2, 0x110

    add-int/2addr p2, p1

    rsub-int/lit8 v1, v0, 0x1e

    aget v1, p4, v1

    aput v1, p3, p2

    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    :cond_3
    return-void
.end method


# virtual methods
.method public synthesize([F[SI)V
    .locals 4

    iget v0, p0, Lorg/jcodec/codecs/mpa/ChannelSynthesizer;->pos:I

    invoke-static {v0, p1}, Lorg/jcodec/codecs/mpa/MpaPqmf;->computeButterfly(I[F)V

    iget v0, p0, Lorg/jcodec/codecs/mpa/ChannelSynthesizer;->current:I

    xor-int/lit8 v1, v0, -0x1

    and-int/lit8 v1, v1, 0x1

    iget v2, p0, Lorg/jcodec/codecs/mpa/ChannelSynthesizer;->pos:I

    iget-object v3, p0, Lorg/jcodec/codecs/mpa/ChannelSynthesizer;->v:[[F

    aget-object v0, v3, v0

    aget-object v3, v3, v1

    invoke-direct {p0, v2, v0, v3, p1}, Lorg/jcodec/codecs/mpa/ChannelSynthesizer;->distributeSamples(I[F[F[F)V

    iget p1, p0, Lorg/jcodec/codecs/mpa/ChannelSynthesizer;->pos:I

    iget-object v0, p0, Lorg/jcodec/codecs/mpa/ChannelSynthesizer;->v:[[F

    iget v2, p0, Lorg/jcodec/codecs/mpa/ChannelSynthesizer;->current:I

    aget-object v0, v0, v2

    iget v2, p0, Lorg/jcodec/codecs/mpa/ChannelSynthesizer;->scalefactor:F

    invoke-static {p1, v0, p2, p3, v2}, Lorg/jcodec/codecs/mpa/MpaPqmf;->computeFilter(I[F[SIF)V

    iget p1, p0, Lorg/jcodec/codecs/mpa/ChannelSynthesizer;->pos:I

    add-int/lit8 p1, p1, 0x1

    and-int/lit8 p1, p1, 0xf

    iput p1, p0, Lorg/jcodec/codecs/mpa/ChannelSynthesizer;->pos:I

    iput v1, p0, Lorg/jcodec/codecs/mpa/ChannelSynthesizer;->current:I

    return-void
.end method
