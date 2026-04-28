.class public final enum Lorg/jcodec/codecs/aac/ObjectType;
.super Ljava/lang/Enum;
.source "ObjectType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/jcodec/codecs/aac/ObjectType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/jcodec/codecs/aac/ObjectType;

.field public static final enum AOT_AAC_LC:Lorg/jcodec/codecs/aac/ObjectType;

.field public static final enum AOT_AAC_LTP:Lorg/jcodec/codecs/aac/ObjectType;

.field public static final enum AOT_AAC_MAIN:Lorg/jcodec/codecs/aac/ObjectType;

.field public static final enum AOT_AAC_SCALABLE:Lorg/jcodec/codecs/aac/ObjectType;

.field public static final enum AOT_AAC_SSR:Lorg/jcodec/codecs/aac/ObjectType;

.field public static final enum AOT_ALS:Lorg/jcodec/codecs/aac/ObjectType;

.field public static final enum AOT_CELP:Lorg/jcodec/codecs/aac/ObjectType;

.field public static final enum AOT_DST:Lorg/jcodec/codecs/aac/ObjectType;

.field public static final enum AOT_ER_AAC_ELD:Lorg/jcodec/codecs/aac/ObjectType;

.field public static final enum AOT_ER_AAC_LC:Lorg/jcodec/codecs/aac/ObjectType;

.field public static final enum AOT_ER_AAC_LD:Lorg/jcodec/codecs/aac/ObjectType;

.field public static final enum AOT_ER_AAC_LTP:Lorg/jcodec/codecs/aac/ObjectType;

.field public static final enum AOT_ER_AAC_SCALABLE:Lorg/jcodec/codecs/aac/ObjectType;

.field public static final enum AOT_ER_BSAC:Lorg/jcodec/codecs/aac/ObjectType;

.field public static final enum AOT_ER_CELP:Lorg/jcodec/codecs/aac/ObjectType;

.field public static final enum AOT_ER_HILN:Lorg/jcodec/codecs/aac/ObjectType;

.field public static final enum AOT_ER_HVXC:Lorg/jcodec/codecs/aac/ObjectType;

.field public static final enum AOT_ER_PARAM:Lorg/jcodec/codecs/aac/ObjectType;

.field public static final enum AOT_ER_TWINVQ:Lorg/jcodec/codecs/aac/ObjectType;

.field public static final enum AOT_ESCAPE:Lorg/jcodec/codecs/aac/ObjectType;

.field public static final enum AOT_HVXC:Lorg/jcodec/codecs/aac/ObjectType;

.field public static final enum AOT_L1:Lorg/jcodec/codecs/aac/ObjectType;

.field public static final enum AOT_L2:Lorg/jcodec/codecs/aac/ObjectType;

.field public static final enum AOT_L3:Lorg/jcodec/codecs/aac/ObjectType;

.field public static final enum AOT_LD_SURROUND:Lorg/jcodec/codecs/aac/ObjectType;

.field public static final enum AOT_MAINSYNTH:Lorg/jcodec/codecs/aac/ObjectType;

.field public static final enum AOT_MIDI:Lorg/jcodec/codecs/aac/ObjectType;

.field public static final enum AOT_NULL:Lorg/jcodec/codecs/aac/ObjectType;

.field public static final enum AOT_PS:Lorg/jcodec/codecs/aac/ObjectType;

.field public static final enum AOT_SAFX:Lorg/jcodec/codecs/aac/ObjectType;

.field public static final enum AOT_SAOC:Lorg/jcodec/codecs/aac/ObjectType;

.field public static final enum AOT_SBR:Lorg/jcodec/codecs/aac/ObjectType;

.field public static final enum AOT_SLS:Lorg/jcodec/codecs/aac/ObjectType;

.field public static final enum AOT_SLS_NON_CORE:Lorg/jcodec/codecs/aac/ObjectType;

.field public static final enum AOT_SMR_MAIN:Lorg/jcodec/codecs/aac/ObjectType;

.field public static final enum AOT_SMR_SIMPLE:Lorg/jcodec/codecs/aac/ObjectType;

.field public static final enum AOT_SSC:Lorg/jcodec/codecs/aac/ObjectType;

.field public static final enum AOT_SURROUND:Lorg/jcodec/codecs/aac/ObjectType;

.field public static final enum AOT_TTSI:Lorg/jcodec/codecs/aac/ObjectType;

