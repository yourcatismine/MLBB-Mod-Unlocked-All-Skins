.class public final Lnet/sourceforge/jaad/aac/tools/IS;
.super Ljava/lang/Object;
.source "IS.java"

# interfaces
.implements Lnet/sourceforge/jaad/aac/syntax/SyntaxConstants;
.implements Lnet/sourceforge/jaad/aac/tools/ISScaleTable;
.implements Lnet/sourceforge/jaad/aac/huffman/HCB;


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static process(Lnet/sourceforge/jaad/aac/syntax/CPE;[F[F)V
    .locals 22

    invoke-virtual/range {p0 .. p0}, Lnet/sourceforge/jaad/aac/syntax/CPE;->getRightChannel()Lnet/sourceforge/jaad/aac/syntax/ICStream;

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

    move-result-object v5

    invoke-virtual {v0}, Lnet/sourceforge/jaad/aac/syntax/ICStream;->getSectEnd()[I

    move-result-object v6

    invoke-virtual {v0}, Lnet/sourceforge/jaad/aac/syntax/ICStream;->getScaleFactors()[F

    move-result-object v0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    :goto_0
    if-ge v8, v3, :cond_9

    const/4 v11, 0x0

    :goto_1
    if-ge v11, v4, :cond_8

    aget v12, v5, v9

    const/16 v13, 0xf

    if-eq v12, v13, :cond_1

    const/16 v14, 0xe

    if-ne v12, v14, :cond_0

    goto :goto_2

    :cond_0
    aget v12, v6, v9

    sub-int v11, v12, v11

    add-int/2addr v9, v11

    move v11, v12

    goto :goto_1

    :cond_1
    :goto_2
    aget v12, v6, v9

    :goto_3
    if-ge v11, v12, :cond_7

    aget v14, v5, v9

    const/4 v15, -0x1

    const/16 v16, 0x1

    if-ne v14, v13, :cond_2

    const/4 v14, 0x1

    goto :goto_4

    :cond_2
    const/4 v14, -0x1

    :goto_4
    invoke-virtual/range {p0 .. p0}, Lnet/sourceforge/jaad/aac/syntax/CPE;->isMSMaskPresent()Z

    move-result v17

    move-object/from16 v7, p0

    if-eqz v17, :cond_4

    invoke-virtual {v7, v9}, Lnet/sourceforge/jaad/aac/syntax/CPE;->isMSUsed(I)Z

    move-result v18

    if-eqz v18, :cond_3

    goto :goto_5

    :cond_3
    const/4 v15, 0x1

    :goto_5
    mul-int v14, v14, v15

    :cond_4
    int-to-float v14, v14

    aget v15, v0, v9

    mul-float v14, v14, v15

    const/4 v15, 0x0

    :goto_6
    invoke-virtual {v1, v8}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getWindowGroupLength(I)I

    move-result v13

    if-ge v15, v13, :cond_6

    mul-int/lit16 v13, v15, 0x80

    add-int/2addr v13, v10

    aget v18, v2, v11

    add-int v13, v13, v18

    move-object/from16 v18, v0

    const/4 v0, 0x0

    :goto_7
    add-int/lit8 v19, v11, 0x1

    aget v19, v2, v19

    aget v20, v2, v11

    move-object/from16 v21, v2

    sub-int v2, v19, v20

    if-ge v0, v2, :cond_5

    add-int v2, v13, v0

    aget v19, p1, v2

    mul-float v19, v19, v14

    aput v19, p2, v2

    add-int/lit8 v0, v0, 0x1

    move-object/from16 v2, v21

    goto :goto_7

    :cond_5
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v0, v18

    move-object/from16 v2, v21

    goto :goto_6

    :cond_6
    move-object/from16 v18, v0

    move-object/from16 v21, v2

    add-int/lit8 v11, v11, 0x1

    add-int/lit8 v9, v9, 0x1

    const/16 v13, 0xf

    goto :goto_3

    :cond_7
    move-object/from16 v7, p0

    goto :goto_1

    :cond_8
    move-object/from16 v7, p0

    move-object/from16 v18, v0

    move-object/from16 v21, v2

    invoke-virtual {v1, v8}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getWindowGroupLength(I)I

    move-result v0

    mul-int/lit16 v0, v0, 0x80

    add-int/2addr v10, v0

    add-int/lit8 v8, v8, 0x1

    move-object/from16 v0, v18

    goto/16 :goto_0

    :cond_9
    return-void
.end method
