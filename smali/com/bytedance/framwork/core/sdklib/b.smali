.class public Lcom/bytedance/framwork/core/sdklib/b;
.super Ljava/lang/Object;
.source "LogReportManager.java"

# interfaces
.implements Lcom/bytedance/framwork/core/sdklib/thread/b;


# static fields
.field private static final a:Ljava/lang/String; = "LogReportManager"


# instance fields
.field private b:J

.field private c:I

.field private d:I

.field private e:Lcom/bytedance/framwork/core/sdklib/c;

.field private f:Ljava/lang/String;

.field private g:Landroid/content/Context;

.field private h:Lorg/json/JSONObject;

.field private volatile i:Z

.field private volatile j:Z

.field private k:J

.field private l:J


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/bytedance/framwork/core/sdklib/b;->b:J

    const/16 v0, 0x78

    iput v0, p0, Lcom/bytedance/framwork/core/sdklib/b;->c:I

    const/16 v0, 0x64

    iput v0, p0, Lcom/bytedance/framwork/core/sdklib/b;->d:I

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/framwork/core/sdklib/b;->i:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/framwork/core/sdklib/b;->j:Z

    iput-object p1, p0, Lcom/bytedance/framwork/core/sdklib/b;->g:Landroid/content/Context;

    invoke-static {p1}, Lcom/bytedance/framwork/core/sdklib/c;->getInstance(Landroid/content/Context;)Lcom/bytedance/framwork/core/sdklib/c;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/framwork/core/sdklib/b;->e:Lcom/bytedance/framwork/core/sdklib/c;

    iput-object p2, p0, Lcom/bytedance/framwork/core/sdklib/b;->f:Ljava/lang/String;

    return-void
.end method

.method private a(J)I
    .locals 2

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklib/b;->e:Lcom/bytedance/framwork/core/sdklib/c;

    iget-object v1, p0, Lcom/bytedance/framwork/core/sdklib/b;->f:Ljava/lang/String;

    invoke-virtual {v0, v1, p1, p2}, Lcom/bytedance/framwork/core/sdklib/c;->deleteLogs(Ljava/lang/String;J)I

    move-result p1

    return p1
.end method

.method private a()J
    .locals 2

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklib/b;->e:Lcom/bytedance/framwork/core/sdklib/c;

    iget-object v1, p0, Lcom/bytedance/framwork/core/sdklib/b;->f:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/bytedance/framwork/core/sdklib/c;->getLogCount(Ljava/lang/String;)I

    move-result v0

    int-to-long v0, v0

    return-wide v0
.end method

