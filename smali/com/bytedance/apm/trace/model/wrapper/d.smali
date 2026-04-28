.class public Lcom/bytedance/apm/trace/model/wrapper/d;
.super Ljava/lang/Object;
.source "TracingWrapperRecord.java"


# instance fields
.field private a:Ljava/util/Deque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Deque<",
            "Lcom/bytedance/apm/trace/api/b;",
            ">;"
        }
    .end annotation
.end field

.field private b:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Lcom/bytedance/apm/trace/api/b;",
            ">;"
        }
    .end annotation
.end field

.field private c:Lcom/bytedance/apm/trace/api/b;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public endSpan()V
    .locals 4

    iget-object v0, p0, Lcom/bytedance/apm/trace/model/wrapper/d;->a:Ljava/util/Deque;

    invoke-interface {v0}, Ljava/util/Deque;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/apm/trace/api/b;

    if-eqz v0, :cond_0

    iput-object v0, p0, Lcom/bytedance/apm/trace/model/wrapper/d;->c:Lcom/bytedance/apm/trace/api/b;

    iget-object v1, p0, Lcom/bytedance/apm/trace/model/wrapper/d;->b:Ljava/util/Map;

    invoke-interface {v0}, Lcom/bytedance/apm/trace/api/b;->getSpanId()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public endTrace()V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/trace/model/wrapper/d;->a:Ljava/util/Deque;

    invoke-interface {v0}, Ljava/util/Deque;->clear()V

    iget-object v0, p0, Lcom/bytedance/apm/trace/model/wrapper/d;->b:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/bytedance/apm/trace/model/wrapper/d;->c:Lcom/bytedance/apm/trace/api/b;

    return-void
.end method

.method public getCurrentPopSpan()Lcom/bytedance/apm/trace/api/b;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/trace/model/wrapper/d;->c:Lcom/bytedance/apm/trace/api/b;

    return-object v0
.end method

.method public getCurrentTopSpan()Lcom/bytedance/apm/trace/api/b;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/trace/model/wrapper/d;->a:Ljava/util/Deque;

    invoke-interface {v0}, Ljava/util/Deque;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/apm/trace/api/b;

    return-object v0
.end method

.method public startSpan(Lcom/bytedance/apm/trace/api/b;)V
    .locals 4

    iget-object v0, p0, Lcom/bytedance/apm/trace/model/wrapper/d;->c:Lcom/bytedance/apm/trace/api/b;

    if-nez v0, :cond_0

    iput-object p1, p0, Lcom/bytedance/apm/trace/model/wrapper/d;->c:Lcom/bytedance/apm/trace/api/b;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/trace/model/wrapper/d;->a:Ljava/util/Deque;

    invoke-interface {v0}, Ljava/util/Deque;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/bytedance/apm/trace/model/wrapper/d;->a:Ljava/util/Deque;

    invoke-interface {v0}, Ljava/util/Deque;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/apm/trace/api/b;

    invoke-interface {v0}, Lcom/bytedance/apm/trace/api/b;->getSpanId()J

    move-result-wide v0

    invoke-interface {p1, v0, v1}, Lcom/bytedance/apm/trace/api/b;->setParentId(J)Lcom/bytedance/apm/trace/api/a;

    iget-object v2, p0, Lcom/bytedance/apm/trace/model/wrapper/d;->b:Ljava/util/Map;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bytedance/apm/trace/api/b;

    if-eqz v2, :cond_1

    invoke-interface {v2}, Lcom/bytedance/apm/trace/api/b;->getSpanId()J

    move-result-wide v2

    invoke-interface {p1, v2, v3}, Lcom/bytedance/apm/trace/api/b;->setReferenceId(J)Lcom/bytedance/apm/trace/api/a;

    :cond_1
    iget-object v2, p0, Lcom/bytedance/apm/trace/model/wrapper/d;->b:Ljava/util/Map;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v2, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/bytedance/apm/trace/model/wrapper/d;->c:Lcom/bytedance/apm/trace/api/b;

    invoke-interface {v0}, Lcom/bytedance/apm/trace/api/b;->getSpanId()J

    move-result-wide v0

    invoke-interface {p1, v0, v1}, Lcom/bytedance/apm/trace/api/b;->setReferenceId(J)Lcom/bytedance/apm/trace/api/a;

    :goto_0
    iget-object v0, p0, Lcom/bytedance/apm/trace/model/wrapper/d;->a:Ljava/util/Deque;

    invoke-interface {v0, p1}, Ljava/util/Deque;->push(Ljava/lang/Object;)V

    return-void
.end method

.method public startTrace()V
    .locals 1

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/trace/model/wrapper/d;->a:Ljava/util/Deque;

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/trace/model/wrapper/d;->b:Ljava/util/Map;

    return-void
.end method
