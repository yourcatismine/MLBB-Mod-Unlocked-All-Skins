.class public Lcom/bytedance/apm/trace/model/wrapper/b;
.super Lcom/bytedance/apm/trace/model/wrapper/a;
.source "ParallelTracingWrapper.java"


# instance fields
.field protected c:Lcom/bytedance/apm/trace/model/wrapper/d;

.field private d:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private e:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Deque<",
            "Lcom/bytedance/apm/trace/api/a;",
            ">;>;>;"
        }
    .end annotation
.end field

.field private f:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Deque<",
            "Lcom/bytedance/apm/trace/api/c;",
            ">;>;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/bytedance/apm/trace/api/d;)V
    .locals 1

    invoke-direct {p0, p1}, Lcom/bytedance/apm/trace/model/wrapper/a;-><init>(Lcom/bytedance/apm/trace/api/d;)V

    new-instance p1, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x0

    invoke-direct {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p1, p0, Lcom/bytedance/apm/trace/model/wrapper/b;->d:Ljava/util/concurrent/atomic/AtomicBoolean;

    new-instance p1, Ljava/lang/ThreadLocal;

    invoke-direct {p1}, Ljava/lang/ThreadLocal;-><init>()V

    iput-object p1, p0, Lcom/bytedance/apm/trace/model/wrapper/b;->e:Ljava/lang/ThreadLocal;

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    new-instance p1, Ljava/lang/ThreadLocal;

    invoke-direct {p1}, Ljava/lang/ThreadLocal;-><init>()V

    iput-object p1, p0, Lcom/bytedance/apm/trace/model/wrapper/b;->f:Ljava/lang/ThreadLocal;

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    return-void
.end method

.method private a(Lcom/bytedance/apm/trace/api/c;)V
    .locals 5

    invoke-interface {p1}, Lcom/bytedance/apm/trace/api/c;->getParentId()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/trace/model/wrapper/b;->c:Lcom/bytedance/apm/trace/model/wrapper/d;

    invoke-virtual {v0}, Lcom/bytedance/apm/trace/model/wrapper/d;->getCurrentTopSpan()Lcom/bytedance/apm/trace/api/b;

    move-result-object v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/apm/trace/model/wrapper/b;->c:Lcom/bytedance/apm/trace/model/wrapper/d;

    invoke-virtual {v0}, Lcom/bytedance/apm/trace/model/wrapper/d;->getCurrentPopSpan()Lcom/bytedance/apm/trace/api/b;

    move-result-object v0

    :cond_1
    if-eqz v0, :cond_2

    invoke-interface {v0}, Lcom/bytedance/apm/trace/api/b;->getSpanId()J

    move-result-wide v0

    invoke-interface {p1, v0, v1}, Lcom/bytedance/apm/trace/api/c;->setParentId(J)Lcom/bytedance/apm/trace/api/a;

    :cond_2
    return-void
.end method

.method private a()Z
    .locals 2

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method


# virtual methods
.method public addTracingTag(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/trace/model/wrapper/b;->d:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-super {p0, p1, p2}, Lcom/bytedance/apm/trace/model/wrapper/a;->addTracingTag(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public cancel()V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm/trace/model/wrapper/b;->d:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/trace/model/wrapper/b;->d:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    invoke-super {p0}, Lcom/bytedance/apm/trace/model/wrapper/a;->cancel()V

    iget-object v0, p0, Lcom/bytedance/apm/trace/model/wrapper/b;->c:Lcom/bytedance/apm/trace/model/wrapper/d;

    invoke-virtual {v0}, Lcom/bytedance/apm/trace/model/wrapper/d;->endTrace()V

    return-void
.end method

.method public createAndEndWindowSpan(Ljava/lang/String;JJ)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/trace/model/wrapper/b;->d:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/bytedance/apm/launch/b;->getInstance()Lcom/bytedance/apm/launch/b;

    move-result-object p2

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " is create after Trace finish not Trace not being !!!!!, it will be ignore!!!!"

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/bytedance/apm/launch/b;->logE(Ljava/lang/String;)V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/trace/model/wrapper/b;->a:Lcom/bytedance/apm/trace/api/d;

    invoke-virtual {v0, p1}, Lcom/bytedance/apm/trace/api/d;->createWindowSpan(Ljava/lang/String;)Lcom/bytedance/apm/trace/api/c;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-direct {p0, p1}, Lcom/bytedance/apm/trace/model/wrapper/b;->a(Lcom/bytedance/apm/trace/api/c;)V

    invoke-interface {p1, p2, p3, p4, p5}, Lcom/bytedance/apm/trace/api/c;->endWindowSpan(JJ)V

    :cond_1
    return-void
.end method

.method public createWindowSpan(Ljava/lang/String;)Lcom/bytedance/apm/trace/api/c;
    .locals 3

    iget-object v0, p0, Lcom/bytedance/apm/trace/model/wrapper/b;->d:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/bytedance/apm/launch/b;->getInstance()Lcom/bytedance/apm/launch/b;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " is start after Trace finish not Trace not being !!!!!, it will be ignore!!!!"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/bytedance/apm/launch/b;->logE(Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/trace/model/wrapper/b;->a:Lcom/bytedance/apm/trace/api/d;

    invoke-virtual {v0, p1}, Lcom/bytedance/apm/trace/api/d;->createWindowSpan(Ljava/lang/String;)Lcom/bytedance/apm/trace/api/c;

    move-result-object v0

    if-eqz v0, :cond_3

    iget-object v1, p0, Lcom/bytedance/apm/trace/model/wrapper/b;->f:Ljava/lang/ThreadLocal;

    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    if-nez v1, :cond_1

    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    iget-object v2, p0, Lcom/bytedance/apm/trace/model/wrapper/b;->f:Ljava/lang/ThreadLocal;

    invoke-virtual {v2, v1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    :cond_1
    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Deque;

    if-nez v2, :cond_2

    new-instance v2, Ljava/util/LinkedList;

    invoke-direct {v2}, Ljava/util/LinkedList;-><init>()V

    invoke-interface {v1, p1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    invoke-interface {v2, v0}, Ljava/util/Deque;->push(Ljava/lang/Object;)V

    :cond_3
    return-object v0
.end method

.method public end()V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm/trace/model/wrapper/b;->d:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/trace/model/wrapper/b;->d:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    invoke-super {p0}, Lcom/bytedance/apm/trace/model/wrapper/a;->end()V

    iget-object v0, p0, Lcom/bytedance/apm/trace/model/wrapper/b;->c:Lcom/bytedance/apm/trace/model/wrapper/d;

    invoke-virtual {v0}, Lcom/bytedance/apm/trace/model/wrapper/d;->endTrace()V

    return-void
.end method

.method public end(J)V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm/trace/model/wrapper/b;->d:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/trace/model/wrapper/b;->d:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    invoke-super {p0, p1, p2}, Lcom/bytedance/apm/trace/model/wrapper/a;->end(J)V

    iget-object p1, p0, Lcom/bytedance/apm/trace/model/wrapper/b;->c:Lcom/bytedance/apm/trace/model/wrapper/d;

    invoke-virtual {p1}, Lcom/bytedance/apm/trace/model/wrapper/d;->endTrace()V

    return-void
.end method

.method public endSpan(Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm/trace/model/wrapper/b;->d:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/bytedance/apm/launch/b;->getInstance()Lcom/bytedance/apm/launch/b;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " is end after Trace finish not Trace not being !!!!!, it will be ignore!!!!"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/bytedance/apm/launch/b;->logE(Ljava/lang/String;)V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/trace/model/wrapper/b;->e:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    if-nez v0, :cond_1

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iget-object v1, p0, Lcom/bytedance/apm/trace/model/wrapper/b;->e:Ljava/lang/ThreadLocal;

    invoke-virtual {v1, v0}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    :cond_1
    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Deque;

    if-eqz p1, :cond_2

    invoke-interface {p1}, Ljava/util/Deque;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-interface {p1}, Ljava/util/Deque;->pop()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/bytedance/apm/trace/api/a;

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_3

    invoke-interface {p1}, Lcom/bytedance/apm/trace/api/a;->endSpan()V

    invoke-direct {p0}, Lcom/bytedance/apm/trace/model/wrapper/b;->a()Z

    move-result p1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/bytedance/apm/trace/model/wrapper/b;->c:Lcom/bytedance/apm/trace/model/wrapper/d;

    invoke-virtual {p1}, Lcom/bytedance/apm/trace/model/wrapper/d;->endSpan()V

    :cond_3
    return-void
.end method

.method public endWindowSpan(Ljava/lang/String;JJ)V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm/trace/model/wrapper/b;->d:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/bytedance/apm/launch/b;->getInstance()Lcom/bytedance/apm/launch/b;

    move-result-object p2

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " is end after Trace finish not Trace not being !!!!!, it will be ignore!!!!"

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/bytedance/apm/launch/b;->logE(Ljava/lang/String;)V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/trace/model/wrapper/b;->f:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    if-nez v0, :cond_1

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iget-object v1, p0, Lcom/bytedance/apm/trace/model/wrapper/b;->f:Ljava/lang/ThreadLocal;

    invoke-virtual {v1, v0}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    :cond_1
    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Deque;

    if-eqz p1, :cond_2

    invoke-interface {p1}, Ljava/util/Deque;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-interface {p1}, Ljava/util/Deque;->pop()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/bytedance/apm/trace/api/c;

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_3

    invoke-direct {p0, p1}, Lcom/bytedance/apm/trace/model/wrapper/b;->a(Lcom/bytedance/apm/trace/api/c;)V

    invoke-interface {p1, p2, p3, p4, p5}, Lcom/bytedance/apm/trace/api/c;->endWindowSpan(JJ)V

    :cond_3
    return-void
.end method

.method public start()V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm/trace/model/wrapper/b;->d:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-super {p0}, Lcom/bytedance/apm/trace/model/wrapper/a;->start()V

    new-instance v0, Lcom/bytedance/apm/trace/model/wrapper/d;

    invoke-direct {v0}, Lcom/bytedance/apm/trace/model/wrapper/d;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/trace/model/wrapper/b;->c:Lcom/bytedance/apm/trace/model/wrapper/d;

    invoke-virtual {v0}, Lcom/bytedance/apm/trace/model/wrapper/d;->startTrace()V

    iget-object v0, p0, Lcom/bytedance/apm/trace/model/wrapper/b;->d:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method

.method public startSpan(Ljava/lang/String;)Lcom/bytedance/apm/trace/api/a;
    .locals 3

    iget-object v0, p0, Lcom/bytedance/apm/trace/model/wrapper/b;->d:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/bytedance/apm/launch/b;->getInstance()Lcom/bytedance/apm/launch/b;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " is start after Trace finish not Trace not being !!!!!, it will be ignore!!!!"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/bytedance/apm/launch/b;->logE(Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/trace/model/wrapper/b;->a:Lcom/bytedance/apm/trace/api/d;

    invoke-virtual {v0, p1}, Lcom/bytedance/apm/trace/api/d;->createSpan(Ljava/lang/String;)Lcom/bytedance/apm/trace/api/a;

    move-result-object v0

    if-eqz v0, :cond_6

    iget-object v1, p0, Lcom/bytedance/apm/trace/model/wrapper/b;->e:Ljava/lang/ThreadLocal;

    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    if-nez v1, :cond_1

    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    iget-object v2, p0, Lcom/bytedance/apm/trace/model/wrapper/b;->e:Ljava/lang/ThreadLocal;

    invoke-virtual {v2, v1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    :cond_1
    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Deque;

    if-nez v2, :cond_2

    new-instance v2, Ljava/util/LinkedList;

    invoke-direct {v2}, Ljava/util/LinkedList;-><init>()V

    invoke-interface {v1, p1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    invoke-interface {v2, v0}, Ljava/util/Deque;->push(Ljava/lang/Object;)V

    invoke-direct {p0}, Lcom/bytedance/apm/trace/model/wrapper/b;->a()Z

    move-result p1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/bytedance/apm/trace/model/wrapper/b;->c:Lcom/bytedance/apm/trace/model/wrapper/d;

    invoke-virtual {p1, v0}, Lcom/bytedance/apm/trace/model/wrapper/d;->startSpan(Lcom/bytedance/apm/trace/api/b;)V

    invoke-interface {v0}, Lcom/bytedance/apm/trace/api/a;->startSpan()V

    goto :goto_0

    :cond_3
    iget-object p1, p0, Lcom/bytedance/apm/trace/model/wrapper/b;->c:Lcom/bytedance/apm/trace/model/wrapper/d;

    invoke-virtual {p1}, Lcom/bytedance/apm/trace/model/wrapper/d;->getCurrentTopSpan()Lcom/bytedance/apm/trace/api/b;

    move-result-object p1

    if-nez p1, :cond_4

    iget-object p1, p0, Lcom/bytedance/apm/trace/model/wrapper/b;->c:Lcom/bytedance/apm/trace/model/wrapper/d;

    invoke-virtual {p1}, Lcom/bytedance/apm/trace/model/wrapper/d;->getCurrentPopSpan()Lcom/bytedance/apm/trace/api/b;

    move-result-object p1

    :cond_4
    if-eqz p1, :cond_5

    invoke-interface {p1}, Lcom/bytedance/apm/trace/api/b;->getSpanId()J

    move-result-wide v1

    invoke-interface {v0, v1, v2}, Lcom/bytedance/apm/trace/api/a;->setParentId(J)Lcom/bytedance/apm/trace/api/a;

    :cond_5
    invoke-interface {v0}, Lcom/bytedance/apm/trace/api/a;->startSpan()V

    :cond_6
    :goto_0
    return-object v0
.end method

.method public startWithCross()V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm/trace/model/wrapper/b;->d:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-super {p0}, Lcom/bytedance/apm/trace/model/wrapper/a;->startWithCross()V

    new-instance v0, Lcom/bytedance/apm/trace/model/wrapper/d;

    invoke-direct {v0}, Lcom/bytedance/apm/trace/model/wrapper/d;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/trace/model/wrapper/b;->c:Lcom/bytedance/apm/trace/model/wrapper/d;

    invoke-virtual {v0}, Lcom/bytedance/apm/trace/model/wrapper/d;->startTrace()V

    iget-object v0, p0, Lcom/bytedance/apm/trace/model/wrapper/b;->d:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method