.method private a(I)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Lcom/bytedance/framwork/core/sdklib/model/a;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklib/b;->f:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iget-object v1, p0, Lcom/bytedance/framwork/core/sdklib/b;->e:Lcom/bytedance/framwork/core/sdklib/c;

    invoke-virtual {v1, v0, p1}, Lcom/bytedance/framwork/core/sdklib/c;->getLogsLimit(II)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method private a(Lorg/json/JSONObject;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/framwork/core/sdklib/b;->h:Lorg/json/JSONObject;

    return-void
.end method

.method private a(Lorg/json/JSONArray;Z)Z
    .locals 2

    const/4 p2, 0x0

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    invoke-static {p1}, Lcom/bytedance/framwork/core/sdklib/util/c;->isEmpty(Lorg/json/JSONArray;)Z

    move-result v1

    if-eqz v1, :cond_0

    return p2

    :cond_0
    const-string v1, "data"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object p1, p0, Lcom/bytedance/framwork/core/sdklib/b;->h:Lorg/json/JSONObject;

    if-eqz p1, :cond_1

    const-string v1, "header"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object p1, p0, Lcom/bytedance/framwork/core/sdklib/b;->f:Ljava/lang/String;

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/bytedance/framwork/core/sdklib/net/d;->send(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :cond_1
    const/4 p1, 0x1

    return p1

    :catchall_0
    return p2
.end method

.method private b(I)V
    .locals 0

    if-gtz p1, :cond_0

    return-void

    :cond_0
    iput p1, p0, Lcom/bytedance/framwork/core/sdklib/b;->c:I

    return-void
.end method

.method private c(I)V
    .locals 0

    if-gtz p1, :cond_0

    return-void

    :cond_0
    iput p1, p0, Lcom/bytedance/framwork/core/sdklib/b;->d:I

    return-void
.end method


# virtual methods
.method public deleteAllLogs()I
    .locals 2

    const-wide/32 v0, 0x7fffffff

    invoke-direct {p0, v0, v1}, Lcom/bytedance/framwork/core/sdklib/b;->a(J)I

    move-result v0

    return v0
.end method

.method public dropAllData()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/framwork/core/sdklib/b;->j:Z

    return-void
.end method

.method public init()V
    .locals 3

    invoke-static {}, Lcom/bytedance/framwork/core/sdklib/thread/c;->getInstance()Lcom/bytedance/framwork/core/sdklib/thread/c;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/bytedance/framwork/core/sdklib/thread/c;->addTimeTask(Lcom/bytedance/framwork/core/sdklib/thread/b;)V

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklib/b;->f:Ljava/lang/String;

    new-instance v1, Lcom/bytedance/framwork/core/sdklib/net/a;

    iget-object v2, p0, Lcom/bytedance/framwork/core/sdklib/b;->g:Landroid/content/Context;

    invoke-direct {v1, v2, v0}, Lcom/bytedance/framwork/core/sdklib/net/a;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-static {v0, v1}, Lcom/bytedance/framwork/core/sdklib/net/d;->setImpl(Ljava/lang/String;Lcom/bytedance/framwork/core/sdklib/net/b;)V

    return-void
.end method

.method public onTimeEvent(J)V
    .locals 5

    iget-wide v0, p0, Lcom/bytedance/framwork/core/sdklib/b;->l:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    iget-wide v2, p0, Lcom/bytedance/framwork/core/sdklib/b;->k:J

    sub-long/2addr p1, v2

    cmp-long v2, p1, v0

    if-lez v2, :cond_0

    invoke-virtual {p0}, Lcom/bytedance/framwork/core/sdklib/b;->restoreCollectDelay()V

    :cond_0
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/bytedance/framwork/core/sdklib/b;->packAndSendLog(Z)Z

    return-void
.end method

.method public packAndSendLog(Z)Z
    .locals 8

    iget-boolean v0, p0, Lcom/bytedance/framwork/core/sdklib/b;->i:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_4

    iget-boolean v0, p0, Lcom/bytedance/framwork/core/sdklib/b;->j:Z

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-direct {p0}, Lcom/bytedance/framwork/core/sdklib/b;->a()J

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmp-long v0, v4, v6

    if-gtz v0, :cond_1

    return v1

    :cond_1
    if-nez p1, :cond_3

    iget p1, p0, Lcom/bytedance/framwork/core/sdklib/b;->d:I

    int-to-long v0, p1

    cmp-long p1, v4, v0

    if-gtz p1, :cond_3

    iget-wide v0, p0, Lcom/bytedance/framwork/core/sdklib/b;->b:J

    sub-long v0, v2, v0

    const-wide/16 v4, 0x3e8

    div-long/2addr v0, v4

    iget p1, p0, Lcom/bytedance/framwork/core/sdklib/b;->c:I

    int-to-long v4, p1

    cmp-long p1, v0, v4

    if-lez p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    return p1

    :cond_3
    :goto_0
    iput-wide v2, p0, Lcom/bytedance/framwork/core/sdklib/b;->b:J

    invoke-virtual {p0}, Lcom/bytedance/framwork/core/sdklib/b;->reportOneAidLog()Z

    move-result p1

    return p1

    :cond_4
    :goto_1
    return v1
.end method

.method public reportOneAidLog()Z
    .locals 10

    iget v0, p0, Lcom/bytedance/framwork/core/sdklib/b;->d:I

    invoke-direct {p0, v0}, Lcom/bytedance/framwork/core/sdklib/b;->a(I)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/framwork/core/sdklib/util/d;->isEmpty(Ljava/util/List;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v1, 0x0

    :try_start_0
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    new-instance v3, Ljava/util/LinkedList;

    invoke-direct {v3}, Ljava/util/LinkedList;-><init>()V

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const-wide/16 v4, -0x1

    :catchall_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/bytedance/framwork/core/sdklib/model/a;

    iget-wide v7, v6, Lcom/bytedance/framwork/core/sdklib/model/a;->id:J

    cmp-long v9, v7, v4

    if-lez v9, :cond_1

    move-wide v4, v7

    :cond_1
    iget-object v9, v6, Lcom/bytedance/framwork/core/sdklib/model/a;->data:Ljava/lang/String;

    invoke-interface {v3, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6, v9}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v9, "log_id"

    invoke-virtual {v6, v9, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v7, "d_s_t"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    invoke-virtual {v6, v7, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    invoke-virtual {v2, v6}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :cond_2
    :try_start_2
    invoke-direct {p0, v2, v1}, Lcom/bytedance/framwork/core/sdklib/b;->a(Lorg/json/JSONArray;Z)Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-direct {p0, v4, v5}, Lcom/bytedance/framwork/core/sdklib/b;->a(J)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    :cond_3
    return v1
.end method

.method public restoreCollectDelay()V
    .locals 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/framwork/core/sdklib/b;->i:Z

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/bytedance/framwork/core/sdklib/b;->l:J

    return-void
.end method

.method public setCollectDelay(J)V
    .locals 2

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/framwork/core/sdklib/b;->i:Z

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/framwork/core/sdklib/b;->k:J

    iput-wide p1, p0, Lcom/bytedance/framwork/core/sdklib/b;->l:J

    return-void
.end method

.method public updateConfig()V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklib/b;->f:Ljava/lang/String;

    invoke-static {v0}, Lcom/bytedance/framwork/core/sdklib/config/c;->getReportInterval(Ljava/lang/String;)I

    move-result v0

    invoke-direct {p0, v0}, Lcom/bytedance/framwork/core/sdklib/b;->b(I)V

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklib/b;->f:Ljava/lang/String;

    invoke-static {v0}, Lcom/bytedance/framwork/core/sdklib/config/c;->getReportCount(Ljava/lang/String;)I

    move-result v0

    invoke-direct {p0, v0}, Lcom/bytedance/framwork/core/sdklib/b;->c(I)V

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklib/b;->f:Ljava/lang/String;

    invoke-static {v0}, Lcom/bytedance/framwork/core/sdklib/config/c;->getReportJsonHeaderInfo(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/bytedance/framwork/core/sdklib/b;->a(Lorg/json/JSONObject;)V

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklib/b;->f:Ljava/lang/String;

    invoke-static {v0}, Lcom/bytedance/framwork/core/sdklib/net/d;->getImpl(Ljava/lang/String;)Lcom/bytedance/framwork/core/sdklib/net/b;

    move-result-object v0

    instance-of v1, v0, Lcom/bytedance/framwork/core/sdklib/net/a;

    if-eqz v1, :cond_0

    check-cast v0, Lcom/bytedance/framwork/core/sdklib/net/a;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/bytedance/framwork/core/sdklib/net/a;->setLastSuccessChannel(Ljava/lang/String;)V

    :cond_0
    return-void
.end method
