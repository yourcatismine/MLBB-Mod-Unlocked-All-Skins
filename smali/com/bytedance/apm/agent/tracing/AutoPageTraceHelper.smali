.class public Lcom/bytedance/apm/agent/tracing/AutoPageTraceHelper;
.super Ljava/lang/Object;
.source "AutoPageTraceHelper.java"


# static fields
.field private static a:Z

.field private static final b:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final c:Ljava/util/concurrent/ConcurrentLinkedQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentLinkedQueue<",
            "Lcom/bytedance/apm/agent/tracing/c;",
            ">;"
        }
    .end annotation
.end field

.field private static d:J


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Ljava/util/HashSet;

    const/16 v1, 0x20

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(I)V

    sput-object v0, Lcom/bytedance/apm/agent/tracing/AutoPageTraceHelper;->b:Ljava/util/HashSet;

    new-instance v0, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    sput-object v0, Lcom/bytedance/apm/agent/tracing/AutoPageTraceHelper;->c:Ljava/util/concurrent/ConcurrentLinkedQueue;

    const-wide/16 v0, 0x4e20

    sput-wide v0, Lcom/bytedance/apm/agent/tracing/AutoPageTraceHelper;->d:J

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a()V
    .locals 0

    invoke-static {}, Lcom/bytedance/apm/agent/tracing/AutoPageTraceHelper;->b()V

    return-void
.end method

