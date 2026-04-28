.class public Lcom/bytedance/tracing/core/b;
.super Ljava/lang/Object;
.source "SpanContext.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/tracing/core/b$a;
    }
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation


# instance fields
.field private final a:Ljava/lang/String;

.field private final b:J

.field private c:J

.field private final d:Ljava/lang/String;

.field private final e:J

.field private f:J

.field private g:Lcom/bytedance/tracing/core/d;


# direct methods
.method constructor <init>(Ljava/lang/String;JJLjava/lang/String;JJ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytedance/tracing/core/b;->a:Ljava/lang/String;

    iput-wide p2, p0, Lcom/bytedance/tracing/core/b;->b:J

    iput-wide p4, p0, Lcom/bytedance/tracing/core/b;->c:J

    iput-object p6, p0, Lcom/bytedance/tracing/core/b;->d:Ljava/lang/String;

    iput-wide p7, p0, Lcom/bytedance/tracing/core/b;->e:J

    iput-wide p9, p0, Lcom/bytedance/tracing/core/b;->f:J

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytedance/tracing/core/b;->a:Ljava/lang/String;

    iput-object p2, p0, Lcom/bytedance/tracing/core/b;->d:Ljava/lang/String;

    invoke-static {}, Lcom/bytedance/tracing/internal/utils/a;->uniqueId()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/bytedance/tracing/core/b;->b:J

    invoke-static {}, Lcom/bytedance/tracing/internal/utils/a;->uniqueId()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/bytedance/tracing/core/b;->e:J

    return-void
.end method


# virtual methods
.method public getOperationName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/tracing/core/b;->d:Ljava/lang/String;

    return-object v0
.end method

.method public getParentId()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/tracing/core/b;->c:J

    return-wide v0
.end method

.method public getRefId()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/tracing/core/b;->f:J

    return-wide v0
.end method

.method public getService()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/tracing/core/b;->a:Ljava/lang/String;

    return-object v0
.end method

.method public getSpanId()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/tracing/core/b;->e:J

    return-wide v0
.end method

.method public getTraceId()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/tracing/core/b;->b:J

    return-wide v0
.end method

.method public declared-synchronized getTracer()Lcom/bytedance/tracing/core/d;
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/tracing/core/b;->g:Lcom/bytedance/tracing/core/d;

    if-nez v0, :cond_0

    new-instance v0, Lcom/bytedance/tracing/core/d;

    invoke-direct {v0, p0}, Lcom/bytedance/tracing/core/d;-><init>(Lcom/bytedance/tracing/core/b;)V

    iput-object v0, p0, Lcom/bytedance/tracing/core/b;->g:Lcom/bytedance/tracing/core/d;

    :cond_0
    iget-object v0, p0, Lcom/bytedance/tracing/core/b;->g:Lcom/bytedance/tracing/core/d;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public makeChild(Ljava/lang/String;)Lcom/bytedance/tracing/core/b;
    .locals 12

    new-instance v11, Lcom/bytedance/tracing/core/b;

    iget-object v1, p0, Lcom/bytedance/tracing/core/b;->a:Ljava/lang/String;

    iget-wide v2, p0, Lcom/bytedance/tracing/core/b;->b:J

    iget-wide v4, p0, Lcom/bytedance/tracing/core/b;->e:J

    invoke-static {}, Lcom/bytedance/tracing/internal/utils/a;->uniqueId()J

    move-result-wide v7

    const-wide/16 v9, 0x0

    move-object v0, v11

    move-object v6, p1

    invoke-direct/range {v0 .. v10}, Lcom/bytedance/tracing/core/b;-><init>(Ljava/lang/String;JJLjava/lang/String;JJ)V

    return-object v11
.end method

.method public makeChildAndRef(Ljava/lang/String;J)Lcom/bytedance/tracing/core/b;
    .locals 12

    new-instance v11, Lcom/bytedance/tracing/core/b;

    iget-object v1, p0, Lcom/bytedance/tracing/core/b;->a:Ljava/lang/String;

    iget-wide v2, p0, Lcom/bytedance/tracing/core/b;->b:J

    iget-wide v4, p0, Lcom/bytedance/tracing/core/b;->e:J

    invoke-static {}, Lcom/bytedance/tracing/internal/utils/a;->uniqueId()J

    move-result-wide v7

    move-object v0, v11

    move-object v6, p1

    move-wide v9, p2

    invoke-direct/range {v0 .. v10}, Lcom/bytedance/tracing/core/b;-><init>(Ljava/lang/String;JJLjava/lang/String;JJ)V

    return-object v11
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SpanContext{service=\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/bytedance/tracing/core/b;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', traceId=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/tracing/core/b;->b:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "\', parentId=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/tracing/core/b;->c:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "\', operationName=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/tracing/core/b;->d:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', spanId=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/tracing/core/b;->e:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "\'}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
