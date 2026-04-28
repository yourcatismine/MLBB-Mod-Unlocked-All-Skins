.class public Lcom/bytedance/apm/perf/entity/a;
.super Ljava/lang/Object;
.source "CpuInfo.java"


# instance fields
.field public cpuAppRate:D

.field public cpuAppSpeed:D


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/high16 v0, -0x4010000000000000L    # -1.0

    iput-wide v0, p0, Lcom/bytedance/apm/perf/entity/a;->cpuAppRate:D

    iput-wide v0, p0, Lcom/bytedance/apm/perf/entity/a;->cpuAppSpeed:D

    return-void
.end method
