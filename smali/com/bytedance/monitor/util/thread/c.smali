.class public Lcom/bytedance/monitor/util/thread/c;
.super Ljava/lang/Object;
.source "AsyncTaskUtil.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getAsyncTaskManagerInstance()Lcom/bytedance/monitor/util/thread/d;
    .locals 1

    invoke-static {}, Lcom/bytedance/monitor/util/thread/a;->getInstance()Lcom/bytedance/monitor/util/thread/a;

    move-result-object v0

    return-object v0
.end method

.method public static getTaskInfo(Lcom/bytedance/monitor/util/thread/e;)Ljava/lang/String;
    .locals 2

    if-nez p0, :cond_0

    const-string p0, "null"

    return-object p0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {p0}, Lcom/bytedance/monitor/util/thread/e;->getTaskName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p0}, Lcom/bytedance/monitor/util/thread/e;->getTaskType()Lcom/bytedance/monitor/util/thread/b;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static logd(Lcom/bytedance/monitor/util/thread/f;Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lcom/bytedance/monitor/util/thread/f;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->CHINA:Ljava/util/Locale;

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const/4 v0, 0x1

    aput-object p2, v2, v0

    const-string p2, "[callerThread: %s] \n %s"

    invoke-static {v1, p2, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Lcom/bytedance/monitor/util/thread/f;->onLog(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static loge(Lcom/bytedance/monitor/util/thread/f;Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    if-eqz p0, :cond_0

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->CHINA:Ljava/util/Locale;

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const/4 v0, 0x1

    aput-object p2, v2, v0

    const-string p2, "[callerThread: %s] \n %s"

    invoke-static {v1, p2, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Lcom/bytedance/monitor/util/thread/f;->onError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static wrapIOTask(Ljava/lang/String;Ljava/lang/Runnable;)Lcom/bytedance/monitor/util/thread/e;
    .locals 1

    sget-object v0, Lcom/bytedance/monitor/util/thread/b;->IO:Lcom/bytedance/monitor/util/thread/b;

    invoke-static {v0, p0, p1}, Lcom/bytedance/monitor/util/thread/c;->wrapRunnable(Lcom/bytedance/monitor/util/thread/b;Ljava/lang/String;Ljava/lang/Runnable;)Lcom/bytedance/monitor/util/thread/e;

    move-result-object p0

    return-object p0
.end method

.method public static wrapLightWeightTask(Ljava/lang/String;Ljava/lang/Runnable;)Lcom/bytedance/monitor/util/thread/e;
    .locals 1

    sget-object v0, Lcom/bytedance/monitor/util/thread/b;->LIGHT_WEIGHT:Lcom/bytedance/monitor/util/thread/b;

    invoke-static {v0, p0, p1}, Lcom/bytedance/monitor/util/thread/c;->wrapRunnable(Lcom/bytedance/monitor/util/thread/b;Ljava/lang/String;Ljava/lang/Runnable;)Lcom/bytedance/monitor/util/thread/e;

    move-result-object p0

    return-object p0
.end method

.method public static wrapLightWeightTaskNoName(Ljava/lang/Runnable;)Lcom/bytedance/monitor/util/thread/e;
    .locals 2

    sget-object v0, Lcom/bytedance/monitor/util/thread/b;->LIGHT_WEIGHT:Lcom/bytedance/monitor/util/thread/b;

    const-string v1, "no-name"

    invoke-static {v0, v1, p0}, Lcom/bytedance/monitor/util/thread/c;->wrapRunnable(Lcom/bytedance/monitor/util/thread/b;Ljava/lang/String;Ljava/lang/Runnable;)Lcom/bytedance/monitor/util/thread/e;

    move-result-object p0

    return-object p0
.end method

.method public static wrapRunnable(Lcom/bytedance/monitor/util/thread/b;Ljava/lang/String;Ljava/lang/Runnable;)Lcom/bytedance/monitor/util/thread/e;
    .locals 1

    new-instance v0, Lcom/bytedance/monitor/util/thread/c$1;

    invoke-direct {v0, p1, p0, p2}, Lcom/bytedance/monitor/util/thread/c$1;-><init>(Ljava/lang/String;Lcom/bytedance/monitor/util/thread/b;Ljava/lang/Runnable;)V

    return-object v0
.end method

.method public static wrapTimeSensitiveTask(Ljava/lang/String;Ljava/lang/Runnable;)Lcom/bytedance/monitor/util/thread/e;
    .locals 1

    sget-object v0, Lcom/bytedance/monitor/util/thread/b;->TIME_SENSITIVE:Lcom/bytedance/monitor/util/thread/b;

    invoke-static {v0, p0, p1}, Lcom/bytedance/monitor/util/thread/c;->wrapRunnable(Lcom/bytedance/monitor/util/thread/b;Ljava/lang/String;Ljava/lang/Runnable;)Lcom/bytedance/monitor/util/thread/e;

    move-result-object p0

    return-object p0
.end method
