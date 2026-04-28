.class final Lcom/bytedance/apm/m$1;
.super Ljava/lang/Object;
.source "NpthLooperMonitor.java"

# interfaces
.implements Lcom/bytedance/apm/k$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/m;->init()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public dumpMainLooperHistoryMsg()Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/bytedance/crash/entity/f;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    :try_start_0
    invoke-static {}, Lcom/bytedance/monitor/collector/o;->getInstance()Lcom/bytedance/monitor/collector/o;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/monitor/collector/o;->getLooperDispatchMonitor()Lcom/bytedance/monitor/collector/i;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/monitor/collector/i;->dumpHistoryMsgItem()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_1

    :cond_0
    new-instance v2, Ljava/util/ArrayList;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v3, 0x0

    :goto_0
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_1

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/bytedance/monitor/collector/i$e;

    invoke-static {v4}, Lcom/bytedance/monitor/collector/t;->convert(Lcom/bytedance/monitor/collector/i$e;)Lcom/bytedance/crash/entity/f;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return-object v2

    :catchall_0
    :cond_2
    :goto_1
    return-object v0
.end method

.method public getDispatchingMsg()Lcom/bytedance/crash/entity/f;
    .locals 3

    invoke-static {}, Lcom/bytedance/monitor/collector/o;->getInstance()Lcom/bytedance/monitor/collector/o;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/monitor/collector/o;->getLooperDispatchMonitor()Lcom/bytedance/monitor/collector/i;

    move-result-object v0

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/monitor/collector/i;->dumpCurrentMsgItem(J)Lcom/bytedance/monitor/collector/i$e;

    move-result-object v0

    iget-object v1, v0, Lcom/bytedance/monitor/collector/i$e;->mLastScheduleMsg:Ljava/lang/String;

    if-nez v1, :cond_0

    const-string v1, "empty msg"

    goto :goto_0

    :cond_0
    iget-object v1, v0, Lcom/bytedance/monitor/collector/i$e;->mLastScheduleMsg:Ljava/lang/String;

    invoke-static {v1}, Lcom/bytedance/monitor/collector/s;->parseMessageKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_0
    const-string v2, "dispatch_last_msg"

    invoke-static {v2, v1}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v1

    invoke-static {v1}, Lcom/bytedance/crash/NpthApi;->addTags(Ljava/util/Map;)V

    invoke-static {v0}, Lcom/bytedance/monitor/collector/t;->convert(Lcom/bytedance/monitor/collector/i$e;)Lcom/bytedance/crash/entity/f;

    move-result-object v0

    return-object v0
.end method
