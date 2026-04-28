.class public final Lnet/sourceforge/jaad/aac/tools/MS;
.super Ljava/lang/Object;
.source "MS.java"

# interfaces
.implements Lnet/sourceforge/jaad/aac/syntax/SyntaxConstants;
.implements Lnet/sourceforge/jaad/aac/huffman/HCB;


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static process(Lnet/sourceforge/jaad/aac/syntax/CPE;[F[F)V
    .locals 19

    invoke-virtual/range {p0 .. p0}, Lnet/sourceforge/jaad/aac/syntax/CPE;->getLeftChannel()Lnet/sourceforge/jaad/aac/syntax/ICStream;

    move-result-object v0

    invoke-virtual {v0}, Lnet/sourceforge/jaad/aac/syntax/ICStream;->getInfo()Lnet/sourceforge/jaad/aac/syntax/ICSInfo;

    move-result-object v1

    invoke-virtual {v1}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getSWBOffsets()[I

    move-result-object v2

    invoke-virtual {v1}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getWindowGroupCount()I

    move-result v3

    invoke-virtual {v1}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getMaxSFB()I

    move-result v4

    invoke-virtual {v0}, Lnet/sourceforge/jaad/aac/syntax/ICStream;->getSfbCB()[I

    move-result-object v0

    invoke-virtual/range {p0 .. p0}, Lnet/sourceforge/jaad/aac/syntax/CPE;->getRightChannel()Lnet/sourceforge/jaad/aac/syntax/ICStream;

    move-result-object v5

    invoke-virtual {v5}, Lnet/sourceforge/jaad/aac/syntax/ICStream;->getSfbCB()[I

    move-result-object v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_0
    if-ge v7, v3, :cond_3

    const/4 v10, 0x0

    :goto_1
    if-ge v10, v4, :cond_2

    move-object/from16 v11, p0

    invoke-virtual {v11, v9}, Lnet/sourceforge/jaad/aac/syntax/CPE;->isMSUsed(I)Z

    move-result v12

    if-eqz v12, :cond_1

    aget v12, v0, v9

    const/16 v13, 0xd

    if-ge v12, v13, :cond_1

    aget v12, v5, v9

    if-ge v12, v13, :cond_1

    const/4 v12, 0x0

    :goto_2
    invoke-virtual {v1, v7}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getWindowGroupLength(I)I

    move-result v13

    if-ge v12, v13, :cond_1

    mul-int/lit16 v13, v12, 0x80

    add-int/2addr v13, v8

    aget v14, v2, v10

    add-int/2addr v13, v14

    const/4 v14, 0x0

    :goto_3
    add-int/lit8 v15, v10, 0x1

    aget v15, v2, v15

    aget v16, v2, v10

    sub-int v15, v15, v16

    if-ge v14, v15, :cond_0

    add-int v15, v13, v14

    aget v16, p1, v15

    aget v17, p2, v15

    sub-float v18, v16, v17

    add-float v16, v16, v17

    aput v16, p1, v15

    aput v18, p2, v15

    add-int/lit8 v14, v14, 0x1

    goto :goto_3

    :cond_0
    add-int/lit8 v12, v12, 0x1

    goto :goto_2

    :cond_1
    add-int/lit8 v10, v10, 0x1

    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    :cond_2
    move-object/from16 v11, p0

    invoke-virtual {v1, v7}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getWindowGroupLength(I)I

    move-result v10

    mul-int/lit16 v10, v10, 0x80

    add-int/2addr v8, v10

    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method
