.class public Lcom/ss/bytertc/engine/InternalRemoteAudioStats;
.super Ljava/lang/Object;
.source "InternalRemoteAudioStats.java"


# instance fields
.field public audioLossRate:F

.field public concealedSamples:I

.field public concealmentEvent:I

.field public decDuration:I

.field public decSampleRate:I

.field public e2eDelay:J

.field public frozenRate:I

.field public jitter:I

.field public jitterBufferDelay:I

.field public numChannels:I

.field public playoutSampleRate:I

.field public quality:I

.field public receivedKBitrate:I

.field public receivedSampleRate:I

.field public rtt:I

.field public stallCount:I

.field public stallDuration:I

.field public statsInterval:I

.field public total_rtt:I


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(FIIIJIIIIIIIIIIIIII)V
    .locals 3

    move-object v0, p0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    move v1, p1

    iput v1, v0, Lcom/ss/bytertc/engine/InternalRemoteAudioStats;->audioLossRate:F

    move v1, p2

    iput v1, v0, Lcom/ss/bytertc/engine/InternalRemoteAudioStats;->receivedKBitrate:I

    move v1, p3

    iput v1, v0, Lcom/ss/bytertc/engine/InternalRemoteAudioStats;->stallCount:I

    move v1, p4

    iput v1, v0, Lcom/ss/bytertc/engine/InternalRemoteAudioStats;->stallDuration:I

    move-wide v1, p5

    iput-wide v1, v0, Lcom/ss/bytertc/engine/InternalRemoteAudioStats;->e2eDelay:J

    move v1, p8

    iput v1, v0, Lcom/ss/bytertc/engine/InternalRemoteAudioStats;->statsInterval:I

    move v1, p9

    iput v1, v0, Lcom/ss/bytertc/engine/InternalRemoteAudioStats;->rtt:I

    move v1, p10

    iput v1, v0, Lcom/ss/bytertc/engine/InternalRemoteAudioStats;->total_rtt:I

    move v1, p11

    iput v1, v0, Lcom/ss/bytertc/engine/InternalRemoteAudioStats;->quality:I

    move v1, p12

    iput v1, v0, Lcom/ss/bytertc/engine/InternalRemoteAudioStats;->jitterBufferDelay:I

    move/from16 v1, p13

    iput v1, v0, Lcom/ss/bytertc/engine/InternalRemoteAudioStats;->numChannels:I

    move/from16 v1, p14

    iput v1, v0, Lcom/ss/bytertc/engine/InternalRemoteAudioStats;->receivedSampleRate:I

    move/from16 v1, p15

    iput v1, v0, Lcom/ss/bytertc/engine/InternalRemoteAudioStats;->frozenRate:I

    move/from16 v1, p16

    iput v1, v0, Lcom/ss/bytertc/engine/InternalRemoteAudioStats;->concealedSamples:I

    move/from16 v1, p17

    iput v1, v0, Lcom/ss/bytertc/engine/InternalRemoteAudioStats;->concealmentEvent:I

    move/from16 v1, p18

    iput v1, v0, Lcom/ss/bytertc/engine/InternalRemoteAudioStats;->decSampleRate:I

    move/from16 v1, p19

    iput v1, v0, Lcom/ss/bytertc/engine/InternalRemoteAudioStats;->decDuration:I

    move/from16 v1, p20

    iput v1, v0, Lcom/ss/bytertc/engine/InternalRemoteAudioStats;->jitter:I

    return-void
.end method

.method private static create(FIIIJIIIIIIIIIIIIII)Lcom/ss/bytertc/engine/InternalRemoteAudioStats;
    .locals 22

    move/from16 v1, p0

    move/from16 v2, p1

    move/from16 v3, p2

    move/from16 v4, p3

    move-wide/from16 v5, p4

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

    move/from16 v18, p17

    move/from16 v19, p18

    move/from16 v20, p19

    new-instance v21, Lcom/ss/bytertc/engine/InternalRemoteAudioStats;

    move-object/from16 v0, v21

    invoke-direct/range {v0 .. v20}, Lcom/ss/bytertc/engine/InternalRemoteAudioStats;-><init>(FIIIJIIIIIIIIIIIIII)V

    return-object v21
.end method
