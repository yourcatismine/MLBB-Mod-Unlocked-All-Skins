.class public Lcom/bytedance/tracing/core/d;
.super Ljava/lang/Object;
.source "Tracer.java"


# annotations
.annotation runtime Ljava/lang/Deprecated;
.end annotation


# instance fields
.field private a:Ljava/lang/String;

.field private b:J

.field private c:J

.field private d:J

.field private e:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lcom/bytedance/tracing/core/b;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Lcom/bytedance/tracing/core/b;->getService()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/tracing/core/d;->a:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/bytedance/tracing/core/b;->getTraceId()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/tracing/core/d;->b:J

    return-void
.end method

.method static synthetic a(Lcom/bytedance/tracing/core/d;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/tracing/core/d;->a:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic b(Lcom/bytedance/tracing/core/d;)J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/tracing/core/d;->b:J

    return-wide v0
.end method

.method static synthetic c(Lcom/bytedance/tracing/core/d;)J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/tracing/core/d;->c:J

    return-wide v0
.end method

.method static synthetic d(Lcom/bytedance/tracing/core/d;)J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/tracing/core/d;->d:J

    return-wide v0
.end method


# virtual methods
.method public addTag(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/tracing/core/d;->e:Ljava/util/Map;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/bytedance/tracing/core/d;->e:Ljava/util/Map;

    :cond_0
    iget-object v0, p0, Lcom/bytedance/tracing/core/d;->e:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public finish()V
    .locals 2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/tracing/core/d;->d:J

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v0

    new-instance v1, Lcom/bytedance/tracing/core/d$1;

    invoke-direct {v1, p0}, Lcom/bytedance/tracing/core/d$1;-><init>(Lcom/bytedance/tracing/core/d;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/thread/b;->post(Ljava/lang/Runnable;)V

    return-void
.end method

.method public removeTag(Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/tracing/core/d;->e:Ljava/util/Map;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public start()V
    .locals 2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/tracing/core/d;->c:J

    return-void
.end method
