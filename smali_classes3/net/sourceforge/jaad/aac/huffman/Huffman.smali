.class public Lnet/sourceforge/jaad/aac/huffman/Huffman;
.super Ljava/lang/Object;
.source "Huffman.java"

# interfaces
.implements Lnet/sourceforge/jaad/aac/huffman/Codebooks;


# static fields
.field private static final PAIR_LEN:I = 0x2

.field private static final QUAD_LEN:I = 0x4

.field private static final UNSIGNED:[Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0xb

    new-array v0, v0, [Z

    fill-array-data v0, :array_0

    sput-object v0, Lnet/sourceforge/jaad/aac/huffman/Huffman;->UNSIGNED:[Z

    return-void

    :array_0
    .array-data 1
        0x0t
        0x0t
        0x1t
        0x1t
        0x0t
        0x0t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static decodeScaleFactor(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    sget-object v0, Lnet/sourceforge/jaad/aac/huffman/Huffman;->HCB_SF:[[I

    invoke-static {p0, v0}, Lnet/sourceforge/jaad/aac/huffman/Huffman;->findOffset(Lnet/sourceforge/jaad/aac/syntax/IBitStream;[[I)I

    move-result p0

    sget-object v0, Lnet/sourceforge/jaad/aac/huffman/Huffman;->HCB_SF:[[I

    aget-object p0, v0, p0

    const/4 v0, 0x2

    aget p0, p0, v0

    return p0
.end method

.method public static decodeSpectralData(Lnet/sourceforge/jaad/aac/syntax/IBitStream;I[II)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    sget-object v0, Lnet/sourceforge/jaad/aac/huffman/Huffman;->CODEBOOKS:[[[I

    add-int/lit8 v1, p1, -0x1

    aget-object v0, v0, v1

    invoke-static {p0, v0}, Lnet/sourceforge/jaad/aac/huffman/Huffman;->findOffset(Lnet/sourceforge/jaad/aac/syntax/IBitStream;[[I)I

    move-result v2

    aget-object v0, v0, v2

    const/4 v2, 0x2

    aget v3, v0, v2

    aput v3, p2, p3

    add-int/lit8 v3, p3, 0x1

    const/4 v4, 0x3

    aget v4, v0, v4

    aput v4, p2, v3

    const/4 v4, 0x4

    const/4 v5, 0x5

    if-ge p1, v5, :cond_0

    add-int/lit8 v6, p3, 0x2

    aget v7, v0, v4

    aput v7, p2, v6

    add-int/lit8 v6, p3, 0x3

    aget v0, v0, v5

    aput v0, p2, v6

    :cond_0
    const/16 v0, 0xb

    if-ge p1, v0, :cond_2

    sget-object v0, Lnet/sourceforge/jaad/aac/huffman/Huffman;->UNSIGNED:[Z

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_7

    if-ge p1, v5, :cond_1

    const/4 v2, 0x4

    :cond_1
    invoke-static {p0, p2, p3, v2}, Lnet/sourceforge/jaad/aac/huffman/Huffman;->signValues(Lnet/sourceforge/jaad/aac/syntax/IBitStream;[III)V

    goto :goto_1

    :cond_2
    if-eq p1, v0, :cond_4

    const/16 v0, 0xf

    if-le p1, v0, :cond_3

    goto :goto_0

    :cond_3
    new-instance p0, Lnet/sourceforge/jaad/aac/AACException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Huffman: unknown spectral codebook: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lnet/sourceforge/jaad/aac/AACException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_4
    :goto_0
    if-ge p1, v5, :cond_5

    const/4 v2, 0x4

    :cond_5
    invoke-static {p0, p2, p3, v2}, Lnet/sourceforge/jaad/aac/huffman/Huffman;->signValues(Lnet/sourceforge/jaad/aac/syntax/IBitStream;[III)V

    aget p1, p2, p3

    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p1

    const/16 v0, 0x10

    if-ne p1, v0, :cond_6

    aget p1, p2, p3

    invoke-static {p0, p1}, Lnet/sourceforge/jaad/aac/huffman/Huffman;->getEscape(Lnet/sourceforge/jaad/aac/syntax/IBitStream;I)I

    move-result p1

    aput p1, p2, p3

    :cond_6
    aget p1, p2, v3

    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p1

    if-ne p1, v0, :cond_7

    aget p1, p2, v3

    invoke-static {p0, p1}, Lnet/sourceforge/jaad/aac/huffman/Huffman;->getEscape(Lnet/sourceforge/jaad/aac/syntax/IBitStream;I)I

    move-result p0

    aput p0, p2, v3

    :cond_7
    :goto_1
    return-void
.end method

.method private static findOffset(Lnet/sourceforge/jaad/aac/syntax/IBitStream;[[I)I
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    const/4 v0, 0x0

    aget-object v1, p1, v0

    aget v1, v1, v0

    invoke-interface {p0, v1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v2

    const/4 v3, 0x0

    :goto_0
    aget-object v4, p1, v3

    const/4 v5, 0x1

    aget v4, v4, v5

    if-eq v2, v4, :cond_0

    add-int/lit8 v3, v3, 0x1

    aget-object v4, p1, v3

    aget v4, v4, v0

    sub-int v1, v4, v1

    shl-int/2addr v2, v1

    invoke-interface {p0, v1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v1

    or-int/2addr v2, v1

    move v1, v4

    goto :goto_0

    :cond_0
    return v3
.end method

.method private static getEscape(Lnet/sourceforge/jaad/aac/syntax/IBitStream;I)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    const/4 v0, 0x1

    if-gez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    const/4 v1, 0x4

    :goto_1
    invoke-interface {p0}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result v2

    if-eqz v2, :cond_1

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_1
    invoke-interface {p0, v1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result p0

    shl-int/2addr v0, v1

    or-int/2addr p0, v0

    if-eqz p1, :cond_2

    neg-int p0, p0

    :cond_2
    return p0
.end method

.method private static signValues(Lnet/sourceforge/jaad/aac/syntax/IBitStream;[III)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    move v0, p2

    :goto_0
    add-int v1, p2, p3

    if-ge v0, v1, :cond_1

    aget v1, p1, v0

    if-eqz v1, :cond_0

    invoke-interface {p0}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result v1

    if-eqz v1, :cond_0

    aget v1, p1, v0

    neg-int v1, v1

    aput v1, p1, v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method
