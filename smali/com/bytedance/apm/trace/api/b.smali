.class public interface abstract Lcom/bytedance/apm/trace/api/b;
.super Ljava/lang/Object;
.source "ITracingSpanAbility.java"


# virtual methods
.method public abstract addLog(Ljava/lang/String;)Lcom/bytedance/apm/trace/api/a;
.end method

.method public abstract addLog(Ljava/lang/String;Ljava/util/Map;)Lcom/bytedance/apm/trace/api/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/bytedance/apm/trace/api/a;"
        }
    .end annotation
.end method

.method public abstract addTag(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/apm/trace/api/a;
.end method

.method public abstract getFinishTime()J
.end method

.method public abstract getLogs()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/bytedance/tracing/internal/b;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getParentId()J
.end method

.method public abstract getReferenceId()J
.end method

.method public abstract getSpanId()J
.end method

.method public abstract getSpanName()Ljava/lang/String;
.end method

.method public abstract getStartTime()J
.end method

.method public abstract getTags()Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getThreadName()Ljava/lang/String;
.end method

.method public abstract getTracingContext()Lcom/bytedance/apm/trace/api/d;
.end method

.method public abstract setErrorTag(Ljava/lang/String;)V
.end method

.method public abstract setParentId(J)Lcom/bytedance/apm/trace/api/a;
.end method

.method public abstract setReferenceId(J)Lcom/bytedance/apm/trace/api/a;
.end method

.method public abstract setThreadName(Ljava/lang/String;)Lcom/bytedance/apm/trace/api/a;
.end method
