.class public Lcom/bytedance/article/common/monitor/stack/c;
.super Ljava/lang/Object;
.source "ExceptionMonitorManager.java"

# interfaces
.implements Lcom/bytedance/apm/thread/b$b;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/article/common/monitor/stack/c$a;
    }
.end annotation


# static fields
.field private static final a:Ljava/lang/String; = "exception_filter_network"

.field private static b:Ljava/lang/String; = "https://i.isnssdk.com/monitor/collect/c/exception"

.field private static final c:J = 0x124f80L

.field private static final d:Ljava/lang/String; = "application/json; charset=utf-8"

.field private static final e:J = 0x1b7740L

.field private static final f:J = 0x100000L

.field private static final g:I = 0x2800

.field private static final h:I = 0x14

.field private static final n:Ljava/lang/Object;

.field private static volatile o:Lcom/bytedance/article/common/monitor/stack/c;

.field private static volatile q:Lcom/bytedance/article/common/monitor/stack/c$a;


# instance fields
.field private volatile i:J

.field private volatile j:I

.field private volatile k:Z

.field private volatile l:J

.field private volatile m:Lorg/json/JSONObject;

.field private final p:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lcom/bytedance/article/common/monitor/stack/h;",
            ">;"
        }
    .end annotation
.end field

.field private volatile r:Lcom/bytedance/article/common/monitor/stack/a;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/bytedance/article/common/monitor/stack/c;->n:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/article/common/monitor/stack/c;->p:Ljava/util/LinkedList;

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/bytedance/apm/thread/b;->addTimeTask(Lcom/bytedance/apm/thread/b$b;)V

    new-instance v0, Lcom/bytedance/article/common/monitor/stack/a;

    invoke-direct {v0}, Lcom/bytedance/article/common/monitor/stack/a;-><init>()V

    iput-object v0, p0, Lcom/bytedance/article/common/monitor/stack/c;->r:Lcom/bytedance/article/common/monitor/stack/a;

    return-void
.end method

.method static synthetic a(Lcom/bytedance/article/common/monitor/stack/c;I)I
    .locals 0

    iput p1, p0, Lcom/bytedance/article/common/monitor/stack/c;->j:I

    return p1
.end method

.method static synthetic a()Ljava/lang/Object;
    .locals 1

    sget-object v0, Lcom/bytedance/article/common/monitor/stack/c;->n:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic a(Lcom/bytedance/article/common/monitor/stack/c;)Ljava/util/LinkedList;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/article/common/monitor/stack/c;->p:Ljava/util/LinkedList;

    return-object p0
.end method

