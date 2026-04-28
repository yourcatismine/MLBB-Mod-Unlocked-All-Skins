.class public Lcom/ss/bytertc/engine/InternalLocalAudioStats;
.super Ljava/lang/Object;
.source "InternalLocalAudioStats.java"


# instance fields
.field public audioLossRate:F

.field public jitter:I

.field public numChannels:I

.field public recordSampleRate:I

.field public rtt:I

.field public sendKBitrate:I

.field public sentSampleRate:I

.field public statsInterval:I


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(FIIIIIII)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/ss/bytertc/engine/InternalLocalAudioStats;->audioLossRate:F

    iput p2, p0, Lcom/ss/bytertc/engine/InternalLocalAudioStats;->sendKBitrate:I

    iput p3, p0, Lcom/ss/bytertc/engine/InternalLocalAudioStats;->recordSampleRate:I

    iput p4, p0, Lcom/ss/bytertc/engine/InternalLocalAudioStats;->statsInterval:I

    iput p5, p0, Lcom/ss/bytertc/engine/InternalLocalAudioStats;->rtt:I

    iput p6, p0, Lcom/ss/bytertc/engine/InternalLocalAudioStats;->numChannels:I

    iput p7, p0, Lcom/ss/bytertc/engine/InternalLocalAudioStats;->sentSampleRate:I

    iput p8, p0, Lcom/ss/bytertc/engine/InternalLocalAudioStats;->jitter:I

    return-void
.end method

.method private static create(FIIIIIII)Lcom/ss/bytertc/engine/InternalLocalAudioStats;
    .locals 10

    new-instance v9, Lcom/ss/bytertc/engine/InternalLocalAudioStats;

    move-object v0, v9

    move v1, p0

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    invoke-direct/range {v0 .. v8}, Lcom/ss/bytertc/engine/InternalLocalAudioStats;-><init>(FIIIIIII)V

    return-object v9
.end method
