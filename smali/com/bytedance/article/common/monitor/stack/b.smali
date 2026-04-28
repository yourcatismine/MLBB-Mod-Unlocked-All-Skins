.class public Lcom/bytedance/article/common/monitor/stack/b;
.super Ljava/lang/Object;
.source "ExceptionMonitor.java"


# annotations
.annotation runtime Ljava/lang/Deprecated;
.end annotation


# static fields
.field private static a:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a()V
    .locals 4

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x3

    invoke-static {v3, v0, v1, v2, v1}, Lcom/bytedance/article/common/monitor/stack/b;->a(I[Ljava/lang/StackTraceElement;Ljava/lang/String;ZLjava/util/Map;)V

    return-void
.end method

.method private static a(ILjava/lang/Throwable;Ljava/lang/String;Z)V
    .locals 8

    invoke-static {p1}, Lcom/bytedance/article/common/monitor/stack/b;->b(Ljava/lang/Throwable;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    add-int/lit8 v1, p0, 0x2

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v2

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v3, p1

    move-object v4, p2

    move v5, p3

    invoke-static/range {v1 .. v7}, Lcom/bytedance/article/common/monitor/stack/b;->a(I[Ljava/lang/StackTraceElement;Ljava/lang/Throwable;Ljava/lang/String;ZZLjava/util/Map;)V

    return-void
.end method

.method private static a(I[Ljava/lang/StackTraceElement;Ljava/lang/String;ZLjava/util/Map;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I[",
            "Ljava/lang/StackTraceElement;",
            "Ljava/lang/String;",
            "Z",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_4

    :try_start_0
    array-length v0, p1

    add-int/lit8 v1, p0, 0x1

    if-gt v0, v1, :cond_0

    goto/16 :goto_1

    :cond_0
    aget-object p0, p1, p0

    if-nez p0, :cond_1

    return-void

    :cond_1
    invoke-virtual {p0}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Ljava/lang/StackTraceElement;->getLineNumber()I

    move-result p0

    invoke-static {p1}, Lcom/bytedance/apm/util/ag;->getStackTraces([Ljava/lang/StackTraceElement;)Ljava/lang/String;

    move-result-object p1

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

    invoke-virtual {v2, v0, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p0, "stack"

    invoke-virtual {v2, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p0, "exception_type"

    const/4 p1, 0x1

    invoke-virtual {v2, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p0, "is_core"

    invoke-virtual {v2, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_3

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string p1, "message"

    const/16 v0, 0x400

    if-le p0, v0, :cond_2

    const/4 p0, 0x0

    :try_start_1
    invoke-virtual {p2, p0, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_0

    :cond_2
    invoke-virtual {v2, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_3
    :goto_0
    invoke-static {p4, v2}, Lcom/bytedance/article/common/monitor/stack/b;->a(Ljava/util/Map;Lorg/json/JSONObject;)V

    invoke-static {}, Lcom/bytedance/article/common/monitor/stack/c;->getInstance()Lcom/bytedance/article/common/monitor/stack/c;

    move-result-object p0

    const-string p1, "core_exception_monitor"

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p0, p1, p4, p2, p3}, Lcom/bytedance/article/common/monitor/stack/c;->enqueue(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_4
    :goto_1
    return-void
.end method

.method private static a(I[Ljava/lang/StackTraceElement;Ljava/lang/Throwable;Ljava/lang/String;ZZLjava/util/Map;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I[",
            "Ljava/lang/StackTraceElement;",
            "Ljava/lang/Throwable;",
            "Ljava/lang/String;",
            "ZZ",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    if-nez p2, :cond_0

    return-void

    :cond_0
    :try_start_0
    aget-object p0, p1, p0

    invoke-virtual {p0}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/StackTraceElement;->getLineNumber()I

    move-result p0

    invoke-static {p2}, Lcom/bytedance/apm/util/ag;->getThrowableStack(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p2

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "event_type"

    const-string v3, "exception"

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "timestamp"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v2, "class_ref"

    invoke-virtual {v1, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "method"

    invoke-virtual {v1, p1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "line_num"

    invoke-virtual {v1, p1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p0, "stack"

    invoke-virtual {v1, p0, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p0, "exception_type"

    const/4 p1, 0x0

    invoke-virtual {v1, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string p0, "is_core"

    if-eqz p5, :cond_1

    const/4 p2, 0x1

    :try_start_1
    invoke-virtual {v1, p0, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    goto :goto_0

    :cond_1
    invoke-virtual {v1, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    :goto_0
    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_3

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-string p2, "message"

    const/16 p5, 0x400

    if-le p0, p5, :cond_2

    :try_start_2
    invoke-virtual {p3, p1, p5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p2, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_1

    :cond_2
    invoke-virtual {v1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_3
    :goto_1
    invoke-static {p6, v1}, Lcom/bytedance/article/common/monitor/stack/b;->a(Ljava/util/Map;Lorg/json/JSONObject;)V

    invoke-static {}, Lcom/bytedance/article/common/monitor/stack/c;->getInstance()Lcom/bytedance/article/common/monitor/stack/c;

    move-result-object p0

    const-string p1, "core_exception_monitor"

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/bytedance/article/common/monitor/stack/c;->enqueue(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_2
    return-void
.end method

.method private static a(Ljava/lang/String;)V
    .locals 4

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x3

    invoke-static {v3, v0, p0, v1, v2}, Lcom/bytedance/article/common/monitor/stack/b;->a(I[Ljava/lang/StackTraceElement;Ljava/lang/String;ZLjava/util/Map;)V

    return-void
.end method

.method private static a(Ljava/lang/String;Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-static {p0, p1}, Lcom/bytedance/article/common/monitor/stack/b;->b(Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method private static a(Ljava/lang/Throwable;)V
    .locals 8

    invoke-static {p0}, Lcom/bytedance/article/common/monitor/stack/b;->b(Ljava/lang/Throwable;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x3

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v2

    const/4 v4, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x1

    const/4 v7, 0x0

    move-object v3, p0

    invoke-static/range {v1 .. v7}, Lcom/bytedance/article/common/monitor/stack/b;->a(I[Ljava/lang/StackTraceElement;Ljava/lang/Throwable;Ljava/lang/String;ZZLjava/util/Map;)V

    return-void
.end method

.method private static a(Ljava/lang/Throwable;Ljava/lang/String;)V
    .locals 8

    invoke-static {p0}, Lcom/bytedance/article/common/monitor/stack/b;->b(Ljava/lang/Throwable;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x3

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v2

    const/4 v5, 0x1

    const/4 v6, 0x1

    const/4 v7, 0x0

    move-object v3, p0

    move-object v4, p1

    invoke-static/range {v1 .. v7}, Lcom/bytedance/article/common/monitor/stack/b;->a(I[Ljava/lang/StackTraceElement;Ljava/lang/Throwable;Ljava/lang/String;ZZLjava/util/Map;)V

    return-void
.end method

.method private static a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/util/Map;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Throwable;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-static {p0}, Lcom/bytedance/article/common/monitor/stack/b;->b(Ljava/lang/Throwable;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x3

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v2

    const/4 v5, 0x1

    const/4 v6, 0x0

    move-object v3, p0

    move-object v4, p1

    move-object v7, p2

    invoke-static/range {v1 .. v7}, Lcom/bytedance/article/common/monitor/stack/b;->a(I[Ljava/lang/StackTraceElement;Ljava/lang/Throwable;Ljava/lang/String;ZZLjava/util/Map;)V

    return-void
.end method

.method private static a(Ljava/util/Map;Lorg/json/JSONObject;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lorg/json/JSONObject;",
            ")V"
        }
    .end annotation

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    if-eqz p0, :cond_1

    invoke-interface {p0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {p0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_0

    :cond_0
    const-string p0, "custom"

    invoke-virtual {p1, p0, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    return-void
.end method

.method private static a(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    if-nez p0, :cond_1

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v1

    const/4 v2, 0x3

    const/4 v3, 0x0

    invoke-static {v2, v1, v3, v0, v3}, Lcom/bytedance/article/common/monitor/stack/b;->a(I[Ljava/lang/StackTraceElement;Ljava/lang/String;ZLjava/util/Map;)V

    :cond_1
    return p0
.end method

.method private static a(Ljava/lang/Object;Ljava/lang/String;)Z
    .locals 4

    const/4 v0, 0x1

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    if-nez p0, :cond_1

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x3

    invoke-static {v3, v1, p1, v0, v2}, Lcom/bytedance/article/common/monitor/stack/b;->a(I[Ljava/lang/StackTraceElement;Ljava/lang/String;ZLjava/util/Map;)V

    :cond_1
    return p0
.end method

.method private static a(Ljava/util/Collection;)Z
    .locals 4

    const/4 v0, 0x1

    if-eqz p0, :cond_0

    invoke-interface {p0}, Ljava/util/Collection;->size()I

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    if-nez p0, :cond_1

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v1

    const/4 v2, 0x3

    const/4 v3, 0x0

    invoke-static {v2, v1, v3, v0, v3}, Lcom/bytedance/article/common/monitor/stack/b;->a(I[Ljava/lang/StackTraceElement;Ljava/lang/String;ZLjava/util/Map;)V

    :cond_1
    return p0
.end method

.method private static a(Z)Z
    .locals 4

    if-nez p0, :cond_0

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x3

    const/4 v3, 0x0

    invoke-static {v2, v0, v3, v1, v3}, Lcom/bytedance/article/common/monitor/stack/b;->a(I[Ljava/lang/StackTraceElement;Ljava/lang/String;ZLjava/util/Map;)V

    :cond_0
    return p0
.end method

.method private static a(ZLjava/lang/String;)Z
    .locals 4

    if-nez p0, :cond_0

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x3

    invoke-static {v3, v0, p1, v1, v2}, Lcom/bytedance/article/common/monitor/stack/b;->a(I[Ljava/lang/StackTraceElement;Ljava/lang/String;ZLjava/util/Map;)V

    :cond_0
    return p0
.end method

.method private static a(ZLjava/lang/String;Ljava/util/Map;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    if-nez p0, :cond_0

    invoke-static {p1, p2}, Lcom/bytedance/article/common/monitor/stack/b;->b(Ljava/lang/String;Ljava/util/Map;)V

    :cond_0
    return p0
.end method

.method private static b(Ljava/lang/String;Ljava/util/Map;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v0

    const/4 v1, 0x3

    const/4 v2, 0x0

    invoke-static {v1, v0, p0, v2, p1}, Lcom/bytedance/article/common/monitor/stack/b;->a(I[Ljava/lang/StackTraceElement;Ljava/lang/String;ZLjava/util/Map;)V

    return-void
.end method

.method private static b(Ljava/lang/Throwable;)Z
    .locals 2

    invoke-static {}, Lcom/bytedance/article/common/monitor/stack/c;->getInstance()Lcom/bytedance/article/common/monitor/stack/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/article/common/monitor/stack/c;->getExceptionFilterSwitch()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    invoke-static {p0}, Lcom/bytedance/article/common/monitor/stack/d;->filterException(Ljava/lang/Throwable;)Z

    move-result p0

    xor-int/2addr p0, v1

    return p0

    :cond_0
    return v1
.end method

.method private static b(Z)Z
    .locals 4

    if-eqz p0, :cond_0

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x3

    const/4 v3, 0x0

    invoke-static {v2, v0, v3, v1, v3}, Lcom/bytedance/article/common/monitor/stack/b;->a(I[Ljava/lang/StackTraceElement;Ljava/lang/String;ZLjava/util/Map;)V

    :cond_0
    return p0
.end method

.method private static b(ZLjava/lang/String;)Z
    .locals 4

    if-eqz p0, :cond_0

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x3

    invoke-static {v3, v0, p1, v1, v2}, Lcom/bytedance/article/common/monitor/stack/b;->a(I[Ljava/lang/StackTraceElement;Ljava/lang/String;ZLjava/util/Map;)V

    :cond_0
    return p0
.end method

.method private static b(ZLjava/lang/String;Ljava/util/Map;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    if-eqz p0, :cond_0

    invoke-static {p1, p2}, Lcom/bytedance/article/common/monitor/stack/b;->b(Ljava/lang/String;Ljava/util/Map;)V

    :cond_0
    return p0
.end method

.method public static ensureFalse(Z)Z
    .locals 1

    invoke-static {}, Lcom/bytedance/services/apm/api/b;->getEnsureImpl()Lcom/bytedance/services/apm/api/IEnsure;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lcom/bytedance/services/apm/api/b;->ensureFalse(Z)Z

    move-result p0

    return p0

    :cond_0
    invoke-static {p0}, Lcom/bytedance/article/common/monitor/stack/b;->b(Z)Z

    move-result p0

    return p0
.end method

.method public static ensureFalse(ZLjava/lang/String;)Z
    .locals 1

    invoke-static {}, Lcom/bytedance/services/apm/api/b;->getEnsureImpl()Lcom/bytedance/services/apm/api/IEnsure;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {p0, p1}, Lcom/bytedance/services/apm/api/b;->ensureFalse(ZLjava/lang/String;)Z

    move-result p0

    return p0

    :cond_0
    invoke-static {p0, p1}, Lcom/bytedance/article/common/monitor/stack/b;->b(ZLjava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static ensureFalse(ZLjava/lang/String;Ljava/util/Map;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    invoke-static {}, Lcom/bytedance/services/apm/api/b;->getEnsureImpl()Lcom/bytedance/services/apm/api/IEnsure;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {p0, p1, p2}, Lcom/bytedance/services/apm/api/b;->ensureFalse(ZLjava/lang/String;Ljava/util/Map;)Z

    move-result p0

    return p0

    :cond_0
    invoke-static {p0, p1, p2}, Lcom/bytedance/article/common/monitor/stack/b;->b(ZLjava/lang/String;Ljava/util/Map;)Z

    move-result p0

    return p0
.end method

.method public static ensureNotEmpty(Ljava/util/Collection;)Z
    .locals 1

    invoke-static {}, Lcom/bytedance/services/apm/api/b;->getEnsureImpl()Lcom/bytedance/services/apm/api/IEnsure;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lcom/bytedance/services/apm/api/b;->ensureNotEmpty(Ljava/util/Collection;)Z

    move-result p0

    return p0

    :cond_0
    invoke-static {p0}, Lcom/bytedance/article/common/monitor/stack/b;->a(Ljava/util/Collection;)Z

    move-result p0

    return p0
.end method

.method public static ensureNotNull(Ljava/lang/Object;)Z
    .locals 1

    invoke-static {}, Lcom/bytedance/services/apm/api/b;->getEnsureImpl()Lcom/bytedance/services/apm/api/IEnsure;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lcom/bytedance/services/apm/api/b;->ensureNotNull(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_0
    invoke-static {p0}, Lcom/bytedance/article/common/monitor/stack/b;->a(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static ensureNotNull(Ljava/lang/Object;Ljava/lang/String;)Z
    .locals 1

    invoke-static {}, Lcom/bytedance/services/apm/api/b;->getEnsureImpl()Lcom/bytedance/services/apm/api/IEnsure;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {p0, p1}, Lcom/bytedance/services/apm/api/b;->ensureNotNull(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_0
    invoke-static {p0, p1}, Lcom/bytedance/article/common/monitor/stack/b;->a(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static ensureNotReachHere()V
    .locals 1

    invoke-static {}, Lcom/bytedance/services/apm/api/b;->getEnsureImpl()Lcom/bytedance/services/apm/api/IEnsure;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/bytedance/services/apm/api/b;->ensureNotReachHere()V

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/bytedance/article/common/monitor/stack/b;->a()V

    :goto_0
    return-void
.end method

.method public static ensureNotReachHere(Ljava/lang/String;)V
    .locals 1

    invoke-static {}, Lcom/bytedance/services/apm/api/b;->getEnsureImpl()Lcom/bytedance/services/apm/api/IEnsure;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lcom/bytedance/services/apm/api/b;->ensureNotReachHere(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    invoke-static {p0}, Lcom/bytedance/article/common/monitor/stack/b;->a(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public static ensureNotReachHere(Ljava/lang/String;Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-static {}, Lcom/bytedance/services/apm/api/b;->getEnsureImpl()Lcom/bytedance/services/apm/api/IEnsure;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {p0, p1}, Lcom/bytedance/services/apm/api/b;->ensureNotReachHere(Ljava/lang/String;Ljava/util/Map;)V

    goto :goto_0

    :cond_0
    invoke-static {p0, p1}, Lcom/bytedance/article/common/monitor/stack/b;->a(Ljava/lang/String;Ljava/util/Map;)V

    :goto_0
    return-void
.end method

.method public static ensureNotReachHere(Ljava/lang/Throwable;)V
    .locals 1

    invoke-static {}, Lcom/bytedance/services/apm/api/b;->getEnsureImpl()Lcom/bytedance/services/apm/api/IEnsure;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lcom/bytedance/services/apm/api/b;->ensureNotReachHere(Ljava/lang/Throwable;)V

    goto :goto_0

    :cond_0
    invoke-static {p0}, Lcom/bytedance/article/common/monitor/stack/b;->a(Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method public static ensureNotReachHere(Ljava/lang/Throwable;Ljava/lang/String;)V
    .locals 1

    invoke-static {}, Lcom/bytedance/services/apm/api/b;->getEnsureImpl()Lcom/bytedance/services/apm/api/IEnsure;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {p0, p1}, Lcom/bytedance/services/apm/api/b;->ensureNotReachHere(Ljava/lang/Throwable;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    invoke-static {p0, p1}, Lcom/bytedance/article/common/monitor/stack/b;->a(Ljava/lang/Throwable;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public static ensureNotReachHere(Ljava/lang/Throwable;Ljava/lang/String;Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Throwable;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-static {}, Lcom/bytedance/services/apm/api/b;->getEnsureImpl()Lcom/bytedance/services/apm/api/IEnsure;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {p0, p1, p2}, Lcom/bytedance/services/apm/api/b;->ensureNotReachHere(Ljava/lang/Throwable;Ljava/lang/String;Ljava/util/Map;)V

    goto :goto_0

    :cond_0
    invoke-static {p0, p1, p2}, Lcom/bytedance/article/common/monitor/stack/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/util/Map;)V

    :goto_0
    return-void
.end method

.method public static ensureTrue(Z)Z
    .locals 1

    invoke-static {}, Lcom/bytedance/services/apm/api/b;->getEnsureImpl()Lcom/bytedance/services/apm/api/IEnsure;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lcom/bytedance/services/apm/api/b;->ensureTrue(Z)Z

    move-result p0

    return p0

    :cond_0
    invoke-static {p0}, Lcom/bytedance/article/common/monitor/stack/b;->a(Z)Z

    move-result p0

    return p0
.end method

.method public static ensureTrue(ZLjava/lang/String;)Z
    .locals 1

    invoke-static {}, Lcom/bytedance/services/apm/api/b;->getEnsureImpl()Lcom/bytedance/services/apm/api/IEnsure;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {p0, p1}, Lcom/bytedance/services/apm/api/b;->ensureTrue(ZLjava/lang/String;)Z

    move-result p0

    return p0

    :cond_0
    invoke-static {p0, p1}, Lcom/bytedance/article/common/monitor/stack/b;->a(ZLjava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static ensureTrue(ZLjava/lang/String;Ljava/util/Map;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    invoke-static {}, Lcom/bytedance/services/apm/api/b;->getEnsureImpl()Lcom/bytedance/services/apm/api/IEnsure;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {p0, p1, p2}, Lcom/bytedance/services/apm/api/b;->ensureTrue(ZLjava/lang/String;Ljava/util/Map;)Z

    move-result p0

    return p0

    :cond_0
    invoke-static {p0, p1, p2}, Lcom/bytedance/article/common/monitor/stack/b;->a(ZLjava/lang/String;Ljava/util/Map;)Z

    move-result p0

    return p0
.end method

.method public static reportLogEException(ILjava/lang/Throwable;Ljava/lang/String;Z)V
    .locals 1

    invoke-static {}, Lcom/bytedance/services/apm/api/b;->getEnsureImpl()Lcom/bytedance/services/apm/api/IEnsure;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {p0, p1, p2, p3}, Lcom/bytedance/services/apm/api/b;->reportLogEException(ILjava/lang/Throwable;Ljava/lang/String;Z)V

    return-void

    :cond_0
    invoke-static {p0, p1, p2, p3}, Lcom/bytedance/article/common/monitor/stack/b;->a(ILjava/lang/Throwable;Ljava/lang/String;Z)V

    return-void
.end method

.method public static setDebug(Z)V
    .locals 0

    sput-boolean p0, Lcom/bytedance/article/common/monitor/stack/b;->a:Z

    return-void
.end method

.method public static setUploadUrl(Ljava/lang/String;)V
    .locals 1

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p0}, Lcom/bytedance/article/common/monitor/stack/c;->setUploadUrl(Ljava/lang/String;)V

    :cond_0
    return-void
.end method