.method static synthetic a(Lcom/bytedance/article/common/monitor/stack/c;Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/article/common/monitor/stack/c;->m:Lorg/json/JSONObject;

    return-object p1
.end method

.method static synthetic a(Lcom/bytedance/article/common/monitor/stack/c;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/bytedance/article/common/monitor/stack/c;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private a(Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    :try_start_0
    invoke-static {}, Lcom/bytedance/apm/internal/ApmDelegate;->getInstance()Lcom/bytedance/apm/internal/ApmDelegate;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/internal/ApmDelegate;->isConfigReady()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/bytedance/apm/c;->getQueryParamsMap()Ljava/util/Map;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/bytedance/apm/util/am;->addParamsToURL(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v3

    const-wide/32 v1, 0x100000

    invoke-virtual {p2}, Ljava/lang/String;->getBytes()[B

    move-result-object v4

    sget-object v5, Lcom/bytedance/article/common/monitor/stack/f$a;->GZIP:Lcom/bytedance/article/common/monitor/stack/f$a;

    const-string v6, "application/json; charset=utf-8"

    const/4 v7, 0x1

    invoke-static/range {v1 .. v7}, Lcom/bytedance/article/common/monitor/stack/f;->excutePost(JLjava/lang/String;[BLcom/bytedance/article/common/monitor/stack/f$a;Ljava/lang/String;Z)[B
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    instance-of p2, p1, Lcom/bytedance/article/common/monitor/stack/e;

    if-eqz p2, :cond_0

    check-cast p1, Lcom/bytedance/article/common/monitor/stack/e;

    invoke-virtual {p1}, Lcom/bytedance/article/common/monitor/stack/e;->getStatusCode()I

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, -0x1

    :goto_0
    const/16 p2, 0x1f4

    if-lt p1, p2, :cond_1

    const/16 p2, 0x258

    if-gt p1, p2, :cond_1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/bytedance/article/common/monitor/stack/c;->l:J

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/bytedance/article/common/monitor/stack/c;->k:Z

    :cond_1
    :goto_1
    return-void
.end method

.method static synthetic b()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/bytedance/article/common/monitor/stack/c;->b:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic b(Lcom/bytedance/article/common/monitor/stack/c;)Lorg/json/JSONObject;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/article/common/monitor/stack/c;->m:Lorg/json/JSONObject;

    return-object p0
.end method

.method private c()V
    .locals 2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/article/common/monitor/stack/c;->i:J

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v0

    new-instance v1, Lcom/bytedance/article/common/monitor/stack/c$1;

    invoke-direct {v1, p0}, Lcom/bytedance/article/common/monitor/stack/c$1;-><init>(Lcom/bytedance/article/common/monitor/stack/c;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/thread/b;->submitTask(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static getInstance()Lcom/bytedance/article/common/monitor/stack/c;
    .locals 2

    sget-object v0, Lcom/bytedance/article/common/monitor/stack/c;->o:Lcom/bytedance/article/common/monitor/stack/c;

    if-nez v0, :cond_1

    sget-object v0, Lcom/bytedance/article/common/monitor/stack/c;->n:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/bytedance/article/common/monitor/stack/c;->o:Lcom/bytedance/article/common/monitor/stack/c;

    if-nez v1, :cond_0

    new-instance v1, Lcom/bytedance/article/common/monitor/stack/c;

    invoke-direct {v1}, Lcom/bytedance/article/common/monitor/stack/c;-><init>()V

    sput-object v1, Lcom/bytedance/article/common/monitor/stack/c;->o:Lcom/bytedance/article/common/monitor/stack/c;

    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_1
    :goto_0
    sget-object v0, Lcom/bytedance/article/common/monitor/stack/c;->o:Lcom/bytedance/article/common/monitor/stack/c;

    return-object v0
.end method

.method public static registerLogToFileModule(Lcom/bytedance/article/common/monitor/stack/c$a;)V
    .locals 1

    sget-object v0, Lcom/bytedance/article/common/monitor/stack/c;->q:Lcom/bytedance/article/common/monitor/stack/c$a;

    if-nez v0, :cond_0

    sput-object p0, Lcom/bytedance/article/common/monitor/stack/c;->q:Lcom/bytedance/article/common/monitor/stack/c$a;

    :cond_0
    return-void
.end method

.method public static setUploadUrl(Ljava/lang/String;)V
    .locals 0

    sput-object p0, Lcom/bytedance/article/common/monitor/stack/c;->b:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method a(Ljava/lang/String;)Z
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/internal/ApmDelegate;->getInstance()Lcom/bytedance/apm/internal/ApmDelegate;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/bytedance/apm/internal/ApmDelegate;->getLogTypeSwitch(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public directReport(Ljava/lang/StackTraceElement;Ljava/lang/String;Ljava/lang/String;)V
    .locals 7

    :try_start_0
    invoke-virtual {p1}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/StackTraceElement;->getLineNumber()I

    move-result p1

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "event_type"

    const-string v4, "exception"

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "timestamp"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v2, v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v3, "class_ref"

    invoke-virtual {v2, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "method"

    invoke-virtual {v2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "line_num"

    invoke-virtual {v2, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p1, "stack"

    invoke-virtual {v2, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "exception_type"

    const/4 p2, 0x1

    invoke-virtual {v2, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p1, "is_core"

    invoke-virtual {v2, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p1, "message"

    invoke-virtual {v2, p1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    new-instance p2, Lorg/json/JSONArray;

    invoke-direct {p2}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {p2, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    const-string p3, "data"

    invoke-virtual {p1, p3, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object p2, p0, Lcom/bytedance/article/common/monitor/stack/c;->m:Lorg/json/JSONObject;

    if-nez p2, :cond_0

    invoke-static {}, Lcom/bytedance/apm/c;->getHeader()Lorg/json/JSONObject;

    move-result-object p2

    iput-object p2, p0, Lcom/bytedance/article/common/monitor/stack/c;->m:Lorg/json/JSONObject;

    :cond_0
    const-string p2, "header"

    iget-object p3, p0, Lcom/bytedance/article/common/monitor/stack/c;->m:Lorg/json/JSONObject;

    invoke-virtual {p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    sget-object p2, Lcom/bytedance/article/common/monitor/stack/c;->b:Ljava/lang/String;

    invoke-static {}, Lcom/bytedance/apm/c;->getQueryParamsMap()Ljava/util/Map;

    move-result-object p3

    invoke-static {p2, p3}, Lcom/bytedance/apm/util/am;->addParamsToURL(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v2

    const-wide/32 v0, 0x100000

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object v3

    sget-object v4, Lcom/bytedance/article/common/monitor/stack/f$a;->GZIP:Lcom/bytedance/article/common/monitor/stack/f$a;

    const-string v5, "application/json; charset=utf-8"

    const/4 v6, 0x1

    invoke-static/range {v0 .. v6}, Lcom/bytedance/article/common/monitor/stack/f;->excutePost(JLjava/lang/String;[BLcom/bytedance/article/common/monitor/stack/f$a;Ljava/lang/String;Z)[B
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public directReport(Ljava/lang/Throwable;Ljava/lang/String;)V
    .locals 8

    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v0

    const/4 v1, 0x0

    aget-object v2, v0, v1

    invoke-virtual {v2}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v2

    aget-object v3, v0, v1

    invoke-virtual {v3}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v3

    aget-object v0, v0, v1

    invoke-virtual {v0}, Ljava/lang/StackTraceElement;->getLineNumber()I

    move-result v0

    invoke-static {p1}, Lcom/bytedance/article/common/monitor/stack/g;->getExceptionStack(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v4, "event_type"

    const-string v5, "exception"

    invoke-virtual {v1, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "timestamp"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-virtual {v1, v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v4, "class_ref"

    invoke-virtual {v1, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "method"

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "line_num"

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v0, "stack"

    invoke-virtual {v1, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "exception_type"

    const/4 v0, 0x1

    invoke-virtual {v1, p1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p1, "is_core"

    invoke-virtual {v1, p1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p1, "message"

    invoke-virtual {v1, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    new-instance p2, Lorg/json/JSONArray;

    invoke-direct {p2}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {p2, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    const-string v0, "data"

    invoke-virtual {p1, v0, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object p2, p0, Lcom/bytedance/article/common/monitor/stack/c;->m:Lorg/json/JSONObject;

    if-nez p2, :cond_0

    invoke-static {}, Lcom/bytedance/apm/c;->getHeader()Lorg/json/JSONObject;

    move-result-object p2

    iput-object p2, p0, Lcom/bytedance/article/common/monitor/stack/c;->m:Lorg/json/JSONObject;

    :cond_0
    const-string p2, "header"

    iget-object v0, p0, Lcom/bytedance/article/common/monitor/stack/c;->m:Lorg/json/JSONObject;

    invoke-virtual {p1, p2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    sget-object p2, Lcom/bytedance/article/common/monitor/stack/c;->b:Ljava/lang/String;

    invoke-static {}, Lcom/bytedance/apm/c;->getQueryParamsMap()Ljava/util/Map;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/bytedance/apm/util/am;->addParamsToURL(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v3

    const-wide/32 v1, 0x100000

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object v4

    sget-object v5, Lcom/bytedance/article/common/monitor/stack/f$a;->GZIP:Lcom/bytedance/article/common/monitor/stack/f$a;

    const-string v6, "application/json; charset=utf-8"

    const/4 v7, 0x1

    invoke-static/range {v1 .. v7}, Lcom/bytedance/article/common/monitor/stack/f;->excutePost(JLjava/lang/String;[BLcom/bytedance/article/common/monitor/stack/f$a;Ljava/lang/String;Z)[B
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public enqueue(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 4

    :try_start_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_a

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_1

    :cond_0
    const/4 v0, 0x0

    if-eqz p4, :cond_3

    new-instance p4, Lorg/json/JSONObject;

    invoke-direct {p4, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v1, "log_type"

    const-string v2, "log_exception"

    invoke-virtual {p4, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    if-eqz p3, :cond_2

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x2800

    if-le v1, v2, :cond_1

    const-string v1, "extraMessage"

    invoke-virtual {p3, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p4, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_0

    :cond_1
    const-string v1, "extraMessage"

    invoke-virtual {p4, v1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_2
    :goto_0
    sget-object v1, Lcom/bytedance/article/common/monitor/stack/c;->q:Lcom/bytedance/article/common/monitor/stack/c$a;

    if-eqz v1, :cond_3

    sget-object v1, Lcom/bytedance/article/common/monitor/stack/c;->q:Lcom/bytedance/article/common/monitor/stack/c$a;

    invoke-virtual {p4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-interface {v1, p4}, Lcom/bytedance/article/common/monitor/stack/c$a;->writeLogToFile(Ljava/lang/String;)V

    :cond_3
    invoke-static {}, Lcom/bytedance/apm/internal/ApmDelegate;->getInstance()Lcom/bytedance/apm/internal/ApmDelegate;

    move-result-object p4

    invoke-virtual {p4}, Lcom/bytedance/apm/internal/ApmDelegate;->isConfigReady()Z

    move-result p4

    if-nez p4, :cond_5

    iget-object p3, p0, Lcom/bytedance/article/common/monitor/stack/c;->r:Lcom/bytedance/article/common/monitor/stack/a;

    if-eqz p3, :cond_4

    iget-object p3, p0, Lcom/bytedance/article/common/monitor/stack/c;->r:Lcom/bytedance/article/common/monitor/stack/a;

    invoke-virtual {p3, p1, p2}, Lcom/bytedance/article/common/monitor/stack/a;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    return-void

    :cond_5
    invoke-virtual {p0, p1}, Lcom/bytedance/article/common/monitor/stack/c;->a(Ljava/lang/String;)Z

    move-result p4

    invoke-static {}, Lcom/bytedance/apm/internal/ApmDelegate;->getInstance()Lcom/bytedance/apm/internal/ApmDelegate;

    move-result-object v1

    invoke-virtual {v1, p3}, Lcom/bytedance/apm/internal/ApmDelegate;->getServiceNameSwitch(Ljava/lang/String;)Z

    move-result p3

    if-nez p4, :cond_6

    if-eqz p3, :cond_7

    :cond_6
    iget-boolean p3, p0, Lcom/bytedance/article/common/monitor/stack/c;->k:Z

    if-eqz p3, :cond_8

    :cond_7
    return-void

    :cond_8
    sget-object p3, Lcom/bytedance/article/common/monitor/stack/c;->n:Ljava/lang/Object;

    monitor-enter p3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    iget-object p4, p0, Lcom/bytedance/article/common/monitor/stack/c;->p:Ljava/util/LinkedList;

    invoke-virtual {p4}, Ljava/util/LinkedList;->size()I

    move-result p4

    const/16 v1, 0x14

    const/4 v2, 0x1

    if-lt p4, v1, :cond_9

    const/4 v0, 0x1

    :cond_9
    iget-object v1, p0, Lcom/bytedance/article/common/monitor/stack/c;->p:Ljava/util/LinkedList;

    new-instance v3, Lcom/bytedance/article/common/monitor/stack/h;

    invoke-direct {v3, p1, p2}, Lcom/bytedance/article/common/monitor/stack/h;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    add-int/2addr p4, v2

    iput p4, p0, Lcom/bytedance/article/common/monitor/stack/c;->j:I

    monitor-exit p3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v0, :cond_b

    :try_start_2
    invoke-direct {p0}, Lcom/bytedance/article/common/monitor/stack/c;->c()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_2

    :catchall_0
    move-exception p1

    :try_start_3
    monitor-exit p3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :cond_a
    :goto_1
    return-void

    :catchall_1
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_b
    :goto_2
    return-void
.end method

.method public getExceptionFilterSwitch()Z
    .locals 2

    invoke-static {}, Lcom/bytedance/apm/internal/ApmDelegate;->getInstance()Lcom/bytedance/apm/internal/ApmDelegate;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/internal/ApmDelegate;->isConfigReady()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/bytedance/apm/internal/ApmDelegate;->getInstance()Lcom/bytedance/apm/internal/ApmDelegate;

    move-result-object v0

    const-string v1, "exception_filter_network"

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/internal/ApmDelegate;->getLogTypeSwitch(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public onTimeEvent(J)V
    .locals 5

    :try_start_0
    iget-object p1, p0, Lcom/bytedance/article/common/monitor/stack/c;->r:Lcom/bytedance/article/common/monitor/stack/a;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/bytedance/article/common/monitor/stack/c;->r:Lcom/bytedance/article/common/monitor/stack/a;

    invoke-virtual {p1}, Lcom/bytedance/article/common/monitor/stack/a;->a()V

    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iget-wide v0, p0, Lcom/bytedance/article/common/monitor/stack/c;->i:J

    sub-long v0, p1, v0

    const-wide/32 v2, 0x124f80

    cmp-long v4, v0, v2

    if-lez v4, :cond_1

    iget v0, p0, Lcom/bytedance/article/common/monitor/stack/c;->j:I

    if-gtz v0, :cond_2

    :cond_1
    iget v0, p0, Lcom/bytedance/article/common/monitor/stack/c;->j:I

    const/16 v1, 0x14

    if-le v0, v1, :cond_3

    :cond_2
    invoke-direct {p0}, Lcom/bytedance/article/common/monitor/stack/c;->c()V

    :cond_3
    iget-boolean v0, p0, Lcom/bytedance/article/common/monitor/stack/c;->k:Z

    if-eqz v0, :cond_4

    iget-wide v0, p0, Lcom/bytedance/article/common/monitor/stack/c;->l:J

    sub-long/2addr p1, v0

    const-wide/32 v0, 0x1b7740

    cmp-long v2, p1, v0

    if-lez v2, :cond_4

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/bytedance/article/common/monitor/stack/c;->k:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_4
    :goto_0
    return-void
.end method
