.class public final Lorg/jcodec/containers/mps/MTSStreamType;
.super Ljava/lang/Object;
.source "MTSStreamType.java"


# static fields
.field public static final ATM_SYNC:Lorg/jcodec/containers/mps/MTSStreamType;

.field public static final AUDIO_AAC_ADTS:Lorg/jcodec/containers/mps/MTSStreamType;

.field public static final AUDIO_AAC_LATM:Lorg/jcodec/containers/mps/MTSStreamType;

.field public static final AUDIO_AAC_RAW:Lorg/jcodec/containers/mps/MTSStreamType;

.field public static final AUDIO_AC3:Lorg/jcodec/containers/mps/MTSStreamType;

.field public static final AUDIO_DTS:Lorg/jcodec/containers/mps/MTSStreamType;

.field public static final AUDIO_MPEG1:Lorg/jcodec/containers/mps/MTSStreamType;

.field public static final AUDIO_MPEG2:Lorg/jcodec/containers/mps/MTSStreamType;

.field public static final AUX_3D:Lorg/jcodec/containers/mps/MTSStreamType;

.field public static final DSM_CC:Lorg/jcodec/containers/mps/MTSStreamType;

.field public static final DSM_CC_A:Lorg/jcodec/containers/mps/MTSStreamType;

.field public static final DSM_CC_B:Lorg/jcodec/containers/mps/MTSStreamType;

.field public static final DSM_CC_C:Lorg/jcodec/containers/mps/MTSStreamType;

.field public static final DSM_CC_D:Lorg/jcodec/containers/mps/MTSStreamType;

.field public static final DSM_CC_DATA_CAROUSEL:Lorg/jcodec/containers/mps/MTSStreamType;

.field public static final DSM_CC_OBJ_CAROUSEL:Lorg/jcodec/containers/mps/MTSStreamType;

.field public static final DSM_CC_SDP:Lorg/jcodec/containers/mps/MTSStreamType;

.field public static final DSM_CC_SDP1:Lorg/jcodec/containers/mps/MTSStreamType;

.field public static final FLEXMUX_PES:Lorg/jcodec/containers/mps/MTSStreamType;

.field public static final FLEXMUX_SEC:Lorg/jcodec/containers/mps/MTSStreamType;

.field public static final IPMP:Lorg/jcodec/containers/mps/MTSStreamType;

.field public static final IPMP_STREAM:Lorg/jcodec/containers/mps/MTSStreamType;

.field public static final META_PES:Lorg/jcodec/containers/mps/MTSStreamType;

.field public static final META_SEC:Lorg/jcodec/containers/mps/MTSStreamType;

.field public static final MHEG:Lorg/jcodec/containers/mps/MTSStreamType;

.field public static final MPEG_AUX:Lorg/jcodec/containers/mps/MTSStreamType;

.field public static final PRIVATE_DATA:Lorg/jcodec/containers/mps/MTSStreamType;

.field public static final PRIVATE_SECTION:Lorg/jcodec/containers/mps/MTSStreamType;

.field public static final RESERVED:Lorg/jcodec/containers/mps/MTSStreamType;

.field public static final SUBS:Lorg/jcodec/containers/mps/MTSStreamType;

.field public static final VIDEO_AVC_MVC:Lorg/jcodec/containers/mps/MTSStreamType;

.field public static final VIDEO_AVC_SVC:Lorg/jcodec/containers/mps/MTSStreamType;

.field public static final VIDEO_CAVS:Lorg/jcodec/containers/mps/MTSStreamType;

.field public static final VIDEO_H264:Lorg/jcodec/containers/mps/MTSStreamType;

.field public static final VIDEO_H264_3D:Lorg/jcodec/containers/mps/MTSStreamType;

.field public static final VIDEO_J2K:Lorg/jcodec/containers/mps/MTSStreamType;

.field public static final VIDEO_MPEG1:Lorg/jcodec/containers/mps/MTSStreamType;

