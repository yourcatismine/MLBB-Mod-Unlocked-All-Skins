.class public Lcom/bytedance/framwork/core/sdkmonitor/b;
.super Ljava/lang/Object;
.source "CacheData.java"


# instance fields
.field private final a:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lcom/bytedance/framwork/core/sdkmonitor/k;",
            ">;"
        }
    .end annotation
.end field

.field private final b:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lcom/bytedance/framwork/core/sdkmonitor/c;",
            ">;"
        }
    .end annotation
.end field

.field private final c:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lcom/bytedance/framwork/core/sdkmonitor/a;",
            ">;"
        }
    .end annotation
.end field

.field private d:I

.field private e:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/b;->a:Ljava/util/LinkedList;

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/b;->b:Ljava/util/LinkedList;

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/b;->c:Ljava/util/LinkedList;

    const/16 v0, 0xc8

    iput v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/b;->d:I

    return-void
.end method

.method static synthetic a(Lcom/bytedance/framwork/core/sdkmonitor/b;)Ljava/util/LinkedList;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/framwork/core/sdkmonitor/b;->a:Ljava/util/LinkedList;

    return-object p0
.end method

.method private a(Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;Lcom/bytedance/framwork/core/sdkmonitor/a;)V
    .locals 11

    if-eqz p2, :cond_2

    iget-object v0, p2, Lcom/bytedance/framwork/core/sdkmonitor/a;->apiType:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p2, Lcom/bytedance/framwork/core/sdkmonitor/a;->apiType:Ljava/lang/String;

    const-string v1, "api_error"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-wide v2, p2, Lcom/bytedance/framwork/core/sdkmonitor/a;->duration:J

    iget-wide v4, p2, Lcom/bytedance/framwork/core/sdkmonitor/a;->sendTime:J

    iget-object v6, p2, Lcom/bytedance/framwork/core/sdkmonitor/a;->sendUrl:Ljava/lang/String;

    iget-object v7, p2, Lcom/bytedance/framwork/core/sdkmonitor/a;->sendIp:Ljava/lang/String;

    iget-object v8, p2, Lcom/bytedance/framwork/core/sdkmonitor/a;->traceCode:Ljava/lang/String;

    iget v9, p2, Lcom/bytedance/framwork/core/sdkmonitor/a;->status:I

    iget-object v10, p2, Lcom/bytedance/framwork/core/sdkmonitor/a;->extJson:Lorg/json/JSONObject;

    move-object v1, p1

    invoke-virtual/range {v1 .. v10}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->monitorApiError(JJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILorg/json/JSONObject;)V

    goto :goto_0

    :cond_1
    iget-object v0, p2, Lcom/bytedance/framwork/core/sdkmonitor/a;->apiType:Ljava/lang/String;

    const-string v1, "api_all"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-wide v2, p2, Lcom/bytedance/framwork/core/sdkmonitor/a;->duration:J

    iget-wide v4, p2, Lcom/bytedance/framwork/core/sdkmonitor/a;->sendTime:J

    iget-object v6, p2, Lcom/bytedance/framwork/core/sdkmonitor/a;->sendUrl:Ljava/lang/String;

    iget-object v7, p2, Lcom/bytedance/framwork/core/sdkmonitor/a;->sendIp:Ljava/lang/String;

    iget-object v8, p2, Lcom/bytedance/framwork/core/sdkmonitor/a;->traceCode:Ljava/lang/String;

    iget v9, p2, Lcom/bytedance/framwork/core/sdkmonitor/a;->status:I

    iget-object v10, p2, Lcom/bytedance/framwork/core/sdkmonitor/a;->extJson:Lorg/json/JSONObject;

    move-object v1, p1

    invoke-virtual/range {v1 .. v10}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->monitorSLA(JJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILorg/json/JSONObject;)V

    :cond_2
    :goto_0
    return-void
.end method

.method private a(Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;Lcom/bytedance/framwork/core/sdkmonitor/c;)V
    .locals 4

    if-nez p2, :cond_0

    return-void

    :cond_0
    iget-object v0, p2, Lcom/bytedance/framwork/core/sdkmonitor/c;->a:Ljava/lang/String;

    iget-object v1, p2, Lcom/bytedance/framwork/core/sdkmonitor/c;->b:Lorg/json/JSONObject;

    iget-wide v2, p2, Lcom/bytedance/framwork/core/sdkmonitor/c;->c:J

    invoke-virtual {p1, v0, v1, v2, v3}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->b(Ljava/lang/String;Lorg/json/JSONObject;J)V

    return-void
.end method

