.class Lnet/sourceforge/jaad/aac/filterbank/MDCT;
.super Ljava/lang/Object;
.source "MDCT.java"

# interfaces
.implements Lnet/sourceforge/jaad/aac/filterbank/MDCTTables;


# instance fields
.field private final N:I

.field private final N2:I

.field private final N4:I

.field private final N8:I

.field private final buf:[[F

.field private final fft:Lnet/sourceforge/jaad/aac/filterbank/FFT;

.field private final sincos:[[F

.field private final tmp:[F


# direct methods
.method constructor <init>(I)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lnet/sourceforge/jaad/aac/filterbank/MDCT;->N:I

    shr-int/lit8 v0, p1, 0x1

    iput v0, p0, Lnet/sourceforge/jaad/aac/filterbank/MDCT;->N2:I

    shr-int/lit8 v0, p1, 0x2

    iput v0, p0, Lnet/sourceforge/jaad/aac/filterbank/MDCT;->N4:I

    shr-int/lit8 v1, p1, 0x3

    iput v1, p0, Lnet/sourceforge/jaad/aac/filterbank/MDCT;->N8:I

    const/16 v1, 0xf0

    if-eq p1, v1, :cond_2

    const/16 v1, 0x100

    if-eq p1, v1, :cond_1

    const/16 v1, 0x780

    if-eq p1, v1, :cond_0

    const/16 v1, 0x800

    if-ne p1, v1, :cond_3

    sget-object p1, Lnet/sourceforge/jaad/aac/filterbank/MDCT;->MDCT_TABLE_2048:[[F

    iput-object p1, p0, Lnet/sourceforge/jaad/aac/filterbank/MDCT;->sincos:[[F

    goto :goto_0

    :cond_0
    sget-object p1, Lnet/sourceforge/jaad/aac/filterbank/MDCT;->MDCT_TABLE_1920:[[F

    iput-object p1, p0, Lnet/sourceforge/jaad/aac/filterbank/MDCT;->sincos:[[F

    goto :goto_0

    :cond_1
    sget-object p1, Lnet/sourceforge/jaad/aac/filterbank/MDCT;->MDCT_TABLE_128:[[F

    iput-object p1, p0, Lnet/sourceforge/jaad/aac/filterbank/MDCT;->sincos:[[F

    :goto_0
    new-instance p1, Lnet/sourceforge/jaad/aac/filterbank/FFT;

    invoke-direct {p1, v0}, Lnet/sourceforge/jaad/aac/filterbank/FFT;-><init>(I)V

    iput-object p1, p0, Lnet/sourceforge/jaad/aac/filterbank/MDCT;->fft:Lnet/sourceforge/jaad/aac/filterbank/FFT;

    const/4 p1, 0x2

    new-array v1, p1, [I

    const/4 v2, 0x1

    aput p1, v1, v2

    const/4 v2, 0x0

    aput v0, v1, v2

    sget-object v0, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v0, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[F

    iput-object v0, p0, Lnet/sourceforge/jaad/aac/filterbank/MDCT;->buf:[[F

    new-array p1, p1, [F

    iput-object p1, p0, Lnet/sourceforge/jaad/aac/filterbank/MDCT;->tmp:[F

    return-void

    :cond_2
    sget-object v0, Lnet/sourceforge/jaad/aac/filterbank/MDCT;->MDCT_TABLE_240:[[F

    iput-object v0, p0, Lnet/sourceforge/jaad/aac/filterbank/MDCT;->sincos:[[F

    :cond_3
    new-instance v0, Lnet/sourceforge/jaad/aac/AACException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "unsupported MDCT length: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lnet/sourceforge/jaad/aac/AACException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method process([FI[FI)V
    .locals 13

    move-object v0, p0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    iget v3, v0, Lnet/sourceforge/jaad/aac/filterbank/MDCT;->N4:I

    const/4 v4, 0x1

    if-ge v2, v3, :cond_0

    iget-object v3, v0, Lnet/sourceforge/jaad/aac/filterbank/MDCT;->buf:[[F

    aget-object v3, v3, v2

    mul-int/lit8 v5, v2, 0x2

    add-int v6, p2, v5

    aget v7, p1, v6

    iget-object v8, v0, Lnet/sourceforge/jaad/aac/filterbank/MDCT;->sincos:[[F

    aget-object v8, v8, v2

    aget v9, v8, v1

    mul-float v7, v7, v9

    iget v10, v0, Lnet/sourceforge/jaad/aac/filterbank/MDCT;->N2:I

    add-int v11, p2, v10

    sub-int/2addr v11, v4

    sub-int/2addr v11, v5

    aget v11, p1, v11

    aget v12, v8, v4

    mul-float v11, v11, v12

    add-float/2addr v7, v11

    aput v7, v3, v4

    add-int v7, p2, v10

    sub-int/2addr v7, v4

    sub-int/2addr v7, v5

    aget v5, p1, v7

    mul-float v5, v5, v9

    aget v6, p1, v6

    aget v4, v8, v4

    mul-float v6, v6, v4

    sub-float/2addr v5, v6

    aput v5, v3, v1

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    iget-object v2, v0, Lnet/sourceforge/jaad/aac/filterbank/MDCT;->fft:Lnet/sourceforge/jaad/aac/filterbank/FFT;

    iget-object v3, v0, Lnet/sourceforge/jaad/aac/filterbank/MDCT;->buf:[[F

    invoke-virtual {v2, v3, v1}, Lnet/sourceforge/jaad/aac/filterbank/FFT;->process([[FZ)V

    const/4 v2, 0x0

    :goto_1
    iget v3, v0, Lnet/sourceforge/jaad/aac/filterbank/MDCT;->N4:I

    if-ge v2, v3, :cond_1

    iget-object v3, v0, Lnet/sourceforge/jaad/aac/filterbank/MDCT;->tmp:[F

    iget-object v5, v0, Lnet/sourceforge/jaad/aac/filterbank/MDCT;->buf:[[F

    aget-object v5, v5, v2

    aget v6, v5, v1

    aput v6, v3, v1

    aget v7, v5, v4

    aput v7, v3, v4

    iget-object v8, v0, Lnet/sourceforge/jaad/aac/filterbank/MDCT;->sincos:[[F

    aget-object v8, v8, v2

    aget v9, v8, v1

    mul-float v7, v7, v9

    aget v10, v8, v4

    mul-float v10, v10, v6

    add-float/2addr v7, v10

    aput v7, v5, v4

    mul-float v6, v6, v9

    aget v3, v3, v4

    aget v7, v8, v4

    mul-float v3, v3, v7

    sub-float/2addr v6, v3

    aput v6, v5, v1

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    :goto_2
    iget v3, v0, Lnet/sourceforge/jaad/aac/filterbank/MDCT;->N8:I

    if-ge v2, v3, :cond_2

    mul-int/lit8 v5, v2, 0x2

    add-int v6, p4, v5

    iget-object v7, v0, Lnet/sourceforge/jaad/aac/filterbank/MDCT;->buf:[[F

    add-int v8, v3, v2

    aget-object v8, v7, v8

    aget v8, v8, v4

    aput v8, p3, v6

    add-int/lit8 v6, p4, 0x2

    add-int/2addr v6, v5

    add-int/lit8 v8, v3, 0x1

    add-int/2addr v8, v2

    aget-object v8, v7, v8

    aget v8, v8, v4

    aput v8, p3, v6

    add-int/lit8 v6, p4, 0x1

    add-int/2addr v6, v5

    add-int/lit8 v8, v3, -0x1

    sub-int/2addr v8, v2

    aget-object v8, v7, v8

    aget v8, v8, v1

    neg-float v8, v8

    aput v8, p3, v6

    add-int/lit8 v6, p4, 0x3

    add-int/2addr v6, v5

    add-int/lit8 v8, v3, -0x2

    sub-int/2addr v8, v2

    aget-object v8, v7, v8

    aget v8, v8, v1

    neg-float v8, v8

    aput v8, p3, v6

    iget v6, v0, Lnet/sourceforge/jaad/aac/filterbank/MDCT;->N4:I

    add-int v8, p4, v6

    add-int/2addr v8, v5

    aget-object v9, v7, v2

    aget v10, v9, v1

    aput v10, p3, v8

    add-int v8, p4, v6

    add-int/lit8 v8, v8, 0x2

    add-int/2addr v8, v5

    add-int/lit8 v10, v2, 0x1

    aget-object v10, v7, v10

    aget v11, v10, v1

    aput v11, p3, v8

    add-int v8, p4, v6

    add-int/2addr v8, v4

    add-int/2addr v8, v5

    add-int/lit8 v11, v6, -0x1

    sub-int/2addr v11, v2

    aget-object v11, v7, v11

    aget v11, v11, v4

    neg-float v11, v11

    aput v11, p3, v8

    add-int v8, p4, v6

    add-int/lit8 v8, v8, 0x3

    add-int/2addr v8, v5

    add-int/lit8 v11, v6, -0x2

    sub-int/2addr v11, v2

    aget-object v11, v7, v11

    aget v11, v11, v4

    neg-float v11, v11

    aput v11, p3, v8

    iget v8, v0, Lnet/sourceforge/jaad/aac/filterbank/MDCT;->N2:I

    add-int v11, p4, v8

    add-int/2addr v11, v5

    add-int v12, v3, v2

    aget-object v12, v7, v12

    aget v12, v12, v1

    aput v12, p3, v11

    add-int v11, p4, v8

    add-int/lit8 v11, v11, 0x2

    add-int/2addr v11, v5

    add-int/lit8 v12, v3, 0x1

    add-int/2addr v12, v2

    aget-object v12, v7, v12

    aget v12, v12, v1

    aput v12, p3, v11

    add-int v11, p4, v8

    add-int/2addr v11, v4

    add-int/2addr v11, v5

    add-int/lit8 v12, v3, -0x1

    sub-int/2addr v12, v2

    aget-object v12, v7, v12

    aget v12, v12, v4

    neg-float v12, v12

    aput v12, p3, v11

    add-int v11, p4, v8

    add-int/lit8 v11, v11, 0x3

    add-int/2addr v11, v5

    add-int/lit8 v3, v3, -0x2

    sub-int/2addr v3, v2

    aget-object v3, v7, v3

    aget v3, v3, v4

    neg-float v3, v3

    aput v3, p3, v11

    add-int v3, p4, v8

    add-int/2addr v3, v6

    add-int/2addr v3, v5

    aget v9, v9, v4

    neg-float v9, v9

    aput v9, p3, v3

    add-int v3, p4, v8

    add-int/2addr v3, v6

    add-int/lit8 v3, v3, 0x2

    add-int/2addr v3, v5

    aget v9, v10, v4

    neg-float v9, v9

    aput v9, p3, v3

    add-int v3, p4, v8

    add-int/2addr v3, v6

    add-int/2addr v3, v4

    add-int/2addr v3, v5

    add-int/lit8 v9, v6, -0x1

    sub-int/2addr v9, v2

    aget-object v9, v7, v9

    aget v9, v9, v1

    aput v9, p3, v3

    add-int v3, p4, v8

    add-int/2addr v3, v6

    add-int/lit8 v3, v3, 0x3

    add-int/2addr v3, v5

    add-int/lit8 v6, v6, -0x2

    sub-int/2addr v6, v2

    aget-object v5, v7, v6

    aget v5, v5, v1

    aput v5, p3, v3

    add-int/lit8 v2, v2, 0x2

    goto/16 :goto_2

    :cond_2
    return-void
.end method

.method processForward([F[F)V
    .locals 16

    move-object/from16 v0, p0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    iget v3, v0, Lnet/sourceforge/jaad/aac/filterbank/MDCT;->N8:I

    const/4 v4, 0x1

    if-ge v2, v3, :cond_0

    shl-int/lit8 v5, v2, 0x1

    iget-object v6, v0, Lnet/sourceforge/jaad/aac/filterbank/MDCT;->tmp:[F

    iget v7, v0, Lnet/sourceforge/jaad/aac/filterbank/MDCT;->N:I

    iget v8, v0, Lnet/sourceforge/jaad/aac/filterbank/MDCT;->N4:I

    sub-int v9, v7, v8

    sub-int/2addr v9, v4

    sub-int/2addr v9, v5

    aget v9, p1, v9

    sub-int v10, v7, v8

    add-int/2addr v10, v5

    aget v10, p1, v10

    add-float/2addr v9, v10

    aput v9, v6, v1

    add-int v10, v8, v5

    aget v10, p1, v10

    sub-int/2addr v8, v4

    sub-int/2addr v8, v5

    aget v8, p1, v8

    sub-float/2addr v10, v8

    aput v10, v6, v4

    iget-object v8, v0, Lnet/sourceforge/jaad/aac/filterbank/MDCT;->buf:[[F

    aget-object v11, v8, v2

    iget-object v12, v0, Lnet/sourceforge/jaad/aac/filterbank/MDCT;->sincos:[[F

    aget-object v13, v12, v2

    aget v14, v13, v1

    mul-float v9, v9, v14

    aget v14, v13, v4

    mul-float v15, v10, v14

    add-float/2addr v9, v15

    aput v9, v11, v1

    aget v13, v13, v1

    mul-float v10, v10, v13

    aget v13, v6, v1

    mul-float v13, v13, v14

    sub-float/2addr v10, v13

    aput v10, v11, v4

    int-to-float v13, v7

    mul-float v9, v9, v13

    aput v9, v11, v1

    int-to-float v9, v7

    mul-float v10, v10, v9

    aput v10, v11, v4

    iget v9, v0, Lnet/sourceforge/jaad/aac/filterbank/MDCT;->N2:I

    add-int/lit8 v10, v9, -0x1

    sub-int/2addr v10, v5

    aget v10, p1, v10

    aget v11, p1, v5

    sub-float/2addr v10, v11

    aput v10, v6, v1

    add-int/2addr v9, v5

    aget v9, p1, v9

    add-int/lit8 v11, v7, -0x1

    sub-int/2addr v11, v5

    aget v5, p1, v11

    add-float/2addr v9, v5

    aput v9, v6, v4

    add-int v5, v2, v3

    aget-object v5, v8, v5

    add-int v11, v2, v3

    aget-object v11, v12, v11

    aget v11, v11, v1

    mul-float v10, v10, v11

    add-int v11, v2, v3

    aget-object v11, v12, v11

    aget v11, v11, v4

    mul-float v11, v11, v9

    add-float/2addr v10, v11

    aput v10, v5, v1

    add-int v5, v2, v3

    aget-object v5, v8, v5

    add-int v10, v2, v3

    aget-object v10, v12, v10

    aget v10, v10, v1

    mul-float v9, v9, v10

    aget v6, v6, v1

    add-int v10, v2, v3

    aget-object v10, v12, v10

    aget v10, v10, v4

    mul-float v6, v6, v10

    sub-float/2addr v9, v6

    aput v9, v5, v4

    add-int v5, v2, v3

    aget-object v5, v8, v5

    aget v6, v5, v1

    int-to-float v9, v7

    mul-float v6, v6, v9

    aput v6, v5, v1

    add-int/2addr v3, v2

    aget-object v3, v8, v3

    aget v5, v3, v4

    int-to-float v6, v7

    mul-float v5, v5, v6

    aput v5, v3, v4

    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    :cond_0
    iget-object v2, v0, Lnet/sourceforge/jaad/aac/filterbank/MDCT;->fft:Lnet/sourceforge/jaad/aac/filterbank/FFT;

    iget-object v3, v0, Lnet/sourceforge/jaad/aac/filterbank/MDCT;->buf:[[F

    invoke-virtual {v2, v3, v4}, Lnet/sourceforge/jaad/aac/filterbank/FFT;->process([[FZ)V

    const/4 v2, 0x0

    :goto_1
    iget v3, v0, Lnet/sourceforge/jaad/aac/filterbank/MDCT;->N4:I

    if-ge v2, v3, :cond_1

    shl-int/lit8 v3, v2, 0x1

    iget-object v5, v0, Lnet/sourceforge/jaad/aac/filterbank/MDCT;->tmp:[F

    iget-object v6, v0, Lnet/sourceforge/jaad/aac/filterbank/MDCT;->buf:[[F

    aget-object v6, v6, v2

    aget v7, v6, v1

    iget-object v8, v0, Lnet/sourceforge/jaad/aac/filterbank/MDCT;->sincos:[[F

    aget-object v8, v8, v2

    aget v9, v8, v1

    mul-float v7, v7, v9

    aget v9, v6, v4

    aget v10, v8, v4

    mul-float v11, v9, v10

    add-float/2addr v7, v11

    aput v7, v5, v1

    aget v8, v8, v1

    mul-float v9, v9, v8

    aget v6, v6, v1

    mul-float v6, v6, v10

    sub-float/2addr v9, v6

    aput v9, v5, v4

    neg-float v6, v7

    aput v6, p2, v3

    iget v6, v0, Lnet/sourceforge/jaad/aac/filterbank/MDCT;->N2:I

    add-int/lit8 v7, v6, -0x1

    sub-int/2addr v7, v3

    aget v8, v5, v4

    aput v8, p2, v7

    add-int/2addr v6, v3

    aget v7, v5, v4

    neg-float v7, v7

    aput v7, p2, v6

    iget v6, v0, Lnet/sourceforge/jaad/aac/filterbank/MDCT;->N:I

    sub-int/2addr v6, v4

    sub-int/2addr v6, v3

    aget v3, v5, v1

    aput v3, p2, v6

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    return-void
.end method