.field public static final VIDEO_MPEG2:Lorg/jcodec/containers/mps/MTSStreamType;

.field public static final VIDEO_MPEG2_3D:Lorg/jcodec/containers/mps/MTSStreamType;

.field public static final VIDEO_MPEG4:Lorg/jcodec/containers/mps/MTSStreamType;

.field private static final _values:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/jcodec/containers/mps/MTSStreamType;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private audio:Z

.field private tag:I

.field private video:Z


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lorg/jcodec/containers/mps/MTSStreamType;->_values:Ljava/util/List;

    new-instance v0, Lorg/jcodec/containers/mps/MTSStreamType;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1, v1}, Lorg/jcodec/containers/mps/MTSStreamType;-><init>(IZZ)V

    sput-object v0, Lorg/jcodec/containers/mps/MTSStreamType;->RESERVED:Lorg/jcodec/containers/mps/MTSStreamType;

    new-instance v0, Lorg/jcodec/containers/mps/MTSStreamType;

    const/4 v2, 0x1

    invoke-direct {v0, v2, v2, v1}, Lorg/jcodec/containers/mps/MTSStreamType;-><init>(IZZ)V

    sput-object v0, Lorg/jcodec/containers/mps/MTSStreamType;->VIDEO_MPEG1:Lorg/jcodec/containers/mps/MTSStreamType;

    new-instance v0, Lorg/jcodec/containers/mps/MTSStreamType;

    const/4 v3, 0x2

    invoke-direct {v0, v3, v2, v1}, Lorg/jcodec/containers/mps/MTSStreamType;-><init>(IZZ)V

    sput-object v0, Lorg/jcodec/containers/mps/MTSStreamType;->VIDEO_MPEG2:Lorg/jcodec/containers/mps/MTSStreamType;

    new-instance v0, Lorg/jcodec/containers/mps/MTSStreamType;

    const/4 v3, 0x3

    invoke-direct {v0, v3, v1, v2}, Lorg/jcodec/containers/mps/MTSStreamType;-><init>(IZZ)V

    sput-object v0, Lorg/jcodec/containers/mps/MTSStreamType;->AUDIO_MPEG1:Lorg/jcodec/containers/mps/MTSStreamType;

    new-instance v0, Lorg/jcodec/containers/mps/MTSStreamType;

    const/4 v3, 0x4

    invoke-direct {v0, v3, v1, v2}, Lorg/jcodec/containers/mps/MTSStreamType;-><init>(IZZ)V

    sput-object v0, Lorg/jcodec/containers/mps/MTSStreamType;->AUDIO_MPEG2:Lorg/jcodec/containers/mps/MTSStreamType;

    new-instance v0, Lorg/jcodec/containers/mps/MTSStreamType;

    const/4 v3, 0x5

    invoke-direct {v0, v3, v1, v1}, Lorg/jcodec/containers/mps/MTSStreamType;-><init>(IZZ)V

    sput-object v0, Lorg/jcodec/containers/mps/MTSStreamType;->PRIVATE_SECTION:Lorg/jcodec/containers/mps/MTSStreamType;

    new-instance v0, Lorg/jcodec/containers/mps/MTSStreamType;

    const/4 v3, 0x6

    invoke-direct {v0, v3, v1, v1}, Lorg/jcodec/containers/mps/MTSStreamType;-><init>(IZZ)V

    sput-object v0, Lorg/jcodec/containers/mps/MTSStreamType;->PRIVATE_DATA:Lorg/jcodec/containers/mps/MTSStreamType;

    new-instance v0, Lorg/jcodec/containers/mps/MTSStreamType;

    const/4 v3, 0x7

    invoke-direct {v0, v3, v1, v1}, Lorg/jcodec/containers/mps/MTSStreamType;-><init>(IZZ)V

    sput-object v0, Lorg/jcodec/containers/mps/MTSStreamType;->MHEG:Lorg/jcodec/containers/mps/MTSStreamType;

    new-instance v0, Lorg/jcodec/containers/mps/MTSStreamType;

    const/16 v3, 0x8

    invoke-direct {v0, v3, v1, v1}, Lorg/jcodec/containers/mps/MTSStreamType;-><init>(IZZ)V

    sput-object v0, Lorg/jcodec/containers/mps/MTSStreamType;->DSM_CC:Lorg/jcodec/containers/mps/MTSStreamType;

    new-instance v0, Lorg/jcodec/containers/mps/MTSStreamType;

    const/16 v3, 0x9

    invoke-direct {v0, v3, v1, v1}, Lorg/jcodec/containers/mps/MTSStreamType;-><init>(IZZ)V

    sput-object v0, Lorg/jcodec/containers/mps/MTSStreamType;->ATM_SYNC:Lorg/jcodec/containers/mps/MTSStreamType;

    new-instance v0, Lorg/jcodec/containers/mps/MTSStreamType;

    const/16 v3, 0xa

    invoke-direct {v0, v3, v1, v1}, Lorg/jcodec/containers/mps/MTSStreamType;-><init>(IZZ)V

    sput-object v0, Lorg/jcodec/containers/mps/MTSStreamType;->DSM_CC_A:Lorg/jcodec/containers/mps/MTSStreamType;

    new-instance v0, Lorg/jcodec/containers/mps/MTSStreamType;

    const/16 v3, 0xb

    invoke-direct {v0, v3, v1, v1}, Lorg/jcodec/containers/mps/MTSStreamType;-><init>(IZZ)V

    sput-object v0, Lorg/jcodec/containers/mps/MTSStreamType;->DSM_CC_B:Lorg/jcodec/containers/mps/MTSStreamType;

    new-instance v0, Lorg/jcodec/containers/mps/MTSStreamType;

    const/16 v3, 0xc

    invoke-direct {v0, v3, v1, v1}, Lorg/jcodec/containers/mps/MTSStreamType;-><init>(IZZ)V

    sput-object v0, Lorg/jcodec/containers/mps/MTSStreamType;->DSM_CC_C:Lorg/jcodec/containers/mps/MTSStreamType;

    new-instance v0, Lorg/jcodec/containers/mps/MTSStreamType;

    const/16 v3, 0xd

    invoke-direct {v0, v3, v1, v1}, Lorg/jcodec/containers/mps/MTSStreamType;-><init>(IZZ)V

    sput-object v0, Lorg/jcodec/containers/mps/MTSStreamType;->DSM_CC_D:Lorg/jcodec/containers/mps/MTSStreamType;

    new-instance v0, Lorg/jcodec/containers/mps/MTSStreamType;

    const/16 v3, 0xe

    invoke-direct {v0, v3, v1, v1}, Lorg/jcodec/containers/mps/MTSStreamType;-><init>(IZZ)V

    sput-object v0, Lorg/jcodec/containers/mps/MTSStreamType;->MPEG_AUX:Lorg/jcodec/containers/mps/MTSStreamType;

    new-instance v0, Lorg/jcodec/containers/mps/MTSStreamType;

    const/16 v3, 0xf

    invoke-direct {v0, v3, v1, v2}, Lorg/jcodec/containers/mps/MTSStreamType;-><init>(IZZ)V

    sput-object v0, Lorg/jcodec/containers/mps/MTSStreamType;->AUDIO_AAC_ADTS:Lorg/jcodec/containers/mps/MTSStreamType;

    new-instance v0, Lorg/jcodec/containers/mps/MTSStreamType;

    const/16 v3, 0x10

    invoke-direct {v0, v3, v2, v1}, Lorg/jcodec/containers/mps/MTSStreamType;-><init>(IZZ)V

    sput-object v0, Lorg/jcodec/containers/mps/MTSStreamType;->VIDEO_MPEG4:Lorg/jcodec/containers/mps/MTSStreamType;

    new-instance v0, Lorg/jcodec/containers/mps/MTSStreamType;

    const/16 v3, 0x11

    invoke-direct {v0, v3, v1, v2}, Lorg/jcodec/containers/mps/MTSStreamType;-><init>(IZZ)V

    sput-object v0, Lorg/jcodec/containers/mps/MTSStreamType;->AUDIO_AAC_LATM:Lorg/jcodec/containers/mps/MTSStreamType;

    new-instance v0, Lorg/jcodec/containers/mps/MTSStreamType;

    const/16 v3, 0x12

    invoke-direct {v0, v3, v1, v1}, Lorg/jcodec/containers/mps/MTSStreamType;-><init>(IZZ)V

    sput-object v0, Lorg/jcodec/containers/mps/MTSStreamType;->FLEXMUX_PES:Lorg/jcodec/containers/mps/MTSStreamType;

    new-instance v0, Lorg/jcodec/containers/mps/MTSStreamType;

    const/16 v3, 0x13

    invoke-direct {v0, v3, v1, v1}, Lorg/jcodec/containers/mps/MTSStreamType;-><init>(IZZ)V

    sput-object v0, Lorg/jcodec/containers/mps/MTSStreamType;->FLEXMUX_SEC:Lorg/jcodec/containers/mps/MTSStreamType;

    new-instance v0, Lorg/jcodec/containers/mps/MTSStreamType;

    const/16 v3, 0x14

    invoke-direct {v0, v3, v1, v1}, Lorg/jcodec/containers/mps/MTSStreamType;-><init>(IZZ)V

    sput-object v0, Lorg/jcodec/containers/mps/MTSStreamType;->DSM_CC_SDP:Lorg/jcodec/containers/mps/MTSStreamType;

    new-instance v0, Lorg/jcodec/containers/mps/MTSStreamType;

    const/16 v3, 0x15

    invoke-direct {v0, v3, v1, v1}, Lorg/jcodec/containers/mps/MTSStreamType;-><init>(IZZ)V

    sput-object v0, Lorg/jcodec/containers/mps/MTSStreamType;->META_PES:Lorg/jcodec/containers/mps/MTSStreamType;

    new-instance v0, Lorg/jcodec/containers/mps/MTSStreamType;

    const/16 v3, 0x16

    invoke-direct {v0, v3, v1, v1}, Lorg/jcodec/containers/mps/MTSStreamType;-><init>(IZZ)V

    sput-object v0, Lorg/jcodec/containers/mps/MTSStreamType;->META_SEC:Lorg/jcodec/containers/mps/MTSStreamType;

    new-instance v0, Lorg/jcodec/containers/mps/MTSStreamType;

    const/16 v3, 0x17

    invoke-direct {v0, v3, v1, v1}, Lorg/jcodec/containers/mps/MTSStreamType;-><init>(IZZ)V

    sput-object v0, Lorg/jcodec/containers/mps/MTSStreamType;->DSM_CC_DATA_CAROUSEL:Lorg/jcodec/containers/mps/MTSStreamType;

    new-instance v0, Lorg/jcodec/containers/mps/MTSStreamType;

    const/16 v3, 0x18

    invoke-direct {v0, v3, v1, v1}, Lorg/jcodec/containers/mps/MTSStreamType;-><init>(IZZ)V

    sput-object v0, Lorg/jcodec/containers/mps/MTSStreamType;->DSM_CC_OBJ_CAROUSEL:Lorg/jcodec/containers/mps/MTSStreamType;

    new-instance v0, Lorg/jcodec/containers/mps/MTSStreamType;

    const/16 v3, 0x19

    invoke-direct {v0, v3, v1, v1}, Lorg/jcodec/containers/mps/MTSStreamType;-><init>(IZZ)V

    sput-object v0, Lorg/jcodec/containers/mps/MTSStreamType;->DSM_CC_SDP1:Lorg/jcodec/containers/mps/MTSStreamType;

    new-instance v0, Lorg/jcodec/containers/mps/MTSStreamType;

    const/16 v3, 0x1a

    invoke-direct {v0, v3, v1, v1}, Lorg/jcodec/containers/mps/MTSStreamType;-><init>(IZZ)V

    sput-object v0, Lorg/jcodec/containers/mps/MTSStreamType;->IPMP:Lorg/jcodec/containers/mps/MTSStreamType;

    new-instance v0, Lorg/jcodec/containers/mps/MTSStreamType;

    const/16 v3, 0x1b

    invoke-direct {v0, v3, v2, v1}, Lorg/jcodec/containers/mps/MTSStreamType;-><init>(IZZ)V

    sput-object v0, Lorg/jcodec/containers/mps/MTSStreamType;->VIDEO_H264:Lorg/jcodec/containers/mps/MTSStreamType;

    new-instance v0, Lorg/jcodec/containers/mps/MTSStreamType;

    const/16 v3, 0x1c

    invoke-direct {v0, v3, v1, v2}, Lorg/jcodec/containers/mps/MTSStreamType;-><init>(IZZ)V

    sput-object v0, Lorg/jcodec/containers/mps/MTSStreamType;->AUDIO_AAC_RAW:Lorg/jcodec/containers/mps/MTSStreamType;

    new-instance v0, Lorg/jcodec/containers/mps/MTSStreamType;

    const/16 v3, 0x1d

    invoke-direct {v0, v3, v1, v1}, Lorg/jcodec/containers/mps/MTSStreamType;-><init>(IZZ)V

    sput-object v0, Lorg/jcodec/containers/mps/MTSStreamType;->SUBS:Lorg/jcodec/containers/mps/MTSStreamType;

    new-instance v0, Lorg/jcodec/containers/mps/MTSStreamType;

    const/16 v3, 0x1e

    invoke-direct {v0, v3, v1, v1}, Lorg/jcodec/containers/mps/MTSStreamType;-><init>(IZZ)V

    sput-object v0, Lorg/jcodec/containers/mps/MTSStreamType;->AUX_3D:Lorg/jcodec/containers/mps/MTSStreamType;

    new-instance v0, Lorg/jcodec/containers/mps/MTSStreamType;

    const/16 v3, 0x1f

    invoke-direct {v0, v3, v2, v1}, Lorg/jcodec/containers/mps/MTSStreamType;-><init>(IZZ)V

    sput-object v0, Lorg/jcodec/containers/mps/MTSStreamType;->VIDEO_AVC_SVC:Lorg/jcodec/containers/mps/MTSStreamType;

    new-instance v0, Lorg/jcodec/containers/mps/MTSStreamType;

    const/16 v3, 0x20

    invoke-direct {v0, v3, v2, v1}, Lorg/jcodec/containers/mps/MTSStreamType;-><init>(IZZ)V

    sput-object v0, Lorg/jcodec/containers/mps/MTSStreamType;->VIDEO_AVC_MVC:Lorg/jcodec/containers/mps/MTSStreamType;

    new-instance v0, Lorg/jcodec/containers/mps/MTSStreamType;

    const/16 v3, 0x21

    invoke-direct {v0, v3, v2, v1}, Lorg/jcodec/containers/mps/MTSStreamType;-><init>(IZZ)V

    sput-object v0, Lorg/jcodec/containers/mps/MTSStreamType;->VIDEO_J2K:Lorg/jcodec/containers/mps/MTSStreamType;

    new-instance v0, Lorg/jcodec/containers/mps/MTSStreamType;

    const/16 v3, 0x22

    invoke-direct {v0, v3, v2, v1}, Lorg/jcodec/containers/mps/MTSStreamType;-><init>(IZZ)V

    sput-object v0, Lorg/jcodec/containers/mps/MTSStreamType;->VIDEO_MPEG2_3D:Lorg/jcodec/containers/mps/MTSStreamType;

    new-instance v0, Lorg/jcodec/containers/mps/MTSStreamType;

    const/16 v3, 0x23

    invoke-direct {v0, v3, v2, v1}, Lorg/jcodec/containers/mps/MTSStreamType;-><init>(IZZ)V

    sput-object v0, Lorg/jcodec/containers/mps/MTSStreamType;->VIDEO_H264_3D:Lorg/jcodec/containers/mps/MTSStreamType;

    new-instance v0, Lorg/jcodec/containers/mps/MTSStreamType;

    const/16 v3, 0x42

    invoke-direct {v0, v3, v1, v2}, Lorg/jcodec/containers/mps/MTSStreamType;-><init>(IZZ)V

    sput-object v0, Lorg/jcodec/containers/mps/MTSStreamType;->VIDEO_CAVS:Lorg/jcodec/containers/mps/MTSStreamType;

    new-instance v0, Lorg/jcodec/containers/mps/MTSStreamType;

    const/16 v3, 0x7f

    invoke-direct {v0, v3, v1, v1}, Lorg/jcodec/containers/mps/MTSStreamType;-><init>(IZZ)V

    sput-object v0, Lorg/jcodec/containers/mps/MTSStreamType;->IPMP_STREAM:Lorg/jcodec/containers/mps/MTSStreamType;

    new-instance v0, Lorg/jcodec/containers/mps/MTSStreamType;

    const/16 v3, 0x81

    invoke-direct {v0, v3, v1, v2}, Lorg/jcodec/containers/mps/MTSStreamType;-><init>(IZZ)V

    sput-object v0, Lorg/jcodec/containers/mps/MTSStreamType;->AUDIO_AC3:Lorg/jcodec/containers/mps/MTSStreamType;

    new-instance v0, Lorg/jcodec/containers/mps/MTSStreamType;

    const/16 v3, 0x8a

    invoke-direct {v0, v3, v1, v2}, Lorg/jcodec/containers/mps/MTSStreamType;-><init>(IZZ)V

    sput-object v0, Lorg/jcodec/containers/mps/MTSStreamType;->AUDIO_DTS:Lorg/jcodec/containers/mps/MTSStreamType;

    return-void
