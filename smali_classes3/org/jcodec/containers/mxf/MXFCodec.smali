.class public final enum Lorg/jcodec/containers/mxf/MXFCodec;
.super Ljava/lang/Enum;
.source "MXFCodec.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/jcodec/containers/mxf/MXFCodec;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/jcodec/containers/mxf/MXFCodec;

.field public static final enum AC3:Lorg/jcodec/containers/mxf/MXFCodec;

.field public static final enum AVC_INTRA:Lorg/jcodec/containers/mxf/MXFCodec;

.field public static final enum AVC_SPSPPS:Lorg/jcodec/containers/mxf/MXFCodec;

.field public static final enum DV_25_PAL:Lorg/jcodec/containers/mxf/MXFCodec;

.field public static final enum JPEG2000:Lorg/jcodec/containers/mxf/MXFCodec;

.field public static final enum MP2:Lorg/jcodec/containers/mxf/MXFCodec;

.field public static final enum MPEG2_D10_PAL:Lorg/jcodec/containers/mxf/MXFCodec;

.field public static final enum MPEG2_HL:Lorg/jcodec/containers/mxf/MXFCodec;

.field public static final enum MPEG2_HL_422_I:Lorg/jcodec/containers/mxf/MXFCodec;

.field public static final enum MPEG2_ML:Lorg/jcodec/containers/mxf/MXFCodec;

.field public static final enum MPEG2_XDCAM:Lorg/jcodec/containers/mxf/MXFCodec;

.field public static final enum MPEG4_XDCAM_PROXY:Lorg/jcodec/containers/mxf/MXFCodec;

.field public static final enum PCM_ALAW:Lorg/jcodec/containers/mxf/MXFCodec;

.field public static final enum PCM_S16BE:Lorg/jcodec/containers/mxf/MXFCodec;

.field public static final enum PCM_S16LE_1:Lorg/jcodec/containers/mxf/MXFCodec;

.field public static final enum PCM_S16LE_2:Lorg/jcodec/containers/mxf/MXFCodec;

.field public static final enum PCM_S16LE_3:Lorg/jcodec/containers/mxf/MXFCodec;

.field public static final enum PRORES:Lorg/jcodec/containers/mxf/MXFCodec;

.field public static final enum PRORES_AVID:Lorg/jcodec/containers/mxf/MXFCodec;

.field public static final enum RAW:Lorg/jcodec/containers/mxf/MXFCodec;

.field public static final enum RAW_422:Lorg/jcodec/containers/mxf/MXFCodec;

.field public static final enum UNKNOWN:Lorg/jcodec/containers/mxf/MXFCodec;

.field public static final enum V210:Lorg/jcodec/containers/mxf/MXFCodec;

.field public static final enum VC1:Lorg/jcodec/containers/mxf/MXFCodec;

.field public static final enum VC3_DNXHD:Lorg/jcodec/containers/mxf/MXFCodec;

.field public static final enum VC3_DNXHD_2:Lorg/jcodec/containers/mxf/MXFCodec;

.field public static final enum VC3_DNXHD_AVID:Lorg/jcodec/containers/mxf/MXFCodec;


# instance fields
.field private final codec:Lorg/jcodec/common/Codec;

.field private final ul:Lorg/jcodec/containers/mxf/model/UL;


