.class Lnet/sourceforge/jaad/aac/filterbank/FFT;
.super Ljava/lang/Object;
.source "FFT.java"

# interfaces
.implements Lnet/sourceforge/jaad/aac/filterbank/FFTTables;


# instance fields
.field private a:[F

.field private b:[F

.field private c:[F

.field private d:[F

.field private e1:[F

.field private e2:[F

.field private final length:I

.field private final rev:[[F

.field private final roots:[[F


# direct methods
.method constructor <init>(I)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lnet/sourceforge/jaad/aac/filterbank/FFT;->length:I

    const/16 v0, 0x3c

    if-eq p1, v0, :cond_3

    const/16 v0, 0x40

    if-eq p1, v0, :cond_2

    const/16 v0, 0x1e0

    if-eq p1, v0, :cond_1

    const/16 v0, 0x200

    if-ne p1, v0, :cond_0

    sget-object v0, Lnet/sourceforge/jaad/aac/filterbank/FFT;->FFT_TABLE_512:[[F

    iput-object v0, p0, Lnet/sourceforge/jaad/aac/filterbank/FFT;->roots:[[F

    goto :goto_0

    :cond_0
    new-instance v0, Lnet/sourceforge/jaad/aac/AACException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "unexpected FFT length: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lnet/sourceforge/jaad/aac/AACException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    sget-object v0, Lnet/sourceforge/jaad/aac/filterbank/FFT;->FFT_TABLE_480:[[F

    iput-object v0, p0, Lnet/sourceforge/jaad/aac/filterbank/FFT;->roots:[[F

    goto :goto_0

    :cond_2
    sget-object v0, Lnet/sourceforge/jaad/aac/filterbank/FFT;->FFT_TABLE_64:[[F

    iput-object v0, p0, Lnet/sourceforge/jaad/aac/filterbank/FFT;->roots:[[F

    goto :goto_0

    :cond_3
    sget-object v0, Lnet/sourceforge/jaad/aac/filterbank/FFT;->FFT_TABLE_60:[[F

    iput-object v0, p0, Lnet/sourceforge/jaad/aac/filterbank/FFT;->roots:[[F

    :goto_0
    const/4 v0, 0x2

    new-array v1, v0, [I

    const/4 v2, 0x1

    aput v0, v1, v2

    const/4 v2, 0x0

    aput p1, v1, v2

    sget-object p1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {p1, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [[F

    iput-object p1, p0, Lnet/sourceforge/jaad/aac/filterbank/FFT;->rev:[[F

    new-array p1, v0, [F

    iput-object p1, p0, Lnet/sourceforge/jaad/aac/filterbank/FFT;->a:[F

    new-array p1, v0, [F

    iput-object p1, p0, Lnet/sourceforge/jaad/aac/filterbank/FFT;->b:[F

    new-array p1, v0, [F

    iput-object p1, p0, Lnet/sourceforge/jaad/aac/filterbank/FFT;->c:[F

    new-array p1, v0, [F

    iput-object p1, p0, Lnet/sourceforge/jaad/aac/filterbank/FFT;->d:[F

    new-array p1, v0, [F

    iput-object p1, p0, Lnet/sourceforge/jaad/aac/filterbank/FFT;->e1:[F

    new-array p1, v0, [F

    iput-object p1, p0, Lnet/sourceforge/jaad/aac/filterbank/FFT;->e2:[F

    return-void
.end method


# virtual methods
.method process([[FZ)V
    .locals 17

    move-object/from16 v0, p0

    const/4 v1, 0x1

    if-eqz p2, :cond_0

    const/4 v2, 0x2

    goto :goto_0

    :cond_0
    const/4 v2, 0x1

    :goto_0
    if-eqz p2, :cond_1

    iget v3, v0, Lnet/sourceforge/jaad/aac/filterbank/FFT;->length:I

    goto :goto_1

    :cond_1
    const/4 v3, 0x1

    :goto_1
    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_2
    iget v7, v0, Lnet/sourceforge/jaad/aac/filterbank/FFT;->length:I

    if-ge v5, v7, :cond_3

    iget-object v8, v0, Lnet/sourceforge/jaad/aac/filterbank/FFT;->rev:[[F

    aget-object v8, v8, v5

    aget-object v9, p1, v6

    aget v10, v9, v4

    aput v10, v8, v4

    aget v9, v9, v1

    aput v9, v8, v1

    :goto_3
    shr-int/lit8 v7, v7, 0x1

    if-lt v6, v7, :cond_2

    if-lez v7, :cond_2

    sub-int/2addr v6, v7

    goto :goto_3

    :cond_2
    add-int/2addr v6, v7

    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :cond_3
    const/4 v5, 0x0

    :goto_4
    iget v6, v0, Lnet/sourceforge/jaad/aac/filterbank/FFT;->length:I

    if-ge v5, v6, :cond_4

    aget-object v6, p1, v5

    iget-object v7, v0, Lnet/sourceforge/jaad/aac/filterbank/FFT;->rev:[[F

    aget-object v7, v7, v5

    aget v8, v7, v4

    aput v8, v6, v4

    aget v7, v7, v1

    aput v7, v6, v1

    add-int/lit8 v5, v5, 0x1

    goto :goto_4

    :cond_4
    const/4 v5, 0x0

    :goto_5
    iget v6, v0, Lnet/sourceforge/jaad/aac/filterbank/FFT;->length:I

    if-ge v5, v6, :cond_6

    iget-object v6, v0, Lnet/sourceforge/jaad/aac/filterbank/FFT;->a:[F

    aget-object v7, p1, v5

    aget v8, v7, v4

    add-int/lit8 v9, v5, 0x1

    aget-object v9, p1, v9

    aget v10, v9, v4

    add-float/2addr v8, v10

    aput v8, v6, v4

    aget v8, v7, v1

    aget v10, v9, v1

    add-float/2addr v8, v10

    aput v8, v6, v1

    iget-object v8, v0, Lnet/sourceforge/jaad/aac/filterbank/FFT;->b:[F

    add-int/lit8 v10, v5, 0x2

    aget-object v10, p1, v10

    aget v11, v10, v4

    add-int/lit8 v12, v5, 0x3

    aget-object v12, p1, v12

    aget v13, v12, v4

    add-float/2addr v11, v13

    aput v11, v8, v4

    aget v11, v10, v1

    aget v13, v12, v1

    add-float/2addr v11, v13

    aput v11, v8, v1

    iget-object v11, v0, Lnet/sourceforge/jaad/aac/filterbank/FFT;->c:[F

    aget v13, v7, v4

    aget v14, v9, v4

    sub-float/2addr v13, v14

    aput v13, v11, v4

    aget v13, v7, v1

    aget v14, v9, v1

    sub-float/2addr v13, v14

    aput v13, v11, v1

    iget-object v13, v0, Lnet/sourceforge/jaad/aac/filterbank/FFT;->d:[F

    aget v14, v10, v4

    aget v15, v12, v4

    sub-float/2addr v14, v15

    aput v14, v13, v4

    aget v14, v10, v1

    aget v15, v12, v1

    sub-float/2addr v14, v15

    aput v14, v13, v1

    aget v14, v6, v4

    aget v15, v8, v4

    add-float/2addr v14, v15

    aput v14, v7, v4

    aget v14, v6, v1

    aget v15, v8, v1

    add-float/2addr v14, v15

    aput v14, v7, v1

    aget v7, v6, v4

    aget v14, v8, v4

    sub-float/2addr v7, v14

    aput v7, v10, v4

    aget v6, v6, v1

    aget v7, v8, v1

    sub-float/2addr v6, v7

    aput v6, v10, v1

    iget-object v6, v0, Lnet/sourceforge/jaad/aac/filterbank/FFT;->e1:[F

    aget v7, v11, v4

    aget v8, v13, v1

    sub-float/2addr v7, v8

    aput v7, v6, v4

    aget v7, v11, v1

    aget v8, v13, v4

    add-float/2addr v7, v8

    aput v7, v6, v1

    iget-object v7, v0, Lnet/sourceforge/jaad/aac/filterbank/FFT;->e2:[F

    aget v8, v11, v4

    aget v10, v13, v1

    add-float/2addr v8, v10

    aput v8, v7, v4

    aget v10, v11, v1

    aget v11, v13, v4

    sub-float/2addr v10, v11

    aput v10, v7, v1

    if-eqz p2, :cond_5

    aput v8, v9, v4

    aput v10, v9, v1

    aget v7, v6, v4

    aput v7, v12, v4

    aget v6, v6, v1

    aput v6, v12, v1

    goto :goto_6

    :cond_5
    aget v8, v6, v4

    aput v8, v9, v4

    aget v6, v6, v1

    aput v6, v9, v1

    aget v6, v7, v4

    aput v6, v12, v4

    aget v6, v7, v1

    aput v6, v12, v1

    :goto_6
    add-int/lit8 v5, v5, 0x4

    goto/16 :goto_5

    :cond_6
    const/4 v5, 0x4

    :goto_7
    iget v6, v0, Lnet/sourceforge/jaad/aac/filterbank/FFT;->length:I

    if-ge v5, v6, :cond_9

    shl-int/lit8 v7, v5, 0x1

    div-int/2addr v6, v7

    const/4 v8, 0x0

    :goto_8
    iget v9, v0, Lnet/sourceforge/jaad/aac/filterbank/FFT;->length:I

    if-ge v8, v9, :cond_8

    const/4 v9, 0x0

    :goto_9
    if-ge v9, v5, :cond_7

    mul-int v10, v9, v6

    iget-object v11, v0, Lnet/sourceforge/jaad/aac/filterbank/FFT;->roots:[[F

    aget-object v10, v11, v10

    aget v11, v10, v4

    aget v10, v10, v2

    add-int v12, v5, v8

    add-int/2addr v12, v9

    aget-object v12, p1, v12

    aget v13, v12, v4

    mul-float v14, v13, v11

    aget v15, v12, v1

    mul-float v16, v15, v10

    sub-float v14, v14, v16

    mul-float v13, v13, v10

    mul-float v15, v15, v11

    add-float/2addr v13, v15

    add-int v10, v8, v9

    aget-object v10, p1, v10

    aget v11, v10, v4

    sub-float/2addr v11, v14

    int-to-float v15, v3

    mul-float v11, v11, v15

    aput v11, v12, v4

    aget v11, v10, v1

    sub-float/2addr v11, v13

    mul-float v11, v11, v15

    aput v11, v12, v1

    aget v11, v10, v4

    add-float/2addr v11, v14

    mul-float v11, v11, v15

    aput v11, v10, v4

    aget v11, v10, v1

    add-float/2addr v11, v13

    mul-float v11, v11, v15

    aput v11, v10, v1

    add-int/lit8 v9, v9, 0x1

    goto :goto_9

    :cond_7
    add-int/2addr v8, v7

    goto :goto_8

    :cond_8
    move v5, v7

    goto :goto_7

    :cond_9
    return-void
.end method
