.class public Lcom/ss/bytertc/engine/InternalLocalVideoStats;
.super Ljava/lang/Object;
.source "InternalLocalVideoStats.java"


# instance fields
.field public codecType:I

.field public encodedBitrate:I

.field public encodedFrameCount:I

.field public encodedFrameHeight:I

.field public encodedFrameWidth:I

.field public encoderOutputFrameRate:I

.field public inputFrameRate:I

.field public isScreen:Z

.field public jitter:I

.field public rendererOutputFrameRate:I

.field public rtt:I

.field public sentFrameRate:I

.field public sentKBitrate:F

.field public statsInterval:I

.field public targetFrameRate:I

.field public targetKBitrate:I

.field public videoLossRate:F


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(FIIIIIIIFIIIIIIZI)V
    .locals 2

    move-object v0, p0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    move v1, p1

    iput v1, v0, Lcom/ss/bytertc/engine/InternalLocalVideoStats;->sentKBitrate:F

    move v1, p2

    iput v1, v0, Lcom/ss/bytertc/engine/InternalLocalVideoStats;->inputFrameRate:I

    move v1, p3

    iput v1, v0, Lcom/ss/bytertc/engine/InternalLocalVideoStats;->sentFrameRate:I

    move v1, p4

    iput v1, v0, Lcom/ss/bytertc/engine/InternalLocalVideoStats;->encoderOutputFrameRate:I

    move v1, p5

    iput v1, v0, Lcom/ss/bytertc/engine/InternalLocalVideoStats;->rendererOutputFrameRate:I

    move v1, p6

    iput v1, v0, Lcom/ss/bytertc/engine/InternalLocalVideoStats;->targetKBitrate:I

    move v1, p7

    iput v1, v0, Lcom/ss/bytertc/engine/InternalLocalVideoStats;->targetFrameRate:I

    move v1, p8

    iput v1, v0, Lcom/ss/bytertc/engine/InternalLocalVideoStats;->statsInterval:I

    move v1, p9

    iput v1, v0, Lcom/ss/bytertc/engine/InternalLocalVideoStats;->videoLossRate:F

    move v1, p10

    iput v1, v0, Lcom/ss/bytertc/engine/InternalLocalVideoStats;->rtt:I

    move v1, p11

    iput v1, v0, Lcom/ss/bytertc/engine/InternalLocalVideoStats;->encodedBitrate:I

    move v1, p12

    iput v1, v0, Lcom/ss/bytertc/engine/InternalLocalVideoStats;->encodedFrameWidth:I

    move v1, p13

    iput v1, v0, Lcom/ss/bytertc/engine/InternalLocalVideoStats;->encodedFrameHeight:I

    move/from16 v1, p14

    iput v1, v0, Lcom/ss/bytertc/engine/InternalLocalVideoStats;->encodedFrameCount:I

    move/from16 v1, p15

    iput v1, v0, Lcom/ss/bytertc/engine/InternalLocalVideoStats;->codecType:I

    move/from16 v1, p16

    iput-boolean v1, v0, Lcom/ss/bytertc/engine/InternalLocalVideoStats;->isScreen:Z

    move/from16 v1, p17

    iput v1, v0, Lcom/ss/bytertc/engine/InternalLocalVideoStats;->jitter:I

    return-void
.end method

.method private static create(FIIIIIIIFIIIIIIZI)Lcom/ss/bytertc/engine/InternalLocalVideoStats;
    .locals 19

    move/from16 v1, p0

    move/from16 v2, p1

    move/from16 v3, p2

    move/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    move/from16 v10, p9

    move/from16 v11, p10

    move/from16 v12, p11

    move/from16 v13, p12

    move/from16 v14, p13

    move/from16 v15, p14

    move/from16 v16, p15

    move/from16 v17, p16

    new-instance v18, Lcom/ss/bytertc/engine/InternalLocalVideoStats;

    move-object/from16 v0, v18

    invoke-direct/range {v0 .. v17}, Lcom/ss/bytertc/engine/InternalLocalVideoStats;-><init>(FIIIIIIIFIIIIIIZI)V

    return-object v18
.end method
