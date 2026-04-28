.class Lnet/sourceforge/jaad/aac/gain/IPQF;
.super Ljava/lang/Object;
.source "IPQF.java"

# interfaces
.implements Lnet/sourceforge/jaad/aac/gain/GCConstants;
.implements Lnet/sourceforge/jaad/aac/gain/PQFTables;


# instance fields
.field private final buf:[F

.field private final tmp1:[[F

.field private final tmp2:[[F


# direct methods
.method constructor <init>()V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x4

    new-array v0, v0, [F

    iput-object v0, p0, Lnet/sourceforge/jaad/aac/gain/IPQF;->buf:[F

    const/4 v0, 0x2

    new-array v1, v0, [I

    fill-array-data v1, :array_0

    sget-object v2, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v2, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[F

    iput-object v1, p0, Lnet/sourceforge/jaad/aac/gain/IPQF;->tmp1:[[F

    new-array v0, v0, [I

    fill-array-data v0, :array_1

    sget-object v1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[F

    iput-object v0, p0, Lnet/sourceforge/jaad/aac/gain/IPQF;->tmp2:[[F

    return-void

    :array_0
    .array-data 4
        0x2
        0x18
    .end array-data

    :array_1
    .array-data 4
        0x2
        0x18
    .end array-data
.end method

.method private performSynthesis([F[FI)V
    .locals 10

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0x17

    const/4 v3, 0x2

    if-ge v1, v3, :cond_1

    const/4 v3, 0x0

    :goto_1
    if-ge v3, v2, :cond_0

    iget-object v4, p0, Lnet/sourceforge/jaad/aac/gain/IPQF;->tmp1:[[F

    aget-object v4, v4, v1

    add-int/lit8 v5, v3, 0x1

    aget v6, v4, v5

    aput v6, v4, v3

    iget-object v4, p0, Lnet/sourceforge/jaad/aac/gain/IPQF;->tmp2:[[F

    aget-object v4, v4, v1

    aget v6, v4, v5

    aput v6, v4, v3

    move v3, v5

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_2
    const/4 v4, 0x0

    if-ge v1, v3, :cond_4

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_3
    const/4 v7, 0x4

    if-ge v5, v7, :cond_2

    sget-object v7, Lnet/sourceforge/jaad/aac/gain/IPQF;->COEFS_Q0:[[F

    aget-object v7, v7, v1

    aget v7, v7, v5

    aget v8, p1, v5

    mul-float v7, v7, v8

    add-float/2addr v6, v7

    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    :cond_2
    iget-object v5, p0, Lnet/sourceforge/jaad/aac/gain/IPQF;->tmp1:[[F

    aget-object v5, v5, v1

    aput v6, v5, v2

    const/4 v5, 0x0

    :goto_4
    if-ge v5, v7, :cond_3

    sget-object v6, Lnet/sourceforge/jaad/aac/gain/IPQF;->COEFS_Q1:[[F

    aget-object v6, v6, v1

    aget v6, v6, v5

    aget v8, p1, v5

    mul-float v6, v6, v8

    add-float/2addr v4, v6

    add-int/lit8 v5, v5, 0x1

    goto :goto_4

    :cond_3
    iget-object v5, p0, Lnet/sourceforge/jaad/aac/gain/IPQF;->tmp2:[[F

    aget-object v5, v5, v1

    aput v4, v5, v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_4
    const/4 p1, 0x0

    :goto_5
    if-ge p1, v3, :cond_9

    const/4 v1, 0x0

    const/4 v5, 0x0

    :goto_6
    const/16 v6, 0xc

    if-ge v1, v6, :cond_5

    sget-object v6, Lnet/sourceforge/jaad/aac/gain/IPQF;->COEFS_T0:[[F

    aget-object v6, v6, p1

    aget v6, v6, v1

    iget-object v7, p0, Lnet/sourceforge/jaad/aac/gain/IPQF;->tmp1:[[F

    aget-object v7, v7, p1

    mul-int/lit8 v8, v1, 0x2

    rsub-int/lit8 v8, v8, 0x17

    aget v7, v7, v8

    mul-float v6, v6, v7

    add-float/2addr v5, v6

    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_5
    const/4 v1, 0x0

    :goto_7
    if-ge v1, v6, :cond_6

    sget-object v7, Lnet/sourceforge/jaad/aac/gain/IPQF;->COEFS_T1:[[F

    aget-object v7, v7, p1

    aget v7, v7, v1

    iget-object v8, p0, Lnet/sourceforge/jaad/aac/gain/IPQF;->tmp2:[[F

    aget-object v8, v8, p1

    mul-int/lit8 v9, v1, 0x2

    rsub-int/lit8 v9, v9, 0x16

    aget v8, v8, v9

    mul-float v7, v7, v8

    add-float/2addr v5, v7

    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    :cond_6
    add-int v1, p3, p1

    aput v5, p2, v1

    const/4 v1, 0x0

    const/4 v5, 0x0

    :goto_8
    if-ge v1, v6, :cond_7

    sget-object v7, Lnet/sourceforge/jaad/aac/gain/IPQF;->COEFS_T0:[[F

    rsub-int/lit8 v8, p1, 0x3

    aget-object v7, v7, v8

    aget v7, v7, v1

    iget-object v8, p0, Lnet/sourceforge/jaad/aac/gain/IPQF;->tmp1:[[F

    aget-object v8, v8, p1

    mul-int/lit8 v9, v1, 0x2

    rsub-int/lit8 v9, v9, 0x17

    aget v8, v8, v9

    mul-float v7, v7, v8

    add-float/2addr v5, v7

    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    :cond_7
    const/4 v1, 0x0

    :goto_9
    if-ge v1, v6, :cond_8

    sget-object v7, Lnet/sourceforge/jaad/aac/gain/IPQF;->COEFS_T1:[[F

    rsub-int/lit8 v8, p1, 0x3

    aget-object v7, v7, v8

    aget v7, v7, v1

    iget-object v8, p0, Lnet/sourceforge/jaad/aac/gain/IPQF;->tmp2:[[F

    aget-object v8, v8, p1

    mul-int/lit8 v9, v1, 0x2

    rsub-int/lit8 v9, v9, 0x16

    aget v8, v8, v9

    mul-float v7, v7, v8

    sub-float/2addr v5, v7

    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    :cond_8
    add-int/lit8 v1, p3, 0x4

    add-int/lit8 v1, v1, -0x1

    sub-int/2addr v1, p1

    aput v5, p2, v1

    add-int/lit8 p1, p1, 0x1

    goto :goto_5

    :cond_9
    return-void
.end method


# virtual methods
.method process([[FII[F)V
    .locals 5

    const/4 p3, 0x0

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p2, :cond_0

    const/4 v1, 0x0

    aput v1, p4, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_1
    const/4 v1, 0x4

    div-int/lit8 v2, p2, 0x4

    if-ge v0, v2, :cond_2

    const/4 v2, 0x0

    :goto_2
    if-ge v2, v1, :cond_1

    iget-object v3, p0, Lnet/sourceforge/jaad/aac/gain/IPQF;->buf:[F

    aget-object v4, p1, v2

    aget v4, v4, v0

    aput v4, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_1
    iget-object v1, p0, Lnet/sourceforge/jaad/aac/gain/IPQF;->buf:[F

    mul-int/lit8 v2, v0, 0x4

    invoke-direct {p0, v1, p4, v2}, Lnet/sourceforge/jaad/aac/gain/IPQF;->performSynthesis([F[FI)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_2
    return-void
.end method
