.class public Lorg/jcodec/codecs/mpeg12/MPEGConst;
.super Ljava/lang/Object;
.source "MPEGConst.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;
    }
.end annotation


# static fields
.field public static BLOCK_POS_X:[I = null

.field public static BLOCK_POS_Y:[I = null

.field public static BLOCK_TO_CC:[I = null

.field public static final BiPredictiveCoded:I = 0x3

.field public static final CODE_END:I = 0x800

.field public static final CODE_ESCAPE:I = 0x801

.field public static final EXTENSION_START_CODE:I = 0xb5

.field public static final GROUP_START_CODE:I = 0xb8

.field public static final IntraCoded:I = 0x1

.field public static final PICTURE_START_CODE:I = 0x0

.field public static final PredictiveCoded:I = 0x2

.field public static final SEQUENCE_END_CODE:I = 0xb7

.field public static final SEQUENCE_ERROR_CODE:I = 0xb4

.field public static final SEQUENCE_HEADER_CODE:I = 0xb3

.field public static final SLICE_START_CODE_FIRST:I = 0x1

.field public static final SLICE_START_CODE_LAST:I = 0xaf

.field public static SQUEEZE_X:[I = null

.field public static SQUEEZE_Y:[I = null

.field public static STEP_Y:[I = null

.field public static final USER_DATA_START_CODE:I = 0xb2

.field public static defaultQMatInter:[I

.field public static defaultQMatIntra:[I

.field public static mbTypeValB:[Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

.field public static mbTypeValBSpat:[Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

.field public static mbTypeValI:[Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

.field public static mbTypeValISpat:[Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

.field public static mbTypeValP:[Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

.field public static mbTypeValPSpat:[Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

.field public static mbTypeValSNR:[Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

.field public static qScaleTab1:[I

.field public static qScaleTab2:[I

.field public static scan:[[I

.field public static vlcAddressIncrement:Lorg/jcodec/common/io/VLC;

.field public static vlcCBP:Lorg/jcodec/common/io/VLC;

.field public static vlcCoeff0:Lorg/jcodec/common/io/VLC;

.field public static vlcCoeff1:Lorg/jcodec/common/io/VLC;

.field public static vlcDCSizeChroma:Lorg/jcodec/common/io/VLC;

.field public static vlcDCSizeLuma:Lorg/jcodec/common/io/VLC;

.field public static vlcDualPrime:Lorg/jcodec/common/io/VLC;

.field public static vlcMBTypeB:Lorg/jcodec/common/io/VLC;

.field public static vlcMBTypeBSpat:Lorg/jcodec/common/io/VLC;

.field public static vlcMBTypeI:Lorg/jcodec/common/io/VLC;

.field public static vlcMBTypeISpat:Lorg/jcodec/common/io/VLC;

.field public static vlcMBTypeP:Lorg/jcodec/common/io/VLC;

.field public static vlcMBTypePSpat:Lorg/jcodec/common/io/VLC;

.field public static vlcMBTypeSNR:Lorg/jcodec/common/io/VLC;

.field public static vlcMotionCode:Lorg/jcodec/common/io/VLC;


# direct methods
.method static constructor <clinit>()V
    .locals 94

    const-string v0, "1"

    const-string v1, "011"

    const-string v2, "010"

    const-string v3, "0011"

    const-string v4, "0010"

    const-string v5, "00011"

    const-string v6, "00010"

    const-string v7, "0000111"

    const-string v8, "0000110"

    const-string v9, "00001011"

    const-string v10, "00001010"

    const-string v11, "00001001"

    const-string v12, "00001000"

    const-string v13, "00000111"

    const-string v14, "00000110"

    const-string v15, "0000010111"

    const-string v16, "0000010110"

    const-string v17, "0000010101"

    const-string v18, "0000010100"

    const-string v19, "0000010011"

    const-string v20, "0000010010"

    const-string v21, "00000100011"

    const-string v22, "00000100010"

    const-string v23, "00000100001"

    const-string v24, "00000100000"

    const-string v25, "00000011111"

    const-string v26, "00000011110"

    const-string v27, "00000011101"

    const-string v28, "00000011100"

    const-string v29, "00000011011"

    const-string v30, "00000011010"

    const-string v31, "00000011001"

    const-string v32, "00000011000"

    filled-new-array/range {v0 .. v32}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/jcodec/common/io/VLC;->createVLC([Ljava/lang/String;)Lorg/jcodec/common/io/VLC;

    move-result-object v0

    sput-object v0, Lorg/jcodec/codecs/mpeg12/MPEGConst;->vlcAddressIncrement:Lorg/jcodec/common/io/VLC;

    const-string v0, "1"

    const-string v1, "01"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lorg/jcodec/common/io/VLC;->createVLC([Ljava/lang/String;)Lorg/jcodec/common/io/VLC;

    move-result-object v2

    sput-object v2, Lorg/jcodec/codecs/mpeg12/MPEGConst;->vlcMBTypeI:Lorg/jcodec/common/io/VLC;

    const/4 v2, 0x2

    new-array v3, v2, [Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    new-instance v13, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x1

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    move-object v4, v13

    invoke-direct/range {v4 .. v12}, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;-><init>(IIIIIIILorg/jcodec/codecs/mpeg12/MPEGConst$1;)V

    const/4 v4, 0x0

    aput-object v13, v3, v4

    new-instance v5, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    const/4 v15, 0x1

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x1

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    move-object v14, v5

    invoke-direct/range {v14 .. v22}, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;-><init>(IIIIIIILorg/jcodec/codecs/mpeg12/MPEGConst$1;)V

    const/4 v6, 0x1

    aput-object v5, v3, v6

    sput-object v3, Lorg/jcodec/codecs/mpeg12/MPEGConst;->mbTypeValI:[Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    const-string v7, "1"

    const-string v8, "01"

    const-string v9, "001"

    const-string v10, "00011"

    const-string v11, "00010"

    const-string v12, "00001"

    const-string v13, "000001"

    filled-new-array/range {v7 .. v13}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lorg/jcodec/common/io/VLC;->createVLC([Ljava/lang/String;)Lorg/jcodec/common/io/VLC;

    move-result-object v3

    sput-object v3, Lorg/jcodec/codecs/mpeg12/MPEGConst;->vlcMBTypeP:Lorg/jcodec/common/io/VLC;

    const/4 v3, 0x7

    new-array v5, v3, [Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    new-instance v16, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    const/4 v8, 0x0

    const/4 v9, 0x1

    const/4 v10, 0x0

    const/4 v11, 0x1

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    move-object/from16 v7, v16

    invoke-direct/range {v7 .. v15}, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;-><init>(IIIIIIILorg/jcodec/codecs/mpeg12/MPEGConst$1;)V

    aput-object v16, v5, v4

    new-instance v7, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    const/16 v19, 0x0

    const/16 v21, 0x1

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    move-object/from16 v17, v7

    invoke-direct/range {v17 .. v25}, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;-><init>(IIIIIIILorg/jcodec/codecs/mpeg12/MPEGConst$1;)V

    aput-object v7, v5, v6

    new-instance v7, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    const/4 v9, 0x0

    const/4 v10, 0x1

    const/4 v11, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    move-object v8, v7

    invoke-direct/range {v8 .. v16}, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;-><init>(IIIIIIILorg/jcodec/codecs/mpeg12/MPEGConst$1;)V

    aput-object v7, v5, v2

    new-instance v7, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    const/16 v21, 0x0

    const/16 v22, 0x1

    move-object/from16 v17, v7

    invoke-direct/range {v17 .. v25}, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;-><init>(IIIIIIILorg/jcodec/codecs/mpeg12/MPEGConst$1;)V

    const/4 v8, 0x3

    aput-object v7, v5, v8

    new-instance v7, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    const/4 v11, 0x1

    const/4 v13, 0x1

    const/16 v16, 0x0

    const/16 v17, 0x0

    move-object v9, v7

    invoke-direct/range {v9 .. v17}, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;-><init>(IIIIIIILorg/jcodec/codecs/mpeg12/MPEGConst$1;)V

    const/4 v9, 0x4

    aput-object v7, v5, v9

    new-instance v7, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    const/4 v13, 0x0

    const/4 v14, 0x1

    const/16 v17, 0x0

    const/16 v18, 0x0

    move-object v10, v7

    invoke-direct/range {v10 .. v18}, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;-><init>(IIIIIIILorg/jcodec/codecs/mpeg12/MPEGConst$1;)V

    const/4 v10, 0x5

    aput-object v7, v5, v10

    new-instance v7, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    const/4 v12, 0x1

    const/4 v14, 0x0

    const/16 v16, 0x1

    const/16 v18, 0x0

    const/16 v19, 0x0

    move-object v11, v7

    invoke-direct/range {v11 .. v19}, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;-><init>(IIIIIIILorg/jcodec/codecs/mpeg12/MPEGConst$1;)V

    const/4 v11, 0x6

    aput-object v7, v5, v11

    sput-object v5, Lorg/jcodec/codecs/mpeg12/MPEGConst;->mbTypeValP:[Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    const-string v12, "10"

    const-string v13, "11"

    const-string v14, "010"

    const-string v15, "011"

    const-string v16, "0010"

    const-string v17, "0011"

    const-string v18, "00011"

    const-string v19, "00010"

    const-string v20, "000011"

    const-string v21, "000010"

    const-string v22, "000001"

    filled-new-array/range {v12 .. v22}, [Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lorg/jcodec/common/io/VLC;->createVLC([Ljava/lang/String;)Lorg/jcodec/common/io/VLC;

    move-result-object v5

    sput-object v5, Lorg/jcodec/codecs/mpeg12/MPEGConst;->vlcMBTypeB:Lorg/jcodec/common/io/VLC;

    const/16 v5, 0xb

    new-array v7, v5, [Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    new-instance v21, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    const/4 v13, 0x0

    const/4 v14, 0x1

    const/4 v15, 0x1

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    move-object/from16 v12, v21

    invoke-direct/range {v12 .. v20}, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;-><init>(IIIIIIILorg/jcodec/codecs/mpeg12/MPEGConst$1;)V

    aput-object v21, v7, v4

    new-instance v12, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    const/16 v24, 0x1

    const/16 v25, 0x1

    const/16 v26, 0x1

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    move-object/from16 v22, v12

    invoke-direct/range {v22 .. v30}, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;-><init>(IIIIIIILorg/jcodec/codecs/mpeg12/MPEGConst$1;)V

    aput-object v12, v7, v6

    new-instance v12, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x1

    const/16 v20, 0x0

    const/16 v21, 0x0

    move-object v13, v12

    invoke-direct/range {v13 .. v21}, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;-><init>(IIIIIIILorg/jcodec/codecs/mpeg12/MPEGConst$1;)V

    aput-object v12, v7, v2

    new-instance v12, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    const/16 v24, 0x0

    move-object/from16 v22, v12

    invoke-direct/range {v22 .. v30}, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;-><init>(IIIIIIILorg/jcodec/codecs/mpeg12/MPEGConst$1;)V

    aput-object v12, v7, v8

    new-instance v12, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    const/4 v15, 0x1

    const/16 v16, 0x0

    move-object v13, v12

    invoke-direct/range {v13 .. v21}, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;-><init>(IIIIIIILorg/jcodec/codecs/mpeg12/MPEGConst$1;)V

    aput-object v12, v7, v9

    new-instance v12, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    const/16 v24, 0x1

    const/16 v25, 0x0

    move-object/from16 v22, v12

    invoke-direct/range {v22 .. v30}, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;-><init>(IIIIIIILorg/jcodec/codecs/mpeg12/MPEGConst$1;)V

    aput-object v12, v7, v10

    new-instance v12, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    const/4 v15, 0x0

    const/16 v18, 0x1

    move-object v13, v12

    invoke-direct/range {v13 .. v21}, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;-><init>(IIIIIIILorg/jcodec/codecs/mpeg12/MPEGConst$1;)V

    aput-object v12, v7, v11

    new-instance v12, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    const/16 v23, 0x1

    const/16 v25, 0x1

    move-object/from16 v22, v12

    invoke-direct/range {v22 .. v30}, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;-><init>(IIIIIIILorg/jcodec/codecs/mpeg12/MPEGConst$1;)V

    aput-object v12, v7, v3

    new-instance v12, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    const/4 v14, 0x1

    const/4 v15, 0x1

    const/16 v17, 0x1

    const/16 v18, 0x0

    move-object v13, v12

    invoke-direct/range {v13 .. v21}, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;-><init>(IIIIIIILorg/jcodec/codecs/mpeg12/MPEGConst$1;)V

    const/16 v13, 0x8

    aput-object v12, v7, v13

    new-instance v12, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    const/16 v18, 0x1

    const/16 v21, 0x0

    const/16 v22, 0x0

    move-object v14, v12

    invoke-direct/range {v14 .. v22}, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;-><init>(IIIIIIILorg/jcodec/codecs/mpeg12/MPEGConst$1;)V

    const/16 v14, 0x9

    aput-object v12, v7, v14

    new-instance v12, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    const/16 v16, 0x1

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v20, 0x1

    const/16 v22, 0x0

    const/16 v23, 0x0

    move-object v15, v12

    invoke-direct/range {v15 .. v23}, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;-><init>(IIIIIIILorg/jcodec/codecs/mpeg12/MPEGConst$1;)V

    const/16 v15, 0xa

    aput-object v12, v7, v15

    sput-object v7, Lorg/jcodec/codecs/mpeg12/MPEGConst;->mbTypeValB:[Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    const-string v7, "0010"

    const-string v12, "0001"

    const-string v5, "0011"

    filled-new-array {v0, v1, v5, v7, v12}, [Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lorg/jcodec/common/io/VLC;->createVLC([Ljava/lang/String;)Lorg/jcodec/common/io/VLC;

    move-result-object v5

    sput-object v5, Lorg/jcodec/codecs/mpeg12/MPEGConst;->vlcMBTypeISpat:Lorg/jcodec/common/io/VLC;

    new-array v5, v10, [Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    new-instance v7, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    const/16 v20, 0x0

    const/16 v22, 0x1

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    move-object/from16 v17, v7

    invoke-direct/range {v17 .. v25}, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;-><init>(IIIIIIILorg/jcodec/codecs/mpeg12/MPEGConst$1;)V

    aput-object v7, v5, v4

    new-instance v7, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    const/16 v27, 0x1

    const/16 v30, 0x0

    const/16 v31, 0x1

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    move-object/from16 v26, v7

    invoke-direct/range {v26 .. v34}, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;-><init>(IIIIIIILorg/jcodec/codecs/mpeg12/MPEGConst$1;)V

    aput-object v7, v5, v6

    new-instance v7, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    move-object/from16 v17, v7

    invoke-direct/range {v17 .. v25}, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;-><init>(IIIIIIILorg/jcodec/codecs/mpeg12/MPEGConst$1;)V

    aput-object v7, v5, v2

    new-instance v7, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    move-object/from16 v26, v7

    invoke-direct/range {v26 .. v34}, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;-><init>(IIIIIIILorg/jcodec/codecs/mpeg12/MPEGConst$1;)V

    aput-object v7, v5, v8

    new-instance v7, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    const/16 v22, 0x0

    move-object/from16 v17, v7

    invoke-direct/range {v17 .. v25}, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;-><init>(IIIIIIILorg/jcodec/codecs/mpeg12/MPEGConst$1;)V

    aput-object v7, v5, v9

    sput-object v5, Lorg/jcodec/codecs/mpeg12/MPEGConst;->mbTypeValISpat:[Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    const-string v26, "10"

    const-string v27, "011"

    const-string v28, "0000100"

    const-string v29, "000111"

    const-string v30, "0010"

    const-string v31, "0000111"

    const-string v32, "0011"

    const-string v33, "010"

    const-string v34, "000100"

    const-string v35, "0000110"

    const-string v36, "11"

    const-string v37, "000101"

    const-string v38, "000110"

    const-string v39, "0000101"

    const-string v40, "0000010"

    const-string v41, "0000011"

    filled-new-array/range {v26 .. v41}, [Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lorg/jcodec/common/io/VLC;->createVLC([Ljava/lang/String;)Lorg/jcodec/common/io/VLC;

    move-result-object v5

    sput-object v5, Lorg/jcodec/codecs/mpeg12/MPEGConst;->vlcMBTypePSpat:Lorg/jcodec/common/io/VLC;

    const/16 v5, 0x10

    new-array v7, v5, [Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    new-instance v12, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    const/16 v19, 0x1

    const/16 v21, 0x1

    move-object/from16 v17, v12

    invoke-direct/range {v17 .. v25}, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;-><init>(IIIIIIILorg/jcodec/codecs/mpeg12/MPEGConst$1;)V

    aput-object v12, v7, v4

    new-instance v12, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    const/16 v27, 0x0

    const/16 v28, 0x1

    const/16 v29, 0x0

    const/16 v30, 0x1

    const/16 v31, 0x0

    const/16 v32, 0x1

    const/16 v33, 0x0

    const/16 v34, 0x0

    move-object/from16 v26, v12

    invoke-direct/range {v26 .. v34}, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;-><init>(IIIIIIILorg/jcodec/codecs/mpeg12/MPEGConst$1;)V

    aput-object v12, v7, v6

    new-instance v12, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    const/16 v19, 0x0

    move-object/from16 v17, v12

    invoke-direct/range {v17 .. v25}, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;-><init>(IIIIIIILorg/jcodec/codecs/mpeg12/MPEGConst$1;)V

    aput-object v12, v7, v2

    new-instance v12, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    const/16 v28, 0x0

    move-object/from16 v26, v12

    invoke-direct/range {v26 .. v34}, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;-><init>(IIIIIIILorg/jcodec/codecs/mpeg12/MPEGConst$1;)V

    aput-object v12, v7, v8

    new-instance v12, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    const/16 v19, 0x1

    const/16 v21, 0x0

    move-object/from16 v17, v12

    invoke-direct/range {v17 .. v25}, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;-><init>(IIIIIIILorg/jcodec/codecs/mpeg12/MPEGConst$1;)V

    aput-object v12, v7, v9

    new-instance v12, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    const/16 v30, 0x0

    const/16 v31, 0x1

    const/16 v32, 0x0

    move-object/from16 v26, v12

    invoke-direct/range {v26 .. v34}, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;-><init>(IIIIIIILorg/jcodec/codecs/mpeg12/MPEGConst$1;)V

    aput-object v12, v7, v10

    new-instance v12, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    const/16 v23, 0x1

    move-object/from16 v17, v12

    invoke-direct/range {v17 .. v25}, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;-><init>(IIIIIIILorg/jcodec/codecs/mpeg12/MPEGConst$1;)V

    aput-object v12, v7, v11

    new-instance v12, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    const/16 v27, 0x1

    const/16 v28, 0x1

    const/16 v30, 0x1

    const/16 v31, 0x0

    move-object/from16 v26, v12

    invoke-direct/range {v26 .. v34}, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;-><init>(IIIIIIILorg/jcodec/codecs/mpeg12/MPEGConst$1;)V

    aput-object v12, v7, v3

    new-instance v12, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    const/16 v18, 0x1

    const/16 v19, 0x0

    const/16 v21, 0x1

    const/16 v23, 0x0

    move-object/from16 v17, v12

    invoke-direct/range {v17 .. v25}, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;-><init>(IIIIIIILorg/jcodec/codecs/mpeg12/MPEGConst$1;)V

    aput-object v12, v7, v13

    new-instance v12, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    const/16 v28, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x1

    move-object/from16 v26, v12

    invoke-direct/range {v26 .. v34}, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;-><init>(IIIIIIILorg/jcodec/codecs/mpeg12/MPEGConst$1;)V

    aput-object v12, v7, v14

    new-instance v12, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    const/16 v19, 0x1

    const/16 v23, 0x1

    move-object/from16 v17, v12

    invoke-direct/range {v17 .. v25}, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;-><init>(IIIIIIILorg/jcodec/codecs/mpeg12/MPEGConst$1;)V

    aput-object v12, v7, v15

    new-instance v12, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    const/16 v30, 0x1

    const/16 v31, 0x0

    const/16 v32, 0x1

    move-object/from16 v26, v12

    invoke-direct/range {v26 .. v34}, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;-><init>(IIIIIIILorg/jcodec/codecs/mpeg12/MPEGConst$1;)V

    const/16 v16, 0xb

    aput-object v12, v7, v16

    new-instance v12, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v21, 0x0

    move-object/from16 v17, v12

    invoke-direct/range {v17 .. v25}, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;-><init>(IIIIIIILorg/jcodec/codecs/mpeg12/MPEGConst$1;)V

    const/16 v5, 0xc

    aput-object v12, v7, v5

    new-instance v12, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    const/16 v22, 0x1

    const/16 v23, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    move-object/from16 v18, v12

    invoke-direct/range {v18 .. v26}, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;-><init>(IIIIIIILorg/jcodec/codecs/mpeg12/MPEGConst$1;)V

    const/16 v5, 0xd

    aput-object v12, v7, v5

    new-instance v12, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    const/16 v20, 0x1

    const/16 v22, 0x0

    const/16 v23, 0x1

    const/16 v26, 0x0

    const/16 v27, 0x0

    move-object/from16 v19, v12

    invoke-direct/range {v19 .. v27}, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;-><init>(IIIIIIILorg/jcodec/codecs/mpeg12/MPEGConst$1;)V

    const/16 v5, 0xe

    aput-object v12, v7, v5

    new-instance v12, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    const/16 v23, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    move-object/from16 v20, v12

    invoke-direct/range {v20 .. v28}, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;-><init>(IIIIIIILorg/jcodec/codecs/mpeg12/MPEGConst$1;)V

    const/16 v5, 0xf

    aput-object v12, v7, v5

    sput-object v7, Lorg/jcodec/codecs/mpeg12/MPEGConst;->mbTypeValPSpat:[Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    const-string v21, "10"

    const-string v22, "11"

    const-string v23, "010"

    const-string v24, "011"

    const-string v25, "0010"

    const-string v26, "0011"

    const-string v27, "000110"

    const-string v28, "000111"

    const-string v29, "000100"

    const-string v30, "000101"

    const-string v31, "0000110"

    const-string v32, "0000111"

    const-string v33, "0000100"

    const-string v34, "0000101"

    const-string v35, "00000100"

    const-string v36, "00000101"

    const-string v37, "000001100"

    const-string v38, "000001110"

    const-string v39, "000001101"

    const-string v40, "000001111"

    filled-new-array/range {v21 .. v40}, [Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lorg/jcodec/common/io/VLC;->createVLC([Ljava/lang/String;)Lorg/jcodec/common/io/VLC;

    move-result-object v7

    sput-object v7, Lorg/jcodec/codecs/mpeg12/MPEGConst;->vlcMBTypeBSpat:Lorg/jcodec/common/io/VLC;

    const/16 v7, 0x14

    new-array v7, v7, [Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    new-instance v12, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    const/16 v22, 0x0

    const/16 v23, 0x1

    const/16 v24, 0x1

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    move-object/from16 v21, v12

    invoke-direct/range {v21 .. v29}, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;-><init>(IIIIIIILorg/jcodec/codecs/mpeg12/MPEGConst$1;)V

    aput-object v12, v7, v4

    new-instance v12, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    const/16 v31, 0x0

    const/16 v32, 0x1

    const/16 v33, 0x1

    const/16 v34, 0x1

    const/16 v35, 0x0

    const/16 v36, 0x0

    const/16 v37, 0x0

    const/16 v38, 0x0

    move-object/from16 v30, v12

    invoke-direct/range {v30 .. v38}, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;-><init>(IIIIIIILorg/jcodec/codecs/mpeg12/MPEGConst$1;)V

    aput-object v12, v7, v6

    new-instance v12, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    const/16 v23, 0x0

    move-object/from16 v21, v12

    invoke-direct/range {v21 .. v29}, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;-><init>(IIIIIIILorg/jcodec/codecs/mpeg12/MPEGConst$1;)V

    aput-object v12, v7, v2

    new-instance v12, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    const/16 v32, 0x0

    move-object/from16 v30, v12

    invoke-direct/range {v30 .. v38}, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;-><init>(IIIIIIILorg/jcodec/codecs/mpeg12/MPEGConst$1;)V

    aput-object v12, v7, v8

    new-instance v12, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    const/16 v23, 0x1

    const/16 v24, 0x0

    move-object/from16 v21, v12

    invoke-direct/range {v21 .. v29}, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;-><init>(IIIIIIILorg/jcodec/codecs/mpeg12/MPEGConst$1;)V

    aput-object v12, v7, v9

    new-instance v12, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    const/16 v32, 0x1

    const/16 v33, 0x0

    move-object/from16 v30, v12

    invoke-direct/range {v30 .. v38}, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;-><init>(IIIIIIILorg/jcodec/codecs/mpeg12/MPEGConst$1;)V

    aput-object v12, v7, v10

    new-instance v12, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    const/16 v23, 0x0

    const/16 v24, 0x1

    const/16 v27, 0x1

    move-object/from16 v21, v12

    invoke-direct/range {v21 .. v29}, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;-><init>(IIIIIIILorg/jcodec/codecs/mpeg12/MPEGConst$1;)V

    aput-object v12, v7, v11

    new-instance v12, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    const/16 v32, 0x0

    const/16 v33, 0x1

    const/16 v36, 0x1

    move-object/from16 v30, v12

    invoke-direct/range {v30 .. v38}, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;-><init>(IIIIIIILorg/jcodec/codecs/mpeg12/MPEGConst$1;)V

    aput-object v12, v7, v3

    new-instance v12, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    const/16 v23, 0x1

    const/16 v24, 0x0

    move-object/from16 v21, v12

    invoke-direct/range {v21 .. v29}, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;-><init>(IIIIIIILorg/jcodec/codecs/mpeg12/MPEGConst$1;)V

    aput-object v12, v7, v13

    new-instance v12, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    const/16 v32, 0x1

    const/16 v33, 0x0

    move-object/from16 v30, v12

    invoke-direct/range {v30 .. v38}, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;-><init>(IIIIIIILorg/jcodec/codecs/mpeg12/MPEGConst$1;)V

    aput-object v12, v7, v14

    new-instance v12, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    const/16 v23, 0x0

    const/16 v26, 0x1

    const/16 v27, 0x0

    move-object/from16 v21, v12

    invoke-direct/range {v21 .. v29}, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;-><init>(IIIIIIILorg/jcodec/codecs/mpeg12/MPEGConst$1;)V

    aput-object v12, v7, v15

    new-instance v12, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    const/16 v31, 0x1

    const/16 v33, 0x1

    const/16 v36, 0x0

    move-object/from16 v30, v12

    invoke-direct/range {v30 .. v38}, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;-><init>(IIIIIIILorg/jcodec/codecs/mpeg12/MPEGConst$1;)V

    const/16 v16, 0xb

    aput-object v12, v7, v16

    new-instance v12, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    const/16 v22, 0x1

    const/16 v23, 0x1

    const/16 v25, 0x1

    const/16 v26, 0x0

    move-object/from16 v21, v12

    invoke-direct/range {v21 .. v29}, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;-><init>(IIIIIIILorg/jcodec/codecs/mpeg12/MPEGConst$1;)V

    const/16 v18, 0xc

    aput-object v12, v7, v18

    new-instance v12, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    const/16 v23, 0x0

    const/16 v24, 0x1

    move-object/from16 v21, v12

    invoke-direct/range {v21 .. v29}, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;-><init>(IIIIIIILorg/jcodec/codecs/mpeg12/MPEGConst$1;)V

    const/16 v19, 0xd

    aput-object v12, v7, v19

    new-instance v12, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x1

    move-object/from16 v21, v12

    invoke-direct/range {v21 .. v29}, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;-><init>(IIIIIIILorg/jcodec/codecs/mpeg12/MPEGConst$1;)V

    const/16 v20, 0xe

    aput-object v12, v7, v20

    new-instance v12, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    const/16 v23, 0x1

    const/16 v25, 0x1

    const/16 v26, 0x0

    const/16 v27, 0x1

    move-object/from16 v21, v12

    invoke-direct/range {v21 .. v29}, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;-><init>(IIIIIIILorg/jcodec/codecs/mpeg12/MPEGConst$1;)V

    aput-object v12, v7, v5

    new-instance v12, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    const/16 v32, 0x0

    const/16 v36, 0x1

    move-object/from16 v30, v12

    invoke-direct/range {v30 .. v38}, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;-><init>(IIIIIIILorg/jcodec/codecs/mpeg12/MPEGConst$1;)V

    const/16 v17, 0x10

    aput-object v12, v7, v17

    new-instance v12, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v25, 0x0

    const/16 v27, 0x0

    move-object/from16 v21, v12

    invoke-direct/range {v21 .. v29}, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;-><init>(IIIIIIILorg/jcodec/codecs/mpeg12/MPEGConst$1;)V

    const/16 v21, 0x11

    aput-object v12, v7, v21

    new-instance v12, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    const/16 v23, 0x1

    const/16 v26, 0x1

    const/16 v29, 0x0

    const/16 v30, 0x0

    move-object/from16 v22, v12

    invoke-direct/range {v22 .. v30}, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;-><init>(IIIIIIILorg/jcodec/codecs/mpeg12/MPEGConst$1;)V

    const/16 v21, 0x12

    aput-object v12, v7, v21

    new-instance v12, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    const/16 v23, 0x0

    move-object/from16 v22, v12

    invoke-direct/range {v22 .. v30}, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;-><init>(IIIIIIILorg/jcodec/codecs/mpeg12/MPEGConst$1;)V

    const/16 v21, 0x13

    aput-object v12, v7, v21

    sput-object v7, Lorg/jcodec/codecs/mpeg12/MPEGConst;->mbTypeValBSpat:[Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    const-string v7, "001"

    filled-new-array {v0, v1, v7}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/jcodec/common/io/VLC;->createVLC([Ljava/lang/String;)Lorg/jcodec/common/io/VLC;

    move-result-object v0

    sput-object v0, Lorg/jcodec/codecs/mpeg12/MPEGConst;->vlcMBTypeSNR:Lorg/jcodec/common/io/VLC;

    new-array v0, v8, [Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    new-instance v1, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    const/16 v22, 0x0

    const/16 v25, 0x1

    const/16 v26, 0x0

    const/16 v29, 0x0

    move-object/from16 v21, v1

    invoke-direct/range {v21 .. v29}, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;-><init>(IIIIIIILorg/jcodec/codecs/mpeg12/MPEGConst$1;)V

    aput-object v1, v0, v4

    new-instance v1, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    const/16 v33, 0x0

    const/16 v36, 0x0

    move-object/from16 v30, v1

    invoke-direct/range {v30 .. v38}, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;-><init>(IIIIIIILorg/jcodec/codecs/mpeg12/MPEGConst$1;)V

    aput-object v1, v0, v6

    new-instance v1, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    const/16 v25, 0x0

    move-object/from16 v21, v1

    invoke-direct/range {v21 .. v29}, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;-><init>(IIIIIIILorg/jcodec/codecs/mpeg12/MPEGConst$1;)V

    aput-object v1, v0, v2

    sput-object v0, Lorg/jcodec/codecs/mpeg12/MPEGConst;->mbTypeValSNR:[Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    const-string v30, "000000001"

    const-string v31, "01011"

    const-string v32, "01001"

    const-string v33, "001101"

    const-string v34, "1101"

    const-string v35, "0010111"

    const-string v36, "0010011"

    const-string v37, "00011111"

    const-string v38, "1100"

    const-string v39, "0010110"

    const-string v40, "0010010"

    const-string v41, "00011110"

    const-string v42, "10011"

    const-string v43, "00011011"

    const-string v44, "00010111"

    const-string v45, "00010011"

    const-string v46, "1011"

    const-string v47, "0010101"

    const-string v48, "0010001"

    const-string v49, "00011101"

    const-string v50, "10001"

    const-string v51, "00011001"

    const-string v52, "00010101"

    const-string v53, "00010001"

    const-string v54, "001111"

    const-string v55, "00001111"

    const-string v56, "00001101"

    const-string v57, "000000011"

    const-string v58, "01111"

    const-string v59, "00001011"

    const-string v60, "00000111"

    const-string v61, "000000111"

    const-string v62, "1010"

    const-string v63, "0010100"

    const-string v64, "0010000"

    const-string v65, "00011100"

    const-string v66, "001110"

    const-string v67, "00001110"

    const-string v68, "00001100"

    const-string v69, "000000010"

    const-string v70, "10000"

    const-string v71, "00011000"

    const-string v72, "00010100"

    const-string v73, "00010000"

    const-string v74, "01110"

    const-string v75, "00001010"

    const-string v76, "00000110"

    const-string v77, "000000110"

    const-string v78, "10010"

    const-string v79, "00011010"

    const-string v80, "00010110"

    const-string v81, "00010010"

    const-string v82, "01101"

    const-string v83, "00001001"

    const-string v84, "00000101"

    const-string v85, "000000101"

    const-string v86, "01100"

    const-string v87, "00001000"

    const-string v88, "00000100"

    const-string v89, "000000100"

    const-string v90, "111"

    const-string v91, "01010"

    const-string v92, "01000"

    const-string v93, "001100"

    filled-new-array/range {v30 .. v93}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/jcodec/common/io/VLC;->createVLC([Ljava/lang/String;)Lorg/jcodec/common/io/VLC;

    move-result-object v0

    sput-object v0, Lorg/jcodec/codecs/mpeg12/MPEGConst;->vlcCBP:Lorg/jcodec/common/io/VLC;

    const-string v21, "1"

    const-string v22, "01"

    const-string v23, "001"

    const-string v24, "0001"

    const-string v25, "000011"

    const-string v26, "0000101"

    const-string v27, "0000100"

    const-string v28, "0000011"

    const-string v29, "000001011"

    const-string v30, "000001010"

    const-string v31, "000001001"

    const-string v32, "0000010001"

    const-string v33, "0000010000"

    const-string v34, "0000001111"

    const-string v35, "0000001110"

    const-string v36, "0000001101"

    const-string v37, "0000001100"

    filled-new-array/range {v21 .. v37}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/jcodec/common/io/VLC;->createVLC([Ljava/lang/String;)Lorg/jcodec/common/io/VLC;

    move-result-object v0

    sput-object v0, Lorg/jcodec/codecs/mpeg12/MPEGConst;->vlcMotionCode:Lorg/jcodec/common/io/VLC;

    const-string v0, "0"

    const-string v1, "10"

    const-string v7, "11"

    filled-new-array {v7, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/jcodec/common/io/VLC;->createVLC([Ljava/lang/String;)Lorg/jcodec/common/io/VLC;

    move-result-object v0

    sput-object v0, Lorg/jcodec/codecs/mpeg12/MPEGConst;->vlcDualPrime:Lorg/jcodec/common/io/VLC;

    const-string v21, "100"

    const-string v22, "00"

    const-string v23, "01"

    const-string v24, "101"

    const-string v25, "110"

    const-string v26, "1110"

    const-string v27, "11110"

    const-string v28, "111110"

    const-string v29, "1111110"

    const-string v30, "11111110"

    const-string v31, "111111110"

    const-string v32, "111111111"

    filled-new-array/range {v21 .. v32}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/jcodec/common/io/VLC;->createVLC([Ljava/lang/String;)Lorg/jcodec/common/io/VLC;

    move-result-object v0

    sput-object v0, Lorg/jcodec/codecs/mpeg12/MPEGConst;->vlcDCSizeLuma:Lorg/jcodec/common/io/VLC;

    const-string v21, "00"

    const-string v22, "01"

    const-string v23, "10"

    const-string v24, "110"

    const-string v25, "1110"

    const-string v26, "11110"

    const-string v27, "111110"

    const-string v28, "1111110"

    const-string v29, "11111110"

    const-string v30, "111111110"

    const-string v31, "1111111110"

    const-string v32, "1111111111"

    filled-new-array/range {v21 .. v32}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/jcodec/common/io/VLC;->createVLC([Ljava/lang/String;)Lorg/jcodec/common/io/VLC;

    move-result-object v0

    sput-object v0, Lorg/jcodec/codecs/mpeg12/MPEGConst;->vlcDCSizeChroma:Lorg/jcodec/common/io/VLC;

    new-instance v0, Lorg/jcodec/common/io/VLCBuilder;

    invoke-direct {v0}, Lorg/jcodec/common/io/VLCBuilder;-><init>()V

    const/16 v1, 0x801

    const-string v7, "000001"

    invoke-virtual {v0, v1, v7}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x800

    const-string v7, "10"

    invoke-virtual {v0, v1, v7}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v1, "11"

    invoke-virtual {v0, v6, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x41

    const-string v7, "011"

    invoke-virtual {v0, v1, v7}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v1, "0100"

    invoke-virtual {v0, v2, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x81

    const-string v7, "0101"

    invoke-virtual {v0, v1, v7}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v1, "00101"

    invoke-virtual {v0, v8, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xc1

    const-string v7, "00111"

    invoke-virtual {v0, v1, v7}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x101

    const-string v7, "00110"

    invoke-virtual {v0, v1, v7}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x42

    const-string v7, "000110"

    invoke-virtual {v0, v1, v7}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x141

    const-string v7, "000111"

    invoke-virtual {v0, v1, v7}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x181

    const-string v7, "000101"

    invoke-virtual {v0, v1, v7}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x1c1

    const-string v7, "000100"

    invoke-virtual {v0, v1, v7}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v1, "0000110"

    invoke-virtual {v0, v9, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x82

    const-string v7, "0000100"

    invoke-virtual {v0, v1, v7}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x201

    const-string v7, "0000111"

    invoke-virtual {v0, v1, v7}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x241

    const-string v7, "0000101"

    invoke-virtual {v0, v1, v7}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v1, "00100110"

    invoke-virtual {v0, v10, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v1, "00100001"

    invoke-virtual {v0, v11, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x43

    const-string v7, "00100101"

    invoke-virtual {v0, v1, v7}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xc2

    const-string v7, "00100100"

    invoke-virtual {v0, v1, v7}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x281

    const-string v7, "00100111"

    invoke-virtual {v0, v1, v7}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x2c1

    const-string v7, "00100011"

    invoke-virtual {v0, v1, v7}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x301

    const-string v7, "00100010"

    invoke-virtual {v0, v1, v7}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x341

    const-string v7, "00100000"

    invoke-virtual {v0, v1, v7}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v1, "0000001010"

    invoke-virtual {v0, v3, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x44

    const-string v7, "0000001100"

    invoke-virtual {v0, v1, v7}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x83

    const-string v7, "0000001011"

    invoke-virtual {v0, v1, v7}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x102

    const-string v7, "0000001111"

    invoke-virtual {v0, v1, v7}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x142

    const-string v7, "0000001001"

    invoke-virtual {v0, v1, v7}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x381

    const-string v7, "0000001110"

    invoke-virtual {v0, v1, v7}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x3c1

    const-string v7, "0000001101"

    invoke-virtual {v0, v1, v7}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x401

    const-string v7, "0000001000"

    invoke-virtual {v0, v1, v7}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v1, "000000011101"

    invoke-virtual {v0, v13, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v1, "000000011000"

    invoke-virtual {v0, v14, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v1, "000000010011"

    invoke-virtual {v0, v15, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v1, "000000010000"

    const/16 v7, 0xb

    invoke-virtual {v0, v7, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x45

    const-string v7, "000000011011"

    invoke-virtual {v0, v1, v7}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x84

    const-string v7, "000000010100"

    invoke-virtual {v0, v1, v7}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xc3

    const-string v7, "000000011100"

    invoke-virtual {v0, v1, v7}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x103

    const-string v7, "000000010010"

    invoke-virtual {v0, v1, v7}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x182

    const-string v7, "000000011110"

    invoke-virtual {v0, v1, v7}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x1c2

    const-string v7, "000000010101"

    invoke-virtual {v0, v1, v7}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x202

    const-string v7, "000000010001"

    invoke-virtual {v0, v1, v7}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x441

    const-string v7, "000000011111"

    invoke-virtual {v0, v1, v7}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x481

    const-string v7, "000000011010"

    invoke-virtual {v0, v1, v7}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x4c1

    const-string v7, "000000011001"

    invoke-virtual {v0, v1, v7}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x501

    const-string v7, "000000010111"

    invoke-virtual {v0, v1, v7}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x541

    const-string v7, "000000010110"

    invoke-virtual {v0, v1, v7}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v1, "0000000011010"

    const/16 v7, 0xc

    invoke-virtual {v0, v7, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v1, "0000000011001"

    const/16 v7, 0xd

    invoke-virtual {v0, v7, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v1, "0000000011000"

    const/16 v7, 0xe

    invoke-virtual {v0, v7, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v1, "0000000010111"

    invoke-virtual {v0, v5, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x46

    const-string v7, "0000000010110"

    invoke-virtual {v0, v1, v7}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x47

    const-string v7, "0000000010101"

    invoke-virtual {v0, v1, v7}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x85

    const-string v7, "0000000010100"

    invoke-virtual {v0, v1, v7}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xc4

    const-string v7, "0000000010011"

    invoke-virtual {v0, v1, v7}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x143

    const-string v7, "0000000010010"

    invoke-virtual {v0, v1, v7}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x242

    const-string v7, "0000000010001"

    invoke-virtual {v0, v1, v7}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x282

    const-string v7, "0000000010000"

    invoke-virtual {v0, v1, v7}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x581

    const-string v7, "0000000011111"

    invoke-virtual {v0, v1, v7}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x5c1

    const-string v7, "0000000011110"

    invoke-virtual {v0, v1, v7}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x601

    const-string v7, "0000000011101"

    invoke-virtual {v0, v1, v7}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x641

    const-string v7, "0000000011100"

    invoke-virtual {v0, v1, v7}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x681

    const-string v7, "0000000011011"

    invoke-virtual {v0, v1, v7}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v1, "00000000011111"

    const/16 v7, 0x10

    invoke-virtual {v0, v7, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x11

    const-string v7, "00000000011110"

    invoke-virtual {v0, v1, v7}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x12

    const-string v7, "00000000011101"

    invoke-virtual {v0, v1, v7}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x13

    const-string v7, "00000000011100"

    invoke-virtual {v0, v1, v7}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x14

    const-string v7, "00000000011011"

    invoke-virtual {v0, v1, v7}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x15

    const-string v7, "00000000011010"

    invoke-virtual {v0, v1, v7}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x16

    const-string v7, "00000000011001"

    invoke-virtual {v0, v1, v7}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x17

    const-string v7, "00000000011000"

    invoke-virtual {v0, v1, v7}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x18

    const-string v7, "00000000010111"

    invoke-virtual {v0, v1, v7}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x19

    const-string v7, "00000000010110"

    invoke-virtual {v0, v1, v7}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x1a

    const-string v7, "00000000010101"

    invoke-virtual {v0, v1, v7}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x1b

    const-string v7, "00000000010100"

    invoke-virtual {v0, v1, v7}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v1, "00000000010011"

    const/16 v7, 0x1c

    invoke-virtual {v0, v7, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x1d

    const-string v12, "00000000010010"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x1e

    const-string v12, "00000000010001"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x1f

    const-string v12, "00000000010000"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v1, "000000000011000"

    const/16 v12, 0x20

    invoke-virtual {v0, v12, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x21

    const-string v4, "000000000010111"

    invoke-virtual {v0, v1, v4}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x22

    const-string v4, "000000000010110"

    invoke-virtual {v0, v1, v4}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x23

    const-string v4, "000000000010101"

    invoke-virtual {v0, v1, v4}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x24

    const-string v4, "000000000010100"

    invoke-virtual {v0, v1, v4}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x25

    const-string v4, "000000000010011"

    invoke-virtual {v0, v1, v4}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x26

    const-string v4, "000000000010010"

    invoke-virtual {v0, v1, v4}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x27

    const-string v4, "000000000010001"

    invoke-virtual {v0, v1, v4}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x28

    const-string v4, "000000000010000"

    invoke-virtual {v0, v1, v4}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x48

    const-string v4, "000000000011111"

    invoke-virtual {v0, v1, v4}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x49

    const-string v4, "000000000011110"

    invoke-virtual {v0, v1, v4}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x4a

    const-string v4, "000000000011101"

    invoke-virtual {v0, v1, v4}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x4b

    const-string v4, "000000000011100"

    invoke-virtual {v0, v1, v4}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x4c

    const-string v4, "000000000011011"

    invoke-virtual {v0, v1, v4}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x4d

    const-string v4, "000000000011010"

    invoke-virtual {v0, v1, v4}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x4e

    const-string v4, "000000000011001"

    invoke-virtual {v0, v1, v4}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x4f

    const-string v4, "0000000000010011"

    invoke-virtual {v0, v1, v4}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x50

    const-string v4, "0000000000010010"

    invoke-virtual {v0, v1, v4}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x51

    const-string v4, "0000000000010001"

    invoke-virtual {v0, v1, v4}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x52

    const-string v4, "0000000000010000"

    invoke-virtual {v0, v1, v4}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x183

    const-string v4, "0000000000010100"

    invoke-virtual {v0, v1, v4}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x2c2

    const-string v4, "0000000000011010"

    invoke-virtual {v0, v1, v4}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x302

    const-string v4, "0000000000011001"

    invoke-virtual {v0, v1, v4}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x342

    const-string v4, "0000000000011000"

    invoke-virtual {v0, v1, v4}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x382

    const-string v4, "0000000000010111"

    invoke-virtual {v0, v1, v4}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x3c2

    const-string v4, "0000000000010110"

    invoke-virtual {v0, v1, v4}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x402

    const-string v4, "0000000000010101"

    invoke-virtual {v0, v1, v4}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x6c1

    const-string v4, "0000000000011111"

    invoke-virtual {v0, v1, v4}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x701

    const-string v4, "0000000000011110"

    invoke-virtual {v0, v1, v4}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x741

    const-string v4, "0000000000011101"

    invoke-virtual {v0, v1, v4}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x781

    const-string v4, "0000000000011100"

    invoke-virtual {v0, v1, v4}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x7c1

    const-string v4, "0000000000011011"

    invoke-virtual {v0, v1, v4}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-virtual {v0}, Lorg/jcodec/common/io/VLCBuilder;->getVLC()Lorg/jcodec/common/io/VLC;

    move-result-object v0

    sput-object v0, Lorg/jcodec/codecs/mpeg12/MPEGConst;->vlcCoeff0:Lorg/jcodec/common/io/VLC;

    new-instance v0, Lorg/jcodec/common/io/VLCBuilder;

    invoke-direct {v0}, Lorg/jcodec/common/io/VLCBuilder;-><init>()V

    const/16 v1, 0x801

    const-string v4, "000001"

    invoke-virtual {v0, v1, v4}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x800

    const-string v4, "0110"

    invoke-virtual {v0, v1, v4}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v1, "10"

    invoke-virtual {v0, v6, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x41

    const-string v4, "010"

    invoke-virtual {v0, v1, v4}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v1, "110"

    invoke-virtual {v0, v2, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x81

    const-string v4, "00101"

    invoke-virtual {v0, v1, v4}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v1, "0111"

    invoke-virtual {v0, v8, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xc1

    const-string v4, "00111"

    invoke-virtual {v0, v1, v4}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x101

    const-string v4, "000110"

    invoke-virtual {v0, v1, v4}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x42

    const-string v4, "00110"

    invoke-virtual {v0, v1, v4}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x141

    const-string v4, "000111"

    invoke-virtual {v0, v1, v4}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x181

    const-string v4, "0000110"

    invoke-virtual {v0, v1, v4}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x1c1

    const-string v4, "0000100"

    invoke-virtual {v0, v1, v4}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v1, "11100"

    invoke-virtual {v0, v9, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x82

    const-string v4, "0000111"

    invoke-virtual {v0, v1, v4}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x201

    const-string v4, "0000101"

    invoke-virtual {v0, v1, v4}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x241

    const-string v4, "1111000"

    invoke-virtual {v0, v1, v4}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v1, "11101"

    invoke-virtual {v0, v10, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v1, "000101"

    invoke-virtual {v0, v11, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x43

    const-string v4, "1111001"

    invoke-virtual {v0, v1, v4}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xc2

    const-string v4, "00100110"

    invoke-virtual {v0, v1, v4}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x281

    const-string v4, "1111010"

    invoke-virtual {v0, v1, v4}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x2c1

    const-string v4, "00100001"

    invoke-virtual {v0, v1, v4}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x301

    const-string v4, "00100101"

    invoke-virtual {v0, v1, v4}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x341

    const-string v4, "00100100"

    invoke-virtual {v0, v1, v4}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v1, "000100"

    invoke-virtual {v0, v3, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x44

    const-string v3, "00100111"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x83

    const-string v3, "11111100"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x102

    const-string v3, "11111101"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x142

    const-string v3, "000000100"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x381

    const-string v3, "000000101"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x3c1

    const-string v3, "000000111"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x401

    const-string v3, "0000001101"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v1, "1111011"

    invoke-virtual {v0, v13, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v1, "1111100"

    invoke-virtual {v0, v14, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v1, "00100011"

    invoke-virtual {v0, v15, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v1, "00100010"

    const/16 v3, 0xb

    invoke-virtual {v0, v3, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x45

    const-string v3, "00100000"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x84

    const-string v3, "0000001100"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xc3

    const-string v3, "000000011100"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x103

    const-string v3, "000000010010"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x182

    const-string v3, "000000011110"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x1c2

    const-string v3, "000000010101"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x202

    const-string v3, "000000010001"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x441

    const-string v3, "000000011111"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x481

    const-string v3, "000000011010"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x4c1

    const-string v3, "000000011001"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x501

    const-string v3, "000000010111"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x541

    const-string v3, "000000010110"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v1, "11111010"

    const/16 v3, 0xc

    invoke-virtual {v0, v3, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v1, "11111011"

    const/16 v3, 0xd

    invoke-virtual {v0, v3, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v1, "11111110"

    const/16 v3, 0xe

    invoke-virtual {v0, v3, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v1, "11111111"

    invoke-virtual {v0, v5, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x46

    const-string v3, "0000000010110"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x47

    const-string v3, "0000000010101"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x85

    const-string v3, "0000000010100"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xc4

    const-string v3, "0000000010011"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x143

    const-string v3, "0000000010010"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x242

    const-string v3, "0000000010001"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x282

    const-string v3, "0000000010000"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x581

    const-string v3, "0000000011111"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x5c1

    const-string v3, "0000000011110"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x601

    const-string v3, "0000000011101"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x641

    const-string v3, "0000000011100"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x681

    const-string v3, "0000000011011"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v1, "00000000011111"

    const/16 v3, 0x10

    invoke-virtual {v0, v3, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x11

    const-string v3, "00000000011110"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x12

    const-string v3, "00000000011101"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x13

    const-string v3, "00000000011100"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x14

    const-string v3, "00000000011011"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x15

    const-string v3, "00000000011010"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x16

    const-string v3, "00000000011001"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x17

    const-string v3, "00000000011000"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x18

    const-string v3, "00000000010111"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x19

    const-string v3, "00000000010110"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x1a

    const-string v3, "00000000010101"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x1b

    const-string v3, "00000000010100"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v1, "00000000010011"

    invoke-virtual {v0, v7, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x1d

    const-string v3, "00000000010010"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x1e

    const-string v3, "00000000010001"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x1f

    const-string v3, "00000000010000"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v1, "000000000011000"

    invoke-virtual {v0, v12, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x21

    const-string v3, "000000000010111"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x22

    const-string v3, "000000000010110"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x23

    const-string v3, "000000000010101"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x24

    const-string v3, "000000000010100"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x25

    const-string v3, "000000000010011"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x26

    const-string v3, "000000000010010"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x27

    const-string v3, "000000000010001"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x28

    const-string v3, "000000000010000"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x48

    const-string v3, "000000000011111"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x49

    const-string v3, "000000000011110"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x4a

    const-string v3, "000000000011101"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x4b

    const-string v3, "000000000011100"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x4c

    const-string v3, "000000000011011"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x4d

    const-string v3, "000000000011010"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x4e

    const-string v3, "000000000011001"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x4f

    const-string v3, "0000000000010011"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x50

    const-string v3, "0000000000010010"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x51

    const-string v3, "0000000000010001"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x52

    const-string v3, "0000000000010000"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x183

    const-string v3, "0000000000010100"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x2c2

    const-string v3, "0000000000011010"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x302

    const-string v3, "0000000000011001"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x342

    const-string v3, "0000000000011000"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x382

    const-string v3, "0000000000010111"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x3c2

    const-string v3, "0000000000010110"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x402

    const-string v3, "0000000000010101"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x6c1

    const-string v3, "0000000000011111"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x701

    const-string v3, "0000000000011110"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x741

    const-string v3, "0000000000011101"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x781

    const-string v3, "0000000000011100"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x7c1

    const-string v3, "0000000000011011"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-virtual {v0}, Lorg/jcodec/common/io/VLCBuilder;->getVLC()Lorg/jcodec/common/io/VLC;

    move-result-object v0

    sput-object v0, Lorg/jcodec/codecs/mpeg12/MPEGConst;->vlcCoeff1:Lorg/jcodec/common/io/VLC;

    new-array v0, v12, [I

    fill-array-data v0, :array_0

    sput-object v0, Lorg/jcodec/codecs/mpeg12/MPEGConst;->qScaleTab1:[I

    new-array v0, v12, [I

    fill-array-data v0, :array_1

    sput-object v0, Lorg/jcodec/codecs/mpeg12/MPEGConst;->qScaleTab2:[I

    const/16 v0, 0x40

    new-array v1, v0, [I

    fill-array-data v1, :array_2

    sput-object v1, Lorg/jcodec/codecs/mpeg12/MPEGConst;->defaultQMatIntra:[I

    new-array v1, v0, [I

    fill-array-data v1, :array_3

    sput-object v1, Lorg/jcodec/codecs/mpeg12/MPEGConst;->defaultQMatInter:[I

    new-array v1, v2, [[I

    new-array v2, v0, [I

    fill-array-data v2, :array_4

    const/4 v3, 0x0

    aput-object v2, v1, v3

    new-array v0, v0, [I

    fill-array-data v0, :array_5

    aput-object v0, v1, v6

    sput-object v1, Lorg/jcodec/codecs/mpeg12/MPEGConst;->scan:[[I

    const/16 v0, 0xc

    new-array v0, v0, [I

    fill-array-data v0, :array_6

    sput-object v0, Lorg/jcodec/codecs/mpeg12/MPEGConst;->BLOCK_TO_CC:[I

    new-array v0, v7, [I

    fill-array-data v0, :array_7

    sput-object v0, Lorg/jcodec/codecs/mpeg12/MPEGConst;->BLOCK_POS_X:[I

    new-array v0, v7, [I

    fill-array-data v0, :array_8

    sput-object v0, Lorg/jcodec/codecs/mpeg12/MPEGConst;->BLOCK_POS_Y:[I

    new-array v0, v7, [I

    fill-array-data v0, :array_9

    sput-object v0, Lorg/jcodec/codecs/mpeg12/MPEGConst;->STEP_Y:[I

    new-array v0, v9, [I

    fill-array-data v0, :array_a

    sput-object v0, Lorg/jcodec/codecs/mpeg12/MPEGConst;->SQUEEZE_X:[I

    new-array v0, v9, [I

    fill-array-data v0, :array_b

    sput-object v0, Lorg/jcodec/codecs/mpeg12/MPEGConst;->SQUEEZE_Y:[I

    return-void

    :array_0
    .array-data 4
        0x0
        0x2
        0x4
        0x6
        0x8
        0xa
        0xc
        0xe
        0x10
        0x12
        0x14
        0x16
        0x18
        0x1a
        0x1c
        0x1e
        0x20
        0x22
        0x24
        0x26
        0x28
        0x2a
        0x2c
        0x2e
        0x30
        0x32
        0x34
        0x36
        0x38
        0x3a
        0x3c
        0x3e
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x1
        0x2
        0x3
        0x4
        0x5
        0x6
        0x7
        0x8
        0xa
        0xc
        0xe
        0x10
        0x12
        0x14
        0x16
        0x18
        0x1c
        0x20
        0x24
        0x28
        0x2c
        0x30
        0x34
        0x38
        0x40
        0x48
        0x50
        0x58
        0x60
        0x68
        0x70
    .end array-data

    :array_2
    .array-data 4
        0x8
        0x10
        0x13
        0x16
        0x1a
        0x1b
        0x1d
        0x22
        0x10
        0x10
        0x16
        0x18
        0x1b
        0x1d
        0x22
        0x25
        0x13
        0x16
        0x1a
        0x1b
        0x1d
        0x22
        0x22
        0x26
        0x16
        0x16
        0x1a
        0x1b
        0x1d
        0x22
        0x25
        0x28
        0x16
        0x1a
        0x1b
        0x1d
        0x20
        0x23
        0x28
        0x30
        0x1a
        0x1b
        0x1d
        0x20
        0x23
        0x28
        0x30
        0x3a
        0x1a
        0x1b
        0x1d
        0x22
        0x26
        0x2e
        0x38
        0x45
        0x1b
        0x1d
        0x23
        0x26
        0x2e
        0x38
        0x45
        0x53
    .end array-data

    :array_3
    .array-data 4
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
    .end array-data

    :array_4
    .array-data 4
        0x0
        0x1
        0x8
        0x10
        0x9
        0x2
        0x3
        0xa
        0x11
        0x18
        0x20
        0x19
        0x12
        0xb
        0x4
        0x5
        0xc
        0x13
        0x1a
        0x21
        0x28
        0x30
        0x29
        0x22
        0x1b
        0x14
        0xd
        0x6
        0x7
        0xe
        0x15
        0x1c
        0x23
        0x2a
        0x31
        0x38
        0x39
        0x32
        0x2b
        0x24
        0x1d
        0x16
        0xf
        0x17
        0x1e
        0x25
        0x2c
        0x33
        0x3a
        0x3b
        0x34
        0x2d
        0x26
        0x1f
        0x27
        0x2e
        0x35
        0x3c
        0x3d
        0x36
        0x2f
        0x37
        0x3e
        0x3f
    .end array-data

    :array_5
    .array-data 4
        0x0
        0x8
        0x10
        0x18
        0x1
        0x9
        0x2
        0xa
        0x11
        0x19
        0x20
        0x28
        0x30
        0x38
        0x39
        0x31
        0x29
        0x21
        0x1a
        0x12
        0x3
        0xb
        0x4
        0xc
        0x13
        0x1b
        0x22
        0x2a
        0x32
        0x3a
        0x23
        0x2b
        0x33
        0x3b
        0x14
        0x1c
        0x5
        0xd
        0x6
        0xe
        0x15
        0x1d
        0x24
        0x2c
        0x34
        0x3c
        0x25
        0x2d
        0x35
        0x3d
        0x16
        0x1e
        0x7
        0xf
        0x17
        0x1f
        0x26
        0x2e
        0x36
        0x3e
        0x27
        0x2f
        0x37
        0x3f
    .end array-data

    :array_6
    .array-data 4
        0x0
        0x0
        0x0
        0x0
        0x1
        0x2
        0x1
        0x2
        0x1
        0x2
        0x1
        0x2
    .end array-data

    :array_7
    .array-data 4
        0x0
        0x8
        0x0
        0x8
        0x0
        0x0
        0x0
        0x0
        0x8
        0x8
        0x8
        0x8
        0x0
        0x0
        0x0
        0x0
        0x0
        0x8
        0x0
        0x8
        0x0
        0x0
        0x0
        0x0
        0x8
        0x8
        0x8
        0x8
    .end array-data

    :array_8
    .array-data 4
        0x0
        0x0
        0x8
        0x8
        0x0
        0x0
        0x8
        0x8
        0x0
        0x0
        0x8
        0x8
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x1
        0x1
        0x0
        0x0
        0x1
        0x1
        0x0
        0x0
        0x1
        0x1
    .end array-data

    :array_9
    .array-data 4
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
    .end array-data

    :array_a
    .array-data 4
        0x0
        0x1
        0x1
        0x0
    .end array-data

    :array_b
    .array-data 4
        0x0
        0x1
        0x0
        0x0
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
