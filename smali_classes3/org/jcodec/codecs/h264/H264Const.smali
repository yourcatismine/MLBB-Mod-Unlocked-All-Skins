.class public Lorg/jcodec/codecs/h264/H264Const;
.super Ljava/lang/Object;
.source "H264Const.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jcodec/codecs/h264/H264Const$PartPred;
    }
.end annotation


# static fields
.field public static final ARRAY:[[I

.field public static final BLK8x8_BLOCKS:[[I

.field public static final BLK_4x4_MB_OFF_LUMA:[I

.field public static final BLK_8x8_IND:[I

.field public static final BLK_8x8_MB_OFF_CHROMA:[I

.field public static final BLK_8x8_MB_OFF_LUMA:[I

.field public static BLK_8x8_X:[I = null

.field public static BLK_8x8_Y:[I = null

.field public static BLK_INV_MAP:[I = null

.field public static BLK_X:[I = null

.field public static BLK_Y:[I = null

.field public static CHROMA_BLOCK_LUT:[I = null

.field public static CHROMA_POS_LUT:[I = null

.field public static CODED_BLOCK_PATTERN_INTER_COLOR:[I = null

.field public static CODED_BLOCK_PATTERN_INTER_COLOR_INV:[I = null

.field public static CODED_BLOCK_PATTERN_INTRA_COLOR:[I = null

.field public static COMP_BLOCK_4x4_LUT:[[I = null

.field public static COMP_BLOCK_8x8_LUT:[[I = null

.field public static COMP_POS_4x4_LUT:[[I = null

.field public static COMP_POS_8x8_LUT:[[I = null

.field public static CoeffToken:[Lorg/jcodec/common/io/VLC; = null

.field public static LUMA_4x4_BLOCK_LUT:[I = null

.field public static LUMA_4x4_POS_LUT:[I = null

.field public static LUMA_8x8_BLOCK_LUT:[I = null

.field public static LUMA_8x8_POS_LUT:[I = null

.field public static MB_BLK_OFF_LEFT:[I = null

.field public static MB_BLK_OFF_TOP:[I = null

.field public static final NO_PIC:Lorg/jcodec/common/model/Picture;

.field public static final PIX_MAP_SPLIT_2x2:[[I

.field public static final PIX_MAP_SPLIT_4x4:[[I

.field public static final PROFILE_BASELINE:I = 0x42

.field public static final PROFILE_CAVLC_INTRA:I = 0x2c

.field public static final PROFILE_EXTENDED:I = 0x58

.field public static final PROFILE_HIGH:I = 0x64

.field public static final PROFILE_HIGH_10:I = 0x6e

.field public static final PROFILE_HIGH_422:I = 0x7a

.field public static final PROFILE_HIGH_444:I = 0xf4

.field public static final PROFILE_MAIN:I = 0x4d

.field public static final QP_SCALE_CR:[I

.field public static bMbTypes:[Lorg/jcodec/codecs/h264/io/model/MBType;

.field public static bPartH:[I

.field public static bPartPredModes:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

.field public static bPartW:[I

.field public static bPredModes:[[Lorg/jcodec/codecs/h264/H264Const$PartPred;

.field public static bSubMbTypes:[I

.field public static coded_block_pattern_inter_monochrome:[I

.field public static coded_block_pattern_intra_monochrome:[I

.field public static coeffTokenChromaDCY420:Lorg/jcodec/common/io/VLC;

.field public static coeffTokenChromaDCY422:Lorg/jcodec/common/io/VLC;

.field public static final defaultScalingList4x4Inter:[I

.field public static final defaultScalingList4x4Intra:[I

.field public static final defaultScalingList8x8Inter:[I

.field public static final defaultScalingList8x8Intra:[I

.field public static identityMapping16:[I

.field public static identityMapping4:[I

.field public static last_sig_coeff_map_8x8:[I

.field public static run:[Lorg/jcodec/common/io/VLC;

.field public static sig_coeff_map_8x8:[I

.field public static sig_coeff_map_8x8_mbaff:[I

.field public static totalZeros16:[Lorg/jcodec/common/io/VLC;

.field public static totalZeros4:[Lorg/jcodec/common/io/VLC;

.field public static totalZeros8:[Lorg/jcodec/common/io/VLC;


# direct methods
.method static constructor <clinit>()V
    .locals 17

    const/16 v0, 0xa

    new-array v1, v0, [Lorg/jcodec/common/io/VLC;

    sput-object v1, Lorg/jcodec/codecs/h264/H264Const;->CoeffToken:[Lorg/jcodec/common/io/VLC;

    new-instance v1, Lorg/jcodec/common/io/VLCBuilder;

    invoke-direct {v1}, Lorg/jcodec/common/io/VLCBuilder;-><init>()V

    const/4 v2, 0x0

    const-string v3, "1"

    invoke-virtual {v1, v2, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/4 v4, 0x1

    invoke-static {v4, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v5

    const-string v6, "000101"

    invoke-virtual {v1, v5, v6}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v4, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v5

    const-string v6, "01"

    invoke-virtual {v1, v5, v6}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/4 v5, 0x2

    invoke-static {v5, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v7

    const-string v8, "00000111"

    invoke-virtual {v1, v7, v8}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v5, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v7

    const-string v8, "000100"

    invoke-virtual {v1, v7, v8}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v5, v5}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v7

    const-string v8, "001"

    invoke-virtual {v1, v7, v8}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/4 v7, 0x3

    invoke-static {v7, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v9

    const-string v10, "000000111"

    invoke-virtual {v1, v9, v10}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v7, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v9

    const-string v10, "00000110"

    invoke-virtual {v1, v9, v10}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v7, v5}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v9

    const-string v10, "0000101"

    invoke-virtual {v1, v9, v10}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v7, v7}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v9

    const-string v10, "00011"

    invoke-virtual {v1, v9, v10}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/4 v9, 0x4

    invoke-static {v9, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v10

    const-string v11, "0000000111"

    invoke-virtual {v1, v10, v11}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v9, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v10

    const-string v11, "000000110"

    invoke-virtual {v1, v10, v11}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v9, v5}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v10

    const-string v11, "00000101"

    invoke-virtual {v1, v10, v11}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v9, v7}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v10

    const-string v11, "000011"

    invoke-virtual {v1, v10, v11}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/4 v10, 0x5

    invoke-static {v10, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v11

    const-string v12, "00000000111"

    invoke-virtual {v1, v11, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v10, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v11

    const-string v12, "0000000110"

    invoke-virtual {v1, v11, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v10, v5}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v11

    const-string v12, "000000101"

    invoke-virtual {v1, v11, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v10, v7}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v11

    const-string v12, "0000100"

    invoke-virtual {v1, v11, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/4 v11, 0x6

    invoke-static {v11, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "0000000001111"

    invoke-virtual {v1, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v11, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "00000000110"

    invoke-virtual {v1, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v11, v5}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "0000000101"

    invoke-virtual {v1, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v11, v7}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "00000100"

    invoke-virtual {v1, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/4 v12, 0x7

    invoke-static {v12, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v13

    const-string v14, "0000000001011"

    invoke-virtual {v1, v13, v14}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v12, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v13

    const-string v14, "0000000001110"

    invoke-virtual {v1, v13, v14}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v12, v5}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v13

    const-string v14, "00000000101"

    invoke-virtual {v1, v13, v14}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v12, v7}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v13

    const-string v14, "000000100"

    invoke-virtual {v1, v13, v14}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v13, 0x8

    invoke-static {v13, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v14

    const-string v15, "0000000001000"

    invoke-virtual {v1, v14, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v13, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v14

    const-string v15, "0000000001010"

    invoke-virtual {v1, v14, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v13, v5}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v14

    const-string v15, "0000000001101"

    invoke-virtual {v1, v14, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v13, v7}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v14

    const-string v15, "0000000100"

    invoke-virtual {v1, v14, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v14, 0x9

    invoke-static {v14, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v15

    const-string v13, "00000000001111"

    invoke-virtual {v1, v15, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v14, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v13

    const-string v15, "00000000001110"

    invoke-virtual {v1, v13, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v14, v5}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v13

    const-string v15, "0000000001001"

    invoke-virtual {v1, v13, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v14, v7}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v13

    const-string v15, "00000000100"

    invoke-virtual {v1, v13, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v0, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v13

    const-string v15, "00000000001011"

    invoke-virtual {v1, v13, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v0, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v13

    const-string v15, "00000000001010"

    invoke-virtual {v1, v13, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v0, v5}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v13

    const-string v15, "00000000001101"

    invoke-virtual {v1, v13, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v0, v7}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v13

    const-string v15, "0000000001100"

    invoke-virtual {v1, v13, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v13, 0xb

    invoke-static {v13, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v15

    const-string v0, "000000000001111"

    invoke-virtual {v1, v15, v0}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v13, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v0

    const-string v15, "000000000001110"

    invoke-virtual {v1, v0, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v13, v5}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v0

    const-string v15, "00000000001001"

    invoke-virtual {v1, v0, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v13, v7}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v0

    const-string v15, "00000000001100"

    invoke-virtual {v1, v0, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v0, 0xc

    invoke-static {v0, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v15

    const-string v13, "000000000001011"

    invoke-virtual {v1, v15, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v0, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v13

    const-string v15, "000000000001010"

    invoke-virtual {v1, v13, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v0, v5}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v13

    const-string v15, "000000000001101"

    invoke-virtual {v1, v13, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v0, v7}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v13

    const-string v15, "00000000001000"

    invoke-virtual {v1, v13, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v13, 0xd

    invoke-static {v13, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v15

    const-string v0, "0000000000001111"

    invoke-virtual {v1, v15, v0}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v13, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v0

    const-string v15, "000000000000001"

    invoke-virtual {v1, v0, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v13, v5}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v0

    const-string v15, "000000000001001"

    invoke-virtual {v1, v0, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v13, v7}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v0

    const-string v15, "000000000001100"

    invoke-virtual {v1, v0, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v0, 0xe

    invoke-static {v0, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v15

    const-string v13, "0000000000001011"

    invoke-virtual {v1, v15, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v0, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v13

    const-string v15, "0000000000001110"

    invoke-virtual {v1, v13, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v0, v5}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v13

    const-string v15, "0000000000001101"

    invoke-virtual {v1, v13, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v0, v7}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v13

    const-string v15, "000000000001000"

    invoke-virtual {v1, v13, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v13, 0xf

    invoke-static {v13, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v15

    const-string v0, "0000000000000111"

    invoke-virtual {v1, v15, v0}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v13, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v0

    const-string v15, "0000000000001010"

    invoke-virtual {v1, v0, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v13, v5}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v0

    const-string v15, "0000000000001001"

    invoke-virtual {v1, v0, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v13, v7}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v0

    const-string v15, "0000000000001100"

    invoke-virtual {v1, v0, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v0, 0x10

    invoke-static {v0, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v15

    const-string v13, "0000000000000100"

    invoke-virtual {v1, v15, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v0, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v13

    const-string v15, "0000000000000110"

    invoke-virtual {v1, v13, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v0, v5}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v13

    const-string v15, "0000000000000101"

    invoke-virtual {v1, v13, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v0, v7}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v13

    const-string v15, "0000000000001000"

    invoke-virtual {v1, v13, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    sget-object v13, Lorg/jcodec/codecs/h264/H264Const;->CoeffToken:[Lorg/jcodec/common/io/VLC;

    invoke-virtual {v1}, Lorg/jcodec/common/io/VLCBuilder;->getVLC()Lorg/jcodec/common/io/VLC;

    move-result-object v1

    aput-object v1, v13, v4

    aput-object v1, v13, v2

    new-instance v1, Lorg/jcodec/common/io/VLCBuilder;

    invoke-direct {v1}, Lorg/jcodec/common/io/VLCBuilder;-><init>()V

    invoke-static {v2, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v13

    const-string v15, "11"

    invoke-virtual {v1, v13, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v4, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v13

    const-string v15, "001011"

    invoke-virtual {v1, v13, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v4, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v13

    const-string v15, "10"

    invoke-virtual {v1, v13, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v5, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v13

    const-string v15, "000111"

    invoke-virtual {v1, v13, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v5, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v13

    const-string v15, "00111"

    invoke-virtual {v1, v13, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v5, v5}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v13

    const-string v15, "011"

    invoke-virtual {v1, v13, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v7, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v13

    const-string v0, "0000111"

    invoke-virtual {v1, v13, v0}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v7, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v0

    const-string v13, "001010"

    invoke-virtual {v1, v0, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v7, v5}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v0

    const-string v13, "001001"

    invoke-virtual {v1, v0, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v7, v7}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v0

    const-string v13, "0101"

    invoke-virtual {v1, v0, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v9, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v0

    const-string v13, "00000111"

    invoke-virtual {v1, v0, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v9, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v0

    const-string v13, "000110"

    invoke-virtual {v1, v0, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v9, v5}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v0

    const-string v13, "000101"

    invoke-virtual {v1, v0, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v9, v7}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v0

    const-string v13, "0100"

    invoke-virtual {v1, v0, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v10, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v0

    const-string v13, "00000100"

    invoke-virtual {v1, v0, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v10, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v0

    const-string v13, "0000110"

    invoke-virtual {v1, v0, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v10, v5}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v0

    const-string v13, "0000101"

    invoke-virtual {v1, v0, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v10, v7}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v0

    const-string v13, "00110"

    invoke-virtual {v1, v0, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v11, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v0

    const-string v13, "000000111"

    invoke-virtual {v1, v0, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v11, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v0

    const-string v13, "00000110"

    invoke-virtual {v1, v0, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v11, v5}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v0

    const-string v13, "00000101"

    invoke-virtual {v1, v0, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v11, v7}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v0

    const-string v13, "001000"

    invoke-virtual {v1, v0, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v12, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v0

    const-string v13, "00000001111"

    invoke-virtual {v1, v0, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v12, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v0

    const-string v13, "000000110"

    invoke-virtual {v1, v0, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v12, v5}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v0

    const-string v13, "000000101"

    invoke-virtual {v1, v0, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v12, v7}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v0

    const-string v13, "000100"

    invoke-virtual {v1, v0, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v0, 0x8

    invoke-static {v0, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v13

    const-string v12, "00000001011"

    invoke-virtual {v1, v13, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v0, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "00000001110"

    invoke-virtual {v1, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v0, v5}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "00000001101"

    invoke-virtual {v1, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v0, v7}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v0, "0000100"

    invoke-virtual {v1, v12, v0}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v14, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v0

    const-string v12, "000000001111"

    invoke-virtual {v1, v0, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v14, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v0

    const-string v12, "00000001010"

    invoke-virtual {v1, v0, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v14, v5}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v0

    const-string v12, "00000001001"

    invoke-virtual {v1, v0, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v14, v7}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v0

    const-string v12, "000000100"

    invoke-virtual {v1, v0, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v0, 0xa

    invoke-static {v0, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "000000001011"

    invoke-virtual {v1, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v0, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "000000001110"

    invoke-virtual {v1, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v0, v5}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "000000001101"

    invoke-virtual {v1, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v0, v7}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v0, "00000001100"

    invoke-virtual {v1, v12, v0}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v0, 0xb

    invoke-static {v0, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "000000001000"

    invoke-virtual {v1, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v0, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "000000001010"

    invoke-virtual {v1, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v0, v5}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "000000001001"

    invoke-virtual {v1, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v0, v7}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v0, "00000001000"

    invoke-virtual {v1, v12, v0}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v0, 0xc

    invoke-static {v0, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "0000000001111"

    invoke-virtual {v1, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v0, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "0000000001110"

    invoke-virtual {v1, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v0, v5}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "0000000001101"

    invoke-virtual {v1, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v0, v7}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v0, "000000001100"

    invoke-virtual {v1, v12, v0}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v0, 0xd

    invoke-static {v0, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "0000000001011"

    invoke-virtual {v1, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v0, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "0000000001010"

    invoke-virtual {v1, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v0, v5}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "0000000001001"

    invoke-virtual {v1, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v0, v7}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v0, "0000000001100"

    invoke-virtual {v1, v12, v0}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v0, 0xe

    invoke-static {v0, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "0000000000111"

    invoke-virtual {v1, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v0, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "00000000001011"

    invoke-virtual {v1, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v0, v5}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "0000000000110"

    invoke-virtual {v1, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v0, v7}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v0, "0000000001000"

    invoke-virtual {v1, v12, v0}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v0, 0xf

    invoke-static {v0, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "00000000001001"

    invoke-virtual {v1, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v0, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "00000000001000"

    invoke-virtual {v1, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v0, v5}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "00000000001010"

    invoke-virtual {v1, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v0, v7}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v0, "0000000000001"

    invoke-virtual {v1, v12, v0}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v0, 0x10

    invoke-static {v0, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "00000000000111"

    invoke-virtual {v1, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v0, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "00000000000110"

    invoke-virtual {v1, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v0, v5}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "00000000000101"

    invoke-virtual {v1, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v0, v7}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v0, "00000000000100"

    invoke-virtual {v1, v12, v0}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    sget-object v0, Lorg/jcodec/codecs/h264/H264Const;->CoeffToken:[Lorg/jcodec/common/io/VLC;

    invoke-virtual {v1}, Lorg/jcodec/common/io/VLCBuilder;->getVLC()Lorg/jcodec/common/io/VLC;

    move-result-object v1

    aput-object v1, v0, v7

    aput-object v1, v0, v5

    new-instance v0, Lorg/jcodec/common/io/VLCBuilder;

    invoke-direct {v0}, Lorg/jcodec/common/io/VLCBuilder;-><init>()V

    invoke-static {v2, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v12, "1111"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v4, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v12, "001111"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v4, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v12, "1110"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v5, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v12, "001011"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v5, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v12, "01111"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v5, v5}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v12, "1101"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v7, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v12, "001000"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v7, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v12, "01100"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v7, v5}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v12, "01110"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v7, v7}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v12, "1100"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v9, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v12, "0001111"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v9, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v12, "01010"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v9, v5}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v12, "01011"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v9, v7}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v12, "1011"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v10, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v12, "0001011"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v10, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v12, "01000"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v10, v5}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v12, "01001"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v10, v7}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v12, "1010"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v11, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v12, "0001001"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v11, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v12, "001110"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v11, v5}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v12, "001101"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v11, v7}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v12, "1001"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/4 v1, 0x7

    invoke-static {v1, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "0001000"

    invoke-virtual {v0, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v1, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "001010"

    invoke-virtual {v0, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v1, v5}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "001001"

    invoke-virtual {v0, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v1, v7}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v1, "1000"

    invoke-virtual {v0, v12, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x8

    invoke-static {v1, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "00001111"

    invoke-virtual {v0, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v1, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "0001110"

    invoke-virtual {v0, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v1, v5}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "0001101"

    invoke-virtual {v0, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v1, v7}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v1, "01101"

    invoke-virtual {v0, v12, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v14, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v12, "00001011"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v14, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v12, "00001110"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v14, v5}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v12, "0001010"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v14, v7}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v12, "001100"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xa

    invoke-static {v1, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "000001111"

    invoke-virtual {v0, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v1, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "00001010"

    invoke-virtual {v0, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v1, v5}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "00001101"

    invoke-virtual {v0, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v1, v7}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v1, "0001100"

    invoke-virtual {v0, v12, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xb

    invoke-static {v1, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "000001011"

    invoke-virtual {v0, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v1, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "000001110"

    invoke-virtual {v0, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v1, v5}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "00001001"

    invoke-virtual {v0, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v1, v7}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v1, "00001100"

    invoke-virtual {v0, v12, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xc

    invoke-static {v1, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "000001000"

    invoke-virtual {v0, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v1, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "000001010"

    invoke-virtual {v0, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v1, v5}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "000001101"

    invoke-virtual {v0, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v1, v7}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v1, "00001000"

    invoke-virtual {v0, v12, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xd

    invoke-static {v1, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "0000001101"

    invoke-virtual {v0, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v1, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "000000111"

    invoke-virtual {v0, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v1, v5}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "000001001"

    invoke-virtual {v0, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v1, v7}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v1, "000001100"

    invoke-virtual {v0, v12, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xe

    invoke-static {v1, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "0000001001"

    invoke-virtual {v0, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v1, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "0000001100"

    invoke-virtual {v0, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v1, v5}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "0000001011"

    invoke-virtual {v0, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v1, v7}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v1, "0000001010"

    invoke-virtual {v0, v12, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xf

    invoke-static {v1, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "0000000101"

    invoke-virtual {v0, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v1, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "0000001000"

    invoke-virtual {v0, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v1, v5}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "0000000111"

    invoke-virtual {v0, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v1, v7}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v1, "0000000110"

    invoke-virtual {v0, v12, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x10

    invoke-static {v1, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "0000000001"

    invoke-virtual {v0, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v1, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "0000000100"

    invoke-virtual {v0, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v1, v5}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "0000000011"

    invoke-virtual {v0, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v1, v7}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v1, "0000000010"

    invoke-virtual {v0, v12, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    sget-object v1, Lorg/jcodec/codecs/h264/H264Const;->CoeffToken:[Lorg/jcodec/common/io/VLC;

    invoke-virtual {v0}, Lorg/jcodec/common/io/VLCBuilder;->getVLC()Lorg/jcodec/common/io/VLC;

    move-result-object v0

    const/4 v12, 0x7

    aput-object v0, v1, v12

    aput-object v0, v1, v11

    aput-object v0, v1, v10

    aput-object v0, v1, v9

    new-instance v0, Lorg/jcodec/common/io/VLCBuilder;

    invoke-direct {v0}, Lorg/jcodec/common/io/VLCBuilder;-><init>()V

    invoke-static {v2, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v12, "000011"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v4, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v12, "000000"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v4, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v12, "000001"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v5, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v12, "000100"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v5, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v12, "000101"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v5, v5}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v12, "000110"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v7, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v12, "001000"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v7, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v12, "001001"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v7, v5}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v12, "001010"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v7, v7}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v12, "001011"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v9, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v12, "001100"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v9, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v12, "001101"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v9, v5}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v12, "001110"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v9, v7}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v12, "001111"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v10, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v12, "010000"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v10, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v12, "010001"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v10, v5}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v12, "010010"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v10, v7}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v12, "010011"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v11, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v12, "010100"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v11, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v12, "010101"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v11, v5}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v12, "010110"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v11, v7}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v12, "010111"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/4 v1, 0x7

    invoke-static {v1, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "011000"

    invoke-virtual {v0, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v1, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "011001"

    invoke-virtual {v0, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v1, v5}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "011010"

    invoke-virtual {v0, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v1, v7}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v1, "011011"

    invoke-virtual {v0, v12, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x8

    invoke-static {v1, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "011100"

    invoke-virtual {v0, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v1, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "011101"

    invoke-virtual {v0, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v1, v5}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "011110"

    invoke-virtual {v0, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v1, v7}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v1, "011111"

    invoke-virtual {v0, v12, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v14, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v12, "100000"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v14, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v12, "100001"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v14, v5}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v12, "100010"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v14, v7}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v12, "100011"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xa

    invoke-static {v1, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "100100"

    invoke-virtual {v0, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v1, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "100101"

    invoke-virtual {v0, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v1, v5}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "100110"

    invoke-virtual {v0, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v1, v7}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v1, "100111"

    invoke-virtual {v0, v12, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xb

    invoke-static {v1, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "101000"

    invoke-virtual {v0, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v1, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "101001"

    invoke-virtual {v0, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v1, v5}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "101010"

    invoke-virtual {v0, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v1, v7}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v1, "101011"

    invoke-virtual {v0, v12, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xc

    invoke-static {v1, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "101100"

    invoke-virtual {v0, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v1, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "101101"

    invoke-virtual {v0, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v1, v5}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "101110"

    invoke-virtual {v0, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v1, v7}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v1, "101111"

    invoke-virtual {v0, v12, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xd

    invoke-static {v1, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "110000"

    invoke-virtual {v0, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v1, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "110001"

    invoke-virtual {v0, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v1, v5}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "110010"

    invoke-virtual {v0, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v1, v7}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v1, "110011"

    invoke-virtual {v0, v12, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xe

    invoke-static {v1, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "110100"

    invoke-virtual {v0, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v1, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "110101"

    invoke-virtual {v0, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v1, v5}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "110110"

    invoke-virtual {v0, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v1, v7}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v1, "110111"

    invoke-virtual {v0, v12, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xf

    invoke-static {v1, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "111000"

    invoke-virtual {v0, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v1, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "111001"

    invoke-virtual {v0, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v1, v5}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "111010"

    invoke-virtual {v0, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v1, v7}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v1, "111011"

    invoke-virtual {v0, v12, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x10

    invoke-static {v1, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "111100"

    invoke-virtual {v0, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v1, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "111101"

    invoke-virtual {v0, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v1, v5}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v13, "111110"

    invoke-virtual {v0, v12, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v1, v7}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v12

    const-string v1, "111111"

    invoke-virtual {v0, v12, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    sget-object v1, Lorg/jcodec/codecs/h264/H264Const;->CoeffToken:[Lorg/jcodec/common/io/VLC;

    invoke-virtual {v0}, Lorg/jcodec/common/io/VLCBuilder;->getVLC()Lorg/jcodec/common/io/VLC;

    move-result-object v0

    const/16 v12, 0x8

    aput-object v0, v1, v12

    new-instance v0, Lorg/jcodec/common/io/VLCBuilder;

    invoke-direct {v0}, Lorg/jcodec/common/io/VLCBuilder;-><init>()V

    invoke-static {v2, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    invoke-virtual {v0, v1, v6}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v4, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v12, "000111"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v4, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v5, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v12, "000100"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v5, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v12, "000110"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v5, v5}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    invoke-virtual {v0, v1, v8}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v7, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v12, "000011"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v7, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v12, "0000011"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v7, v5}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v12, "0000010"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v7, v7}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v12, "000101"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v9, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v12, "000010"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v9, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v12, "00000011"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v9, v5}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v12, "00000010"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v9, v7}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v12, "0000000"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-virtual {v0}, Lorg/jcodec/common/io/VLCBuilder;->getVLC()Lorg/jcodec/common/io/VLC;

    move-result-object v0

    sput-object v0, Lorg/jcodec/codecs/h264/H264Const;->coeffTokenChromaDCY420:Lorg/jcodec/common/io/VLC;

    new-instance v0, Lorg/jcodec/common/io/VLCBuilder;

    invoke-direct {v0}, Lorg/jcodec/common/io/VLCBuilder;-><init>()V

    invoke-static {v2, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v4, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v12, "0001111"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v4, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    invoke-virtual {v0, v1, v6}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v5, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v12, "0001110"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v5, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v12, "0001101"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v5, v5}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    invoke-virtual {v0, v1, v8}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v7, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v12, "000000111"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v7, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v12, "0001100"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v7, v5}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v12, "0001011"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v7, v7}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v12, "00001"

    invoke-virtual {v0, v1, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v9, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v13, "000000110"

    invoke-virtual {v0, v1, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v9, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v13, "000000101"

    invoke-virtual {v0, v1, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v9, v5}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v13, "0001010"

    invoke-virtual {v0, v1, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v9, v7}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v13, "000001"

    invoke-virtual {v0, v1, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v10, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v13, "0000000111"

    invoke-virtual {v0, v1, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v10, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v13, "0000000110"

    invoke-virtual {v0, v1, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v10, v5}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v13, "000000100"

    invoke-virtual {v0, v1, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v10, v7}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v13, "0001001"

    invoke-virtual {v0, v1, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v11, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v13, "00000000111"

    invoke-virtual {v0, v1, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v11, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v13, "00000000110"

    invoke-virtual {v0, v1, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v11, v5}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v13, "0000000101"

    invoke-virtual {v0, v1, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v11, v7}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v1

    const-string v13, "0001000"

    invoke-virtual {v0, v1, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/4 v1, 0x7

    invoke-static {v1, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v13

    const-string v14, "000000000111"

    invoke-virtual {v0, v13, v14}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v1, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v13

    const-string v14, "000000000110"

    invoke-virtual {v0, v13, v14}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v1, v5}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v13

    const-string v14, "00000000101"

    invoke-virtual {v0, v13, v14}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v1, v7}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v13

    const-string v1, "0000000100"

    invoke-virtual {v0, v13, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x8

    invoke-static {v1, v2}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v13

    const-string v14, "0000000000111"

    invoke-virtual {v0, v13, v14}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v1, v4}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v13

    const-string v14, "000000000101"

    invoke-virtual {v0, v13, v14}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v1, v5}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v13

    const-string v14, "000000000100"

    invoke-virtual {v0, v13, v14}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-static {v1, v7}, Lorg/jcodec/codecs/h264/H264Const;->coeffToken(II)I

    move-result v13

    const-string v1, "00000000100"

    invoke-virtual {v0, v13, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-virtual {v0}, Lorg/jcodec/common/io/VLCBuilder;->getVLC()Lorg/jcodec/common/io/VLC;

    move-result-object v0

    sput-object v0, Lorg/jcodec/codecs/h264/H264Const;->coeffTokenChromaDCY422:Lorg/jcodec/common/io/VLC;

    const/4 v0, 0x7

    new-array v1, v0, [Lorg/jcodec/common/io/VLC;

    new-instance v0, Lorg/jcodec/common/io/VLCBuilder;

    invoke-direct {v0}, Lorg/jcodec/common/io/VLCBuilder;-><init>()V

    invoke-virtual {v0, v2, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "0"

    invoke-virtual {v0, v4, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jcodec/common/io/VLCBuilder;->getVLC()Lorg/jcodec/common/io/VLC;

    move-result-object v0

    aput-object v0, v1, v2

    new-instance v0, Lorg/jcodec/common/io/VLCBuilder;

    invoke-direct {v0}, Lorg/jcodec/common/io/VLCBuilder;-><init>()V

    invoke-virtual {v0, v2, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    invoke-virtual {v0, v4, v6}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "00"

    invoke-virtual {v0, v5, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jcodec/common/io/VLCBuilder;->getVLC()Lorg/jcodec/common/io/VLC;

    move-result-object v0

    aput-object v0, v1, v4

    new-instance v0, Lorg/jcodec/common/io/VLCBuilder;

    invoke-direct {v0}, Lorg/jcodec/common/io/VLCBuilder;-><init>()V

    const-string v13, "11"

    invoke-virtual {v0, v2, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "10"

    invoke-virtual {v0, v4, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    invoke-virtual {v0, v5, v6}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "00"

    invoke-virtual {v0, v7, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jcodec/common/io/VLCBuilder;->getVLC()Lorg/jcodec/common/io/VLC;

    move-result-object v0

    aput-object v0, v1, v5

    new-instance v0, Lorg/jcodec/common/io/VLCBuilder;

    invoke-direct {v0}, Lorg/jcodec/common/io/VLCBuilder;-><init>()V

    const-string v13, "11"

    invoke-virtual {v0, v2, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "10"

    invoke-virtual {v0, v4, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    invoke-virtual {v0, v5, v6}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    invoke-virtual {v0, v7, v8}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "000"

    invoke-virtual {v0, v9, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jcodec/common/io/VLCBuilder;->getVLC()Lorg/jcodec/common/io/VLC;

    move-result-object v0

    aput-object v0, v1, v7

    new-instance v0, Lorg/jcodec/common/io/VLCBuilder;

    invoke-direct {v0}, Lorg/jcodec/common/io/VLCBuilder;-><init>()V

    const-string v13, "11"

    invoke-virtual {v0, v2, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "10"

    invoke-virtual {v0, v4, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    invoke-virtual {v0, v5, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "010"

    invoke-virtual {v0, v7, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    invoke-virtual {v0, v9, v8}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "000"

    invoke-virtual {v0, v10, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jcodec/common/io/VLCBuilder;->getVLC()Lorg/jcodec/common/io/VLC;

    move-result-object v0

    aput-object v0, v1, v9

    new-instance v0, Lorg/jcodec/common/io/VLCBuilder;

    invoke-direct {v0}, Lorg/jcodec/common/io/VLCBuilder;-><init>()V

    const-string v13, "11"

    invoke-virtual {v0, v2, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "000"

    invoke-virtual {v0, v4, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    invoke-virtual {v0, v5, v8}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    invoke-virtual {v0, v7, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "010"

    invoke-virtual {v0, v9, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "101"

    invoke-virtual {v0, v10, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "100"

    invoke-virtual {v0, v11, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jcodec/common/io/VLCBuilder;->getVLC()Lorg/jcodec/common/io/VLC;

    move-result-object v0

    aput-object v0, v1, v10

    new-instance v0, Lorg/jcodec/common/io/VLCBuilder;

    invoke-direct {v0}, Lorg/jcodec/common/io/VLCBuilder;-><init>()V

    const-string v13, "111"

    invoke-virtual {v0, v2, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "110"

    invoke-virtual {v0, v4, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "101"

    invoke-virtual {v0, v5, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "100"

    invoke-virtual {v0, v7, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    invoke-virtual {v0, v9, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "010"

    invoke-virtual {v0, v10, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    invoke-virtual {v0, v11, v8}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "0001"

    const/4 v14, 0x7

    invoke-virtual {v0, v14, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const/16 v13, 0x8

    invoke-virtual {v0, v13, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "000001"

    const/16 v14, 0x9

    invoke-virtual {v0, v14, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "0000001"

    const/16 v14, 0xa

    invoke-virtual {v0, v14, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "00000001"

    const/16 v14, 0xb

    invoke-virtual {v0, v14, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "000000001"

    const/16 v14, 0xc

    invoke-virtual {v0, v14, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "0000000001"

    const/16 v14, 0xd

    invoke-virtual {v0, v14, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "00000000001"

    const/16 v14, 0xe

    invoke-virtual {v0, v14, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jcodec/common/io/VLCBuilder;->getVLC()Lorg/jcodec/common/io/VLC;

    move-result-object v0

    aput-object v0, v1, v11

    sput-object v1, Lorg/jcodec/codecs/h264/H264Const;->run:[Lorg/jcodec/common/io/VLC;

    const/16 v0, 0xf

    new-array v1, v0, [Lorg/jcodec/common/io/VLC;

    new-instance v0, Lorg/jcodec/common/io/VLCBuilder;

    invoke-direct {v0}, Lorg/jcodec/common/io/VLCBuilder;-><init>()V

    invoke-virtual {v0, v2, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    invoke-virtual {v0, v4, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "010"

    invoke-virtual {v0, v5, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "0011"

    invoke-virtual {v0, v7, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "0010"

    invoke-virtual {v0, v9, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "00011"

    invoke-virtual {v0, v10, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "00010"

    invoke-virtual {v0, v11, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "000011"

    const/4 v14, 0x7

    invoke-virtual {v0, v14, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "000010"

    const/16 v14, 0x8

    invoke-virtual {v0, v14, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "0000011"

    const/16 v14, 0x9

    invoke-virtual {v0, v14, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "0000010"

    const/16 v14, 0xa

    invoke-virtual {v0, v14, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "00000011"

    const/16 v14, 0xb

    invoke-virtual {v0, v14, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "00000010"

    const/16 v14, 0xc

    invoke-virtual {v0, v14, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "000000011"

    const/16 v14, 0xd

    invoke-virtual {v0, v14, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "000000010"

    const/16 v14, 0xe

    invoke-virtual {v0, v14, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "000000001"

    const/16 v14, 0xf

    invoke-virtual {v0, v14, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jcodec/common/io/VLCBuilder;->getVLC()Lorg/jcodec/common/io/VLC;

    move-result-object v0

    aput-object v0, v1, v2

    new-instance v0, Lorg/jcodec/common/io/VLCBuilder;

    invoke-direct {v0}, Lorg/jcodec/common/io/VLCBuilder;-><init>()V

    const-string v13, "111"

    invoke-virtual {v0, v2, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "110"

    invoke-virtual {v0, v4, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "101"

    invoke-virtual {v0, v5, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "100"

    invoke-virtual {v0, v7, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    invoke-virtual {v0, v9, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "0101"

    invoke-virtual {v0, v10, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "0100"

    invoke-virtual {v0, v11, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "0011"

    const/4 v14, 0x7

    invoke-virtual {v0, v14, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "0010"

    const/16 v14, 0x8

    invoke-virtual {v0, v14, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "00011"

    const/16 v14, 0x9

    invoke-virtual {v0, v14, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "00010"

    const/16 v14, 0xa

    invoke-virtual {v0, v14, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "000011"

    const/16 v14, 0xb

    invoke-virtual {v0, v14, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "000010"

    const/16 v14, 0xc

    invoke-virtual {v0, v14, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "000001"

    const/16 v14, 0xd

    invoke-virtual {v0, v14, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "000000"

    const/16 v14, 0xe

    invoke-virtual {v0, v14, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jcodec/common/io/VLCBuilder;->getVLC()Lorg/jcodec/common/io/VLC;

    move-result-object v0

    aput-object v0, v1, v4

    new-instance v0, Lorg/jcodec/common/io/VLCBuilder;

    invoke-direct {v0}, Lorg/jcodec/common/io/VLCBuilder;-><init>()V

    const-string v13, "0101"

    invoke-virtual {v0, v2, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "111"

    invoke-virtual {v0, v4, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "110"

    invoke-virtual {v0, v5, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "101"

    invoke-virtual {v0, v7, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "0100"

    invoke-virtual {v0, v9, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "0011"

    invoke-virtual {v0, v10, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "100"

    invoke-virtual {v0, v11, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const/4 v13, 0x7

    invoke-virtual {v0, v13, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "0010"

    const/16 v14, 0x8

    invoke-virtual {v0, v14, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "00011"

    const/16 v14, 0x9

    invoke-virtual {v0, v14, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "00010"

    const/16 v14, 0xa

    invoke-virtual {v0, v14, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "000001"

    const/16 v14, 0xb

    invoke-virtual {v0, v14, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const/16 v13, 0xc

    invoke-virtual {v0, v13, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "000000"

    const/16 v14, 0xd

    invoke-virtual {v0, v14, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jcodec/common/io/VLCBuilder;->getVLC()Lorg/jcodec/common/io/VLC;

    move-result-object v0

    aput-object v0, v1, v5

    new-instance v0, Lorg/jcodec/common/io/VLCBuilder;

    invoke-direct {v0}, Lorg/jcodec/common/io/VLCBuilder;-><init>()V

    const-string v13, "00011"

    invoke-virtual {v0, v2, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "111"

    invoke-virtual {v0, v4, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "0101"

    invoke-virtual {v0, v5, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "0100"

    invoke-virtual {v0, v7, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "110"

    invoke-virtual {v0, v9, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "101"

    invoke-virtual {v0, v10, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "100"

    invoke-virtual {v0, v11, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "0011"

    const/4 v14, 0x7

    invoke-virtual {v0, v14, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const/16 v13, 0x8

    invoke-virtual {v0, v13, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "0010"

    const/16 v14, 0x9

    invoke-virtual {v0, v14, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "00010"

    const/16 v14, 0xa

    invoke-virtual {v0, v14, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const/16 v13, 0xb

    invoke-virtual {v0, v13, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "00000"

    const/16 v14, 0xc

    invoke-virtual {v0, v14, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jcodec/common/io/VLCBuilder;->getVLC()Lorg/jcodec/common/io/VLC;

    move-result-object v0

    aput-object v0, v1, v7

    new-instance v0, Lorg/jcodec/common/io/VLCBuilder;

    invoke-direct {v0}, Lorg/jcodec/common/io/VLCBuilder;-><init>()V

    const-string v13, "0101"

    invoke-virtual {v0, v2, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "0100"

    invoke-virtual {v0, v4, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "0011"

    invoke-virtual {v0, v5, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "111"

    invoke-virtual {v0, v7, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "110"

    invoke-virtual {v0, v9, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "101"

    invoke-virtual {v0, v10, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "100"

    invoke-virtual {v0, v11, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const/4 v13, 0x7

    invoke-virtual {v0, v13, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "0010"

    const/16 v14, 0x8

    invoke-virtual {v0, v14, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const/16 v13, 0x9

    invoke-virtual {v0, v13, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "0001"

    const/16 v14, 0xa

    invoke-virtual {v0, v14, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "00000"

    const/16 v14, 0xb

    invoke-virtual {v0, v14, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jcodec/common/io/VLCBuilder;->getVLC()Lorg/jcodec/common/io/VLC;

    move-result-object v0

    aput-object v0, v1, v9

    new-instance v0, Lorg/jcodec/common/io/VLCBuilder;

    invoke-direct {v0}, Lorg/jcodec/common/io/VLCBuilder;-><init>()V

    const-string v13, "000001"

    invoke-virtual {v0, v2, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    invoke-virtual {v0, v4, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "111"

    invoke-virtual {v0, v5, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "110"

    invoke-virtual {v0, v7, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "101"

    invoke-virtual {v0, v9, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "100"

    invoke-virtual {v0, v10, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    invoke-virtual {v0, v11, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "010"

    const/4 v14, 0x7

    invoke-virtual {v0, v14, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "0001"

    const/16 v14, 0x8

    invoke-virtual {v0, v14, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const/16 v13, 0x9

    invoke-virtual {v0, v13, v8}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "000000"

    const/16 v14, 0xa

    invoke-virtual {v0, v14, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jcodec/common/io/VLCBuilder;->getVLC()Lorg/jcodec/common/io/VLC;

    move-result-object v0

    aput-object v0, v1, v10

    new-instance v0, Lorg/jcodec/common/io/VLCBuilder;

    invoke-direct {v0}, Lorg/jcodec/common/io/VLCBuilder;-><init>()V

    const-string v13, "000001"

    invoke-virtual {v0, v2, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    invoke-virtual {v0, v4, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "101"

    invoke-virtual {v0, v5, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "100"

    invoke-virtual {v0, v7, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    invoke-virtual {v0, v9, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "11"

    invoke-virtual {v0, v10, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "010"

    invoke-virtual {v0, v11, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "0001"

    const/4 v14, 0x7

    invoke-virtual {v0, v14, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const/16 v13, 0x8

    invoke-virtual {v0, v13, v8}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "000000"

    const/16 v14, 0x9

    invoke-virtual {v0, v14, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jcodec/common/io/VLCBuilder;->getVLC()Lorg/jcodec/common/io/VLC;

    move-result-object v0

    aput-object v0, v1, v11

    new-instance v0, Lorg/jcodec/common/io/VLCBuilder;

    invoke-direct {v0}, Lorg/jcodec/common/io/VLCBuilder;-><init>()V

    const-string v13, "000001"

    invoke-virtual {v0, v2, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "0001"

    invoke-virtual {v0, v4, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    invoke-virtual {v0, v5, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    invoke-virtual {v0, v7, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "11"

    invoke-virtual {v0, v9, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "10"

    invoke-virtual {v0, v10, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v13, "010"

    invoke-virtual {v0, v11, v13}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const/4 v13, 0x7

    invoke-virtual {v0, v13, v8}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v14, "000000"

    const/16 v11, 0x8

    invoke-virtual {v0, v11, v14}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jcodec/common/io/VLCBuilder;->getVLC()Lorg/jcodec/common/io/VLC;

    move-result-object v0

    aput-object v0, v1, v13

    new-instance v0, Lorg/jcodec/common/io/VLCBuilder;

    invoke-direct {v0}, Lorg/jcodec/common/io/VLCBuilder;-><init>()V

    const-string v11, "000001"

    invoke-virtual {v0, v2, v11}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v11, "000000"

    invoke-virtual {v0, v4, v11}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v11, "0001"

    invoke-virtual {v0, v5, v11}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v11, "11"

    invoke-virtual {v0, v7, v11}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v11, "10"

    invoke-virtual {v0, v9, v11}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    invoke-virtual {v0, v10, v8}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const/4 v11, 0x6

    invoke-virtual {v0, v11, v6}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const/4 v11, 0x7

    invoke-virtual {v0, v11, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jcodec/common/io/VLCBuilder;->getVLC()Lorg/jcodec/common/io/VLC;

    move-result-object v0

    const/16 v11, 0x8

    aput-object v0, v1, v11

    new-instance v0, Lorg/jcodec/common/io/VLCBuilder;

    invoke-direct {v0}, Lorg/jcodec/common/io/VLCBuilder;-><init>()V

    invoke-virtual {v0, v2, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v11, "00000"

    invoke-virtual {v0, v4, v11}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    invoke-virtual {v0, v5, v8}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v11, "11"

    invoke-virtual {v0, v7, v11}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v11, "10"

    invoke-virtual {v0, v9, v11}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    invoke-virtual {v0, v10, v6}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v11, "0001"

    const/4 v13, 0x6

    invoke-virtual {v0, v13, v11}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jcodec/common/io/VLCBuilder;->getVLC()Lorg/jcodec/common/io/VLC;

    move-result-object v0

    const/16 v11, 0x9

    aput-object v0, v1, v11

    new-instance v0, Lorg/jcodec/common/io/VLCBuilder;

    invoke-direct {v0}, Lorg/jcodec/common/io/VLCBuilder;-><init>()V

    const-string v11, "0000"

    invoke-virtual {v0, v2, v11}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v11, "0001"

    invoke-virtual {v0, v4, v11}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    invoke-virtual {v0, v5, v8}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v11, "010"

    invoke-virtual {v0, v7, v11}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    invoke-virtual {v0, v9, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    invoke-virtual {v0, v10, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jcodec/common/io/VLCBuilder;->getVLC()Lorg/jcodec/common/io/VLC;

    move-result-object v0

    const/16 v11, 0xa

    aput-object v0, v1, v11

    new-instance v0, Lorg/jcodec/common/io/VLCBuilder;

    invoke-direct {v0}, Lorg/jcodec/common/io/VLCBuilder;-><init>()V

    const-string v11, "0000"

    invoke-virtual {v0, v2, v11}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v11, "0001"

    invoke-virtual {v0, v4, v11}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    invoke-virtual {v0, v5, v6}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    invoke-virtual {v0, v7, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    invoke-virtual {v0, v9, v8}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jcodec/common/io/VLCBuilder;->getVLC()Lorg/jcodec/common/io/VLC;

    move-result-object v0

    const/16 v11, 0xb

    aput-object v0, v1, v11

    new-instance v0, Lorg/jcodec/common/io/VLCBuilder;

    invoke-direct {v0}, Lorg/jcodec/common/io/VLCBuilder;-><init>()V

    const-string v11, "000"

    invoke-virtual {v0, v2, v11}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    invoke-virtual {v0, v4, v8}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    invoke-virtual {v0, v5, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    invoke-virtual {v0, v7, v6}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jcodec/common/io/VLCBuilder;->getVLC()Lorg/jcodec/common/io/VLC;

    move-result-object v0

    const/16 v11, 0xc

    aput-object v0, v1, v11

    new-instance v0, Lorg/jcodec/common/io/VLCBuilder;

    invoke-direct {v0}, Lorg/jcodec/common/io/VLCBuilder;-><init>()V

    const-string v11, "00"

    invoke-virtual {v0, v2, v11}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    invoke-virtual {v0, v4, v6}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    invoke-virtual {v0, v5, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jcodec/common/io/VLCBuilder;->getVLC()Lorg/jcodec/common/io/VLC;

    move-result-object v0

    const/16 v11, 0xd

    aput-object v0, v1, v11

    new-instance v0, Lorg/jcodec/common/io/VLCBuilder;

    invoke-direct {v0}, Lorg/jcodec/common/io/VLCBuilder;-><init>()V

    const-string v11, "0"

    invoke-virtual {v0, v2, v11}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    invoke-virtual {v0, v4, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jcodec/common/io/VLCBuilder;->getVLC()Lorg/jcodec/common/io/VLC;

    move-result-object v0

    const/16 v11, 0xe

    aput-object v0, v1, v11

    sput-object v1, Lorg/jcodec/codecs/h264/H264Const;->totalZeros16:[Lorg/jcodec/common/io/VLC;

    new-array v0, v7, [Lorg/jcodec/common/io/VLC;

    new-instance v1, Lorg/jcodec/common/io/VLCBuilder;

    invoke-direct {v1}, Lorg/jcodec/common/io/VLCBuilder;-><init>()V

    invoke-virtual {v1, v2, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v1

    invoke-virtual {v1, v4, v6}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v1

    invoke-virtual {v1, v5, v8}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v1

    const-string v11, "000"

    invoke-virtual {v1, v7, v11}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v1

    invoke-virtual {v1}, Lorg/jcodec/common/io/VLCBuilder;->getVLC()Lorg/jcodec/common/io/VLC;

    move-result-object v1

    aput-object v1, v0, v2

    new-instance v1, Lorg/jcodec/common/io/VLCBuilder;

    invoke-direct {v1}, Lorg/jcodec/common/io/VLCBuilder;-><init>()V

    invoke-virtual {v1, v2, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v1

    invoke-virtual {v1, v4, v6}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v1

    const-string v11, "00"

    invoke-virtual {v1, v5, v11}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v1

    invoke-virtual {v1}, Lorg/jcodec/common/io/VLCBuilder;->getVLC()Lorg/jcodec/common/io/VLC;

    move-result-object v1

    aput-object v1, v0, v4

    new-instance v1, Lorg/jcodec/common/io/VLCBuilder;

    invoke-direct {v1}, Lorg/jcodec/common/io/VLCBuilder;-><init>()V

    invoke-virtual {v1, v2, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v1

    const-string v11, "0"

    invoke-virtual {v1, v4, v11}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v1

    invoke-virtual {v1}, Lorg/jcodec/common/io/VLCBuilder;->getVLC()Lorg/jcodec/common/io/VLC;

    move-result-object v1

    aput-object v1, v0, v5

    sput-object v0, Lorg/jcodec/codecs/h264/H264Const;->totalZeros4:[Lorg/jcodec/common/io/VLC;

    const/4 v0, 0x7

    new-array v1, v0, [Lorg/jcodec/common/io/VLC;

    new-instance v0, Lorg/jcodec/common/io/VLCBuilder;

    invoke-direct {v0}, Lorg/jcodec/common/io/VLCBuilder;-><init>()V

    invoke-virtual {v0, v2, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v11, "010"

    invoke-virtual {v0, v4, v11}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    invoke-virtual {v0, v5, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v11, "0010"

    invoke-virtual {v0, v7, v11}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v11, "0011"

    invoke-virtual {v0, v9, v11}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v11, "0001"

    invoke-virtual {v0, v10, v11}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const/4 v11, 0x6

    invoke-virtual {v0, v11, v12}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v11, "00000"

    const/4 v12, 0x7

    invoke-virtual {v0, v12, v11}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jcodec/common/io/VLCBuilder;->getVLC()Lorg/jcodec/common/io/VLC;

    move-result-object v0

    aput-object v0, v1, v2

    new-instance v0, Lorg/jcodec/common/io/VLCBuilder;

    invoke-direct {v0}, Lorg/jcodec/common/io/VLCBuilder;-><init>()V

    const-string v11, "000"

    invoke-virtual {v0, v2, v11}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    invoke-virtual {v0, v4, v6}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    invoke-virtual {v0, v5, v8}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v11, "100"

    invoke-virtual {v0, v7, v11}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v11, "101"

    invoke-virtual {v0, v9, v11}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v11, "110"

    invoke-virtual {v0, v10, v11}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v11, "111"

    const/4 v12, 0x6

    invoke-virtual {v0, v12, v11}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jcodec/common/io/VLCBuilder;->getVLC()Lorg/jcodec/common/io/VLC;

    move-result-object v0

    aput-object v0, v1, v4

    new-instance v0, Lorg/jcodec/common/io/VLCBuilder;

    invoke-direct {v0}, Lorg/jcodec/common/io/VLCBuilder;-><init>()V

    const-string v11, "000"

    invoke-virtual {v0, v2, v11}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    invoke-virtual {v0, v4, v8}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    invoke-virtual {v0, v5, v6}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v8, "10"

    invoke-virtual {v0, v7, v8}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v8, "110"

    invoke-virtual {v0, v9, v8}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v8, "111"

    invoke-virtual {v0, v10, v8}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jcodec/common/io/VLCBuilder;->getVLC()Lorg/jcodec/common/io/VLC;

    move-result-object v0

    aput-object v0, v1, v5

    new-instance v0, Lorg/jcodec/common/io/VLCBuilder;

    invoke-direct {v0}, Lorg/jcodec/common/io/VLCBuilder;-><init>()V

    const-string v8, "110"

    invoke-virtual {v0, v2, v8}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v8, "00"

    invoke-virtual {v0, v4, v8}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    invoke-virtual {v0, v5, v6}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v8, "10"

    invoke-virtual {v0, v7, v8}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v8, "111"

    invoke-virtual {v0, v9, v8}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jcodec/common/io/VLCBuilder;->getVLC()Lorg/jcodec/common/io/VLC;

    move-result-object v0

    aput-object v0, v1, v7

    new-instance v0, Lorg/jcodec/common/io/VLCBuilder;

    invoke-direct {v0}, Lorg/jcodec/common/io/VLCBuilder;-><init>()V

    const-string v8, "00"

    invoke-virtual {v0, v2, v8}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    invoke-virtual {v0, v4, v6}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v8, "10"

    invoke-virtual {v0, v5, v8}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    const-string v8, "11"

    invoke-virtual {v0, v7, v8}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jcodec/common/io/VLCBuilder;->getVLC()Lorg/jcodec/common/io/VLC;

    move-result-object v0

    aput-object v0, v1, v9

    new-instance v0, Lorg/jcodec/common/io/VLCBuilder;

    invoke-direct {v0}, Lorg/jcodec/common/io/VLCBuilder;-><init>()V

    const-string v8, "00"

    invoke-virtual {v0, v2, v8}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    invoke-virtual {v0, v4, v6}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    invoke-virtual {v0, v5, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jcodec/common/io/VLCBuilder;->getVLC()Lorg/jcodec/common/io/VLC;

    move-result-object v0

    aput-object v0, v1, v10

    new-instance v0, Lorg/jcodec/common/io/VLCBuilder;

    invoke-direct {v0}, Lorg/jcodec/common/io/VLCBuilder;-><init>()V

    const-string v6, "0"

    invoke-virtual {v0, v2, v6}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    invoke-virtual {v0, v4, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jcodec/common/io/VLCBuilder;->getVLC()Lorg/jcodec/common/io/VLC;

    move-result-object v0

    const/4 v3, 0x6

    aput-object v0, v1, v3

    sput-object v1, Lorg/jcodec/codecs/h264/H264Const;->totalZeros8:[Lorg/jcodec/common/io/VLC;

    const/16 v0, 0x16

    new-array v0, v0, [[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    const/4 v1, 0x0

    aput-object v1, v0, v2

    new-array v1, v4, [Lorg/jcodec/codecs/h264/H264Const$PartPred;

    sget-object v3, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L0:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aput-object v3, v1, v2

    aput-object v1, v0, v4

    new-array v1, v4, [Lorg/jcodec/codecs/h264/H264Const$PartPred;

    sget-object v3, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L1:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aput-object v3, v1, v2

    aput-object v1, v0, v5

    new-array v1, v4, [Lorg/jcodec/codecs/h264/H264Const$PartPred;

    sget-object v3, Lorg/jcodec/codecs/h264/H264Const$PartPred;->Bi:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aput-object v3, v1, v2

    aput-object v1, v0, v7

    new-array v1, v5, [Lorg/jcodec/codecs/h264/H264Const$PartPred;

    sget-object v3, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L0:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aput-object v3, v1, v2

    sget-object v3, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L0:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aput-object v3, v1, v4

    aput-object v1, v0, v9

    new-array v1, v5, [Lorg/jcodec/codecs/h264/H264Const$PartPred;

    sget-object v3, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L0:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aput-object v3, v1, v2

    sget-object v3, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L0:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aput-object v3, v1, v4

    aput-object v1, v0, v10

    new-array v1, v5, [Lorg/jcodec/codecs/h264/H264Const$PartPred;

    sget-object v3, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L1:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aput-object v3, v1, v2

    sget-object v3, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L1:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aput-object v3, v1, v4

    const/4 v3, 0x6

    aput-object v1, v0, v3

    new-array v1, v5, [Lorg/jcodec/codecs/h264/H264Const$PartPred;

    sget-object v3, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L1:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aput-object v3, v1, v2

    sget-object v3, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L1:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aput-object v3, v1, v4

    const/4 v3, 0x7

    aput-object v1, v0, v3

    new-array v1, v5, [Lorg/jcodec/codecs/h264/H264Const$PartPred;

    sget-object v3, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L0:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aput-object v3, v1, v2

    sget-object v3, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L1:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aput-object v3, v1, v4

    const/16 v3, 0x8

    aput-object v1, v0, v3

    new-array v1, v5, [Lorg/jcodec/codecs/h264/H264Const$PartPred;

    sget-object v3, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L0:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aput-object v3, v1, v2

    sget-object v3, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L1:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aput-object v3, v1, v4

    const/16 v3, 0x9

    aput-object v1, v0, v3

    new-array v1, v5, [Lorg/jcodec/codecs/h264/H264Const$PartPred;

    sget-object v3, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L1:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aput-object v3, v1, v2

    sget-object v3, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L0:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aput-object v3, v1, v4

    const/16 v3, 0xa

    aput-object v1, v0, v3

    new-array v1, v5, [Lorg/jcodec/codecs/h264/H264Const$PartPred;

    sget-object v3, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L1:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aput-object v3, v1, v2

    sget-object v3, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L0:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aput-object v3, v1, v4

    const/16 v3, 0xb

    aput-object v1, v0, v3

    new-array v1, v5, [Lorg/jcodec/codecs/h264/H264Const$PartPred;

    sget-object v3, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L0:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aput-object v3, v1, v2

    sget-object v3, Lorg/jcodec/codecs/h264/H264Const$PartPred;->Bi:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aput-object v3, v1, v4

    const/16 v3, 0xc

    aput-object v1, v0, v3

    new-array v1, v5, [Lorg/jcodec/codecs/h264/H264Const$PartPred;

    sget-object v3, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L0:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aput-object v3, v1, v2

    sget-object v3, Lorg/jcodec/codecs/h264/H264Const$PartPred;->Bi:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aput-object v3, v1, v4

    const/16 v3, 0xd

    aput-object v1, v0, v3

    new-array v1, v5, [Lorg/jcodec/codecs/h264/H264Const$PartPred;

    sget-object v3, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L1:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aput-object v3, v1, v2

    sget-object v3, Lorg/jcodec/codecs/h264/H264Const$PartPred;->Bi:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aput-object v3, v1, v4

    const/16 v3, 0xe

    aput-object v1, v0, v3

    new-array v1, v5, [Lorg/jcodec/codecs/h264/H264Const$PartPred;

    sget-object v3, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L1:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aput-object v3, v1, v2

    sget-object v3, Lorg/jcodec/codecs/h264/H264Const$PartPred;->Bi:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aput-object v3, v1, v4

    const/16 v3, 0xf

    aput-object v1, v0, v3

    new-array v1, v5, [Lorg/jcodec/codecs/h264/H264Const$PartPred;

    sget-object v3, Lorg/jcodec/codecs/h264/H264Const$PartPred;->Bi:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aput-object v3, v1, v2

    sget-object v3, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L0:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aput-object v3, v1, v4

    const/16 v3, 0x10

    aput-object v1, v0, v3

    new-array v1, v5, [Lorg/jcodec/codecs/h264/H264Const$PartPred;

    sget-object v3, Lorg/jcodec/codecs/h264/H264Const$PartPred;->Bi:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aput-object v3, v1, v2

    sget-object v3, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L0:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aput-object v3, v1, v4

    const/16 v3, 0x11

    aput-object v1, v0, v3

    new-array v1, v5, [Lorg/jcodec/codecs/h264/H264Const$PartPred;

    sget-object v3, Lorg/jcodec/codecs/h264/H264Const$PartPred;->Bi:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aput-object v3, v1, v2

    sget-object v3, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L1:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aput-object v3, v1, v4

    const/16 v3, 0x12

    aput-object v1, v0, v3

    new-array v1, v5, [Lorg/jcodec/codecs/h264/H264Const$PartPred;

    sget-object v3, Lorg/jcodec/codecs/h264/H264Const$PartPred;->Bi:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aput-object v3, v1, v2

    sget-object v3, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L1:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aput-object v3, v1, v4

    const/16 v3, 0x13

    aput-object v1, v0, v3

    new-array v1, v5, [Lorg/jcodec/codecs/h264/H264Const$PartPred;

    sget-object v3, Lorg/jcodec/codecs/h264/H264Const$PartPred;->Bi:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aput-object v3, v1, v2

    sget-object v3, Lorg/jcodec/codecs/h264/H264Const$PartPred;->Bi:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aput-object v3, v1, v4

    const/16 v3, 0x14

    aput-object v1, v0, v3

    new-array v1, v5, [Lorg/jcodec/codecs/h264/H264Const$PartPred;

    sget-object v3, Lorg/jcodec/codecs/h264/H264Const$PartPred;->Bi:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aput-object v3, v1, v2

    sget-object v3, Lorg/jcodec/codecs/h264/H264Const$PartPred;->Bi:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aput-object v3, v1, v4

    const/16 v3, 0x15

    aput-object v1, v0, v3

    sput-object v0, Lorg/jcodec/codecs/h264/H264Const;->bPredModes:[[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    const/16 v0, 0x17

    new-array v0, v0, [Lorg/jcodec/codecs/h264/io/model/MBType;

    sget-object v1, Lorg/jcodec/codecs/h264/io/model/MBType;->B_Direct_16x16:Lorg/jcodec/codecs/h264/io/model/MBType;

    aput-object v1, v0, v2

    sget-object v1, Lorg/jcodec/codecs/h264/io/model/MBType;->B_L0_16x16:Lorg/jcodec/codecs/h264/io/model/MBType;

    aput-object v1, v0, v4

    sget-object v1, Lorg/jcodec/codecs/h264/io/model/MBType;->B_L1_16x16:Lorg/jcodec/codecs/h264/io/model/MBType;

    aput-object v1, v0, v5

    sget-object v1, Lorg/jcodec/codecs/h264/io/model/MBType;->B_Bi_16x16:Lorg/jcodec/codecs/h264/io/model/MBType;

    aput-object v1, v0, v7

    sget-object v1, Lorg/jcodec/codecs/h264/io/model/MBType;->B_L0_L0_16x8:Lorg/jcodec/codecs/h264/io/model/MBType;

    aput-object v1, v0, v9

    sget-object v1, Lorg/jcodec/codecs/h264/io/model/MBType;->B_L0_L0_8x16:Lorg/jcodec/codecs/h264/io/model/MBType;

    aput-object v1, v0, v10

    sget-object v1, Lorg/jcodec/codecs/h264/io/model/MBType;->B_L1_L1_16x8:Lorg/jcodec/codecs/h264/io/model/MBType;

    const/4 v3, 0x6

    aput-object v1, v0, v3

    sget-object v1, Lorg/jcodec/codecs/h264/io/model/MBType;->B_L1_L1_8x16:Lorg/jcodec/codecs/h264/io/model/MBType;

    const/4 v3, 0x7

    aput-object v1, v0, v3

    sget-object v1, Lorg/jcodec/codecs/h264/io/model/MBType;->B_L0_L1_16x8:Lorg/jcodec/codecs/h264/io/model/MBType;

    const/16 v3, 0x8

    aput-object v1, v0, v3

    sget-object v1, Lorg/jcodec/codecs/h264/io/model/MBType;->B_L0_L1_8x16:Lorg/jcodec/codecs/h264/io/model/MBType;

    const/16 v3, 0x9

    aput-object v1, v0, v3

    sget-object v1, Lorg/jcodec/codecs/h264/io/model/MBType;->B_L1_L0_16x8:Lorg/jcodec/codecs/h264/io/model/MBType;

    const/16 v3, 0xa

    aput-object v1, v0, v3

    sget-object v1, Lorg/jcodec/codecs/h264/io/model/MBType;->B_L1_L0_8x16:Lorg/jcodec/codecs/h264/io/model/MBType;

    const/16 v3, 0xb

    aput-object v1, v0, v3

    sget-object v1, Lorg/jcodec/codecs/h264/io/model/MBType;->B_L0_Bi_16x8:Lorg/jcodec/codecs/h264/io/model/MBType;

    const/16 v3, 0xc

    aput-object v1, v0, v3

    sget-object v1, Lorg/jcodec/codecs/h264/io/model/MBType;->B_L0_Bi_8x16:Lorg/jcodec/codecs/h264/io/model/MBType;

    const/16 v3, 0xd

    aput-object v1, v0, v3

    sget-object v1, Lorg/jcodec/codecs/h264/io/model/MBType;->B_L1_Bi_16x8:Lorg/jcodec/codecs/h264/io/model/MBType;

    const/16 v3, 0xe

    aput-object v1, v0, v3

    sget-object v1, Lorg/jcodec/codecs/h264/io/model/MBType;->B_L1_Bi_8x16:Lorg/jcodec/codecs/h264/io/model/MBType;

    const/16 v3, 0xf

    aput-object v1, v0, v3

    sget-object v1, Lorg/jcodec/codecs/h264/io/model/MBType;->B_Bi_L0_16x8:Lorg/jcodec/codecs/h264/io/model/MBType;

    const/16 v3, 0x10

    aput-object v1, v0, v3

    const/16 v1, 0x11

    sget-object v3, Lorg/jcodec/codecs/h264/io/model/MBType;->B_Bi_L0_8x16:Lorg/jcodec/codecs/h264/io/model/MBType;

    aput-object v3, v0, v1

    const/16 v1, 0x12

    sget-object v3, Lorg/jcodec/codecs/h264/io/model/MBType;->B_Bi_L1_16x8:Lorg/jcodec/codecs/h264/io/model/MBType;

    aput-object v3, v0, v1

    const/16 v1, 0x13

    sget-object v3, Lorg/jcodec/codecs/h264/io/model/MBType;->B_Bi_L1_8x16:Lorg/jcodec/codecs/h264/io/model/MBType;

    aput-object v3, v0, v1

    const/16 v1, 0x14

    sget-object v3, Lorg/jcodec/codecs/h264/io/model/MBType;->B_Bi_Bi_16x8:Lorg/jcodec/codecs/h264/io/model/MBType;

    aput-object v3, v0, v1

    const/16 v1, 0x15

    sget-object v3, Lorg/jcodec/codecs/h264/io/model/MBType;->B_Bi_Bi_8x16:Lorg/jcodec/codecs/h264/io/model/MBType;

    aput-object v3, v0, v1

    const/16 v1, 0x16

    sget-object v3, Lorg/jcodec/codecs/h264/io/model/MBType;->B_8x8:Lorg/jcodec/codecs/h264/io/model/MBType;

    aput-object v3, v0, v1

    sput-object v0, Lorg/jcodec/codecs/h264/H264Const;->bMbTypes:[Lorg/jcodec/codecs/h264/io/model/MBType;

    const/16 v0, 0x16

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lorg/jcodec/codecs/h264/H264Const;->bPartW:[I

    const/16 v0, 0x16

    new-array v0, v0, [I

    fill-array-data v0, :array_1

    sput-object v0, Lorg/jcodec/codecs/h264/H264Const;->bPartH:[I

    const/16 v0, 0x10

    new-array v1, v0, [I

    fill-array-data v1, :array_2

    sput-object v1, Lorg/jcodec/codecs/h264/H264Const;->BLK_X:[I

    new-array v1, v0, [I

    fill-array-data v1, :array_3

    sput-object v1, Lorg/jcodec/codecs/h264/H264Const;->BLK_Y:[I

    new-array v1, v9, [I

    fill-array-data v1, :array_4

    sput-object v1, Lorg/jcodec/codecs/h264/H264Const;->BLK_8x8_X:[I

    new-array v1, v9, [I

    fill-array-data v1, :array_5

    sput-object v1, Lorg/jcodec/codecs/h264/H264Const;->BLK_8x8_Y:[I

    new-array v1, v0, [I

    fill-array-data v1, :array_6

    sput-object v1, Lorg/jcodec/codecs/h264/H264Const;->BLK_INV_MAP:[I

    new-array v1, v0, [I

    fill-array-data v1, :array_7

    sput-object v1, Lorg/jcodec/codecs/h264/H264Const;->MB_BLK_OFF_LEFT:[I

    new-array v1, v0, [I

    fill-array-data v1, :array_8

    sput-object v1, Lorg/jcodec/codecs/h264/H264Const;->MB_BLK_OFF_TOP:[I

    const/16 v0, 0x34

    new-array v0, v0, [I

    fill-array-data v0, :array_9

    sput-object v0, Lorg/jcodec/codecs/h264/H264Const;->QP_SCALE_CR:[I

    const/4 v0, 0x0

    move-object v1, v0

    check-cast v1, [[B

    const/4 v1, 0x0

    invoke-static {v2, v2, v0, v1}, Lorg/jcodec/common/model/Picture;->createPicture(II[[BLorg/jcodec/common/model/ColorSpace;)Lorg/jcodec/common/model/Picture;

    move-result-object v0

    sput-object v0, Lorg/jcodec/codecs/h264/H264Const;->NO_PIC:Lorg/jcodec/common/model/Picture;

    new-array v0, v9, [I

    fill-array-data v0, :array_a

    sput-object v0, Lorg/jcodec/codecs/h264/H264Const;->BLK_8x8_MB_OFF_LUMA:[I

    new-array v0, v9, [I

    fill-array-data v0, :array_b

    sput-object v0, Lorg/jcodec/codecs/h264/H264Const;->BLK_8x8_MB_OFF_CHROMA:[I

    const/16 v0, 0x10

    new-array v1, v0, [I

    fill-array-data v1, :array_c

    sput-object v1, Lorg/jcodec/codecs/h264/H264Const;->BLK_4x4_MB_OFF_LUMA:[I

    new-array v1, v0, [I

    fill-array-data v1, :array_d

    sput-object v1, Lorg/jcodec/codecs/h264/H264Const;->BLK_8x8_IND:[I

    new-array v0, v9, [[I

    new-array v1, v9, [I

    fill-array-data v1, :array_e

    aput-object v1, v0, v2

    new-array v1, v9, [I

    fill-array-data v1, :array_f

    aput-object v1, v0, v4

    new-array v1, v9, [I

    fill-array-data v1, :array_10

    aput-object v1, v0, v5

    new-array v1, v9, [I

    fill-array-data v1, :array_11

    aput-object v1, v0, v7

    sput-object v0, Lorg/jcodec/codecs/h264/H264Const;->BLK8x8_BLOCKS:[[I

    new-array v0, v9, [[I

    new-array v1, v4, [I

    aput v2, v1, v2

    aput-object v1, v0, v2

    new-array v1, v4, [I

    aput v4, v1, v2

    aput-object v1, v0, v4

    new-array v1, v4, [I

    aput v5, v1, v2

    aput-object v1, v0, v5

    new-array v1, v4, [I

    aput v7, v1, v2

    aput-object v1, v0, v7

    sput-object v0, Lorg/jcodec/codecs/h264/H264Const;->ARRAY:[[I

    const/16 v0, 0x30

    new-array v0, v0, [I

    fill-array-data v0, :array_12

    sput-object v0, Lorg/jcodec/codecs/h264/H264Const;->CODED_BLOCK_PATTERN_INTRA_COLOR:[I

    const/16 v0, 0x10

    new-array v1, v0, [I

    fill-array-data v1, :array_13

    sput-object v1, Lorg/jcodec/codecs/h264/H264Const;->coded_block_pattern_intra_monochrome:[I

    const/16 v1, 0x30

    new-array v1, v1, [I

    fill-array-data v1, :array_14

    sput-object v1, Lorg/jcodec/codecs/h264/H264Const;->CODED_BLOCK_PATTERN_INTER_COLOR:[I

    invoke-static {v1}, Lorg/jcodec/codecs/h264/H264Const;->inverse([I)[I

    move-result-object v1

    sput-object v1, Lorg/jcodec/codecs/h264/H264Const;->CODED_BLOCK_PATTERN_INTER_COLOR_INV:[I

    new-array v1, v0, [I

    fill-array-data v1, :array_15

    sput-object v1, Lorg/jcodec/codecs/h264/H264Const;->coded_block_pattern_inter_monochrome:[I

    const/16 v0, 0x3f

    new-array v0, v0, [I

    fill-array-data v0, :array_16

    sput-object v0, Lorg/jcodec/codecs/h264/H264Const;->sig_coeff_map_8x8:[I

    const/16 v0, 0x3f

    new-array v0, v0, [I

    fill-array-data v0, :array_17

    sput-object v0, Lorg/jcodec/codecs/h264/H264Const;->sig_coeff_map_8x8_mbaff:[I

    const/16 v0, 0x3f

    new-array v0, v0, [I

    fill-array-data v0, :array_18

    sput-object v0, Lorg/jcodec/codecs/h264/H264Const;->last_sig_coeff_map_8x8:[I

    const/16 v0, 0x10

    new-array v1, v0, [I

    fill-array-data v1, :array_19

    sput-object v1, Lorg/jcodec/codecs/h264/H264Const;->identityMapping16:[I

    new-array v0, v9, [I

    fill-array-data v0, :array_1a

    sput-object v0, Lorg/jcodec/codecs/h264/H264Const;->identityMapping4:[I

    const/16 v0, 0xd

    new-array v1, v0, [Lorg/jcodec/codecs/h264/H264Const$PartPred;

    sget-object v0, Lorg/jcodec/codecs/h264/H264Const$PartPred;->Direct:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aput-object v0, v1, v2

    sget-object v0, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L0:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aput-object v0, v1, v4

    sget-object v0, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L1:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aput-object v0, v1, v5

    sget-object v0, Lorg/jcodec/codecs/h264/H264Const$PartPred;->Bi:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aput-object v0, v1, v7

    sget-object v0, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L0:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aput-object v0, v1, v9

    sget-object v0, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L0:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aput-object v0, v1, v10

    sget-object v0, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L1:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    const/4 v3, 0x6

    aput-object v0, v1, v3

    sget-object v0, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L1:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    const/4 v3, 0x7

    aput-object v0, v1, v3

    sget-object v0, Lorg/jcodec/codecs/h264/H264Const$PartPred;->Bi:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    const/16 v3, 0x8

    aput-object v0, v1, v3

    sget-object v0, Lorg/jcodec/codecs/h264/H264Const$PartPred;->Bi:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    const/16 v3, 0x9

    aput-object v0, v1, v3

    sget-object v0, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L0:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    const/16 v3, 0xa

    aput-object v0, v1, v3

    sget-object v0, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L1:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    const/16 v3, 0xb

    aput-object v0, v1, v3

    sget-object v0, Lorg/jcodec/codecs/h264/H264Const$PartPred;->Bi:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    const/16 v3, 0xc

    aput-object v0, v1, v3

    sput-object v1, Lorg/jcodec/codecs/h264/H264Const;->bPartPredModes:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    const/16 v0, 0xd

    new-array v0, v0, [I

    fill-array-data v0, :array_1b

    sput-object v0, Lorg/jcodec/codecs/h264/H264Const;->bSubMbTypes:[I

    const/16 v0, 0x100

    new-array v0, v0, [I

    sput-object v0, Lorg/jcodec/codecs/h264/H264Const;->LUMA_4x4_BLOCK_LUT:[I

    const/16 v1, 0x100

    new-array v1, v1, [I

    sput-object v1, Lorg/jcodec/codecs/h264/H264Const;->LUMA_4x4_POS_LUT:[I

    const/16 v3, 0x100

    new-array v3, v3, [I

    sput-object v3, Lorg/jcodec/codecs/h264/H264Const;->LUMA_8x8_BLOCK_LUT:[I

    const/16 v6, 0x100

    new-array v6, v6, [I

    sput-object v6, Lorg/jcodec/codecs/h264/H264Const;->LUMA_8x8_POS_LUT:[I

    const/16 v8, 0x40

    new-array v8, v8, [I

    sput-object v8, Lorg/jcodec/codecs/h264/H264Const;->CHROMA_BLOCK_LUT:[I

    const/16 v10, 0x40

    new-array v10, v10, [I

    sput-object v10, Lorg/jcodec/codecs/h264/H264Const;->CHROMA_POS_LUT:[I

    new-array v11, v7, [[I

    aput-object v0, v11, v2

    aput-object v8, v11, v4

    aput-object v8, v11, v5

    sput-object v11, Lorg/jcodec/codecs/h264/H264Const;->COMP_BLOCK_4x4_LUT:[[I

    new-array v0, v7, [[I

    aput-object v1, v0, v2

    aput-object v10, v0, v4

    aput-object v10, v0, v5

    sput-object v0, Lorg/jcodec/codecs/h264/H264Const;->COMP_POS_4x4_LUT:[[I

    new-array v0, v7, [[I

    aput-object v3, v0, v2

    aput-object v8, v0, v4

    aput-object v8, v0, v5

    sput-object v0, Lorg/jcodec/codecs/h264/H264Const;->COMP_BLOCK_8x8_LUT:[[I

    new-array v0, v7, [[I

    aput-object v6, v0, v2

    aput-object v10, v0, v4

    aput-object v10, v0, v5

    sput-object v0, Lorg/jcodec/codecs/h264/H264Const;->COMP_POS_8x8_LUT:[[I

    const/16 v0, 0x10

    new-array v1, v0, [I

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v0, :cond_1

    const/4 v4, 0x0

    :goto_1
    if-ge v4, v0, :cond_0

    aput v4, v1, v4

    add-int/lit8 v4, v4, 0x1

    const/16 v0, 0x10

    goto :goto_1

    :cond_0
    sget-object v0, Lorg/jcodec/codecs/h264/H264Const;->BLK_X:[I

    aget v11, v0, v3

    sget-object v0, Lorg/jcodec/codecs/h264/H264Const;->BLK_Y:[I

    aget v12, v0, v3

    const/4 v13, 0x4

    const/4 v14, 0x4

    const/16 v15, 0x10

    sget-object v16, Lorg/jcodec/codecs/h264/H264Const;->LUMA_4x4_POS_LUT:[I

    move-object v10, v1

    invoke-static/range {v10 .. v16}, Lorg/jcodec/codecs/h264/H264Const;->putBlk([IIIIII[I)V

    invoke-static {v1, v3}, Ljava/util/Arrays;->fill([II)V

    sget-object v0, Lorg/jcodec/codecs/h264/H264Const;->BLK_X:[I

    aget v11, v0, v3

    sget-object v0, Lorg/jcodec/codecs/h264/H264Const;->BLK_Y:[I

    aget v12, v0, v3

    sget-object v16, Lorg/jcodec/codecs/h264/H264Const;->LUMA_4x4_BLOCK_LUT:[I

    invoke-static/range {v10 .. v16}, Lorg/jcodec/codecs/h264/H264Const;->putBlk([IIIIII[I)V

    add-int/lit8 v3, v3, 0x1

    const/16 v0, 0x10

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_2
    if-ge v0, v9, :cond_3

    const/4 v3, 0x0

    :goto_3
    const/16 v4, 0x10

    if-ge v3, v4, :cond_2

    aput v3, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    :cond_2
    sget-object v3, Lorg/jcodec/codecs/h264/H264Const;->BLK_X:[I

    aget v11, v3, v0

    sget-object v3, Lorg/jcodec/codecs/h264/H264Const;->BLK_Y:[I

    aget v12, v3, v0

    const/4 v13, 0x4

    const/4 v14, 0x4

    const/16 v15, 0x8

    sget-object v16, Lorg/jcodec/codecs/h264/H264Const;->CHROMA_POS_LUT:[I

    move-object v10, v1

    invoke-static/range {v10 .. v16}, Lorg/jcodec/codecs/h264/H264Const;->putBlk([IIIIII[I)V

    invoke-static {v1, v0}, Ljava/util/Arrays;->fill([II)V

    sget-object v3, Lorg/jcodec/codecs/h264/H264Const;->BLK_X:[I

    aget v11, v3, v0

    sget-object v3, Lorg/jcodec/codecs/h264/H264Const;->BLK_Y:[I

    aget v12, v3, v0

    sget-object v16, Lorg/jcodec/codecs/h264/H264Const;->CHROMA_BLOCK_LUT:[I

    invoke-static/range {v10 .. v16}, Lorg/jcodec/codecs/h264/H264Const;->putBlk([IIIIII[I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_3
    const/16 v0, 0x40

    new-array v0, v0, [I

    const/4 v1, 0x0

    :goto_4
    if-ge v1, v9, :cond_5

    const/4 v3, 0x0

    :goto_5
    const/16 v4, 0x40

    if-ge v3, v4, :cond_4

    aput v3, v0, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    :cond_4
    sget-object v3, Lorg/jcodec/codecs/h264/H264Const;->BLK_8x8_X:[I

    aget v11, v3, v1

    sget-object v3, Lorg/jcodec/codecs/h264/H264Const;->BLK_8x8_Y:[I

    aget v12, v3, v1

    const/16 v13, 0x8

    const/16 v14, 0x8

    const/16 v15, 0x10

    sget-object v16, Lorg/jcodec/codecs/h264/H264Const;->LUMA_8x8_POS_LUT:[I

    move-object v10, v0

    invoke-static/range {v10 .. v16}, Lorg/jcodec/codecs/h264/H264Const;->putBlk([IIIIII[I)V

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([II)V

    sget-object v3, Lorg/jcodec/codecs/h264/H264Const;->BLK_8x8_X:[I

    aget v11, v3, v1

    sget-object v3, Lorg/jcodec/codecs/h264/H264Const;->BLK_8x8_Y:[I

    aget v12, v3, v1

    sget-object v16, Lorg/jcodec/codecs/h264/H264Const;->LUMA_8x8_BLOCK_LUT:[I

    invoke-static/range {v10 .. v16}, Lorg/jcodec/codecs/h264/H264Const;->putBlk([IIIIII[I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :cond_5
    invoke-static {}, Lorg/jcodec/codecs/h264/H264Const;->buildPixSplitMap4x4()[[I

    move-result-object v0

    sput-object v0, Lorg/jcodec/codecs/h264/H264Const;->PIX_MAP_SPLIT_4x4:[[I

    invoke-static {}, Lorg/jcodec/codecs/h264/H264Const;->buildPixSplitMap2x2()[[I

    move-result-object v0

    sput-object v0, Lorg/jcodec/codecs/h264/H264Const;->PIX_MAP_SPLIT_2x2:[[I

    const/16 v0, 0x10

    new-array v1, v0, [I

    fill-array-data v1, :array_1c

    sput-object v1, Lorg/jcodec/codecs/h264/H264Const;->defaultScalingList4x4Intra:[I

    new-array v0, v0, [I

    fill-array-data v0, :array_1d

    sput-object v0, Lorg/jcodec/codecs/h264/H264Const;->defaultScalingList4x4Inter:[I

    const/16 v0, 0x40

    new-array v0, v0, [I

    fill-array-data v0, :array_1e

    sput-object v0, Lorg/jcodec/codecs/h264/H264Const;->defaultScalingList8x8Intra:[I

    const/16 v0, 0x40

    new-array v0, v0, [I

    fill-array-data v0, :array_1f

    sput-object v0, Lorg/jcodec/codecs/h264/H264Const;->defaultScalingList8x8Inter:[I

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x10
        0x10
        0x10
        0x10
        0x8
        0x10
        0x8
        0x10
        0x8
        0x10
        0x8
        0x10
        0x8
        0x10
        0x8
        0x10
        0x8
        0x10
        0x8
        0x10
        0x8
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x10
        0x10
        0x10
        0x8
        0x10
        0x8
        0x10
        0x8
        0x10
        0x8
        0x10
        0x8
        0x10
        0x8
        0x10
        0x8
        0x10
        0x8
        0x10
        0x8
        0x10
    .end array-data

    :array_2
    .array-data 4
        0x0
        0x4
        0x0
        0x4
        0x8
        0xc
        0x8
        0xc
        0x0
        0x4
        0x0
        0x4
        0x8
        0xc
        0x8
        0xc
    .end array-data

    :array_3
    .array-data 4
        0x0
        0x0
        0x4
        0x4
        0x0
        0x0
        0x4
        0x4
        0x8
        0x8
        0xc
        0xc
        0x8
        0x8
        0xc
        0xc
    .end array-data

    :array_4
    .array-data 4
        0x0
        0x8
        0x0
        0x8
    .end array-data

    :array_5
    .array-data 4
        0x0
        0x0
        0x8
        0x8
    .end array-data

    :array_6
    .array-data 4
        0x0
        0x1
        0x4
        0x5
        0x2
        0x3
        0x6
        0x7
        0x8
        0x9
        0xc
        0xd
        0xa
        0xb
        0xe
        0xf
    .end array-data

    :array_7
    .array-data 4
        0x0
        0x1
        0x0
        0x1
        0x2
        0x3
        0x2
        0x3
        0x0
        0x1
        0x0
        0x1
        0x2
        0x3
        0x2
        0x3
    .end array-data

    :array_8
    .array-data 4
        0x0
        0x0
        0x1
        0x1
        0x0
        0x0
        0x1
        0x1
        0x2
        0x2
        0x3
        0x3
        0x2
        0x2
        0x3
        0x3
    .end array-data

    :array_9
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
        0x9
        0xa
        0xb
        0xc
        0xd
        0xe
        0xf
        0x10
        0x11
        0x12
        0x13
        0x14
        0x15
        0x16
        0x17
        0x18
        0x19
        0x1a
        0x1b
        0x1c
        0x1d
        0x1d
        0x1e
        0x1f
        0x20
        0x20
        0x21
        0x22
        0x22
        0x23
        0x23
        0x24
        0x24
        0x25
        0x25
        0x25
        0x26
        0x26
        0x26
        0x27
        0x27
        0x27
        0x27
    .end array-data

    :array_a
    .array-data 4
        0x0
        0x8
        0x80
        0x88
    .end array-data

    :array_b
    .array-data 4
        0x0
        0x4
        0x20
        0x24
    .end array-data

    :array_c
    .array-data 4
        0x0
        0x4
        0x8
        0xc
        0x40
        0x44
        0x48
        0x4c
        0x80
        0x84
        0x88
        0x8c
        0xc0
        0xc4
        0xc8
        0xcc
    .end array-data

    :array_d
    .array-data 4
        0x0
        0x0
        0x1
        0x1
        0x0
        0x0
        0x1
        0x1
        0x2
        0x2
        0x3
        0x3
        0x2
        0x2
        0x3
        0x3
    .end array-data

    :array_e
    .array-data 4
        0x0
        0x1
        0x4
        0x5
    .end array-data

    :array_f
    .array-data 4
        0x2
        0x3
        0x6
        0x7
    .end array-data

    :array_10
    .array-data 4
        0x8
        0x9
        0xc
        0xd
    .end array-data

    :array_11
    .array-data 4
        0xa
        0xb
        0xe
        0xf
    .end array-data

    :array_12
    .array-data 4
        0x2f
        0x1f
        0xf
        0x0
        0x17
        0x1b
        0x1d
        0x1e
        0x7
        0xb
        0xd
        0xe
        0x27
        0x2b
        0x2d
        0x2e
        0x10
        0x3
        0x5
        0xa
        0xc
        0x13
        0x15
        0x1a
        0x1c
        0x23
        0x25
        0x2a
        0x2c
        0x1
        0x2
        0x4
        0x8
        0x11
        0x12
        0x14
        0x18
        0x6
        0x9
        0x16
        0x19
        0x20
        0x21
        0x22
        0x24
        0x28
        0x26
        0x29
    .end array-data

    :array_13
    .array-data 4
        0xf
        0x0
        0x7
        0xb
        0xd
        0xe
        0x3
        0x5
        0xa
        0xc
        0x1
        0x2
        0x4
        0x8
        0x6
        0x9
    .end array-data

    :array_14
    .array-data 4
        0x0
        0x10
        0x1
        0x2
        0x4
        0x8
        0x20
        0x3
        0x5
        0xa
        0xc
        0xf
        0x2f
        0x7
        0xb
        0xd
        0xe
        0x6
        0x9
        0x1f
        0x23
        0x25
        0x2a
        0x2c
        0x21
        0x22
        0x24
        0x28
        0x27
        0x2b
        0x2d
        0x2e
        0x11
        0x12
        0x14
        0x18
        0x13
        0x15
        0x1a
        0x1c
        0x17
        0x1b
        0x1d
        0x1e
        0x16
        0x19
        0x26
        0x29
    .end array-data

    :array_15
    .array-data 4
        0x0
        0x1
        0x2
        0x4
        0x8
        0x3
        0x5
        0xa
        0xc
        0xf
        0x7
        0xb
        0xd
        0xe
        0x6
        0x9
    .end array-data

    :array_16
    .array-data 4
        0x0
        0x1
        0x2
        0x3
        0x4
        0x5
        0x5
        0x4
        0x4
        0x3
        0x3
        0x4
        0x4
        0x4
        0x5
        0x5
        0x4
        0x4
        0x4
        0x4
        0x3
        0x3
        0x6
        0x7
        0x7
        0x7
        0x8
        0x9
        0xa
        0x9
        0x8
        0x7
        0x7
        0x6
        0xb
        0xc
        0xd
        0xb
        0x6
        0x7
        0x8
        0x9
        0xe
        0xa
        0x9
        0x8
        0x6
        0xb
        0xc
        0xd
        0xb
        0x6
        0x9
        0xe
        0xa
        0x9
        0xb
        0xc
        0xd
        0xb
        0xe
        0xa
        0xc
    .end array-data

    :array_17
    .array-data 4
        0x0
        0x1
        0x1
        0x2
        0x2
        0x3
        0x3
        0x4
        0x5
        0x6
        0x7
        0x7
        0x7
        0x8
        0x4
        0x5
        0x6
        0x9
        0xa
        0xa
        0x8
        0xb
        0xc
        0xb
        0x9
        0x9
        0xa
        0xa
        0x8
        0xb
        0xc
        0xb
        0x9
        0x9
        0xa
        0xa
        0x8
        0xb
        0xc
        0xb
        0x9
        0x9
        0xa
        0xa
        0x8
        0xd
        0xd
        0x9
        0x9
        0xa
        0xa
        0x8
        0xd
        0xd
        0x9
        0x9
        0xa
        0xa
        0xe
        0xe
        0xe
        0xe
        0xe
    .end array-data

    :array_18
    .array-data 4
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
        0x1
        0x2
        0x2
        0x2
        0x2
        0x2
        0x2
        0x2
        0x2
        0x2
        0x2
        0x2
        0x2
        0x2
        0x2
        0x2
        0x2
        0x3
        0x3
        0x3
        0x3
        0x3
        0x3
        0x3
        0x3
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x5
        0x5
        0x5
        0x5
        0x6
        0x6
        0x6
        0x6
        0x7
        0x7
        0x7
        0x7
        0x8
        0x8
        0x8
    .end array-data

    :array_19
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
        0x9
        0xa
        0xb
        0xc
        0xd
        0xe
        0xf
    .end array-data

    :array_1a
    .array-data 4
        0x0
        0x1
        0x2
        0x3
    .end array-data

    :array_1b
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
        0x3
        0x3
        0x3
    .end array-data

    :array_1c
    .array-data 4
        0x6
        0xd
        0xd
        0x14
        0x14
        0x14
        0x1c
        0x1c
        0x1c
        0x1c
        0x20
        0x20
        0x20
        0x25
        0x25
        0x2a
    .end array-data

    :array_1d
    .array-data 4
        0xa
        0xe
        0xe
        0x14
        0x14
        0x14
        0x18
        0x18
        0x18
        0x18
        0x1b
        0x1b
        0x1b
        0x1e
        0x1e
        0x22
    .end array-data

    :array_1e
    .array-data 4
        0x6
        0xa
        0xa
        0xd
        0xb
        0xd
        0x10
        0x10
        0x10
        0x10
        0x12
        0x12
        0x12
        0x12
        0x12
        0x17
        0x17
        0x17
        0x17
        0x17
        0x17
        0x19
        0x19
        0x19
        0x19
        0x19
        0x19
        0x19
        0x1b
        0x1b
        0x1b
        0x1b
        0x1b
        0x1b
        0x1b
        0x1b
        0x1d
        0x1d
        0x1d
        0x1d
        0x1d
        0x1d
        0x1d
        0x1f
        0x1f
        0x1f
        0x1f
        0x1f
        0x1f
        0x21
        0x21
        0x21
        0x21
        0x21
        0x24
        0x24
        0x24
        0x24
        0x26
        0x26
        0x26
        0x28
        0x28
        0x2a
    .end array-data

    :array_1f
    .array-data 4
        0x9
        0xd
        0xd
        0xf
        0xd
        0xf
        0x11
        0x11
        0x11
        0x11
        0x13
        0x13
        0x13
        0x13
        0x13
        0x15
        0x15
        0x15
        0x15
        0x15
        0x15
        0x16
        0x16
        0x16
        0x16
        0x16
        0x16
        0x16
        0x18
        0x18
        0x18
        0x18
        0x18
        0x18
        0x18
        0x18
        0x19
        0x19
        0x19
        0x19
        0x19
        0x19
        0x19
        0x1b
        0x1b
        0x1b
        0x1b
        0x1b
        0x1b
        0x1c
        0x1c
        0x1c
        0x1c
        0x1c
        0x1e
        0x1e
        0x1e
        0x1e
        0x20
        0x20
        0x20
        0x21
        0x21
        0x23
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static buildPixSplitMap2x2()[[I
    .locals 11

    const/4 v0, 0x4

    new-array v0, v0, [[I

    const/16 v1, 0x10

    new-array v2, v1, [I

    fill-array-data v2, :array_0

    const/4 v3, 0x0

    aput-object v2, v0, v3

    const/4 v2, 0x1

    new-array v4, v1, [I

    aput-object v4, v0, v2

    new-array v2, v1, [I

    const/4 v4, 0x2

    aput-object v2, v0, v4

    const/4 v2, 0x3

    new-array v5, v1, [I

    aput-object v5, v0, v2

    const/4 v2, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_0
    if-ge v2, v4, :cond_2

    const/4 v7, 0x0

    :goto_1
    if-ge v7, v4, :cond_1

    const/4 v8, 0x0

    :goto_2
    if-ge v8, v1, :cond_0

    aget-object v9, v0, v6

    aget-object v10, v0, v3

    aget v10, v10, v8

    add-int/2addr v10, v5

    aput v10, v9, v8

    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    :cond_0
    add-int/lit8 v7, v7, 0x1

    add-int/lit8 v6, v6, 0x1

    add-int/lit8 v5, v5, 0x4

    goto :goto_1

    :cond_1
    add-int/lit8 v5, v5, 0x18

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-object v0

    :array_0
    .array-data 4
        0x0
        0x1
        0x2
        0x3
        0x8
        0x9
        0xa
        0xb
        0x10
        0x11
        0x12
        0x13
        0x18
        0x19
        0x1a
        0x1b
    .end array-data
.end method

.method private static buildPixSplitMap4x4()[[I
    .locals 11

    const/16 v0, 0x10

    new-array v1, v0, [[I

    new-array v2, v0, [I

    fill-array-data v2, :array_0

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const/4 v2, 0x1

    new-array v4, v0, [I

    aput-object v4, v1, v2

    const/4 v2, 0x2

    new-array v4, v0, [I

    aput-object v4, v1, v2

    const/4 v2, 0x3

    new-array v4, v0, [I

    aput-object v4, v1, v2

    new-array v2, v0, [I

    const/4 v4, 0x4

    aput-object v2, v1, v4

    const/4 v2, 0x5

    new-array v5, v0, [I

    aput-object v5, v1, v2

    const/4 v2, 0x6

    new-array v5, v0, [I

    aput-object v5, v1, v2

    const/4 v2, 0x7

    new-array v5, v0, [I

    aput-object v5, v1, v2

    const/16 v2, 0x8

    new-array v5, v0, [I

    aput-object v5, v1, v2

    const/16 v2, 0x9

    new-array v5, v0, [I

    aput-object v5, v1, v2

    const/16 v2, 0xa

    new-array v5, v0, [I

    aput-object v5, v1, v2

    const/16 v2, 0xb

    new-array v5, v0, [I

    aput-object v5, v1, v2

    const/16 v2, 0xc

    new-array v5, v0, [I

    aput-object v5, v1, v2

    const/16 v2, 0xd

    new-array v5, v0, [I

    aput-object v5, v1, v2

    const/16 v2, 0xe

    new-array v5, v0, [I

    aput-object v5, v1, v2

    const/16 v2, 0xf

    new-array v5, v0, [I

    aput-object v5, v1, v2

    const/4 v2, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_0
    if-ge v2, v4, :cond_2

    const/4 v7, 0x0

    :goto_1
    if-ge v7, v4, :cond_1

    const/4 v8, 0x0

    :goto_2
    if-ge v8, v0, :cond_0

    aget-object v9, v1, v6

    aget-object v10, v1, v3

    aget v10, v10, v8

    add-int/2addr v10, v5

    aput v10, v9, v8

    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    :cond_0
    add-int/lit8 v7, v7, 0x1

    add-int/lit8 v6, v6, 0x1

    add-int/lit8 v5, v5, 0x4

    goto :goto_1

    :cond_1
    add-int/lit8 v5, v5, 0x30

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-object v1

    nop

    :array_0
    .array-data 4
        0x0
        0x1
        0x2
        0x3
        0x10
        0x11
        0x12
        0x13
        0x20
        0x21
        0x22
        0x23
        0x30
        0x31
        0x32
        0x33
    .end array-data
.end method

.method public static final coeffToken(II)I
    .locals 0

    shl-int/lit8 p0, p0, 0x4

    or-int/2addr p0, p1

    return p0
.end method

.method private static inverse([I)[I
    .locals 4

    array-length v0, p0

    new-array v1, v0, [I

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    aget v3, p0, v2

    aput v2, v1, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method private static putBlk([IIIIII[I)V
    .locals 5

    mul-int p2, p2, p5

    add-int/2addr p2, p1

    const/4 p1, 0x0

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    if-ge v0, p4, :cond_1

    const/4 v2, 0x0

    :goto_1
    if-ge v2, p3, :cond_0

    add-int v3, p2, v2

    add-int v4, v1, v2

    aget v4, p0, v4

    aput v4, p6, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_0
    add-int/2addr v1, p3

    add-int/2addr p2, p5

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public static usesList(Lorg/jcodec/codecs/h264/H264Const$PartPred;I)Z
    .locals 2

    sget-object v0, Lorg/jcodec/codecs/h264/H264Const$PartPred;->Bi:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    const/4 v1, 0x1

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    sget-object v0, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L0:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    if-ne p0, v0, :cond_1

    if-eqz p1, :cond_3

    :cond_1
    sget-object v0, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L1:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    if-ne p0, v0, :cond_2

    if-ne p1, v1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    :cond_3
    :goto_0
    return v1
.end method
