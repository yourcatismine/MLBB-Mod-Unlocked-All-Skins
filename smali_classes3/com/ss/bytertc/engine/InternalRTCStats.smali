.class public Lcom/ss/bytertc/engine/InternalRTCStats;
.super Ljava/lang/Object;
.source "InternalRTCStats.java"


# instance fields
.field public cpuAppUsage:D

.field public cpuTotalUsage:D

.field public rtt:I

.field public rxAudioKBitRate:I

.field public rxBytes:I

.field public rxJitter:I

.field public rxKBitRate:I

.field public rxLostrate:D

.field public rxVideoKBitRate:I

.field public totalDuration:I

.field public txAudioKBitRate:I

.field public txBytes:I

.field public txJitter:I

.field public txKBitRate:I

.field public txLostrate:D

.field public txVideoKBitRate:I

.field public users:I


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(IIIIIIIIIIDDDDIII)V
    .locals 3

    move-object v0, p0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    move v1, p1

    iput v1, v0, Lcom/ss/bytertc/engine/InternalRTCStats;->totalDuration:I

    move v1, p2

    iput v1, v0, Lcom/ss/bytertc/engine/InternalRTCStats;->txBytes:I

    move v1, p3

    iput v1, v0, Lcom/ss/bytertc/engine/InternalRTCStats;->rxBytes:I

    move v1, p4

    iput v1, v0, Lcom/ss/bytertc/engine/InternalRTCStats;->txKBitRate:I

    move v1, p5

    iput v1, v0, Lcom/ss/bytertc/engine/InternalRTCStats;->rxKBitRate:I

    move v1, p6

    iput v1, v0, Lcom/ss/bytertc/engine/InternalRTCStats;->txAudioKBitRate:I

    move v1, p7

    iput v1, v0, Lcom/ss/bytertc/engine/InternalRTCStats;->rxAudioKBitRate:I

    move v1, p8

    iput v1, v0, Lcom/ss/bytertc/engine/InternalRTCStats;->txVideoKBitRate:I

    move v1, p9

    iput v1, v0, Lcom/ss/bytertc/engine/InternalRTCStats;->rxVideoKBitRate:I

    move v1, p10

    iput v1, v0, Lcom/ss/bytertc/engine/InternalRTCStats;->users:I

    move-wide v1, p11

    iput-wide v1, v0, Lcom/ss/bytertc/engine/InternalRTCStats;->cpuTotalUsage:D

    move-wide/from16 v1, p13

    iput-wide v1, v0, Lcom/ss/bytertc/engine/InternalRTCStats;->cpuAppUsage:D

    move-wide/from16 v1, p17

    iput-wide v1, v0, Lcom/ss/bytertc/engine/InternalRTCStats;->rxLostrate:D

    move-wide/from16 v1, p15

    iput-wide v1, v0, Lcom/ss/bytertc/engine/InternalRTCStats;->txLostrate:D

    move/from16 v1, p19

    iput v1, v0, Lcom/ss/bytertc/engine/InternalRTCStats;->rtt:I

    move/from16 v1, p20

    iput v1, v0, Lcom/ss/bytertc/engine/InternalRTCStats;->txJitter:I

    move/from16 v1, p21

    iput v1, v0, Lcom/ss/bytertc/engine/InternalRTCStats;->rxJitter:I

    return-void
.end method

.method private static create(IIIIIIIIIIDDDDIII)Lcom/ss/bytertc/engine/InternalRTCStats;
    .locals 23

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

    move-wide/from16 v11, p10

    move-wide/from16 v13, p12

    move-wide/from16 v15, p14

    move-wide/from16 v17, p16

    move/from16 v19, p18

    move/from16 v20, p19

    move/from16 v21, p20

    new-instance v22, Lcom/ss/bytertc/engine/InternalRTCStats;

    move-object/from16 v0, v22

    invoke-direct/range {v0 .. v21}, Lcom/ss/bytertc/engine/InternalRTCStats;-><init>(IIIIIIIIIIDDDDIII)V

    return-object v22
.end method


# virtual methods
.method public reset()V
    .locals 3

    const/4 v0, 0x0

    iput v0, p0, Lcom/ss/bytertc/engine/InternalRTCStats;->totalDuration:I

    iput v0, p0, Lcom/ss/bytertc/engine/InternalRTCStats;->txBytes:I

    iput v0, p0, Lcom/ss/bytertc/engine/InternalRTCStats;->rxBytes:I

    iput v0, p0, Lcom/ss/bytertc/engine/InternalRTCStats;->txKBitRate:I

    iput v0, p0, Lcom/ss/bytertc/engine/InternalRTCStats;->rxKBitRate:I

    iput v0, p0, Lcom/ss/bytertc/engine/InternalRTCStats;->txAudioKBitRate:I

    iput v0, p0, Lcom/ss/bytertc/engine/InternalRTCStats;->rxAudioKBitRate:I

    iput v0, p0, Lcom/ss/bytertc/engine/InternalRTCStats;->txVideoKBitRate:I

    iput v0, p0, Lcom/ss/bytertc/engine/InternalRTCStats;->rxVideoKBitRate:I

    iput v0, p0, Lcom/ss/bytertc/engine/InternalRTCStats;->users:I

    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/ss/bytertc/engine/InternalRTCStats;->cpuTotalUsage:D

    iput-wide v1, p0, Lcom/ss/bytertc/engine/InternalRTCStats;->cpuAppUsage:D

    iput-wide v1, p0, Lcom/ss/bytertc/engine/InternalRTCStats;->rxLostrate:D

    iput-wide v1, p0, Lcom/ss/bytertc/engine/InternalRTCStats;->txLostrate:D

    iput v0, p0, Lcom/ss/bytertc/engine/InternalRTCStats;->rtt:I

    iput v0, p0, Lcom/ss/bytertc/engine/InternalRTCStats;->txJitter:I

    iput v0, p0, Lcom/ss/bytertc/engine/InternalRTCStats;->rxJitter:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "RtcStats{totalDuration="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/ss/bytertc/engine/InternalRTCStats;->totalDuration:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", txBytes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/InternalRTCStats;->txBytes:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", rxBytes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/InternalRTCStats;->rxBytes:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", txKBitRate="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/InternalRTCStats;->txKBitRate:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", rxKBitRate="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/InternalRTCStats;->rxKBitRate:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", txAudioKBitRate="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/InternalRTCStats;->txAudioKBitRate:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", rxAudioKBitRate="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/InternalRTCStats;->rxAudioKBitRate:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", txVideoKBitRate="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/InternalRTCStats;->txVideoKBitRate:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", rxVideoKBitRate="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/InternalRTCStats;->rxVideoKBitRate:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", users="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/InternalRTCStats;->users:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", cpuTotalUsage="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/ss/bytertc/engine/InternalRTCStats;->cpuTotalUsage:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ", cpuAppUsage="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/ss/bytertc/engine/InternalRTCStats;->cpuAppUsage:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ", txLostrate="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/ss/bytertc/engine/InternalRTCStats;->txLostrate:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ", rxLostrate="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/ss/bytertc/engine/InternalRTCStats;->rxLostrate:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ", rtt="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/InternalRTCStats;->rtt:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", txJitter="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/InternalRTCStats;->txJitter:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", rxJitter="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/InternalRTCStats;->rxJitter:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
