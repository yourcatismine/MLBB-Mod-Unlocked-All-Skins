.class public Lorg/jcodec/common/DictionaryCompressor;
.super Ljava/lang/Object;
.source "DictionaryCompressor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jcodec/common/DictionaryCompressor$Int;,
        Lorg/jcodec/common/DictionaryCompressor$Long;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method protected buildCodes([II)Lorg/jcodec/common/io/VLC;
    .locals 9

    array-length v0, p1

    new-array v1, v0, [I

    array-length v2, p1

    new-array v2, v2, [I

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    invoke-static {v0, p2}, Ljava/lang/Math;->min(II)I

    move-result v5

    if-ge v4, v5, :cond_2

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_1
    array-length v7, p1

    if-ge v5, v7, :cond_1

    aget v7, p1, v5

    aget v8, p1, v6

    if-le v7, v8, :cond_0

    move v6, v5

    :cond_0
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_1
    aput v4, v1, v6

    invoke-static {v4}, Lorg/jcodec/common/tools/MathUtil;->log2(I)I

    move-result v5

    const/4 v7, 0x1

    invoke-static {v7, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    aput v5, v2, v6

    const/high16 v5, -0x80000000

    aput v5, p1, v6

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_2
    invoke-static {p2}, Lorg/jcodec/common/tools/MathUtil;->log2(I)I

    move-result v0

    :goto_2
    array-length v4, p1

    if-ge v3, v4, :cond_4

    aget v4, p1, v3

    if-ltz v4, :cond_3

    aput p2, v1, v3

    aput v0, v2, v3

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_4
    new-instance p1, Lorg/jcodec/common/io/VLC;

    invoke-direct {p1, v1, v2}, Lorg/jcodec/common/io/VLC;-><init>([I[I)V

    return-object p1
.end method
