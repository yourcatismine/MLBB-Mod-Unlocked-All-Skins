.class public Lorg/jcodec/codecs/h264/io/model/SliceHeader;
.super Ljava/lang/Object;
.source "SliceHeader.java"


# instance fields
.field public bottomFieldFlag:Z

.field public cabacInitIdc:I

.field public deltaPicOrderCnt:[I

.field public deltaPicOrderCntBottom:I

.field public directSpatialMvPredFlag:Z

.field public disableDeblockingFilterIdc:I

.field public fieldPicFlag:Z

.field public firstMbInSlice:I

.field public frameNum:I

.field public idrPicId:I

.field public numRefIdxActiveMinus1:[I

.field public numRefIdxActiveOverrideFlag:Z

.field public picOrderCntLsb:I

.field public picParameterSetId:I

.field public pps:Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;

.field public predWeightTable:Lorg/jcodec/codecs/h264/io/model/PredictionWeightTable;

.field public redundantPicCnt:I

.field public refPicMarkingIDR:Lorg/jcodec/codecs/h264/io/model/RefPicMarkingIDR;

.field public refPicMarkingNonIDR:Lorg/jcodec/codecs/h264/io/model/RefPicMarking;

.field public refPicReordering:[[[I

.field public sliceAlphaC0OffsetDiv2:I

.field public sliceBetaOffsetDiv2:I

.field public sliceGroupChangeCycle:I

.field public sliceQpDelta:I

.field public sliceQsDelta:I

.field public sliceType:Lorg/jcodec/codecs/h264/io/model/SliceType;

.field public sliceTypeRestr:Z

.field public spForSwitchFlag:Z

.field public sps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x2

    new-array v0, v0, [I

    iput-object v0, p0, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->numRefIdxActiveMinus1:[I

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 1

    invoke-static {p0}, Lorg/jcodec/common/tools/ToJSON;->toJSON(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