# direct methods
.method static constructor <clinit>()V
    .locals 31

    new-instance v0, Lorg/jcodec/containers/mxf/MXFCodec;

    const-string v1, "06.0E.2B.34.04.01.01.03.04.01.02.02.01.04.03"

    sget-object v2, Lorg/jcodec/common/Codec;->MPEG2:Lorg/jcodec/common/Codec;

    const-string v3, "MPEG2_XDCAM"

    const/4 v4, 0x0

    invoke-direct {v0, v3, v4, v1, v2}, Lorg/jcodec/containers/mxf/MXFCodec;-><init>(Ljava/lang/String;ILjava/lang/String;Lorg/jcodec/common/Codec;)V

    sput-object v0, Lorg/jcodec/containers/mxf/MXFCodec;->MPEG2_XDCAM:Lorg/jcodec/containers/mxf/MXFCodec;

    new-instance v1, Lorg/jcodec/containers/mxf/MXFCodec;

    const-string v2, "06.0E.2B.34.04.01.01.03.04.01.02.02.01.01.11"

    sget-object v3, Lorg/jcodec/common/Codec;->MPEG2:Lorg/jcodec/common/Codec;

    const-string v5, "MPEG2_ML"

    const/4 v6, 0x1

    invoke-direct {v1, v5, v6, v2, v3}, Lorg/jcodec/containers/mxf/MXFCodec;-><init>(Ljava/lang/String;ILjava/lang/String;Lorg/jcodec/common/Codec;)V

    sput-object v1, Lorg/jcodec/containers/mxf/MXFCodec;->MPEG2_ML:Lorg/jcodec/containers/mxf/MXFCodec;

    new-instance v2, Lorg/jcodec/containers/mxf/MXFCodec;

    const-string v3, "06.0E.2B.34.04.01.01.01.04.01.02.02.01.02.01.01"

    sget-object v5, Lorg/jcodec/common/Codec;->MPEG2:Lorg/jcodec/common/Codec;

    const-string v7, "MPEG2_D10_PAL"

    const/4 v8, 0x2

    invoke-direct {v2, v7, v8, v3, v5}, Lorg/jcodec/containers/mxf/MXFCodec;-><init>(Ljava/lang/String;ILjava/lang/String;Lorg/jcodec/common/Codec;)V

    sput-object v2, Lorg/jcodec/containers/mxf/MXFCodec;->MPEG2_D10_PAL:Lorg/jcodec/containers/mxf/MXFCodec;

    new-instance v3, Lorg/jcodec/containers/mxf/MXFCodec;

    const-string v5, "06.0E.2B.34.04.01.01.03.04.01.02.02.01.03.03"

    sget-object v7, Lorg/jcodec/common/Codec;->MPEG2:Lorg/jcodec/common/Codec;

    const-string v9, "MPEG2_HL"

    const/4 v10, 0x3

    invoke-direct {v3, v9, v10, v5, v7}, Lorg/jcodec/containers/mxf/MXFCodec;-><init>(Ljava/lang/String;ILjava/lang/String;Lorg/jcodec/common/Codec;)V

    sput-object v3, Lorg/jcodec/containers/mxf/MXFCodec;->MPEG2_HL:Lorg/jcodec/containers/mxf/MXFCodec;

    new-instance v5, Lorg/jcodec/containers/mxf/MXFCodec;

    const-string v7, "06.0E.2B.34.04.01.01.03.04.01.02.02.01.04.02"

    sget-object v9, Lorg/jcodec/common/Codec;->MPEG2:Lorg/jcodec/common/Codec;

    const-string v11, "MPEG2_HL_422_I"

    const/4 v12, 0x4

    invoke-direct {v5, v11, v12, v7, v9}, Lorg/jcodec/containers/mxf/MXFCodec;-><init>(Ljava/lang/String;ILjava/lang/String;Lorg/jcodec/common/Codec;)V

    sput-object v5, Lorg/jcodec/containers/mxf/MXFCodec;->MPEG2_HL_422_I:Lorg/jcodec/containers/mxf/MXFCodec;

    new-instance v7, Lorg/jcodec/containers/mxf/MXFCodec;

    const-string v9, "06.0E.2B.34.04.01.01.03.04.01.02.02.01.20.02.03"

    sget-object v11, Lorg/jcodec/common/Codec;->MPEG4:Lorg/jcodec/common/Codec;

    const-string v13, "MPEG4_XDCAM_PROXY"

    const/4 v14, 0x5

    invoke-direct {v7, v13, v14, v9, v11}, Lorg/jcodec/containers/mxf/MXFCodec;-><init>(Ljava/lang/String;ILjava/lang/String;Lorg/jcodec/common/Codec;)V

    sput-object v7, Lorg/jcodec/containers/mxf/MXFCodec;->MPEG4_XDCAM_PROXY:Lorg/jcodec/containers/mxf/MXFCodec;

    new-instance v9, Lorg/jcodec/containers/mxf/MXFCodec;

    const-string v11, "06.0E.2B.34.04.01.01.01.04.01.02.02.02.01.02"

    sget-object v13, Lorg/jcodec/common/Codec;->DV:Lorg/jcodec/common/Codec;

    const-string v15, "DV_25_PAL"

    const/4 v14, 0x6

    invoke-direct {v9, v15, v14, v11, v13}, Lorg/jcodec/containers/mxf/MXFCodec;-><init>(Ljava/lang/String;ILjava/lang/String;Lorg/jcodec/common/Codec;)V

    sput-object v9, Lorg/jcodec/containers/mxf/MXFCodec;->DV_25_PAL:Lorg/jcodec/containers/mxf/MXFCodec;

    new-instance v11, Lorg/jcodec/containers/mxf/MXFCodec;

    const-string v13, "06.0E.2B.34.04.01.01.07.04.01.02.02.03.01.01"

    sget-object v15, Lorg/jcodec/common/Codec;->J2K:Lorg/jcodec/common/Codec;

    const-string v14, "JPEG2000"

    const/4 v12, 0x7

    invoke-direct {v11, v14, v12, v13, v15}, Lorg/jcodec/containers/mxf/MXFCodec;-><init>(Ljava/lang/String;ILjava/lang/String;Lorg/jcodec/common/Codec;)V

    sput-object v11, Lorg/jcodec/containers/mxf/MXFCodec;->JPEG2000:Lorg/jcodec/containers/mxf/MXFCodec;

    new-instance v13, Lorg/jcodec/containers/mxf/MXFCodec;

    const-string v14, "06.0e.2b.34.04.01.01.0A.04.01.02.02.04"

    sget-object v15, Lorg/jcodec/common/Codec;->VC1:Lorg/jcodec/common/Codec;

    const-string v12, "VC1"

    const/16 v10, 0x8

    invoke-direct {v13, v12, v10, v14, v15}, Lorg/jcodec/containers/mxf/MXFCodec;-><init>(Ljava/lang/String;ILjava/lang/String;Lorg/jcodec/common/Codec;)V

    sput-object v13, Lorg/jcodec/containers/mxf/MXFCodec;->VC1:Lorg/jcodec/containers/mxf/MXFCodec;

    new-instance v12, Lorg/jcodec/containers/mxf/MXFCodec;

    const-string v14, "RAW"

    const/16 v15, 0x9

    const-string v10, "06.0E.2B.34.04.01.01.01.04.01.02.01.7F"

    const/4 v8, 0x0

    invoke-direct {v12, v14, v15, v10, v8}, Lorg/jcodec/containers/mxf/MXFCodec;-><init>(Ljava/lang/String;ILjava/lang/String;Lorg/jcodec/common/Codec;)V

    sput-object v12, Lorg/jcodec/containers/mxf/MXFCodec;->RAW:Lorg/jcodec/containers/mxf/MXFCodec;

    new-instance v10, Lorg/jcodec/containers/mxf/MXFCodec;

    const-string v14, "06.0E.2B.34.04.01.01.0A.04.01.02.01.01.02.01"

    const-string v15, "RAW_422"

    const/16 v6, 0xa

    invoke-direct {v10, v15, v6, v14, v8}, Lorg/jcodec/containers/mxf/MXFCodec;-><init>(Ljava/lang/String;ILjava/lang/String;Lorg/jcodec/common/Codec;)V

    sput-object v10, Lorg/jcodec/containers/mxf/MXFCodec;->RAW_422:Lorg/jcodec/containers/mxf/MXFCodec;

    new-instance v14, Lorg/jcodec/containers/mxf/MXFCodec;

    const-string v15, "06.0E.2B.34.04.01.01.01.04.01.02.02.03.02"

    sget-object v6, Lorg/jcodec/common/Codec;->VC3:Lorg/jcodec/common/Codec;

    const-string v4, "VC3_DNXHD"

    const/16 v8, 0xb

    invoke-direct {v14, v4, v8, v15, v6}, Lorg/jcodec/containers/mxf/MXFCodec;-><init>(Ljava/lang/String;ILjava/lang/String;Lorg/jcodec/common/Codec;)V

    sput-object v14, Lorg/jcodec/containers/mxf/MXFCodec;->VC3_DNXHD:Lorg/jcodec/containers/mxf/MXFCodec;

    new-instance v4, Lorg/jcodec/containers/mxf/MXFCodec;

    const-string v6, "06.0E.2B.34.04.01.01.01.04.01.02.02.71"

    sget-object v15, Lorg/jcodec/common/Codec;->VC3:Lorg/jcodec/common/Codec;

    const-string v8, "VC3_DNXHD_2"

    move-object/from16 v16, v14

    const/16 v14, 0xc

    invoke-direct {v4, v8, v14, v6, v15}, Lorg/jcodec/containers/mxf/MXFCodec;-><init>(Ljava/lang/String;ILjava/lang/String;Lorg/jcodec/common/Codec;)V

    sput-object v4, Lorg/jcodec/containers/mxf/MXFCodec;->VC3_DNXHD_2:Lorg/jcodec/containers/mxf/MXFCodec;

    new-instance v6, Lorg/jcodec/containers/mxf/MXFCodec;

    const-string v8, "06.0E.2B.34.04.01.01.01.0E.04.02.01.02.04.01"

    sget-object v15, Lorg/jcodec/common/Codec;->VC3:Lorg/jcodec/common/Codec;

    const-string v14, "VC3_DNXHD_AVID"

    move-object/from16 v17, v4

    const/16 v4, 0xd

    invoke-direct {v6, v14, v4, v8, v15}, Lorg/jcodec/containers/mxf/MXFCodec;-><init>(Ljava/lang/String;ILjava/lang/String;Lorg/jcodec/common/Codec;)V

    sput-object v6, Lorg/jcodec/containers/mxf/MXFCodec;->VC3_DNXHD_AVID:Lorg/jcodec/containers/mxf/MXFCodec;

    new-instance v8, Lorg/jcodec/containers/mxf/MXFCodec;

    const-string v14, "06.0E.2B.34.04.01.01.0A.04.01.02.02.01.32"

    sget-object v15, Lorg/jcodec/common/Codec;->H264:Lorg/jcodec/common/Codec;

    const-string v4, "AVC_INTRA"

    move-object/from16 v18, v6

    const/16 v6, 0xe

    invoke-direct {v8, v4, v6, v14, v15}, Lorg/jcodec/containers/mxf/MXFCodec;-><init>(Ljava/lang/String;ILjava/lang/String;Lorg/jcodec/common/Codec;)V

    sput-object v8, Lorg/jcodec/containers/mxf/MXFCodec;->AVC_INTRA:Lorg/jcodec/containers/mxf/MXFCodec;

    new-instance v4, Lorg/jcodec/containers/mxf/MXFCodec;

    const-string v14, "06.0E.2B.34.04.01.01.0A.04.01.02.02.01.31.11.01"

    sget-object v15, Lorg/jcodec/common/Codec;->H264:Lorg/jcodec/common/Codec;

    const-string v6, "AVC_SPSPPS"

    move-object/from16 v19, v8

    const/16 v8, 0xf

    invoke-direct {v4, v6, v8, v14, v15}, Lorg/jcodec/containers/mxf/MXFCodec;-><init>(Ljava/lang/String;ILjava/lang/String;Lorg/jcodec/common/Codec;)V

    sput-object v4, Lorg/jcodec/containers/mxf/MXFCodec;->AVC_SPSPPS:Lorg/jcodec/containers/mxf/MXFCodec;

    new-instance v6, Lorg/jcodec/containers/mxf/MXFCodec;

    const-string v14, "06.0E.2B.34.04.01.01.0A.04.01.02.01.01.02.02"

    sget-object v15, Lorg/jcodec/common/Codec;->V210:Lorg/jcodec/common/Codec;

    const-string v8, "V210"

    move-object/from16 v20, v4

    const/16 v4, 0x10

    invoke-direct {v6, v8, v4, v14, v15}, Lorg/jcodec/containers/mxf/MXFCodec;-><init>(Ljava/lang/String;ILjava/lang/String;Lorg/jcodec/common/Codec;)V

    sput-object v6, Lorg/jcodec/containers/mxf/MXFCodec;->V210:Lorg/jcodec/containers/mxf/MXFCodec;

    new-instance v8, Lorg/jcodec/containers/mxf/MXFCodec;

    const-string v14, "06.0E.2B.34.04.01.01.01.0E.04.02.01.02.11"

    sget-object v15, Lorg/jcodec/common/Codec;->PRORES:Lorg/jcodec/common/Codec;

    const-string v4, "PRORES_AVID"

    move-object/from16 v21, v6

    const/16 v6, 0x11

    invoke-direct {v8, v4, v6, v14, v15}, Lorg/jcodec/containers/mxf/MXFCodec;-><init>(Ljava/lang/String;ILjava/lang/String;Lorg/jcodec/common/Codec;)V

    sput-object v8, Lorg/jcodec/containers/mxf/MXFCodec;->PRORES_AVID:Lorg/jcodec/containers/mxf/MXFCodec;

    new-instance v4, Lorg/jcodec/containers/mxf/MXFCodec;

    const-string v14, "06.0E.2B.34.04.01.01.0D.04.01.02.02.03.06"

    sget-object v15, Lorg/jcodec/common/Codec;->PRORES:Lorg/jcodec/common/Codec;

    const-string v6, "PRORES"

    move-object/from16 v22, v8

    const/16 v8, 0x12

    invoke-direct {v4, v6, v8, v14, v15}, Lorg/jcodec/containers/mxf/MXFCodec;-><init>(Ljava/lang/String;ILjava/lang/String;Lorg/jcodec/common/Codec;)V

    sput-object v4, Lorg/jcodec/containers/mxf/MXFCodec;->PRORES:Lorg/jcodec/containers/mxf/MXFCodec;

    new-instance v6, Lorg/jcodec/containers/mxf/MXFCodec;

    const-string v14, "06.0E.2B.34.04.01.01.01.04.02.02.01"

    const-string v15, "PCM_S16LE_1"

    const/16 v8, 0x13

    move-object/from16 v23, v4

    const/4 v4, 0x0

    invoke-direct {v6, v15, v8, v14, v4}, Lorg/jcodec/containers/mxf/MXFCodec;-><init>(Ljava/lang/String;ILjava/lang/String;Lorg/jcodec/common/Codec;)V

    sput-object v6, Lorg/jcodec/containers/mxf/MXFCodec;->PCM_S16LE_1:Lorg/jcodec/containers/mxf/MXFCodec;

    new-instance v14, Lorg/jcodec/containers/mxf/MXFCodec;

    const-string v15, "06.0E.2B.34.04.01.01.01.04.02.02.01.01"

    const-string v8, "PCM_S16LE_3"

    move-object/from16 v24, v6

    const/16 v6, 0x14

    invoke-direct {v14, v8, v6, v15, v4}, Lorg/jcodec/containers/mxf/MXFCodec;-><init>(Ljava/lang/String;ILjava/lang/String;Lorg/jcodec/common/Codec;)V

    sput-object v14, Lorg/jcodec/containers/mxf/MXFCodec;->PCM_S16LE_3:Lorg/jcodec/containers/mxf/MXFCodec;

    new-instance v8, Lorg/jcodec/containers/mxf/MXFCodec;

    const/16 v15, 0x15

    const-string v6, "06.0E.2B.34.04.01.01.01.04.02.02.01.7F"

    move-object/from16 v25, v14

    const-string v14, "PCM_S16LE_2"

    invoke-direct {v8, v14, v15, v6, v4}, Lorg/jcodec/containers/mxf/MXFCodec;-><init>(Ljava/lang/String;ILjava/lang/String;Lorg/jcodec/common/Codec;)V

    sput-object v8, Lorg/jcodec/containers/mxf/MXFCodec;->PCM_S16LE_2:Lorg/jcodec/containers/mxf/MXFCodec;

    new-instance v6, Lorg/jcodec/containers/mxf/MXFCodec;

    const/16 v14, 0x16

    const-string v15, "06.0E.2B.34.04.01.01.07.04.02.02.01.7E"

    move-object/from16 v26, v8

    const-string v8, "PCM_S16BE"

    invoke-direct {v6, v8, v14, v15, v4}, Lorg/jcodec/containers/mxf/MXFCodec;-><init>(Ljava/lang/String;ILjava/lang/String;Lorg/jcodec/common/Codec;)V

    sput-object v6, Lorg/jcodec/containers/mxf/MXFCodec;->PCM_S16BE:Lorg/jcodec/containers/mxf/MXFCodec;

    new-instance v4, Lorg/jcodec/containers/mxf/MXFCodec;

    const-string v8, "06.0E.2B.34.04.01.01.04.04.02.02.02.03.01.01"

    sget-object v14, Lorg/jcodec/common/Codec;->ALAW:Lorg/jcodec/common/Codec;

    const-string v15, "PCM_ALAW"

    move-object/from16 v27, v6

    const/16 v6, 0x17

    invoke-direct {v4, v15, v6, v8, v14}, Lorg/jcodec/containers/mxf/MXFCodec;-><init>(Ljava/lang/String;ILjava/lang/String;Lorg/jcodec/common/Codec;)V

    sput-object v4, Lorg/jcodec/containers/mxf/MXFCodec;->PCM_ALAW:Lorg/jcodec/containers/mxf/MXFCodec;

    new-instance v6, Lorg/jcodec/containers/mxf/MXFCodec;

    const-string v8, "06.0E.2B.34.04.01.01.01.04.02.02.02.03.02.01"

    sget-object v14, Lorg/jcodec/common/Codec;->AC3:Lorg/jcodec/common/Codec;

    const-string v15, "AC3"

    move-object/from16 v28, v4

    const/16 v4, 0x18

    invoke-direct {v6, v15, v4, v8, v14}, Lorg/jcodec/containers/mxf/MXFCodec;-><init>(Ljava/lang/String;ILjava/lang/String;Lorg/jcodec/common/Codec;)V

    sput-object v6, Lorg/jcodec/containers/mxf/MXFCodec;->AC3:Lorg/jcodec/containers/mxf/MXFCodec;

    new-instance v4, Lorg/jcodec/containers/mxf/MXFCodec;

    const-string v8, "06.0E.2B.34.04.01.01.01.04.02.02.02.03.02.05"

    sget-object v14, Lorg/jcodec/common/Codec;->MP3:Lorg/jcodec/common/Codec;

    const-string v15, "MP2"

    move-object/from16 v29, v6

    const/16 v6, 0x19

    invoke-direct {v4, v15, v6, v8, v14}, Lorg/jcodec/containers/mxf/MXFCodec;-><init>(Ljava/lang/String;ILjava/lang/String;Lorg/jcodec/common/Codec;)V

    sput-object v4, Lorg/jcodec/containers/mxf/MXFCodec;->MP2:Lorg/jcodec/containers/mxf/MXFCodec;

    new-instance v6, Lorg/jcodec/containers/mxf/MXFCodec;

    new-instance v8, Lorg/jcodec/containers/mxf/model/UL;

    const/4 v14, 0x0

    new-array v15, v14, [B

    invoke-direct {v8, v15}, Lorg/jcodec/containers/mxf/model/UL;-><init>([B)V

    const-string v15, "UNKNOWN"

    const/16 v14, 0x1a

    move-object/from16 v30, v4

    const/4 v4, 0x0

    invoke-direct {v6, v15, v14, v8, v4}, Lorg/jcodec/containers/mxf/MXFCodec;-><init>(Ljava/lang/String;ILorg/jcodec/containers/mxf/model/UL;Lorg/jcodec/common/Codec;)V

    sput-object v6, Lorg/jcodec/containers/mxf/MXFCodec;->UNKNOWN:Lorg/jcodec/containers/mxf/MXFCodec;

    const/16 v4, 0x1b

    new-array v4, v4, [Lorg/jcodec/containers/mxf/MXFCodec;

    const/4 v8, 0x0

    aput-object v0, v4, v8

    const/4 v0, 0x1

    aput-object v1, v4, v0

    const/4 v0, 0x2

    aput-object v2, v4, v0

    const/4 v0, 0x3

    aput-object v3, v4, v0

    const/4 v0, 0x4

    aput-object v5, v4, v0

    const/4 v0, 0x5

    aput-object v7, v4, v0

    const/4 v0, 0x6

    aput-object v9, v4, v0

    const/4 v0, 0x7

    aput-object v11, v4, v0

    const/16 v0, 0x8

    aput-object v13, v4, v0

    const/16 v0, 0x9

    aput-object v12, v4, v0

    const/16 v0, 0xa

    aput-object v10, v4, v0

    const/16 v0, 0xb

    aput-object v16, v4, v0

    const/16 v0, 0xc

    aput-object v17, v4, v0

    const/16 v0, 0xd

    aput-object v18, v4, v0

    const/16 v0, 0xe

    aput-object v19, v4, v0

    const/16 v0, 0xf

    aput-object v20, v4, v0

    const/16 v0, 0x10

    aput-object v21, v4, v0

    const/16 v0, 0x11

    aput-object v22, v4, v0

    const/16 v0, 0x12

    aput-object v23, v4, v0

    const/16 v0, 0x13

    aput-object v24, v4, v0

    const/16 v0, 0x14

    aput-object v25, v4, v0

    const/16 v0, 0x15

    aput-object v26, v4, v0

    const/16 v0, 0x16

    aput-object v27, v4, v0

    const/16 v0, 0x17

    aput-object v28, v4, v0

    const/16 v0, 0x18

    aput-object v29, v4, v0

    const/16 v0, 0x19

    aput-object v30, v4, v0

    const/16 v0, 0x1a

    aput-object v6, v4, v0

    sput-object v4, Lorg/jcodec/containers/mxf/MXFCodec;->$VALUES:[Lorg/jcodec/containers/mxf/MXFCodec;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;Lorg/jcodec/common/Codec;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lorg/jcodec/common/Codec;",
            ")V"
        }
    .end annotation

    invoke-static {p3}, Lorg/jcodec/containers/mxf/model/UL;->newUL(Ljava/lang/String;)Lorg/jcodec/containers/mxf/model/UL;

    move-result-object p3

    invoke-direct {p0, p1, p2, p3, p4}, Lorg/jcodec/containers/mxf/MXFCodec;-><init>(Ljava/lang/String;ILorg/jcodec/containers/mxf/model/UL;Lorg/jcodec/common/Codec;)V

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILorg/jcodec/containers/mxf/model/UL;Lorg/jcodec/common/Codec;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jcodec/containers/mxf/model/UL;",
            "Lorg/jcodec/common/Codec;",
            ")V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lorg/jcodec/containers/mxf/MXFCodec;->ul:Lorg/jcodec/containers/mxf/model/UL;

    iput-object p4, p0, Lorg/jcodec/containers/mxf/MXFCodec;->codec:Lorg/jcodec/common/Codec;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/jcodec/containers/mxf/MXFCodec;
    .locals 1

    const-class v0, Lorg/jcodec/containers/mxf/MXFCodec;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/jcodec/containers/mxf/MXFCodec;

    return-object p0
.end method

.method public static values()[Lorg/jcodec/containers/mxf/MXFCodec;
    .locals 1

    sget-object v0, Lorg/jcodec/containers/mxf/MXFCodec;->$VALUES:[Lorg/jcodec/containers/mxf/MXFCodec;

    invoke-virtual {v0}, [Lorg/jcodec/containers/mxf/MXFCodec;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/jcodec/containers/mxf/MXFCodec;

    return-object v0
.end method


# virtual methods
.method public getCodec()Lorg/jcodec/common/Codec;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/containers/mxf/MXFCodec;->codec:Lorg/jcodec/common/Codec;

    return-object v0
.end method

.method public getUl()Lorg/jcodec/containers/mxf/model/UL;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/containers/mxf/MXFCodec;->ul:Lorg/jcodec/containers/mxf/model/UL;

    return-object v0
.end method
