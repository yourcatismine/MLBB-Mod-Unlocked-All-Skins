.class public Lcom/bytedance/apm/perf/methodtrace/b;
.super Ljava/lang/Object;
.source "ThreadTimeItem.java"


# instance fields
.field public threadId:I

.field public threadName:Ljava/lang/String;

.field public threadTime:J

.field public threadUsage:F


# direct methods
.method constructor <init>(ILjava/lang/String;J)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/bytedance/apm/perf/methodtrace/b;->threadId:I

    iput-object p2, p0, Lcom/bytedance/apm/perf/methodtrace/b;->threadName:Ljava/lang/String;

    iput-wide p3, p0, Lcom/bytedance/apm/perf/methodtrace/b;->threadTime:J

    const/4 p1, 0x0

    iput p1, p0, Lcom/bytedance/apm/perf/methodtrace/b;->threadUsage:F

    return-void
.end method
