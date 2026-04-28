.class public Lcom/bytedance/apm/entity/c;
.super Ljava/lang/Object;
.source "CpuMonitorItem.java"


# instance fields
.field public firstMonitorTime:J

.field public maxCpuRate:D

.field public maxStatSpeed:D

.field public totalCpuRate:D

.field public totalStatSpeed:D

.field public totalTimes:J


# direct methods
.method public constructor <init>(JDDDD)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/bytedance/apm/entity/c;->firstMonitorTime:J

    iput-wide p3, p0, Lcom/bytedance/apm/entity/c;->maxCpuRate:D

    const-wide/16 p1, 0x1

    iput-wide p1, p0, Lcom/bytedance/apm/entity/c;->totalTimes:J

    iput-wide p5, p0, Lcom/bytedance/apm/entity/c;->totalCpuRate:D

    iput-wide p7, p0, Lcom/bytedance/apm/entity/c;->maxStatSpeed:D

    iput-wide p9, p0, Lcom/bytedance/apm/entity/c;->totalStatSpeed:D

    return-void
.end method


# virtual methods
.method public reset()V
    .locals 4

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/bytedance/apm/entity/c;->firstMonitorTime:J

    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lcom/bytedance/apm/entity/c;->maxCpuRate:D

    iput-wide v0, p0, Lcom/bytedance/apm/entity/c;->totalTimes:J

    iput-wide v2, p0, Lcom/bytedance/apm/entity/c;->totalCpuRate:D

    iput-wide v2, p0, Lcom/bytedance/apm/entity/c;->maxStatSpeed:D

    iput-wide v2, p0, Lcom/bytedance/apm/entity/c;->totalStatSpeed:D

    return-void
.end method