.field public static final enum AOT_TWINVQ:Lorg/jcodec/codecs/aac/ObjectType;

.field public static final enum AOT_USAC:Lorg/jcodec/codecs/aac/ObjectType;

.field public static final enum AOT_USAC_NOSBR:Lorg/jcodec/codecs/aac/ObjectType;

.field public static final enum AOT_WAVESYNTH:Lorg/jcodec/codecs/aac/ObjectType;

.field public static final enum CRAP1:Lorg/jcodec/codecs/aac/ObjectType;

.field public static final enum CRAP2:Lorg/jcodec/codecs/aac/ObjectType;

.field public static final enum CRAP3:Lorg/jcodec/codecs/aac/ObjectType;


# direct methods
.method static constructor <clinit>()V
    .locals 48

    new-instance v0, Lorg/jcodec/codecs/aac/ObjectType;

    const-string v1, "AOT_NULL"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/jcodec/codecs/aac/ObjectType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/jcodec/codecs/aac/ObjectType;->AOT_NULL:Lorg/jcodec/codecs/aac/ObjectType;

    new-instance v1, Lorg/jcodec/codecs/aac/ObjectType;

    const-string v3, "AOT_AAC_MAIN"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/jcodec/codecs/aac/ObjectType;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lorg/jcodec/codecs/aac/ObjectType;->AOT_AAC_MAIN:Lorg/jcodec/codecs/aac/ObjectType;

    new-instance v3, Lorg/jcodec/codecs/aac/ObjectType;

    const-string v5, "AOT_AAC_LC"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lorg/jcodec/codecs/aac/ObjectType;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lorg/jcodec/codecs/aac/ObjectType;->AOT_AAC_LC:Lorg/jcodec/codecs/aac/ObjectType;

    new-instance v5, Lorg/jcodec/codecs/aac/ObjectType;

    const-string v7, "AOT_AAC_SSR"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lorg/jcodec/codecs/aac/ObjectType;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lorg/jcodec/codecs/aac/ObjectType;->AOT_AAC_SSR:Lorg/jcodec/codecs/aac/ObjectType;

    new-instance v7, Lorg/jcodec/codecs/aac/ObjectType;

    const-string v9, "AOT_AAC_LTP"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Lorg/jcodec/codecs/aac/ObjectType;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lorg/jcodec/codecs/aac/ObjectType;->AOT_AAC_LTP:Lorg/jcodec/codecs/aac/ObjectType;

    new-instance v9, Lorg/jcodec/codecs/aac/ObjectType;

    const-string v11, "AOT_SBR"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12}, Lorg/jcodec/codecs/aac/ObjectType;-><init>(Ljava/lang/String;I)V

    sput-object v9, Lorg/jcodec/codecs/aac/ObjectType;->AOT_SBR:Lorg/jcodec/codecs/aac/ObjectType;

    new-instance v11, Lorg/jcodec/codecs/aac/ObjectType;

    const-string v13, "AOT_AAC_SCALABLE"

    const/4 v14, 0x6

    invoke-direct {v11, v13, v14}, Lorg/jcodec/codecs/aac/ObjectType;-><init>(Ljava/lang/String;I)V

    sput-object v11, Lorg/jcodec/codecs/aac/ObjectType;->AOT_AAC_SCALABLE:Lorg/jcodec/codecs/aac/ObjectType;

    new-instance v13, Lorg/jcodec/codecs/aac/ObjectType;

    const-string v15, "AOT_TWINVQ"

    const/4 v14, 0x7

    invoke-direct {v13, v15, v14}, Lorg/jcodec/codecs/aac/ObjectType;-><init>(Ljava/lang/String;I)V

    sput-object v13, Lorg/jcodec/codecs/aac/ObjectType;->AOT_TWINVQ:Lorg/jcodec/codecs/aac/ObjectType;

    new-instance v15, Lorg/jcodec/codecs/aac/ObjectType;

    const-string v14, "AOT_CELP"

    const/16 v12, 0x8

    invoke-direct {v15, v14, v12}, Lorg/jcodec/codecs/aac/ObjectType;-><init>(Ljava/lang/String;I)V

    sput-object v15, Lorg/jcodec/codecs/aac/ObjectType;->AOT_CELP:Lorg/jcodec/codecs/aac/ObjectType;

    new-instance v14, Lorg/jcodec/codecs/aac/ObjectType;

    const-string v12, "AOT_HVXC"

    const/16 v10, 0x9

    invoke-direct {v14, v12, v10}, Lorg/jcodec/codecs/aac/ObjectType;-><init>(Ljava/lang/String;I)V

    sput-object v14, Lorg/jcodec/codecs/aac/ObjectType;->AOT_HVXC:Lorg/jcodec/codecs/aac/ObjectType;

    new-instance v12, Lorg/jcodec/codecs/aac/ObjectType;

    const-string v10, "CRAP1"

    const/16 v8, 0xa

    invoke-direct {v12, v10, v8}, Lorg/jcodec/codecs/aac/ObjectType;-><init>(Ljava/lang/String;I)V

    sput-object v12, Lorg/jcodec/codecs/aac/ObjectType;->CRAP1:Lorg/jcodec/codecs/aac/ObjectType;

    new-instance v10, Lorg/jcodec/codecs/aac/ObjectType;

    const-string v8, "CRAP2"

    const/16 v6, 0xb

    invoke-direct {v10, v8, v6}, Lorg/jcodec/codecs/aac/ObjectType;-><init>(Ljava/lang/String;I)V

    sput-object v10, Lorg/jcodec/codecs/aac/ObjectType;->CRAP2:Lorg/jcodec/codecs/aac/ObjectType;

    new-instance v8, Lorg/jcodec/codecs/aac/ObjectType;

    const-string v6, "AOT_TTSI"

    const/16 v4, 0xc

    invoke-direct {v8, v6, v4}, Lorg/jcodec/codecs/aac/ObjectType;-><init>(Ljava/lang/String;I)V

    sput-object v8, Lorg/jcodec/codecs/aac/ObjectType;->AOT_TTSI:Lorg/jcodec/codecs/aac/ObjectType;

    new-instance v6, Lorg/jcodec/codecs/aac/ObjectType;

    const-string v4, "AOT_MAINSYNTH"

    const/16 v2, 0xd

    invoke-direct {v6, v4, v2}, Lorg/jcodec/codecs/aac/ObjectType;-><init>(Ljava/lang/String;I)V

    sput-object v6, Lorg/jcodec/codecs/aac/ObjectType;->AOT_MAINSYNTH:Lorg/jcodec/codecs/aac/ObjectType;

    new-instance v4, Lorg/jcodec/codecs/aac/ObjectType;

    const-string v2, "AOT_WAVESYNTH"

    move-object/from16 v16, v6

    const/16 v6, 0xe

    invoke-direct {v4, v2, v6}, Lorg/jcodec/codecs/aac/ObjectType;-><init>(Ljava/lang/String;I)V

    sput-object v4, Lorg/jcodec/codecs/aac/ObjectType;->AOT_WAVESYNTH:Lorg/jcodec/codecs/aac/ObjectType;

    new-instance v2, Lorg/jcodec/codecs/aac/ObjectType;

    const-string v6, "AOT_MIDI"

    move-object/from16 v17, v4

    const/16 v4, 0xf

    invoke-direct {v2, v6, v4}, Lorg/jcodec/codecs/aac/ObjectType;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lorg/jcodec/codecs/aac/ObjectType;->AOT_MIDI:Lorg/jcodec/codecs/aac/ObjectType;

    new-instance v6, Lorg/jcodec/codecs/aac/ObjectType;

    const-string v4, "AOT_SAFX"

    move-object/from16 v18, v2

    const/16 v2, 0x10

    invoke-direct {v6, v4, v2}, Lorg/jcodec/codecs/aac/ObjectType;-><init>(Ljava/lang/String;I)V

    sput-object v6, Lorg/jcodec/codecs/aac/ObjectType;->AOT_SAFX:Lorg/jcodec/codecs/aac/ObjectType;

    new-instance v4, Lorg/jcodec/codecs/aac/ObjectType;

    const-string v2, "AOT_ER_AAC_LC"

    move-object/from16 v19, v6

    const/16 v6, 0x11

    invoke-direct {v4, v2, v6}, Lorg/jcodec/codecs/aac/ObjectType;-><init>(Ljava/lang/String;I)V

    sput-object v4, Lorg/jcodec/codecs/aac/ObjectType;->AOT_ER_AAC_LC:Lorg/jcodec/codecs/aac/ObjectType;

    new-instance v2, Lorg/jcodec/codecs/aac/ObjectType;

    const-string v6, "CRAP3"

    move-object/from16 v20, v4

    const/16 v4, 0x12

    invoke-direct {v2, v6, v4}, Lorg/jcodec/codecs/aac/ObjectType;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lorg/jcodec/codecs/aac/ObjectType;->CRAP3:Lorg/jcodec/codecs/aac/ObjectType;

    new-instance v6, Lorg/jcodec/codecs/aac/ObjectType;

    const-string v4, "AOT_ER_AAC_LTP"

    move-object/from16 v21, v2

    const/16 v2, 0x13

    invoke-direct {v6, v4, v2}, Lorg/jcodec/codecs/aac/ObjectType;-><init>(Ljava/lang/String;I)V

    sput-object v6, Lorg/jcodec/codecs/aac/ObjectType;->AOT_ER_AAC_LTP:Lorg/jcodec/codecs/aac/ObjectType;

    new-instance v4, Lorg/jcodec/codecs/aac/ObjectType;

    const-string v2, "AOT_ER_AAC_SCALABLE"

    move-object/from16 v22, v6

    const/16 v6, 0x14

    invoke-direct {v4, v2, v6}, Lorg/jcodec/codecs/aac/ObjectType;-><init>(Ljava/lang/String;I)V

    sput-object v4, Lorg/jcodec/codecs/aac/ObjectType;->AOT_ER_AAC_SCALABLE:Lorg/jcodec/codecs/aac/ObjectType;

    new-instance v2, Lorg/jcodec/codecs/aac/ObjectType;

    const-string v6, "AOT_ER_TWINVQ"

    move-object/from16 v23, v4

    const/16 v4, 0x15

    invoke-direct {v2, v6, v4}, Lorg/jcodec/codecs/aac/ObjectType;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lorg/jcodec/codecs/aac/ObjectType;->AOT_ER_TWINVQ:Lorg/jcodec/codecs/aac/ObjectType;

    new-instance v6, Lorg/jcodec/codecs/aac/ObjectType;

    const-string v4, "AOT_ER_BSAC"

    move-object/from16 v24, v2

    const/16 v2, 0x16

    invoke-direct {v6, v4, v2}, Lorg/jcodec/codecs/aac/ObjectType;-><init>(Ljava/lang/String;I)V

    sput-object v6, Lorg/jcodec/codecs/aac/ObjectType;->AOT_ER_BSAC:Lorg/jcodec/codecs/aac/ObjectType;

    new-instance v2, Lorg/jcodec/codecs/aac/ObjectType;

    const-string v4, "AOT_ER_AAC_LD"

    move-object/from16 v25, v6

    const/16 v6, 0x17

    invoke-direct {v2, v4, v6}, Lorg/jcodec/codecs/aac/ObjectType;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lorg/jcodec/codecs/aac/ObjectType;->AOT_ER_AAC_LD:Lorg/jcodec/codecs/aac/ObjectType;

    new-instance v4, Lorg/jcodec/codecs/aac/ObjectType;

    const-string v6, "AOT_ER_CELP"

    move-object/from16 v26, v2

    const/16 v2, 0x18

    invoke-direct {v4, v6, v2}, Lorg/jcodec/codecs/aac/ObjectType;-><init>(Ljava/lang/String;I)V

    sput-object v4, Lorg/jcodec/codecs/aac/ObjectType;->AOT_ER_CELP:Lorg/jcodec/codecs/aac/ObjectType;

    new-instance v2, Lorg/jcodec/codecs/aac/ObjectType;

    const-string v6, "AOT_ER_HVXC"

    move-object/from16 v27, v4

    const/16 v4, 0x19

    invoke-direct {v2, v6, v4}, Lorg/jcodec/codecs/aac/ObjectType;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lorg/jcodec/codecs/aac/ObjectType;->AOT_ER_HVXC:Lorg/jcodec/codecs/aac/ObjectType;

    new-instance v4, Lorg/jcodec/codecs/aac/ObjectType;

    const-string v6, "AOT_ER_HILN"

    move-object/from16 v28, v2

    const/16 v2, 0x1a

    invoke-direct {v4, v6, v2}, Lorg/jcodec/codecs/aac/ObjectType;-><init>(Ljava/lang/String;I)V

    sput-object v4, Lorg/jcodec/codecs/aac/ObjectType;->AOT_ER_HILN:Lorg/jcodec/codecs/aac/ObjectType;

    new-instance v2, Lorg/jcodec/codecs/aac/ObjectType;

    const-string v6, "AOT_ER_PARAM"

    move-object/from16 v29, v4

    const/16 v4, 0x1b

    invoke-direct {v2, v6, v4}, Lorg/jcodec/codecs/aac/ObjectType;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lorg/jcodec/codecs/aac/ObjectType;->AOT_ER_PARAM:Lorg/jcodec/codecs/aac/ObjectType;

    new-instance v4, Lorg/jcodec/codecs/aac/ObjectType;

    const-string v6, "AOT_SSC"

    move-object/from16 v30, v2

    const/16 v2, 0x1c

    invoke-direct {v4, v6, v2}, Lorg/jcodec/codecs/aac/ObjectType;-><init>(Ljava/lang/String;I)V

    sput-object v4, Lorg/jcodec/codecs/aac/ObjectType;->AOT_SSC:Lorg/jcodec/codecs/aac/ObjectType;

    new-instance v2, Lorg/jcodec/codecs/aac/ObjectType;

    const-string v6, "AOT_PS"

    move-object/from16 v31, v4

    const/16 v4, 0x1d

    invoke-direct {v2, v6, v4}, Lorg/jcodec/codecs/aac/ObjectType;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lorg/jcodec/codecs/aac/ObjectType;->AOT_PS:Lorg/jcodec/codecs/aac/ObjectType;

    new-instance v4, Lorg/jcodec/codecs/aac/ObjectType;

    const-string v6, "AOT_SURROUND"

    move-object/from16 v32, v2

    const/16 v2, 0x1e

    invoke-direct {v4, v6, v2}, Lorg/jcodec/codecs/aac/ObjectType;-><init>(Ljava/lang/String;I)V

    sput-object v4, Lorg/jcodec/codecs/aac/ObjectType;->AOT_SURROUND:Lorg/jcodec/codecs/aac/ObjectType;

    new-instance v2, Lorg/jcodec/codecs/aac/ObjectType;

    const-string v6, "AOT_ESCAPE"

    move-object/from16 v33, v4

    const/16 v4, 0x1f

    invoke-direct {v2, v6, v4}, Lorg/jcodec/codecs/aac/ObjectType;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lorg/jcodec/codecs/aac/ObjectType;->AOT_ESCAPE:Lorg/jcodec/codecs/aac/ObjectType;

    new-instance v4, Lorg/jcodec/codecs/aac/ObjectType;

    const-string v6, "AOT_L1"

    move-object/from16 v34, v2

    const/16 v2, 0x20

    invoke-direct {v4, v6, v2}, Lorg/jcodec/codecs/aac/ObjectType;-><init>(Ljava/lang/String;I)V

    sput-object v4, Lorg/jcodec/codecs/aac/ObjectType;->AOT_L1:Lorg/jcodec/codecs/aac/ObjectType;

    new-instance v2, Lorg/jcodec/codecs/aac/ObjectType;

    const-string v6, "AOT_L2"

    move-object/from16 v35, v4

    const/16 v4, 0x21

    invoke-direct {v2, v6, v4}, Lorg/jcodec/codecs/aac/ObjectType;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lorg/jcodec/codecs/aac/ObjectType;->AOT_L2:Lorg/jcodec/codecs/aac/ObjectType;

    new-instance v4, Lorg/jcodec/codecs/aac/ObjectType;

    const-string v6, "AOT_L3"

    move-object/from16 v36, v2

    const/16 v2, 0x22

    invoke-direct {v4, v6, v2}, Lorg/jcodec/codecs/aac/ObjectType;-><init>(Ljava/lang/String;I)V

    sput-object v4, Lorg/jcodec/codecs/aac/ObjectType;->AOT_L3:Lorg/jcodec/codecs/aac/ObjectType;

    new-instance v2, Lorg/jcodec/codecs/aac/ObjectType;

    const-string v6, "AOT_DST"

    move-object/from16 v37, v4

    const/16 v4, 0x23

    invoke-direct {v2, v6, v4}, Lorg/jcodec/codecs/aac/ObjectType;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lorg/jcodec/codecs/aac/ObjectType;->AOT_DST:Lorg/jcodec/codecs/aac/ObjectType;

    new-instance v4, Lorg/jcodec/codecs/aac/ObjectType;

    const-string v6, "AOT_ALS"

    move-object/from16 v38, v2

    const/16 v2, 0x24

    invoke-direct {v4, v6, v2}, Lorg/jcodec/codecs/aac/ObjectType;-><init>(Ljava/lang/String;I)V

    sput-object v4, Lorg/jcodec/codecs/aac/ObjectType;->AOT_ALS:Lorg/jcodec/codecs/aac/ObjectType;

    new-instance v2, Lorg/jcodec/codecs/aac/ObjectType;

    const-string v6, "AOT_SLS"

    move-object/from16 v39, v4

    const/16 v4, 0x25

    invoke-direct {v2, v6, v4}, Lorg/jcodec/codecs/aac/ObjectType;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lorg/jcodec/codecs/aac/ObjectType;->AOT_SLS:Lorg/jcodec/codecs/aac/ObjectType;

    new-instance v4, Lorg/jcodec/codecs/aac/ObjectType;

    const-string v6, "AOT_SLS_NON_CORE"

    move-object/from16 v40, v2

    const/16 v2, 0x26

    invoke-direct {v4, v6, v2}, Lorg/jcodec/codecs/aac/ObjectType;-><init>(Ljava/lang/String;I)V

    sput-object v4, Lorg/jcodec/codecs/aac/ObjectType;->AOT_SLS_NON_CORE:Lorg/jcodec/codecs/aac/ObjectType;

    new-instance v2, Lorg/jcodec/codecs/aac/ObjectType;

    const-string v6, "AOT_ER_AAC_ELD"

    move-object/from16 v41, v4

    const/16 v4, 0x27

    invoke-direct {v2, v6, v4}, Lorg/jcodec/codecs/aac/ObjectType;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lorg/jcodec/codecs/aac/ObjectType;->AOT_ER_AAC_ELD:Lorg/jcodec/codecs/aac/ObjectType;

    new-instance v4, Lorg/jcodec/codecs/aac/ObjectType;

    const-string v6, "AOT_SMR_SIMPLE"

    move-object/from16 v42, v2

    const/16 v2, 0x28

    invoke-direct {v4, v6, v2}, Lorg/jcodec/codecs/aac/ObjectType;-><init>(Ljava/lang/String;I)V

    sput-object v4, Lorg/jcodec/codecs/aac/ObjectType;->AOT_SMR_SIMPLE:Lorg/jcodec/codecs/aac/ObjectType;

    new-instance v2, Lorg/jcodec/codecs/aac/ObjectType;

    const-string v6, "AOT_SMR_MAIN"

    move-object/from16 v43, v4

    const/16 v4, 0x29

    invoke-direct {v2, v6, v4}, Lorg/jcodec/codecs/aac/ObjectType;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lorg/jcodec/codecs/aac/ObjectType;->AOT_SMR_MAIN:Lorg/jcodec/codecs/aac/ObjectType;

    new-instance v4, Lorg/jcodec/codecs/aac/ObjectType;

    const-string v6, "AOT_USAC_NOSBR"

    move-object/from16 v44, v2

    const/16 v2, 0x2a

    invoke-direct {v4, v6, v2}, Lorg/jcodec/codecs/aac/ObjectType;-><init>(Ljava/lang/String;I)V

    sput-object v4, Lorg/jcodec/codecs/aac/ObjectType;->AOT_USAC_NOSBR:Lorg/jcodec/codecs/aac/ObjectType;

    new-instance v2, Lorg/jcodec/codecs/aac/ObjectType;

    const-string v6, "AOT_SAOC"

    move-object/from16 v45, v4

    const/16 v4, 0x2b

    invoke-direct {v2, v6, v4}, Lorg/jcodec/codecs/aac/ObjectType;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lorg/jcodec/codecs/aac/ObjectType;->AOT_SAOC:Lorg/jcodec/codecs/aac/ObjectType;

    new-instance v4, Lorg/jcodec/codecs/aac/ObjectType;

    const-string v6, "AOT_LD_SURROUND"

    move-object/from16 v46, v2

    const/16 v2, 0x2c

    invoke-direct {v4, v6, v2}, Lorg/jcodec/codecs/aac/ObjectType;-><init>(Ljava/lang/String;I)V

    sput-object v4, Lorg/jcodec/codecs/aac/ObjectType;->AOT_LD_SURROUND:Lorg/jcodec/codecs/aac/ObjectType;

    new-instance v2, Lorg/jcodec/codecs/aac/ObjectType;

    const-string v6, "AOT_USAC"

    move-object/from16 v47, v4

    const/16 v4, 0x2d

    invoke-direct {v2, v6, v4}, Lorg/jcodec/codecs/aac/ObjectType;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lorg/jcodec/codecs/aac/ObjectType;->AOT_USAC:Lorg/jcodec/codecs/aac/ObjectType;

    const/16 v4, 0x2e

    new-array v4, v4, [Lorg/jcodec/codecs/aac/ObjectType;

    const/4 v6, 0x0

    aput-object v0, v4, v6

    const/4 v0, 0x1

    aput-object v1, v4, v0

    const/4 v0, 0x2

    aput-object v3, v4, v0

    const/4 v0, 0x3

    aput-object v5, v4, v0

    const/4 v0, 0x4

    aput-object v7, v4, v0

    const/4 v0, 0x5

    aput-object v9, v4, v0

    const/4 v0, 0x6

    aput-object v11, v4, v0

    const/4 v0, 0x7

    aput-object v13, v4, v0

    const/16 v0, 0x8

    aput-object v15, v4, v0

    const/16 v0, 0x9

    aput-object v14, v4, v0

    const/16 v0, 0xa

    aput-object v12, v4, v0

    const/16 v0, 0xb

    aput-object v10, v4, v0

    const/16 v0, 0xc

    aput-object v8, v4, v0

    const/16 v0, 0xd

    aput-object v16, v4, v0

    const/16 v0, 0xe

    aput-object v17, v4, v0

    const/16 v0, 0xf

    aput-object v18, v4, v0

    const/16 v0, 0x10

    aput-object v19, v4, v0

    const/16 v0, 0x11

    aput-object v20, v4, v0

    const/16 v0, 0x12

    aput-object v21, v4, v0

    const/16 v0, 0x13

    aput-object v22, v4, v0

    const/16 v0, 0x14

    aput-object v23, v4, v0

    const/16 v0, 0x15

    aput-object v24, v4, v0

    const/16 v0, 0x16

    aput-object v25, v4, v0

    const/16 v0, 0x17

    aput-object v26, v4, v0

    const/16 v0, 0x18

    aput-object v27, v4, v0

    const/16 v0, 0x19

    aput-object v28, v4, v0

    const/16 v0, 0x1a

    aput-object v29, v4, v0

    const/16 v0, 0x1b

    aput-object v30, v4, v0

    const/16 v0, 0x1c

    aput-object v31, v4, v0

    const/16 v0, 0x1d

    aput-object v32, v4, v0

    const/16 v0, 0x1e

    aput-object v33, v4, v0

    const/16 v0, 0x1f

    aput-object v34, v4, v0

    const/16 v0, 0x20

    aput-object v35, v4, v0

    const/16 v0, 0x21

    aput-object v36, v4, v0

    const/16 v0, 0x22

    aput-object v37, v4, v0

    const/16 v0, 0x23

    aput-object v38, v4, v0

    const/16 v0, 0x24

    aput-object v39, v4, v0

    const/16 v0, 0x25

    aput-object v40, v4, v0

    const/16 v0, 0x26

    aput-object v41, v4, v0

    const/16 v0, 0x27

    aput-object v42, v4, v0

    const/16 v0, 0x28

    aput-object v43, v4, v0

    const/16 v0, 0x29

    aput-object v44, v4, v0

    const/16 v0, 0x2a

    aput-object v45, v4, v0

    const/16 v0, 0x2b

    aput-object v46, v4, v0

    const/16 v0, 0x2c

    aput-object v47, v4, v0

    const/16 v0, 0x2d

    aput-object v2, v4, v0

    sput-object v4, Lorg/jcodec/codecs/aac/ObjectType;->$VALUES:[Lorg/jcodec/codecs/aac/ObjectType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/jcodec/codecs/aac/ObjectType;
    .locals 1

    const-class v0, Lorg/jcodec/codecs/aac/ObjectType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/jcodec/codecs/aac/ObjectType;

    return-object p0
.end method

.method public static values()[Lorg/jcodec/codecs/aac/ObjectType;
    .locals 1

    sget-object v0, Lorg/jcodec/codecs/aac/ObjectType;->$VALUES:[Lorg/jcodec/codecs/aac/ObjectType;

    invoke-virtual {v0}, [Lorg/jcodec/codecs/aac/ObjectType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/jcodec/codecs/aac/ObjectType;

    return-object v0
.end method
