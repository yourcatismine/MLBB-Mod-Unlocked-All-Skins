.class public Lorg/jcodec/codecs/mjpeg/tools/Asserts;
.super Ljava/lang/Object;
.source "Asserts.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static assertEpsilonEquals([B[BI)V
    .locals 3

    array-length v0, p0

    array-length v1, p1

    if-ne v0, v1, :cond_2

    const/4 v0, 0x0

    :goto_0
    array-length v1, p0

    if-ge v0, v1, :cond_1

    aget-byte v1, p0, v0

    and-int/lit16 v1, v1, 0xff

    aget-byte v2, p1, v0

    and-int/lit16 v2, v2, 0xff

    sub-int/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v2

    if-gt v2, p2, :cond_0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    new-instance p0, Lorg/jcodec/codecs/mjpeg/tools/AssertionException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "array element out of expected diff range: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/jcodec/codecs/mjpeg/tools/AssertionException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    return-void

    :cond_2
    new-instance p0, Lorg/jcodec/codecs/mjpeg/tools/AssertionException;

    const-string p1, "arrays of different size"

    invoke-direct {p0, p1}, Lorg/jcodec/codecs/mjpeg/tools/AssertionException;-><init>(Ljava/lang/String;)V

    goto :goto_2

    :goto_1
    throw p0

    :goto_2
    goto :goto_1
.end method

.method public static assertEpsilonEqualsInt([I[II)V
    .locals 3

    array-length v0, p0

    array-length v1, p1

    if-ne v0, v1, :cond_2

    const/4 v0, 0x0

    :goto_0
    array-length v1, p0

    if-ge v0, v1, :cond_1

    aget v1, p0, v0

    aget v2, p1, v0

    sub-int/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    if-gt v1, p2, :cond_0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    new-instance p0, Lorg/jcodec/codecs/mjpeg/tools/AssertionException;

    const-string p1, "array element out of expected diff range"

    invoke-direct {p0, p1}, Lorg/jcodec/codecs/mjpeg/tools/AssertionException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    return-void

    :cond_2
    new-instance p0, Lorg/jcodec/codecs/mjpeg/tools/AssertionException;

    const-string p1, "arrays of different size"

    invoke-direct {p0, p1}, Lorg/jcodec/codecs/mjpeg/tools/AssertionException;-><init>(Ljava/lang/String;)V

    goto :goto_2

    :goto_1
    throw p0

    :goto_2
    goto :goto_1
.end method

.method public static assertEquals(II)V
    .locals 3

    if-ne p0, p1, :cond_0

    return-void

    :cond_0
    new-instance v0, Lorg/jcodec/codecs/mjpeg/tools/AssertionException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "assert failed: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " != "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/jcodec/codecs/mjpeg/tools/AssertionException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static assertInRange(Ljava/lang/String;III)V
    .locals 0

    if-lt p3, p1, :cond_0

    if-gt p3, p2, :cond_0

    return-void

    :cond_0
    new-instance p1, Lorg/jcodec/codecs/mjpeg/tools/AssertionException;

    invoke-direct {p1, p0}, Lorg/jcodec/codecs/mjpeg/tools/AssertionException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
