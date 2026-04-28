.class public Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;
.super Ljava/lang/Object;
.source "MPEGConst.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/codecs/mpeg12/MPEGConst;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "MBType"
.end annotation


# instance fields
.field public macroblock_intra:I

.field public macroblock_motion_backward:I

.field public macroblock_motion_forward:I

.field public macroblock_pattern:I

.field public macroblock_quant:I

.field public permitted_spatial_temporal_weight_classes:I

.field public spatial_temporal_weight_code_flag:I


# direct methods
.method private constructor <init>(IIIIIII)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;->macroblock_quant:I

    iput p2, p0, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;->macroblock_motion_forward:I

    iput p3, p0, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;->macroblock_motion_backward:I

    iput p4, p0, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;->macroblock_pattern:I

    iput p5, p0, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;->macroblock_intra:I

    iput p6, p0, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;->spatial_temporal_weight_code_flag:I

    iput p7, p0, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;->permitted_spatial_temporal_weight_classes:I

    return-void
.end method

.method synthetic constructor <init>(IIIIIIILorg/jcodec/codecs/mpeg12/MPEGConst$1;)V
    .locals 0

    invoke-direct/range {p0 .. p7}, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;-><init>(IIIIIII)V

    return-void
.end method
