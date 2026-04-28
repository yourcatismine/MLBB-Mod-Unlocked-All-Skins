.class public Lnet/sourceforge/jaad/aac/filterbank/FilterBank;
.super Ljava/lang/Object;
.source "FilterBank.java"

# interfaces
.implements Lnet/sourceforge/jaad/aac/syntax/SyntaxConstants;
.implements Lnet/sourceforge/jaad/aac/filterbank/SineWindows;
.implements Lnet/sourceforge/jaad/aac/filterbank/KBDWindows;


# instance fields
.field private final LONG_WINDOWS:[[F

.field private final SHORT_WINDOWS:[[F

.field private final buf:[F

.field private final length:I

.field private final mdctLong:Lnet/sourceforge/jaad/aac/filterbank/MDCT;

.field private final mdctShort:Lnet/sourceforge/jaad/aac/filterbank/MDCT;

.field private final mid:I

.field private final overlaps:[[F

.field private final shortLen:I

.field private final trans:I


# direct methods
.method public constructor <init>(ZI)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x2

    if-eqz p1, :cond_0

    const/16 p1, 0x3c0

    iput p1, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->length:I

    const/16 p1, 0x78

    iput p1, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->shortLen:I

    new-array p1, v2, [[F

    sget-object v3, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->SINE_960:[F

    aput-object v3, p1, v1

    sget-object v3, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->KBD_960:[F

    aput-object v3, p1, v0

    iput-object p1, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->LONG_WINDOWS:[[F

    new-array p1, v2, [[F

    sget-object v3, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->SINE_120:[F

    aput-object v3, p1, v1

    sget-object v3, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->KBD_120:[F

    aput-object v3, p1, v0

    iput-object p1, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->SHORT_WINDOWS:[[F

    goto :goto_0

    :cond_0
    const/16 p1, 0x400

    iput p1, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->length:I

    const/16 p1, 0x80

    iput p1, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->shortLen:I

    new-array p1, v2, [[F

    sget-object v3, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->SINE_1024:[F

    aput-object v3, p1, v1

    sget-object v3, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->KBD_1024:[F

    aput-object v3, p1, v0

    iput-object p1, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->LONG_WINDOWS:[[F

    new-array p1, v2, [[F

    sget-object v3, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->SINE_128:[F

    aput-object v3, p1, v1

    sget-object v3, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->KBD_128:[F

    aput-object v3, p1, v0

    iput-object p1, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->SHORT_WINDOWS:[[F

    :goto_0
    iget p1, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->length:I

    iget v3, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->shortLen:I

    sub-int/2addr p1, v3

    div-int/2addr p1, v2

    iput p1, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->mid:I

    div-int/lit8 p1, v3, 0x2

    iput p1, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->trans:I

    new-instance p1, Lnet/sourceforge/jaad/aac/filterbank/MDCT;

    mul-int/lit8 v3, v3, 0x2

    invoke-direct {p1, v3}, Lnet/sourceforge/jaad/aac/filterbank/MDCT;-><init>(I)V

    iput-object p1, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->mdctShort:Lnet/sourceforge/jaad/aac/filterbank/MDCT;

    new-instance p1, Lnet/sourceforge/jaad/aac/filterbank/MDCT;

    iget v3, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->length:I

    mul-int/lit8 v3, v3, 0x2

    invoke-direct {p1, v3}, Lnet/sourceforge/jaad/aac/filterbank/MDCT;-><init>(I)V

    iput-object p1, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->mdctLong:Lnet/sourceforge/jaad/aac/filterbank/MDCT;

    iget p1, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->length:I

    new-array v3, v2, [I

    aput p1, v3, v0

    aput p2, v3, v1

    sget-object p1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {p1, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [[F

    iput-object p1, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->overlaps:[[F

    iget p1, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->length:I

    mul-int/lit8 p1, p1, 0x2

    new-array p1, p1, [F

    iput-object p1, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->buf:[F

    return-void
.end method


# virtual methods
.method public getOverlap(I)[F
    .locals 1

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->overlaps:[[F

    aget-object p1, v0, p1

    return-object p1
.end method

.method public process(Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;II[F[FI)V
    .locals 9

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->overlaps:[[F

    aget-object p6, v0, p6

    sget-object v0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank$1;->$SwitchMap$net$sourceforge$jaad$aac$syntax$ICSInfo$WindowSequence:[I

    invoke-virtual {p1}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eq p1, v1, :cond_f

    const/4 v2, 0x0

    const/4 v3, 0x2

    if-eq p1, v3, :cond_b

    const/4 v1, 0x3

    if-eq p1, v1, :cond_4

    const/4 v1, 0x4

    if-eq p1, v1, :cond_0

    goto/16 :goto_f

    :cond_0
    iget-object p1, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->mdctLong:Lnet/sourceforge/jaad/aac/filterbank/MDCT;

    iget-object v1, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->buf:[F

    invoke-virtual {p1, p4, v0, v1, v0}, Lnet/sourceforge/jaad/aac/filterbank/MDCT;->process([FI[FI)V

    const/4 p1, 0x0

    :goto_0
    iget p4, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->mid:I

    if-ge p1, p4, :cond_1

    aget p4, p6, p1

    aput p4, p5, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_1
    iget p4, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->shortLen:I

    if-ge p1, p4, :cond_2

    iget p4, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->mid:I

    add-int v1, p4, p1

    add-int v2, p4, p1

    aget v2, p6, v2

    iget-object v3, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->buf:[F

    add-int/2addr p4, p1

    aget p4, v3, p4

    iget-object v3, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->SHORT_WINDOWS:[[F

    aget-object v3, v3, p3

    aget v3, v3, p1

    mul-float p4, p4, v3

    add-float/2addr v2, p4

    aput v2, p5, v1

    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    :cond_2
    const/4 p1, 0x0

    :goto_2
    iget p3, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->mid:I

    if-ge p1, p3, :cond_3

    iget p4, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->shortLen:I

    add-int v1, p3, p4

    add-int/2addr v1, p1

    add-int v2, p3, p4

    add-int/2addr v2, p1

    aget v2, p6, v2

    iget-object v3, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->buf:[F

    add-int/2addr p3, p4

    add-int/2addr p3, p1

    aget p3, v3, p3

    add-float/2addr v2, p3

    aput v2, p5, v1

    add-int/lit8 p1, p1, 0x1

    goto :goto_2

    :cond_3
    :goto_3
    iget p1, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->length:I

    if-ge v0, p1, :cond_11

    iget-object p3, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->buf:[F

    add-int p4, p1, v0

    aget p3, p3, p4

    iget-object p4, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->LONG_WINDOWS:[[F

    aget-object p4, p4, p2

    add-int/lit8 p1, p1, -0x1

    sub-int/2addr p1, v0

    aget p1, p4, p1

    mul-float p3, p3, p1

    aput p3, p6, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    :cond_4
    const/4 p1, 0x0

    :goto_4
    const/16 v1, 0x8

    if-ge p1, v1, :cond_5

    iget-object v1, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->mdctShort:Lnet/sourceforge/jaad/aac/filterbank/MDCT;

    iget v3, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->shortLen:I

    mul-int v4, p1, v3

    iget-object v5, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->buf:[F

    mul-int/lit8 v6, p1, 0x2

    mul-int v6, v6, v3

    invoke-virtual {v1, p4, v4, v5, v6}, Lnet/sourceforge/jaad/aac/filterbank/MDCT;->process([FI[FI)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_4

    :cond_5
    const/4 p1, 0x0

    :goto_5
    iget p4, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->mid:I

    if-ge p1, p4, :cond_6

    aget p4, p6, p1

    aput p4, p5, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_5

    :cond_6
    const/4 p1, 0x0

    :goto_6
    iget p4, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->shortLen:I

    if-ge p1, p4, :cond_8

    iget v1, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->mid:I

    add-int v3, v1, p1

    add-int v4, v1, p1

    aget v4, p6, v4

    iget-object v5, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->buf:[F

    aget v6, v5, p1

    iget-object v7, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->SHORT_WINDOWS:[[F

    aget-object v8, v7, p3

    aget v8, v8, p1

    mul-float v6, v6, v8

    add-float/2addr v4, v6

    aput v4, p5, v3

    mul-int/lit8 v3, p4, 0x1

    add-int/2addr v3, v1

    add-int/2addr v3, p1

    mul-int/lit8 v4, p4, 0x1

    add-int/2addr v4, v1

    add-int/2addr v4, p1

    aget v4, p6, v4

    mul-int/lit8 v6, p4, 0x1

    add-int/2addr v6, p1

    aget v6, v5, v6

    aget-object v7, v7, p2

    add-int/lit8 v8, p4, -0x1

    sub-int/2addr v8, p1

    aget v8, v7, v8

    mul-float v6, v6, v8

    add-float/2addr v4, v6

    mul-int/lit8 v6, p4, 0x2

    add-int/2addr v6, p1

    aget v6, v5, v6

    aget v8, v7, p1

    mul-float v6, v6, v8

    add-float/2addr v4, v6

    aput v4, p5, v3

    mul-int/lit8 v3, p4, 0x2

    add-int/2addr v3, v1

    add-int/2addr v3, p1

    mul-int/lit8 v4, p4, 0x2

    add-int/2addr v4, v1

    add-int/2addr v4, p1

    aget v4, p6, v4

    mul-int/lit8 v6, p4, 0x3

    add-int/2addr v6, p1

    aget v6, v5, v6

    add-int/lit8 v8, p4, -0x1

    sub-int/2addr v8, p1

    aget v8, v7, v8

    mul-float v6, v6, v8

    add-float/2addr v4, v6

    mul-int/lit8 v6, p4, 0x4

    add-int/2addr v6, p1

    aget v6, v5, v6

    aget v8, v7, p1

    mul-float v6, v6, v8

    add-float/2addr v4, v6

    aput v4, p5, v3

    mul-int/lit8 v3, p4, 0x3

    add-int/2addr v3, v1

    add-int/2addr v3, p1

    mul-int/lit8 v4, p4, 0x3

    add-int/2addr v4, v1

    add-int/2addr v4, p1

    aget v4, p6, v4

    mul-int/lit8 v6, p4, 0x5

    add-int/2addr v6, p1

    aget v6, v5, v6

    add-int/lit8 v8, p4, -0x1

    sub-int/2addr v8, p1

    aget v8, v7, v8

    mul-float v6, v6, v8

    add-float/2addr v4, v6

    mul-int/lit8 v6, p4, 0x6

    add-int/2addr v6, p1

    aget v6, v5, v6

    aget v8, v7, p1

    mul-float v6, v6, v8

    add-float/2addr v4, v6

    aput v4, p5, v3

    iget v3, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->trans:I

    if-ge p1, v3, :cond_7

    mul-int/lit8 v3, p4, 0x4

    add-int/2addr v3, v1

    add-int/2addr v3, p1

    mul-int/lit8 v4, p4, 0x4

    add-int/2addr v1, v4

    add-int/2addr v1, p1

    aget v1, p6, v1

    mul-int/lit8 v4, p4, 0x7

    add-int/2addr v4, p1

    aget v4, v5, v4

    add-int/lit8 v6, p4, -0x1

    sub-int/2addr v6, p1

    aget v6, v7, v6

    mul-float v4, v4, v6

    add-float/2addr v1, v4

    mul-int/lit8 p4, p4, 0x8

    add-int/2addr p4, p1

    aget p4, v5, p4

    aget v4, v7, p1

    mul-float p4, p4, v4

    add-float/2addr v1, p4

    aput v1, p5, v3

    :cond_7
    add-int/lit8 p1, p1, 0x1

    goto/16 :goto_6

    :cond_8
    const/4 p1, 0x0

    :goto_7
    iget p3, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->shortLen:I

    if-ge p1, p3, :cond_a

    iget p4, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->trans:I

    if-lt p1, p4, :cond_9

    iget p4, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->mid:I

    mul-int/lit8 p5, p3, 0x4

    add-int/2addr p4, p5

    add-int/2addr p4, p1

    iget p5, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->length:I

    sub-int/2addr p4, p5

    iget-object p5, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->buf:[F

    mul-int/lit8 v1, p3, 0x7

    add-int/2addr v1, p1

    aget v1, p5, v1

    iget-object v3, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->SHORT_WINDOWS:[[F

    aget-object v3, v3, p2

    add-int/lit8 v4, p3, -0x1

    sub-int/2addr v4, p1

    aget v4, v3, v4

    mul-float v1, v1, v4

    mul-int/lit8 v4, p3, 0x8

    add-int/2addr v4, p1

    aget p5, p5, v4

    aget v3, v3, p1

    mul-float p5, p5, v3

    add-float/2addr v1, p5

    aput v1, p6, p4

    :cond_9
    iget p4, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->mid:I

    mul-int/lit8 p5, p3, 0x5

    add-int/2addr p5, p4

    add-int/2addr p5, p1

    iget v1, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->length:I

    sub-int/2addr p5, v1

    iget-object v3, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->buf:[F

    mul-int/lit8 v4, p3, 0x9

    add-int/2addr v4, p1

    aget v4, v3, v4

    iget-object v5, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->SHORT_WINDOWS:[[F

    aget-object v5, v5, p2

    add-int/lit8 v6, p3, -0x1

    sub-int/2addr v6, p1

    aget v6, v5, v6

    mul-float v4, v4, v6

    mul-int/lit8 v6, p3, 0xa

    add-int/2addr v6, p1

    aget v6, v3, v6

    aget v7, v5, p1

    mul-float v6, v6, v7

    add-float/2addr v4, v6

    aput v4, p6, p5

    mul-int/lit8 p5, p3, 0x6

    add-int/2addr p5, p4

    add-int/2addr p5, p1

    sub-int/2addr p5, v1

    mul-int/lit8 v4, p3, 0xb

    add-int/2addr v4, p1

    aget v4, v3, v4

    add-int/lit8 v6, p3, -0x1

    sub-int/2addr v6, p1

    aget v6, v5, v6

    mul-float v4, v4, v6

    mul-int/lit8 v6, p3, 0xc

    add-int/2addr v6, p1

    aget v6, v3, v6

    aget v7, v5, p1

    mul-float v6, v6, v7

    add-float/2addr v4, v6

    aput v4, p6, p5

    mul-int/lit8 p5, p3, 0x7

    add-int/2addr p5, p4

    add-int/2addr p5, p1

    sub-int/2addr p5, v1

    mul-int/lit8 v4, p3, 0xd

    add-int/2addr v4, p1

    aget v4, v3, v4

    add-int/lit8 v6, p3, -0x1

    sub-int/2addr v6, p1

    aget v6, v5, v6

    mul-float v4, v4, v6

    mul-int/lit8 v6, p3, 0xe

    add-int/2addr v6, p1

    aget v6, v3, v6

    aget v7, v5, p1

    mul-float v6, v6, v7

    add-float/2addr v4, v6

    aput v4, p6, p5

    mul-int/lit8 p5, p3, 0x8

    add-int/2addr p4, p5

    add-int/2addr p4, p1

    sub-int/2addr p4, v1

    mul-int/lit8 p5, p3, 0xf

    add-int/2addr p5, p1

    aget p5, v3, p5

    add-int/lit8 p3, p3, -0x1

    sub-int/2addr p3, p1

    aget p3, v5, p3

    mul-float p5, p5, p3

    aput p5, p6, p4

    add-int/lit8 p1, p1, 0x1

    goto/16 :goto_7

    :cond_a
    :goto_8
    iget p1, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->mid:I

    if-ge v0, p1, :cond_11

    iget p2, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->shortLen:I

    add-int/2addr p1, p2

    add-int/2addr p1, v0

    aput v2, p6, p1

    add-int/lit8 v0, v0, 0x1

    goto :goto_8

    :cond_b
    iget-object p1, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->mdctLong:Lnet/sourceforge/jaad/aac/filterbank/MDCT;

    iget-object v3, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->buf:[F

    invoke-virtual {p1, p4, v0, v3, v0}, Lnet/sourceforge/jaad/aac/filterbank/MDCT;->process([FI[FI)V

    const/4 p1, 0x0

    :goto_9
    iget p4, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->length:I

    if-ge p1, p4, :cond_c

    aget p4, p6, p1

    iget-object v3, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->buf:[F

    aget v3, v3, p1

    iget-object v4, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->LONG_WINDOWS:[[F

    aget-object v4, v4, p3

    aget v4, v4, p1

    mul-float v3, v3, v4

    add-float/2addr p4, v3

    aput p4, p5, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_9

    :cond_c
    const/4 p1, 0x0

    :goto_a
    iget p3, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->mid:I

    if-ge p1, p3, :cond_d

    iget-object p3, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->buf:[F

    iget p4, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->length:I

    add-int/2addr p4, p1

    aget p3, p3, p4

    aput p3, p6, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_a

    :cond_d
    const/4 p1, 0x0

    :goto_b
    iget p3, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->shortLen:I

    if-ge p1, p3, :cond_e

    iget p4, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->mid:I

    add-int p5, p4, p1

    iget-object v3, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->buf:[F

    iget v4, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->length:I

    add-int/2addr v4, p4

    add-int/2addr v4, p1

    aget p4, v3, v4

    iget-object v3, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->SHORT_WINDOWS:[[F

    aget-object v3, v3, p2

    sub-int/2addr p3, p1

    sub-int/2addr p3, v1

    aget p3, v3, p3

    mul-float p4, p4, p3

    aput p4, p6, p5

    add-int/lit8 p1, p1, 0x1

    goto :goto_b

    :cond_e
    :goto_c
    iget p1, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->mid:I

    if-ge v0, p1, :cond_11

    iget p2, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->shortLen:I

    add-int/2addr p1, p2

    add-int/2addr p1, v0

    aput v2, p6, p1

    add-int/lit8 v0, v0, 0x1

    goto :goto_c

    :cond_f
    iget-object p1, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->mdctLong:Lnet/sourceforge/jaad/aac/filterbank/MDCT;

    iget-object v1, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->buf:[F

    invoke-virtual {p1, p4, v0, v1, v0}, Lnet/sourceforge/jaad/aac/filterbank/MDCT;->process([FI[FI)V

    const/4 p1, 0x0

    :goto_d
    iget p4, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->length:I

    if-ge p1, p4, :cond_10

    aget p4, p6, p1

    iget-object v1, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->buf:[F

    aget v1, v1, p1

    iget-object v2, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->LONG_WINDOWS:[[F

    aget-object v2, v2, p3

    aget v2, v2, p1

    mul-float v1, v1, v2

    add-float/2addr p4, v1

    aput p4, p5, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_d

    :cond_10
    :goto_e
    iget p1, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->length:I

    if-ge v0, p1, :cond_11

    iget-object p3, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->buf:[F

    add-int p4, p1, v0

    aget p3, p3, p4

    iget-object p4, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->LONG_WINDOWS:[[F

    aget-object p4, p4, p2

    add-int/lit8 p1, p1, -0x1

    sub-int/2addr p1, v0

    aget p1, p4, p1

    mul-float p3, p3, p1

    aput p3, p6, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_e

    :cond_11
    :goto_f
    return-void
.end method

.method public processLTP(Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;II[F[F)V
    .locals 6

    sget-object v0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank$1;->$SwitchMap$net$sourceforge$jaad$aac$syntax$ICSInfo$WindowSequence:[I

    invoke-virtual {p1}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_8

    const/4 v0, 0x2

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eq p1, v0, :cond_4

    const/4 v0, 0x4

    if-eq p1, v0, :cond_0

    goto/16 :goto_9

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iget v0, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->mid:I

    if-ge p1, v0, :cond_1

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->buf:[F

    aput v1, v0, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_1
    iget v0, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->shortLen:I

    if-ge p1, v0, :cond_2

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->buf:[F

    iget v1, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->mid:I

    add-int v3, p1, v1

    add-int/2addr v1, p1

    aget v1, p4, v1

    iget-object v4, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->SHORT_WINDOWS:[[F

    aget-object v4, v4, p3

    aget v4, v4, p1

    mul-float v1, v1, v4

    aput v1, v0, v3

    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    :cond_2
    const/4 p1, 0x0

    :goto_2
    iget p3, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->mid:I

    if-ge p1, p3, :cond_3

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->buf:[F

    add-int v1, p1, p3

    iget v3, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->shortLen:I

    add-int/2addr v1, v3

    add-int/2addr p3, p1

    add-int/2addr p3, v3

    aget p3, p4, p3

    aput p3, v0, v1

    add-int/lit8 p1, p1, 0x1

    goto :goto_2

    :cond_3
    :goto_3
    iget p1, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->length:I

    if-ge v2, p1, :cond_9

    iget-object p3, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->buf:[F

    add-int v0, v2, p1

    add-int v1, v2, p1

    aget v1, p4, v1

    iget-object v3, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->LONG_WINDOWS:[[F

    aget-object v3, v3, p2

    add-int/lit8 p1, p1, -0x1

    sub-int/2addr p1, v2

    aget p1, v3, p1

    mul-float v1, v1, p1

    aput v1, p3, v0

    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_4
    const/4 p1, 0x0

    :goto_4
    iget v0, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->length:I

    if-ge p1, v0, :cond_5

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->buf:[F

    aget v3, p4, p1

    iget-object v4, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->LONG_WINDOWS:[[F

    aget-object v4, v4, p3

    aget v4, v4, p1

    mul-float v3, v3, v4

    aput v3, v0, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_4

    :cond_5
    const/4 p1, 0x0

    :goto_5
    iget p3, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->mid:I

    if-ge p1, p3, :cond_6

    iget-object p3, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->buf:[F

    iget v0, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->length:I

    add-int v3, p1, v0

    add-int/2addr v0, p1

    aget v0, p4, v0

    aput v0, p3, v3

    add-int/lit8 p1, p1, 0x1

    goto :goto_5

    :cond_6
    const/4 p1, 0x0

    :goto_6
    iget p3, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->shortLen:I

    if-ge p1, p3, :cond_7

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->buf:[F

    iget v3, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->length:I

    add-int v4, p1, v3

    iget v5, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->mid:I

    add-int/2addr v4, v5

    add-int/2addr v3, p1

    add-int/2addr v3, v5

    aget v3, p4, v3

    iget-object v5, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->SHORT_WINDOWS:[[F

    aget-object v5, v5, p2

    add-int/lit8 p3, p3, -0x1

    sub-int/2addr p3, p1

    aget p3, v5, p3

    mul-float v3, v3, p3

    aput v3, v0, v4

    add-int/lit8 p1, p1, 0x1

    goto :goto_6

    :cond_7
    :goto_7
    iget p1, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->mid:I

    if-ge v2, p1, :cond_9

    iget-object p2, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->buf:[F

    iget p3, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->length:I

    add-int/2addr p3, v2

    add-int/2addr p3, p1

    iget p1, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->shortLen:I

    add-int/2addr p3, p1

    aput v1, p2, p3

    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    :cond_8
    iget p1, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->length:I

    sub-int/2addr p1, v0

    :goto_8
    if-ltz p1, :cond_9

    iget-object v1, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->buf:[F

    aget v2, p4, p1

    iget-object v3, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->LONG_WINDOWS:[[F

    aget-object v4, v3, p3

    aget v4, v4, p1

    mul-float v2, v2, v4

    aput v2, v1, p1

    iget v2, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->length:I

    add-int v4, p1, v2

    add-int v5, p1, v2

    aget v5, p4, v5

    aget-object v3, v3, p2

    sub-int/2addr v2, v0

    sub-int/2addr v2, p1

    aget v2, v3, v2

    mul-float v5, v5, v2

    aput v5, v1, v4

    add-int/lit8 p1, p1, -0x1

    goto :goto_8

    :cond_9
    :goto_9
    iget-object p1, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->mdctLong:Lnet/sourceforge/jaad/aac/filterbank/MDCT;

    iget-object p2, p0, Lnet/sourceforge/jaad/aac/filterbank/FilterBank;->buf:[F

    invoke-virtual {p1, p2, p5}, Lnet/sourceforge/jaad/aac/filterbank/MDCT;->processForward([F[F)V

    return-void
.end method
