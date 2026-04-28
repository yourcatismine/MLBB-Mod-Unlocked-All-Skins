.class public Lcom/bytedance/apm/launch/evil/a;
.super Ljava/lang/Object;
.source "LaunchBinderDetector.java"


# static fields
.field private static final a:Ljava/lang/String; = "is_launch_binder"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a(J[Ljava/lang/StackTraceElement;)V
    .locals 2

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v0

    new-instance v1, Lcom/bytedance/apm/launch/evil/a$1;

    invoke-direct {v1, p2, p0, p1}, Lcom/bytedance/apm/launch/evil/a$1;-><init>([Ljava/lang/StackTraceElement;J)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/thread/b;->post(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static a([Ljava/lang/StackTraceElement;)[Ljava/lang/StackTraceElement;
    .locals 4

    if-eqz p0, :cond_3

    array-length v0, p0

    if-nez v0, :cond_0

    goto :goto_2

    :cond_0
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_2

    aget-object v2, p0, v1

    const-string v3, "saveBinderInfo"

    invoke-virtual {v2}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    move v0, v1

    goto :goto_1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    add-int/lit8 v0, v0, 0x1

    array-length v1, p0

    if-gt v0, v1, :cond_3

    array-length v1, p0

    invoke-static {p0, v0, v1}, Ljava/util/Arrays;->copyOfRange([Ljava/lang/Object;II)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/StackTraceElement;

    :cond_3
    :goto_2
    return-object p0
.end method

.method public static fetchLaunchBinderData()J
    .locals 8

    invoke-static {}, Lcom/bytedance/apm/launch/b;->getInstance()Lcom/bytedance/apm/launch/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/launch/b;->getMonitorConfig()Lcom/bytedance/apm/trace/b$a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/trace/b$a;->isDetectBinder()Z

    move-result v0

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_1

    const/4 v0, 0x2

    invoke-static {v0}, Lcom/bytedance/apm/internal/a;->getSwitch(I)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/bytedance/monitor/collector/o;->getInstance()Lcom/bytedance/monitor/collector/o;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/monitor/collector/o;->dumpBinderInfo()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/bytedance/monitor/collector/BinderMonitor$a;

    invoke-virtual {v3}, Lcom/bytedance/monitor/collector/BinderMonitor$a;->getEnd()J

    move-result-wide v4

    invoke-virtual {v3}, Lcom/bytedance/monitor/collector/BinderMonitor$a;->getBegin()J

    move-result-wide v6

    sub-long/2addr v4, v6

    add-long/2addr v1, v4

    invoke-virtual {v3}, Lcom/bytedance/monitor/collector/BinderMonitor$a;->getElements()[Ljava/lang/StackTraceElement;

    move-result-object v3

    invoke-static {v3}, Lcom/bytedance/apm/launch/evil/a;->a([Ljava/lang/StackTraceElement;)[Ljava/lang/StackTraceElement;

    move-result-object v3

    invoke-static {v4, v5, v3}, Lcom/bytedance/apm/launch/evil/a;->a(J[Ljava/lang/StackTraceElement;)V

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/bytedance/apm/launch/b;->getInstance()Lcom/bytedance/apm/launch/b;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "binder cost when launch: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/bytedance/apm/launch/b;->logD(Ljava/lang/String;)V

    :cond_1
    return-wide v1
.end method
