.class public Lcom/bytedance/apm/perf/traffic/i;
.super Ljava/lang/Object;
.source "TrafficUsageModel.java"

# interfaces
.implements Ljava/lang/Comparable;


# instance fields
.field public clientType:Ljava/lang/String;

.field public path:Ljava/lang/String;

.field public requestCount:I

.field public requestTs:J

.field public trafficBytes:J


# direct methods
.method public constructor <init>(Ljava/lang/String;JLjava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytedance/apm/perf/traffic/i;->path:Ljava/lang/String;

    iput-wide p2, p0, Lcom/bytedance/apm/perf/traffic/i;->trafficBytes:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/bytedance/apm/perf/traffic/i;->requestTs:J

    const/4 p1, 0x1

    iput p1, p0, Lcom/bytedance/apm/perf/traffic/i;->requestCount:I

    iput-object p4, p0, Lcom/bytedance/apm/perf/traffic/i;->clientType:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public compareTo(Ljava/lang/Object;)I
    .locals 4

    check-cast p1, Lcom/bytedance/apm/perf/traffic/i;

    iget-wide v0, p0, Lcom/bytedance/apm/perf/traffic/i;->trafficBytes:J

    iget-wide v2, p1, Lcom/bytedance/apm/perf/traffic/i;->trafficBytes:J

    cmp-long p1, v0, v2

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    cmp-long p1, v0, v2

    if-lez p1, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, -0x1

    return p1
.end method
