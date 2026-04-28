.class public Lnet/sourceforge/jaad/aac/error/RVLC;
.super Ljava/lang/Object;
.source "RVLC.java"

# interfaces
.implements Lnet/sourceforge/jaad/aac/error/RVLCTables;


# static fields
.field private static final ESCAPE_FLAG:I = 0x7


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private decodeEscapes(Lnet/sourceforge/jaad/aac/syntax/IBitStream;Lnet/sourceforge/jaad/aac/syntax/ICStream;[[I)V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    invoke-virtual {p2}, Lnet/sourceforge/jaad/aac/syntax/ICStream;->getInfo()Lnet/sourceforge/jaad/aac/syntax/ICSInfo;

    move-result-object p2

    invoke-virtual {p2}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getWindowGroupCount()I

    move-result v0

    invoke-virtual {p2}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getMaxSFB()I

    move-result p2

    const/4 v1, 0x1

    new-array v2, v1, [[I

    const/4 v3, 0x0

    new-array v4, v3, [I

    aput-object v4, v2, v3

    const/16 v4, 0x8

    invoke-interface {p1, v4}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_0
    if-ge v4, v0, :cond_4

    const/4 v6, 0x0

    :goto_1
    if-ge v6, p2, :cond_3

    aget-object v7, v2, v4

    aget v7, v7, v6

    const/16 v8, 0xd

    if-ne v7, v8, :cond_0

    if-nez v5, :cond_0

    const/4 v5, 0x1

    goto :goto_2

    :cond_0
    invoke-static {v7}, Ljava/lang/Math;->abs(I)I

    move-result v7

    const/4 v8, 0x7

    if-ne v7, v8, :cond_2

    invoke-direct {p0, p1}, Lnet/sourceforge/jaad/aac/error/RVLC;->decodeHuffmanEscape(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)I

    move-result v7

    aget-object v8, v2, v4

    aget v8, v8, v6

    const/4 v9, -0x7

    if-ne v8, v9, :cond_1

    aget-object v8, p3, v4

    aget v9, v8, v6

    sub-int/2addr v9, v7

    aput v9, v8, v6

    goto :goto_2

    :cond_1
    aget-object v8, p3, v4

    aget v9, v8, v6

    add-int/2addr v9, v7

    aput v9, v8, v6

    :cond_2
    :goto_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_4
    return-void
.end method

.method private decodeHuffman(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)I
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    sget-object v0, Lnet/sourceforge/jaad/aac/error/RVLC;->RVLC_BOOK:[[I

    const/4 v1, 0x0

    aget-object v0, v0, v1

    const/4 v2, 0x1

    aget v0, v0, v2

    invoke-interface {p1, v0}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v3

    const/4 v4, 0x0

    :goto_0
    sget-object v5, Lnet/sourceforge/jaad/aac/error/RVLC;->RVLC_BOOK:[[I

    aget-object v5, v5, v4

    const/4 v6, 0x2

    aget v5, v5, v6

    if-eq v3, v5, :cond_0

    const/16 v5, 0xa

    if-ge v0, v5, :cond_0

    add-int/lit8 v4, v4, 0x1

    sget-object v5, Lnet/sourceforge/jaad/aac/error/RVLC;->RVLC_BOOK:[[I

    aget-object v5, v5, v4

    aget v5, v5, v2

    sub-int/2addr v5, v0

    add-int/2addr v0, v5

    shl-int/2addr v3, v5

    invoke-interface {p1, v5}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v5

    or-int/2addr v3, v5

    goto :goto_0

    :cond_0
    sget-object p1, Lnet/sourceforge/jaad/aac/error/RVLC;->RVLC_BOOK:[[I

    aget-object p1, p1, v4

    aget p1, p1, v1

    return p1
.end method

.method private decodeHuffmanEscape(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)I
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    sget-object v0, Lnet/sourceforge/jaad/aac/error/RVLC;->ESCAPE_BOOK:[[I

    const/4 v1, 0x0

    aget-object v0, v0, v1

    const/4 v2, 0x1

    aget v0, v0, v2

    invoke-interface {p1, v0}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v3

    const/4 v4, 0x0

    :goto_0
    sget-object v5, Lnet/sourceforge/jaad/aac/error/RVLC;->ESCAPE_BOOK:[[I

    aget-object v5, v5, v4

    const/4 v6, 0x2

    aget v5, v5, v6

    if-eq v3, v5, :cond_0

    const/16 v5, 0x15

    if-ge v0, v5, :cond_0

    add-int/lit8 v4, v4, 0x1

    sget-object v5, Lnet/sourceforge/jaad/aac/error/RVLC;->ESCAPE_BOOK:[[I

    aget-object v5, v5, v4

    aget v5, v5, v2

    sub-int/2addr v5, v0

    add-int/2addr v0, v5

    shl-int/2addr v3, v5

    invoke-interface {p1, v5}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v5

    or-int/2addr v3, v5

    goto :goto_0

    :cond_0
    sget-object p1, Lnet/sourceforge/jaad/aac/error/RVLC;->ESCAPE_BOOK:[[I

    aget-object p1, p1, v4

    aget p1, p1, v1

    return p1
.end method


# virtual methods
.method public decode(Lnet/sourceforge/jaad/aac/syntax/IBitStream;Lnet/sourceforge/jaad/aac/syntax/ICStream;[[I)V
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    move-object v0, p1

    invoke-virtual/range {p2 .. p2}, Lnet/sourceforge/jaad/aac/syntax/ICStream;->getInfo()Lnet/sourceforge/jaad/aac/syntax/ICSInfo;

    move-result-object v1

    invoke-virtual {v1}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->isEightShortFrame()Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0xb

    goto :goto_0

    :cond_0
    const/16 v1, 0x9

    :goto_0
    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    const/16 v2, 0x8

    invoke-interface {p1, v2}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    invoke-interface {p1, v1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    invoke-virtual/range {p2 .. p2}, Lnet/sourceforge/jaad/aac/syntax/ICStream;->getInfo()Lnet/sourceforge/jaad/aac/syntax/ICSInfo;

    move-result-object v1

    invoke-virtual {v1}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getWindowGroupCount()I

    move-result v2

    invoke-virtual {v1}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getMaxSFB()I

    move-result v1

    const/4 v3, 0x1

    new-array v4, v3, [[I

    const/4 v5, 0x0

    new-array v6, v5, [I

    aput-object v6, v4, v5

    invoke-virtual/range {p2 .. p2}, Lnet/sourceforge/jaad/aac/syntax/ICStream;->getGlobalGain()I

    move-result v6

    add-int/lit8 v7, v6, -0x5a

    add-int/lit16 v7, v7, -0x100

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    :goto_1
    if-ge v8, v2, :cond_5

    const/4 v12, 0x0

    :goto_2
    if-ge v12, v1, :cond_4

    aget-object v13, v4, v8

    aget v13, v13, v12

    if-eqz v13, :cond_3

    packed-switch v13, :pswitch_data_0

    invoke-direct {p0, p1}, Lnet/sourceforge/jaad/aac/error/RVLC;->decodeHuffman(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)I

    move-result v13

    add-int/2addr v6, v13

    aget-object v13, p3, v8

    aput v6, v13, v12

    goto :goto_3

    :pswitch_0
    if-nez v9, :cond_1

    const/4 v9, 0x1

    :cond_1
    invoke-direct {p0, p1}, Lnet/sourceforge/jaad/aac/error/RVLC;->decodeHuffman(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)I

    move-result v13

    add-int/2addr v11, v13

    aget-object v13, p3, v8

    aput v11, v13, v12

    goto :goto_3

    :pswitch_1
    if-eqz v10, :cond_2

    invoke-direct {p0, p1}, Lnet/sourceforge/jaad/aac/error/RVLC;->decodeHuffman(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)I

    move-result v13

    add-int/2addr v7, v13

    aget-object v13, p3, v8

    aput v7, v13, v12

    goto :goto_3

    :cond_2
    invoke-direct {p0, p1}, Lnet/sourceforge/jaad/aac/error/RVLC;->decodeHuffman(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)I

    move-result v7

    const/4 v10, 0x1

    goto :goto_3

    :cond_3
    aget-object v13, p3, v8

    aput v5, v13, v12

    :goto_3
    add-int/lit8 v12, v12, 0x1

    goto :goto_2

    :cond_4
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    :cond_5
    if-eqz v9, :cond_6

    invoke-direct {p0, p1}, Lnet/sourceforge/jaad/aac/error/RVLC;->decodeHuffman(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)I

    :cond_6
    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-direct/range {p0 .. p3}, Lnet/sourceforge/jaad/aac/error/RVLC;->decodeEscapes(Lnet/sourceforge/jaad/aac/syntax/IBitStream;Lnet/sourceforge/jaad/aac/syntax/ICStream;[[I)V

    :cond_7
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0xd
        :pswitch_1
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method
