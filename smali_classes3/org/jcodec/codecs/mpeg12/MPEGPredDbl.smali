.class public Lorg/jcodec/codecs/mpeg12/MPEGPredDbl;
.super Lorg/jcodec/codecs/mpeg12/MPEGPredOct;
.source "MPEGPredDbl.java"


# direct methods
.method public constructor <init>(Lorg/jcodec/codecs/mpeg12/MPEGPred;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/jcodec/codecs/mpeg12/MPEGPredOct;-><init>(Lorg/jcodec/codecs/mpeg12/MPEGPred;)V

    return-void
.end method


# virtual methods
.method public predictPlane([BIIIIII[IIIII)V
    .locals 13

    shl-int/lit8 v2, p2, 0x1

    shl-int/lit8 v3, p3, 0x1

    shl-int/lit8 v10, p10, 0x2

    shl-int/lit8 v11, p11, 0x2

    move-object v0, p0

    move-object v1, p1

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move-object/from16 v8, p8

    move/from16 v9, p9

    move/from16 v12, p12

    invoke-super/range {v0 .. v12}, Lorg/jcodec/codecs/mpeg12/MPEGPredOct;->predictPlane([BIIIIII[IIIII)V

    return-void
.end method
