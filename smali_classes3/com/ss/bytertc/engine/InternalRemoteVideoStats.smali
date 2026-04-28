.class public Lcom/ss/bytertc/engine/InternalRemoteVideoStats;
.super Ljava/lang/Object;
.source "InternalRemoteVideoStats.java"


# instance fields
.field public decoderOutputFrameRate:I

.field public e2eDelay:J

.field public frozenRate:I

.field public height:I

.field public isScreen:Z

.field public jitter:I

.field public receivedKBitrate:F

.field public rendererOutputFrameRate:I

.field public rtt:I

.field public stallCount:I

.field public stallDuration:I

.field public statsInterval:I

.field public videoIndex:I

.field public videoLossRate:F

.field public width:I


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(IIFFIIIJZIIIII)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/ss/bytertc/engine/InternalRemoteVideoStats;->width:I

    iput p2, p0, Lcom/ss/bytertc/engine/InternalRemoteVideoStats;->height:I

    iput p3, p0, Lcom/ss/bytertc/engine/InternalRemoteVideoStats;->videoLossRate:F

    iput p4, p0, Lcom/ss/bytertc/engine/InternalRemoteVideoStats;->receivedKBitrate:F

    iput p5, p0, Lcom/ss/bytertc/engine/InternalRemoteVideoStats;->decoderOutputFrameRate:I

    iput p6, p0, Lcom/ss/bytertc/engine/InternalRemoteVideoStats;->rendererOutputFrameRate:I

    iput p7, p0, Lcom/ss/bytertc/engine/InternalRemoteVideoStats;->stallCount:I

    iput-wide p8, p0, Lcom/ss/bytertc/engine/InternalRemoteVideoStats;->e2eDelay:J

    iput-boolean p10, p0, Lcom/ss/bytertc/engine/InternalRemoteVideoStats;->isScreen:Z

    iput p11, p0, Lcom/ss/bytertc/engine/InternalRemoteVideoStats;->statsInterval:I

    iput p12, p0, Lcom/ss/bytertc/engine/InternalRemoteVideoStats;->rtt:I

    iput p13, p0, Lcom/ss/bytertc/engine/InternalRemoteVideoStats;->frozenRate:I

    iput p14, p0, Lcom/ss/bytertc/engine/InternalRemoteVideoStats;->videoIndex:I

    iput p15, p0, Lcom/ss/bytertc/engine/InternalRemoteVideoStats;->jitter:I

    return-void
.end method

.method private static create(IIFFIIIJZIIIII)Lcom/ss/bytertc/engine/InternalRemoteVideoStats;
    .locals 17

    new-instance v16, Lcom/ss/bytertc/engine/InternalRemoteVideoStats;

    move-object/from16 v0, v16

    move/from16 v1, p0

    move/from16 v2, p1

    move/from16 v3, p2

    move/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move-wide/from16 v8, p7

    move/from16 v10, p9

    move/from16 v11, p10

    move/from16 v12, p11

    move/from16 v13, p12

    move/from16 v14, p13

    move/from16 v15, p14

    invoke-direct/range {v0 .. v15}, Lcom/ss/bytertc/engine/InternalRemoteVideoStats;-><init>(IIFFIIIJZIIIII)V

    return-object v16
.end method