.method private static b()V
    .locals 14

    const-string v0, "end"

    const-string v1, "start"

    const-string v2, "name"

    :try_start_0
    sget-object v3, Lcom/bytedance/apm/agent/tracing/AutoPageTraceHelper;->c:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v3}, Ljava/util/concurrent/ConcurrentLinkedQueue;->size()I

    move-result v3

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_8

    sget-object v5, Lcom/bytedance/apm/agent/tracing/AutoPageTraceHelper;->c:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v5}, Ljava/util/concurrent/ConcurrentLinkedQueue;->peek()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/bytedance/apm/agent/tracing/c;

    if-eqz v6, :cond_8

    iget-wide v7, v6, Lcom/bytedance/apm/agent/tracing/c;->onWindowFocusTs:J

    const-wide/16 v9, 0x0

    cmp-long v11, v7, v9

    if-nez v11, :cond_0

    iget-wide v6, v6, Lcom/bytedance/apm/agent/tracing/c;->onViewShowTs:J

    cmp-long v8, v6, v9

    if-nez v8, :cond_0

    goto/16 :goto_3

    :cond_0
    invoke-virtual {v5}, Ljava/util/concurrent/ConcurrentLinkedQueue;->poll()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/bytedance/apm/agent/tracing/c;

    invoke-virtual {v5}, Lcom/bytedance/apm/agent/tracing/c;->isCreateAndResumeValid()Z

    move-result v6

    if-nez v6, :cond_1

    goto/16 :goto_3

    :cond_1
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    const-string v7, "onCreate"

    invoke-virtual {v6, v2, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-wide v7, v5, Lcom/bytedance/apm/agent/tracing/c;->onCreateStartTs:J

    invoke-virtual {v6, v1, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    iget-wide v7, v5, Lcom/bytedance/apm/agent/tracing/c;->onCreateEndTs:J

    invoke-virtual {v6, v0, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    const-string v8, "onResume"

    invoke-virtual {v7, v2, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-wide v11, v5, Lcom/bytedance/apm/agent/tracing/c;->onResumeStartTs:J

    invoke-virtual {v7, v1, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    iget-wide v11, v5, Lcom/bytedance/apm/agent/tracing/c;->onResumeEndTs:J

    invoke-virtual {v7, v0, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8}, Lorg/json/JSONObject;-><init>()V

    const-string v11, "onWindowFocusChanged"

    invoke-virtual {v8, v2, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-wide v11, v5, Lcom/bytedance/apm/agent/tracing/c;->onWindowFocusTs:J

    invoke-virtual {v8, v1, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    new-instance v11, Lorg/json/JSONArray;

    invoke-direct {v11}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v11, v6}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    invoke-virtual {v11, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    invoke-virtual {v11, v8}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    iget-wide v6, v5, Lcom/bytedance/apm/agent/tracing/c;->onViewShowTs:J

    cmp-long v8, v6, v9

    if-lez v8, :cond_2

    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    const-string/jumbo v7, "viewShow"

    invoke-virtual {v6, v2, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-wide v7, v5, Lcom/bytedance/apm/agent/tracing/c;->onViewShowTs:J

    invoke-virtual {v6, v1, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    invoke-virtual {v11, v6}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    :cond_2
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    const-string v7, "page_load_stats"

    invoke-virtual {v6, v2, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v7, "page_type"

    const-string v8, "activity"

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-wide v7, v5, Lcom/bytedance/apm/agent/tracing/c;->onCreateStartTs:J

    invoke-virtual {v6, v1, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    iget-wide v7, v5, Lcom/bytedance/apm/agent/tracing/c;->onViewShowTs:J

    cmp-long v12, v7, v9

    if-lez v12, :cond_3

    iget-wide v7, v5, Lcom/bytedance/apm/agent/tracing/c;->onViewShowTs:J

    invoke-virtual {v6, v0, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    iget-wide v7, v5, Lcom/bytedance/apm/agent/tracing/c;->onViewShowTs:J

    iget-wide v12, v5, Lcom/bytedance/apm/agent/tracing/c;->onCreateStartTs:J

    sub-long/2addr v7, v12

    cmp-long v12, v7, v9

    if-ltz v12, :cond_7

    iget-wide v7, v5, Lcom/bytedance/apm/agent/tracing/c;->onViewShowTs:J

    iget-wide v9, v5, Lcom/bytedance/apm/agent/tracing/c;->onCreateStartTs:J

    sub-long/2addr v7, v9

    sget-wide v9, Lcom/bytedance/apm/agent/tracing/AutoPageTraceHelper;->d:J

    cmp-long v12, v7, v9

    if-lez v12, :cond_4

    goto :goto_2

    :cond_3
    iget-wide v7, v5, Lcom/bytedance/apm/agent/tracing/c;->onWindowFocusTs:J

    invoke-virtual {v6, v0, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    iget-wide v7, v5, Lcom/bytedance/apm/agent/tracing/c;->onWindowFocusTs:J

    iget-wide v12, v5, Lcom/bytedance/apm/agent/tracing/c;->onCreateStartTs:J

    sub-long/2addr v7, v12

    cmp-long v12, v7, v9

    if-ltz v12, :cond_7

    iget-wide v7, v5, Lcom/bytedance/apm/agent/tracing/c;->onWindowFocusTs:J

    iget-wide v9, v5, Lcom/bytedance/apm/agent/tracing/c;->onCreateStartTs:J

    sub-long/2addr v7, v9

    sget-wide v9, Lcom/bytedance/apm/agent/tracing/AutoPageTraceHelper;->d:J

    cmp-long v12, v7, v9

    if-lez v12, :cond_4

    goto :goto_2

    :cond_4
    const-string v7, "spans"

    invoke-virtual {v6, v7, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    sget-object v7, Lcom/bytedance/apm/agent/tracing/AutoPageTraceHelper;->b:Ljava/util/HashSet;

    iget-object v8, v5, Lcom/bytedance/apm/agent/tracing/c;->pageName:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v8

    const/4 v9, 0x1

    if-eqz v8, :cond_5

    const/4 v8, 0x2

    goto :goto_1

    :cond_5
    const/4 v8, 0x1

    :goto_1
    iget-object v10, v5, Lcom/bytedance/apm/agent/tracing/c;->pageName:Ljava/lang/String;

    invoke-virtual {v7, v10}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    const-string v7, "launch_mode"

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v7, "collect_from"

    invoke-virtual {v6, v7, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v7, "page_name"

    iget-object v5, v5, Lcom/bytedance/apm/agent/tracing/c;->pageName:Ljava/lang/String;

    invoke-virtual {v6, v7, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    const-string v7, "trace"

    invoke-virtual {v5, v7, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-static {}, Lcom/bytedance/apm/logging/a;->isFeedbackALogEnabled()Z

    move-result v7

    if-eqz v7, :cond_6

    const-string v7, "PageLoadTrace"

    invoke-virtual {v6}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v7, v6}, Lcom/bytedance/apm/logging/a;->feedbackI(Ljava/lang/String;Ljava/lang/String;)V

    :cond_6
    const-string v6, "page_load_trace"

    const/4 v7, 0x0

    invoke-static {v6, v7, v7, v5}, Lcom/bytedance/apm/agent/monitor/a;->monitorPerformance(Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_7
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_0

    :catch_0
    move-exception v0

    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_8
    :goto_3
    return-void
.end method

.method public static onTrace(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 4

    const-string v0, "onCreate"

    invoke-static {v0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4

    if-eqz p2, :cond_2

    sget-boolean p1, Lcom/bytedance/apm/agent/tracing/AutoPageTraceHelper;->a:Z

    if-nez p1, :cond_0

    invoke-static {p0}, Lcom/bytedance/apm/agent/tracing/a;->launcherActivityOnCreateStart(Ljava/lang/String;)V

    :cond_0
    sget-object p1, Lcom/bytedance/apm/agent/tracing/AutoPageTraceHelper;->c:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->size()I

    move-result p2

    const/16 v0, 0x32

    if-le p2, v0, :cond_1

    invoke-virtual {p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->poll()Ljava/lang/Object;

    :cond_1
    new-instance p2, Lcom/bytedance/apm/agent/tracing/c;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-direct {p2, p0, v0, v1}, Lcom/bytedance/apm/agent/tracing/c;-><init>(Ljava/lang/String;J)V

    invoke-virtual {p1, p2}, Ljava/util/concurrent/ConcurrentLinkedQueue;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :cond_2
    sget-boolean p0, Lcom/bytedance/apm/agent/tracing/AutoPageTraceHelper;->a:Z

    if-nez p0, :cond_3

    invoke-static {}, Lcom/bytedance/apm/agent/tracing/a;->launcherActivityOnCreateEnd()V

    :cond_3
    sget-object p0, Lcom/bytedance/apm/agent/tracing/AutoPageTraceHelper;->c:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {p0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->peek()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/bytedance/apm/agent/tracing/c;

    if-eqz p0, :cond_c

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/bytedance/apm/agent/tracing/c;->onCreateEndTs:J

    goto/16 :goto_0

    :cond_4
    const-string v0, "onResume"

    invoke-static {v0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_8

    if-eqz p2, :cond_6

    sget-boolean p1, Lcom/bytedance/apm/agent/tracing/AutoPageTraceHelper;->a:Z

    if-nez p1, :cond_5

    invoke-static {p0}, Lcom/bytedance/apm/agent/tracing/a;->launcherActivityOnResumeStart(Ljava/lang/String;)V

    :cond_5
    sget-object p0, Lcom/bytedance/apm/agent/tracing/AutoPageTraceHelper;->c:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {p0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->peek()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/bytedance/apm/agent/tracing/c;

    if-eqz p0, :cond_c

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/bytedance/apm/agent/tracing/c;->onResumeStartTs:J

    goto/16 :goto_0

    :cond_6
    sget-boolean p0, Lcom/bytedance/apm/agent/tracing/AutoPageTraceHelper;->a:Z

    if-nez p0, :cond_7

    invoke-static {}, Lcom/bytedance/apm/agent/tracing/a;->launcherActivityOnResumeEnd()V

    :cond_7
    sget-object p0, Lcom/bytedance/apm/agent/tracing/AutoPageTraceHelper;->c:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {p0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->peek()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/bytedance/apm/agent/tracing/c;

    if-eqz p0, :cond_c

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/bytedance/apm/agent/tracing/c;->onResumeEndTs:J

    goto :goto_0

    :cond_8
    const-string v0, "onWindowFocusChanged"

    invoke-static {v0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_a

    if-eqz p2, :cond_c

    sget-boolean p1, Lcom/bytedance/apm/agent/tracing/AutoPageTraceHelper;->a:Z

    if-nez p1, :cond_9

    invoke-static {p0}, Lcom/bytedance/apm/agent/tracing/a;->launcherActivityOnWindowFocusChangedStart(Ljava/lang/String;)V

    const/4 p1, 0x1

    sput-boolean p1, Lcom/bytedance/apm/agent/tracing/AutoPageTraceHelper;->a:Z

    :cond_9
    sget-object p1, Lcom/bytedance/apm/agent/tracing/AutoPageTraceHelper;->c:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->peek()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/bytedance/apm/agent/tracing/c;

    if-eqz p1, :cond_c

    iget-wide v0, p1, Lcom/bytedance/apm/agent/tracing/c;->onWindowFocusTs:J

    const-wide/16 v2, 0x0

    cmp-long p2, v0, v2

    if-nez p2, :cond_c

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p1, Lcom/bytedance/apm/agent/tracing/c;->onWindowFocusTs:J

    invoke-static {p0}, Lcom/bytedance/apm/trace/mapping/a;->queryViewId(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p0

    if-nez p0, :cond_c

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object p0

    new-instance p1, Lcom/bytedance/apm/agent/tracing/AutoPageTraceHelper$1;

    invoke-direct {p1}, Lcom/bytedance/apm/agent/tracing/AutoPageTraceHelper$1;-><init>()V

    invoke-virtual {p0, p1}, Lcom/bytedance/apm/thread/b;->post(Ljava/lang/Runnable;)V

    goto :goto_0

    :cond_a
    const-string v0, "onStart"

    invoke-static {v0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_c

    if-eqz p2, :cond_b

    sget-boolean p1, Lcom/bytedance/apm/agent/tracing/AutoPageTraceHelper;->a:Z

    if-nez p1, :cond_c

    invoke-static {p0}, Lcom/bytedance/apm/agent/tracing/a;->launcherActivityOnStartStart(Ljava/lang/String;)V

    goto :goto_0

    :cond_b
    sget-boolean p1, Lcom/bytedance/apm/agent/tracing/AutoPageTraceHelper;->a:Z

    if-nez p1, :cond_c

    invoke-static {p0}, Lcom/bytedance/apm/agent/tracing/a;->launcherActivityOnStartEnd(Ljava/lang/String;)V

    :cond_c
    :goto_0
    return-void
.end method

.method public static reportViewIdStats(JLjava/lang/String;)V
    .locals 2

    sget-object v0, Lcom/bytedance/apm/agent/tracing/AutoPageTraceHelper;->c:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/apm/agent/tracing/c;

    if-eqz v0, :cond_1

    iget-object v1, v0, Lcom/bytedance/apm/agent/tracing/c;->pageName:Ljava/lang/String;

    invoke-static {p2, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    iput-wide p0, v0, Lcom/bytedance/apm/agent/tracing/c;->onViewShowTs:J

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object p0

    new-instance p1, Lcom/bytedance/apm/agent/tracing/AutoPageTraceHelper$2;

    invoke-direct {p1}, Lcom/bytedance/apm/agent/tracing/AutoPageTraceHelper$2;-><init>()V

    invoke-virtual {p0, p1}, Lcom/bytedance/apm/thread/b;->post(Ljava/lang/Runnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static setMaxValidTimeMs(J)V
    .locals 0

    sput-wide p0, Lcom/bytedance/apm/agent/tracing/AutoPageTraceHelper;->d:J

    return-void
.end method
