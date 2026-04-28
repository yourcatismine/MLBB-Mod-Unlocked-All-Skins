.class public Lcom/bytedance/monitor/collector/t;
.super Ljava/lang/Object;
.source "ApmLooperMonitorUtil.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static convert(Lcom/bytedance/monitor/collector/i$e;)Lcom/bytedance/crash/entity/f;
    .locals 3

    new-instance v0, Lcom/bytedance/monitor/collector/t$1;

    invoke-direct {v0, p0}, Lcom/bytedance/monitor/collector/t$1;-><init>(Lcom/bytedance/monitor/collector/i$e;)V

    iget v1, p0, Lcom/bytedance/monitor/collector/i$e;->d:I

    iput v1, v0, Lcom/bytedance/crash/entity/f;->mMsgs:I

    iget v1, p0, Lcom/bytedance/monitor/collector/i$e;->c:I

    iput v1, v0, Lcom/bytedance/crash/entity/f;->mType:I

    const-wide/16 v1, 0x1

    iput-wide v1, v0, Lcom/bytedance/crash/entity/f;->mDurationTick:J

    iget-wide v1, p0, Lcom/bytedance/monitor/collector/i$e;->e:J

    iput-wide v1, v0, Lcom/bytedance/crash/entity/f;->mDuration:J

    iget-wide v1, p0, Lcom/bytedance/monitor/collector/i$e;->f:J

    iput-wide v1, v0, Lcom/bytedance/crash/entity/f;->mDurationCpuTime:J

    iget-object v1, p0, Lcom/bytedance/monitor/collector/i$e;->h:Ljava/lang/String;

    iput-object v1, v0, Lcom/bytedance/crash/entity/f;->mScheduleMsg:Ljava/lang/String;

    iget-object v1, p0, Lcom/bytedance/monitor/collector/i$e;->i:[Ljava/lang/StackTraceElement;

    invoke-static {v1}, Lcom/bytedance/monitor/collector/s;->stackToString([Ljava/lang/StackTraceElement;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/bytedance/crash/entity/f;->mBlockStack:Ljava/lang/String;

    iget-object v1, p0, Lcom/bytedance/monitor/collector/i$e;->j:[Ljava/lang/StackTraceElement;

    invoke-static {v1}, Lcom/bytedance/monitor/collector/s;->stackToString([Ljava/lang/StackTraceElement;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/bytedance/crash/entity/f;->mSeriousBlockStack:Ljava/lang/String;

    iget-object p0, p0, Lcom/bytedance/monitor/collector/i$e;->l:Ljava/lang/String;

    iput-object p0, v0, Lcom/bytedance/crash/entity/f;->uuid:Ljava/lang/String;

    return-object v0
.end method
