.class public Lcom/bytedance/tracing/core/a;
.super Ljava/lang/Object;
.source "Span.java"


# annotations
.annotation runtime Ljava/lang/Deprecated;
.end annotation


# static fields
.field private static final a:Ljava/lang/String; = "Span"


# instance fields
.field private b:J

.field private c:J

.field private d:Ljava/lang/String;

.field private e:Ljava/lang/String;

.field private f:J

.field private g:J

.field private h:J

.field private i:J

.field private j:Ljava/lang/String;

.field private k:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private l:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/bytedance/tracing/internal/b;",
            ">;"
        }
    .end annotation
.end field

.field private m:Z

.field private n:Lcom/bytedance/tracing/core/b;


# direct methods
.method public constructor <init>(Lcom/bytedance/tracing/core/b;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytedance/tracing/core/a;->n:Lcom/bytedance/tracing/core/b;

    invoke-virtual {p1}, Lcom/bytedance/tracing/core/b;->getTraceId()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/tracing/core/a;->b:J

    invoke-virtual {p1}, Lcom/bytedance/tracing/core/b;->getParentId()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/tracing/core/a;->c:J

    invoke-virtual {p1}, Lcom/bytedance/tracing/core/b;->getService()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/tracing/core/a;->d:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/bytedance/tracing/core/b;->getOperationName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/tracing/core/a;->e:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/bytedance/tracing/core/b;->getSpanId()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/tracing/core/a;->f:J

    invoke-virtual {p1}, Lcom/bytedance/tracing/core/b;->getRefId()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/tracing/core/a;->g:J

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 11

    invoke-static {}, Lcom/bytedance/tracing/internal/utils/a;->uniqueId()J

    move-result-wide v3

    const-wide/16 v5, 0x0

    invoke-static {}, Lcom/bytedance/tracing/internal/utils/a;->uniqueId()J

    move-result-wide v7

    const-wide/16 v9, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    invoke-direct/range {v0 .. v10}, Lcom/bytedance/tracing/core/a;-><init>(Ljava/lang/String;Ljava/lang/String;JJJJ)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;JJJJ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p3, p0, Lcom/bytedance/tracing/core/a;->b:J

    iput-wide p5, p0, Lcom/bytedance/tracing/core/a;->c:J

    iput-object p1, p0, Lcom/bytedance/tracing/core/a;->d:Ljava/lang/String;

    iput-object p2, p0, Lcom/bytedance/tracing/core/a;->e:Ljava/lang/String;

    iput-wide p7, p0, Lcom/bytedance/tracing/core/a;->f:J

    iput-wide p9, p0, Lcom/bytedance/tracing/core/a;->g:J

    return-void
.end method


# virtual methods
.method public addLog(Ljava/lang/String;)Lcom/bytedance/tracing/core/a;
    .locals 5

    if-nez p1, :cond_0

    return-object p0

    :cond_0
    iget-object v0, p0, Lcom/bytedance/tracing/core/a;->l:Ljava/util/List;

    if-nez v0, :cond_1

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/tracing/core/a;->l:Ljava/util/List;

    :cond_1
    iget-object v0, p0, Lcom/bytedance/tracing/core/a;->l:Ljava/util/List;

    new-instance v1, Lcom/bytedance/tracing/internal/b;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const/4 v4, 0x0

    invoke-direct {v1, v2, v3, p1, v4}, Lcom/bytedance/tracing/internal/b;-><init>(JLjava/lang/String;Ljava/util/Map;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public addLog(Ljava/lang/String;Ljava/util/Map;)Lcom/bytedance/tracing/core/a;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/bytedance/tracing/core/a;"
        }
    .end annotation

    if-nez p1, :cond_0

    return-object p0

    :cond_0
    iget-object v0, p0, Lcom/bytedance/tracing/core/a;->l:Ljava/util/List;

    if-nez v0, :cond_1

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/tracing/core/a;->l:Ljava/util/List;

    :cond_1
    iget-object v0, p0, Lcom/bytedance/tracing/core/a;->l:Ljava/util/List;

    new-instance v1, Lcom/bytedance/tracing/internal/b;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-direct {v1, v2, v3, p1, p2}, Lcom/bytedance/tracing/internal/b;-><init>(JLjava/lang/String;Ljava/util/Map;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public addReference(J)Lcom/bytedance/tracing/core/a;
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/tracing/core/a;->g:J

    return-object p0
.end method

.method public addTag(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/tracing/core/a;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/tracing/core/a;->k:Ljava/util/Map;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/bytedance/tracing/core/a;->k:Ljava/util/Map;

    :cond_0
    const-string v0, "error"

    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/tracing/core/a;->m:Z

    :cond_1
    iget-object v0, p0, Lcom/bytedance/tracing/core/a;->k:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public finish()V
    .locals 2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/tracing/core/a;->i:J

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/tracing/core/a;->j:Ljava/lang/String;

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v0

    new-instance v1, Lcom/bytedance/tracing/core/a$1;

    invoke-direct {v1, p0}, Lcom/bytedance/tracing/core/a$1;-><init>(Lcom/bytedance/tracing/core/a;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/thread/b;->post(Ljava/lang/Runnable;)V

    return-void
.end method

.method public getContext()Lcom/bytedance/tracing/core/b;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/tracing/core/a;->n:Lcom/bytedance/tracing/core/b;

    return-object v0
.end method

.method public getFinishTs()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/tracing/core/a;->i:J

    return-wide v0
.end method

.method public getLogs()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/bytedance/tracing/internal/b;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/tracing/core/a;->l:Ljava/util/List;

    return-object v0
.end method

.method public getOperationName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/tracing/core/a;->e:Ljava/lang/String;

    return-object v0
.end method

.method public getParentId()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/tracing/core/a;->c:J

    return-wide v0
.end method

.method public getRefId()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/tracing/core/a;->g:J

    return-wide v0
.end method

.method public getServiceName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/tracing/core/a;->d:Ljava/lang/String;

    return-object v0
.end method

.method public getSpanId()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/tracing/core/a;->f:J

    return-wide v0
.end method

.method public getStartTs()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/tracing/core/a;->h:J

    return-wide v0
.end method

.method public getTags()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/tracing/core/a;->k:Ljava/util/Map;

    return-object v0
.end method

.method public getThreadName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/tracing/core/a;->j:Ljava/lang/String;

    return-object v0
.end method

.method public getTraceId()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/tracing/core/a;->b:J

    return-wide v0
.end method

.method public isErrorTag()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/tracing/core/a;->m:Z

    return v0
.end method

.method public makeChild(Ljava/lang/String;)Lcom/bytedance/tracing/core/a;
    .locals 12

    new-instance v11, Lcom/bytedance/tracing/core/a;

    iget-object v1, p0, Lcom/bytedance/tracing/core/a;->d:Ljava/lang/String;

    iget-wide v3, p0, Lcom/bytedance/tracing/core/a;->b:J

    iget-wide v5, p0, Lcom/bytedance/tracing/core/a;->f:J

    invoke-static {}, Lcom/bytedance/tracing/internal/utils/a;->uniqueId()J

    move-result-wide v7

    const-wide/16 v9, 0x0

    move-object v0, v11

    move-object v2, p1

    invoke-direct/range {v0 .. v10}, Lcom/bytedance/tracing/core/a;-><init>(Ljava/lang/String;Ljava/lang/String;JJJJ)V

    return-object v11
.end method

.method public makeChildAndRef(Ljava/lang/String;J)Lcom/bytedance/tracing/core/a;
    .locals 12

    new-instance v11, Lcom/bytedance/tracing/core/a;

    iget-object v1, p0, Lcom/bytedance/tracing/core/a;->d:Ljava/lang/String;

    iget-wide v3, p0, Lcom/bytedance/tracing/core/a;->b:J

    iget-wide v5, p0, Lcom/bytedance/tracing/core/a;->f:J

    invoke-static {}, Lcom/bytedance/tracing/internal/utils/a;->uniqueId()J

    move-result-wide v7

    move-object v0, v11

    move-object v2, p1

    move-wide v9, p2

    invoke-direct/range {v0 .. v10}, Lcom/bytedance/tracing/core/a;-><init>(Ljava/lang/String;Ljava/lang/String;JJJJ)V

    return-object v11
.end method

.method public setErrorTag(Ljava/lang/String;)Lcom/bytedance/tracing/core/a;
    .locals 1

    const-string v0, "error"

    invoke-virtual {p0, v0, p1}, Lcom/bytedance/tracing/core/a;->addTag(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/tracing/core/a;

    move-result-object p1

    return-object p1
.end method

.method public start()Lcom/bytedance/tracing/core/a;
    .locals 2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/tracing/core/a;->h:J

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Span{traceId=\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lcom/bytedance/tracing/core/a;->b:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "\', parentId=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/tracing/core/a;->c:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "\', serviceName=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/tracing/core/a;->d:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', operationName=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/tracing/core/a;->e:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', spanId=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/tracing/core/a;->f:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "\', refId=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/tracing/core/a;->g:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "\', startTs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/tracing/core/a;->h:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", finishTs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/tracing/core/a;->i:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", threadName=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/tracing/core/a;->j:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', tags="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/tracing/core/a;->k:Ljava/util/Map;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", logs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/tracing/core/a;->l:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", errorTag="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/bytedance/tracing/core/a;->m:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
