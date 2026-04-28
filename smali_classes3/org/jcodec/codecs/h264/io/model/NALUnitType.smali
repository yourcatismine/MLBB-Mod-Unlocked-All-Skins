.class public final Lorg/jcodec/codecs/h264/io/model/NALUnitType;
.super Ljava/lang/Object;
.source "NALUnitType.java"


# static fields
.field public static final ACC_UNIT_DELIM:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

.field public static final AUX_SLICE:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

.field public static final END_OF_SEQ:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

.field public static final END_OF_STREAM:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

.field public static final FILLER_DATA:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

.field public static final IDR_SLICE:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

.field public static final NON_IDR_SLICE:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

.field public static final PPS:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

.field public static final SEI:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

.field public static final SEQ_PAR_SET_EXT:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

.field public static final SLICE_PART_A:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

.field public static final SLICE_PART_B:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

.field public static final SLICE_PART_C:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

.field public static final SPS:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

.field private static final _values:[Lorg/jcodec/codecs/h264/io/model/NALUnitType;

.field private static final lut:[Lorg/jcodec/codecs/h264/io/model/NALUnitType;


# instance fields
.field private _name:Ljava/lang/String;

.field private final displayName:Ljava/lang/String;

.field private final value:I


# direct methods
.method static constructor <clinit>()V
    .locals 17

    new-instance v0, Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    const-string v1, "NON_IDR_SLICE"

    const-string v2, "non IDR slice"

    const/4 v3, 0x1

    invoke-direct {v0, v3, v1, v2}, Lorg/jcodec/codecs/h264/io/model/NALUnitType;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lorg/jcodec/codecs/h264/io/model/NALUnitType;->NON_IDR_SLICE:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    new-instance v1, Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    const-string v2, "SLICE_PART_A"

    const-string/jumbo v4, "slice part a"

    const/4 v5, 0x2

    invoke-direct {v1, v5, v2, v4}, Lorg/jcodec/codecs/h264/io/model/NALUnitType;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    sput-object v1, Lorg/jcodec/codecs/h264/io/model/NALUnitType;->SLICE_PART_A:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    new-instance v2, Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    const-string v4, "SLICE_PART_B"

    const-string/jumbo v6, "slice part b"

    const/4 v7, 0x3

    invoke-direct {v2, v7, v4, v6}, Lorg/jcodec/codecs/h264/io/model/NALUnitType;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    sput-object v2, Lorg/jcodec/codecs/h264/io/model/NALUnitType;->SLICE_PART_B:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    new-instance v4, Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    const-string v6, "SLICE_PART_C"

    const-string/jumbo v8, "slice part c"

    const/4 v9, 0x4

    invoke-direct {v4, v9, v6, v8}, Lorg/jcodec/codecs/h264/io/model/NALUnitType;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    sput-object v4, Lorg/jcodec/codecs/h264/io/model/NALUnitType;->SLICE_PART_C:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    new-instance v6, Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    const-string v8, "IDR_SLICE"

    const-string v10, "idr slice"

    const/4 v11, 0x5

    invoke-direct {v6, v11, v8, v10}, Lorg/jcodec/codecs/h264/io/model/NALUnitType;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    sput-object v6, Lorg/jcodec/codecs/h264/io/model/NALUnitType;->IDR_SLICE:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    new-instance v8, Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    const-string v10, "SEI"

    const-string/jumbo v12, "sei"

    const/4 v13, 0x6

    invoke-direct {v8, v13, v10, v12}, Lorg/jcodec/codecs/h264/io/model/NALUnitType;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    sput-object v8, Lorg/jcodec/codecs/h264/io/model/NALUnitType;->SEI:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    new-instance v10, Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    const-string v12, "SPS"

    const-string/jumbo v14, "sequence parameter set"

    const/4 v15, 0x7

    invoke-direct {v10, v15, v12, v14}, Lorg/jcodec/codecs/h264/io/model/NALUnitType;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    sput-object v10, Lorg/jcodec/codecs/h264/io/model/NALUnitType;->SPS:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    new-instance v12, Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    const-string v14, "PPS"

    const-string v15, "picture parameter set"

    const/16 v13, 0x8

    invoke-direct {v12, v13, v14, v15}, Lorg/jcodec/codecs/h264/io/model/NALUnitType;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    sput-object v12, Lorg/jcodec/codecs/h264/io/model/NALUnitType;->PPS:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    new-instance v14, Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    const-string v15, "ACC_UNIT_DELIM"

    const-string v13, "access unit delimiter"

    const/16 v11, 0x9

    invoke-direct {v14, v11, v15, v13}, Lorg/jcodec/codecs/h264/io/model/NALUnitType;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    sput-object v14, Lorg/jcodec/codecs/h264/io/model/NALUnitType;->ACC_UNIT_DELIM:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    new-instance v13, Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    const-string v15, "END_OF_SEQ"

    const-string v11, "end of sequence"

    const/16 v9, 0xa

    invoke-direct {v13, v9, v15, v11}, Lorg/jcodec/codecs/h264/io/model/NALUnitType;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    sput-object v13, Lorg/jcodec/codecs/h264/io/model/NALUnitType;->END_OF_SEQ:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    new-instance v11, Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    const-string v15, "END_OF_STREAM"

    const-string v9, "end of stream"

    const/16 v7, 0xb

    invoke-direct {v11, v7, v15, v9}, Lorg/jcodec/codecs/h264/io/model/NALUnitType;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    sput-object v11, Lorg/jcodec/codecs/h264/io/model/NALUnitType;->END_OF_STREAM:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    new-instance v9, Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    const-string v15, "FILLER_DATA"

    const-string v7, "filler data"

    const/16 v5, 0xc

    invoke-direct {v9, v5, v15, v7}, Lorg/jcodec/codecs/h264/io/model/NALUnitType;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    sput-object v9, Lorg/jcodec/codecs/h264/io/model/NALUnitType;->FILLER_DATA:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    new-instance v7, Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    const-string v15, "SEQ_PAR_SET_EXT"

    const-string/jumbo v5, "sequence parameter set extension"

    const/16 v3, 0xd

    invoke-direct {v7, v3, v15, v5}, Lorg/jcodec/codecs/h264/io/model/NALUnitType;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    sput-object v7, Lorg/jcodec/codecs/h264/io/model/NALUnitType;->SEQ_PAR_SET_EXT:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    new-instance v5, Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    const-string v15, "AUX_SLICE"

    const-string v3, "auxilary slice"

    move-object/from16 v16, v7

    const/16 v7, 0x13

    invoke-direct {v5, v7, v15, v3}, Lorg/jcodec/codecs/h264/io/model/NALUnitType;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    sput-object v5, Lorg/jcodec/codecs/h264/io/model/NALUnitType;->AUX_SLICE:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    const/16 v3, 0xe

    new-array v3, v3, [Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    const/4 v7, 0x0

    aput-object v0, v3, v7

    const/4 v0, 0x1

    aput-object v1, v3, v0

    const/4 v0, 0x2

    aput-object v2, v3, v0

    const/4 v0, 0x3

    aput-object v4, v3, v0

    const/4 v0, 0x4

    aput-object v6, v3, v0

    const/4 v0, 0x5

    aput-object v8, v3, v0

    const/4 v0, 0x6

    aput-object v10, v3, v0

    const/4 v0, 0x7

    aput-object v12, v3, v0

    const/16 v0, 0x8

    aput-object v14, v3, v0

    const/16 v0, 0x9

    aput-object v13, v3, v0

    const/16 v0, 0xa

    aput-object v11, v3, v0

    const/16 v0, 0xb

    aput-object v9, v3, v0

    const/16 v0, 0xc

    aput-object v16, v3, v0

    const/16 v0, 0xd

    aput-object v5, v3, v0

    sput-object v3, Lorg/jcodec/codecs/h264/io/model/NALUnitType;->_values:[Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    const/16 v0, 0x100

    new-array v0, v0, [Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    sput-object v0, Lorg/jcodec/codecs/h264/io/model/NALUnitType;->lut:[Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    :goto_0
    sget-object v0, Lorg/jcodec/codecs/h264/io/model/NALUnitType;->_values:[Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    array-length v1, v0

    if-ge v7, v1, :cond_0

    aget-object v0, v0, v7

    sget-object v1, Lorg/jcodec/codecs/h264/io/model/NALUnitType;->lut:[Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    iget v2, v0, Lorg/jcodec/codecs/h264/io/model/NALUnitType;->value:I

    aput-object v0, v1, v2

    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private constructor <init>(ILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lorg/jcodec/codecs/h264/io/model/NALUnitType;->value:I

    iput-object p2, p0, Lorg/jcodec/codecs/h264/io/model/NALUnitType;->_name:Ljava/lang/String;

    iput-object p3, p0, Lorg/jcodec/codecs/h264/io/model/NALUnitType;->displayName:Ljava/lang/String;

    return-void
.end method

.method public static fromValue(I)Lorg/jcodec/codecs/h264/io/model/NALUnitType;
    .locals 2

    sget-object v0, Lorg/jcodec/codecs/h264/io/model/NALUnitType;->lut:[Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    array-length v1, v0

    if-ge p0, v1, :cond_0

    aget-object p0, v0, p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/codecs/h264/io/model/NALUnitType;->displayName:Ljava/lang/String;

    return-object v0
.end method

.method public getValue()I
    .locals 1

    iget v0, p0, Lorg/jcodec/codecs/h264/io/model/NALUnitType;->value:I

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/codecs/h264/io/model/NALUnitType;->_name:Ljava/lang/String;

    return-object v0
.end method