.end method

.method private constructor <init>(IZZ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lorg/jcodec/containers/mps/MTSStreamType;->tag:I

    iput-boolean p2, p0, Lorg/jcodec/containers/mps/MTSStreamType;->video:Z

    iput-boolean p3, p0, Lorg/jcodec/containers/mps/MTSStreamType;->audio:Z

    sget-object p1, Lorg/jcodec/containers/mps/MTSStreamType;->_values:Ljava/util/List;

    invoke-interface {p1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public static fromTag(I)Lorg/jcodec/containers/mps/MTSStreamType;
    .locals 4

    invoke-static {}, Lorg/jcodec/containers/mps/MTSStreamType;->values()[Lorg/jcodec/containers/mps/MTSStreamType;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_1

    aget-object v2, v0, v1

    iget v3, v2, Lorg/jcodec/containers/mps/MTSStreamType;->tag:I

    if-ne v3, p0, :cond_0

    return-object v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static values()[Lorg/jcodec/containers/mps/MTSStreamType;
    .locals 2

    sget-object v0, Lorg/jcodec/containers/mps/MTSStreamType;->_values:Ljava/util/List;

    const/4 v1, 0x0

    new-array v1, v1, [Lorg/jcodec/containers/mps/MTSStreamType;

    invoke-interface {v0, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/jcodec/containers/mps/MTSStreamType;

    return-object v0
.end method


# virtual methods
.method public getTag()I
    .locals 1

    iget v0, p0, Lorg/jcodec/containers/mps/MTSStreamType;->tag:I

    return v0
.end method

.method public isAudio()Z
    .locals 1

    iget-boolean v0, p0, Lorg/jcodec/containers/mps/MTSStreamType;->audio:Z

    return v0
.end method

.method public isVideo()Z
    .locals 1

    iget-boolean v0, p0, Lorg/jcodec/containers/mps/MTSStreamType;->video:Z

    return v0
.end method