.method private a(Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;Lcom/bytedance/framwork/core/sdkmonitor/k;)V
    .locals 10

    if-eqz p2, :cond_1

    iget-object v0, p2, Lcom/bytedance/framwork/core/sdkmonitor/k;->a:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v2, p2, Lcom/bytedance/framwork/core/sdkmonitor/k;->a:Ljava/lang/String;

    iget v3, p2, Lcom/bytedance/framwork/core/sdkmonitor/k;->b:I

    iget-object v4, p2, Lcom/bytedance/framwork/core/sdkmonitor/k;->c:Lorg/json/JSONObject;

    iget-object v5, p2, Lcom/bytedance/framwork/core/sdkmonitor/k;->category:Lorg/json/JSONObject;

    iget-object v6, p2, Lcom/bytedance/framwork/core/sdkmonitor/k;->metric:Lorg/json/JSONObject;

    iget-object v7, p2, Lcom/bytedance/framwork/core/sdkmonitor/k;->d:Lorg/json/JSONObject;

    iget-wide v8, p2, Lcom/bytedance/framwork/core/sdkmonitor/k;->e:J

    move-object v1, p1

    invoke-virtual/range {v1 .. v9}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->b(Ljava/lang/String;ILorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;J)V

    :cond_1
    :goto_0
    return-void
.end method

.method static synthetic a(Lcom/bytedance/framwork/core/sdkmonitor/b;Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;Lcom/bytedance/framwork/core/sdkmonitor/a;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/bytedance/framwork/core/sdkmonitor/b;->a(Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;Lcom/bytedance/framwork/core/sdkmonitor/a;)V

    return-void
.end method

.method static synthetic a(Lcom/bytedance/framwork/core/sdkmonitor/b;Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;Lcom/bytedance/framwork/core/sdkmonitor/c;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/bytedance/framwork/core/sdkmonitor/b;->a(Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;Lcom/bytedance/framwork/core/sdkmonitor/c;)V

    return-void
.end method

.method static synthetic a(Lcom/bytedance/framwork/core/sdkmonitor/b;Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;Lcom/bytedance/framwork/core/sdkmonitor/k;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/bytedance/framwork/core/sdkmonitor/b;->a(Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;Lcom/bytedance/framwork/core/sdkmonitor/k;)V

    return-void
.end method

.method static synthetic b(Lcom/bytedance/framwork/core/sdkmonitor/b;)Ljava/util/LinkedList;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/framwork/core/sdkmonitor/b;->b:Ljava/util/LinkedList;

    return-object p0
.end method

.method static synthetic c(Lcom/bytedance/framwork/core/sdkmonitor/b;)Ljava/util/LinkedList;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/framwork/core/sdkmonitor/b;->c:Ljava/util/LinkedList;

    return-object p0
.end method


# virtual methods
.method public handleCacheData(Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;)V
    .locals 2

    iget-boolean v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/b;->e:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/b;->e:Z

    invoke-static {}, Lcom/bytedance/framwork/core/sdklib/thread/a;->getInstance()Lcom/bytedance/framwork/core/sdklib/thread/a;

    move-result-object v0

    new-instance v1, Lcom/bytedance/framwork/core/sdkmonitor/b$1;

    invoke-direct {v1, p0, p1}, Lcom/bytedance/framwork/core/sdkmonitor/b$1;-><init>(Lcom/bytedance/framwork/core/sdkmonitor/b;Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/framwork/core/sdklib/thread/a;->post(Ljava/lang/Runnable;)V

    return-void
.end method

.method public insertApiData(Lcom/bytedance/framwork/core/sdkmonitor/a;)V
    .locals 3

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/b;->c:Ljava/util/LinkedList;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/bytedance/framwork/core/sdkmonitor/b;->c:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->size()I

    move-result v1

    iget v2, p0, Lcom/bytedance/framwork/core/sdkmonitor/b;->d:I

    if-le v1, v2, :cond_1

    iget-object v1, p0, Lcom/bytedance/framwork/core/sdkmonitor/b;->c:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->poll()Ljava/lang/Object;

    :cond_1
    iget-object v1, p0, Lcom/bytedance/framwork/core/sdkmonitor/b;->c:Ljava/util/LinkedList;

    invoke-virtual {v1, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public insertCommonLogData(Lcom/bytedance/framwork/core/sdkmonitor/c;)V
    .locals 3

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/b;->b:Ljava/util/LinkedList;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/bytedance/framwork/core/sdkmonitor/b;->b:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->size()I

    move-result v1

    iget v2, p0, Lcom/bytedance/framwork/core/sdkmonitor/b;->d:I

    if-le v1, v2, :cond_1

    iget-object v1, p0, Lcom/bytedance/framwork/core/sdkmonitor/b;->b:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->poll()Ljava/lang/Object;

    :cond_1
    iget-object v1, p0, Lcom/bytedance/framwork/core/sdkmonitor/b;->b:Ljava/util/LinkedList;

    invoke-virtual {v1, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public insertServiceMonitorData(Lcom/bytedance/framwork/core/sdkmonitor/k;)V
    .locals 3

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/b;->a:Ljava/util/LinkedList;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/bytedance/framwork/core/sdkmonitor/b;->a:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->size()I

    move-result v1

    iget v2, p0, Lcom/bytedance/framwork/core/sdkmonitor/b;->d:I

    if-le v1, v2, :cond_1

    iget-object v1, p0, Lcom/bytedance/framwork/core/sdkmonitor/b;->a:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->poll()Ljava/lang/Object;

    :cond_1
    iget-object v1, p0, Lcom/bytedance/framwork/core/sdkmonitor/b;->a:Ljava/util/LinkedList;

    invoke-virtual {v1, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method
