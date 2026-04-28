.class public final Lcom/bytedance/tracing/core/c;
.super Ljava/lang/Object;
.source "TraceWrapper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/tracing/core/c$a;
    }
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation


# static fields
.field private static final a:Ljava/lang/String; = "test_trace"

.field private static final b:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Ljava/util/LinkedList<",
            "Lcom/bytedance/tracing/core/a;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final c:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Ljava/util/LinkedList<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Lcom/bytedance/tracing/core/c;->b:Ljava/lang/ThreadLocal;

    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Lcom/bytedance/tracing/core/c;->c:Ljava/lang/ThreadLocal;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a(Ljava/lang/String;I)Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    mul-int v1, v1, p1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    :goto_0
    if-lez p1, :cond_0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 p1, p1, -0x1

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static addErrTag(Ljava/lang/String;)V
    .locals 1

    const-string v0, "error"

    invoke-static {v0, p0}, Lcom/bytedance/tracing/core/c;->addTraceTag(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static addTraceLog(Ljava/lang/String;)V
    .locals 2

    sget-object v0, Lcom/bytedance/tracing/core/c;->b:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/LinkedList;

    invoke-static {v0}, Lcom/bytedance/apm/util/m;->isEmpty(Ljava/util/List;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/util/LinkedList;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/tracing/core/a;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p0}, Lcom/bytedance/tracing/core/a;->addLog(Ljava/lang/String;)Lcom/bytedance/tracing/core/a;

    :cond_1
    :goto_0
    return-void
.end method

.method public static addTraceLog(Ljava/lang/String;Ljava/util/Map;)V
    .locals 2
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

    sget-object v0, Lcom/bytedance/tracing/core/c;->b:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/LinkedList;

    invoke-static {v0}, Lcom/bytedance/apm/util/m;->isEmpty(Ljava/util/List;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/util/LinkedList;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/tracing/core/a;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p0, p1}, Lcom/bytedance/tracing/core/a;->addLog(Ljava/lang/String;Ljava/util/Map;)Lcom/bytedance/tracing/core/a;

    :cond_1
    :goto_0
    return-void
.end method

.method public static addTraceTag(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    sget-object v0, Lcom/bytedance/tracing/core/c;->b:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/LinkedList;

    invoke-static {v0}, Lcom/bytedance/apm/util/m;->isEmpty(Ljava/util/List;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/util/LinkedList;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/tracing/core/a;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p0, p1}, Lcom/bytedance/tracing/core/a;->addTag(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/tracing/core/a;

    :cond_1
    :goto_0
    return-void
.end method

.method public static applyTraceContext(Lcom/bytedance/tracing/core/c$a;)V
    .locals 5

    sget-object v0, Lcom/bytedance/tracing/core/c;->b:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/LinkedList;

    sget-object v2, Lcom/bytedance/tracing/core/c;->c:Ljava/lang/ThreadLocal;

    invoke-virtual {v2}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/LinkedList;

    invoke-static {v1}, Lcom/bytedance/apm/util/m;->isEmpty(Ljava/util/List;)Z

    move-result v4

    if-nez v4, :cond_0

    invoke-virtual {v1}, Ljava/util/LinkedList;->clear()V

    goto :goto_0

    :cond_0
    if-nez v1, :cond_1

    new-instance v1, Ljava/util/LinkedList;

    invoke-direct {v1}, Ljava/util/LinkedList;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    :cond_1
    :goto_0
    invoke-static {v3}, Lcom/bytedance/apm/util/m;->isEmpty(Ljava/util/List;)Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {v3}, Ljava/util/LinkedList;->clear()V

    goto :goto_1

    :cond_2
    if-nez v3, :cond_3

    new-instance v3, Ljava/util/LinkedList;

    invoke-direct {v3}, Ljava/util/LinkedList;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    :cond_3
    :goto_1
    iget-object v0, p0, Lcom/bytedance/tracing/core/c$a;->a:Lcom/bytedance/tracing/core/a;

    invoke-virtual {v1, v0}, Ljava/util/LinkedList;->push(Ljava/lang/Object;)V

    iget-object p0, p0, Lcom/bytedance/tracing/core/c$a;->b:Ljava/lang/String;

    invoke-virtual {v3, p0}, Ljava/util/LinkedList;->push(Ljava/lang/Object;)V

    return-void
.end method

.method public static beginSectionCurrentThread(Ljava/lang/String;)V
    .locals 7

    sget-object v0, Lcom/bytedance/tracing/core/c;->b:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/LinkedList;

    sget-object v2, Lcom/bytedance/tracing/core/c;->c:Ljava/lang/ThreadLocal;

    invoke-virtual {v2}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/LinkedList;

    if-nez v1, :cond_1

    if-nez v2, :cond_0

    return-void

    :cond_0
    new-instance v1, Ljava/util/LinkedList;

    invoke-direct {v1}, Ljava/util/LinkedList;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    :cond_1
    invoke-virtual {v1}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3

    new-instance v0, Lcom/bytedance/tracing/core/a;

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Ljava/util/LinkedList;->peek()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    goto :goto_0

    :cond_2
    const/4 v2, 0x0

    :goto_0
    invoke-direct {v0, v2, p0}, Lcom/bytedance/tracing/core/a;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/bytedance/tracing/core/a;->start()Lcom/bytedance/tracing/core/a;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/util/LinkedList;->push(Ljava/lang/Object;)V

    goto :goto_1

    :cond_3
    invoke-virtual {v1}, Ljava/util/LinkedList;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/tracing/core/a;

    invoke-virtual {v0}, Lcom/bytedance/tracing/core/a;->getFinishTs()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-lez v6, :cond_5

    invoke-virtual {v1}, Ljava/util/LinkedList;->pop()Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/util/LinkedList;->peek()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bytedance/tracing/core/a;

    if-nez v2, :cond_4

    invoke-virtual {v0, p0}, Lcom/bytedance/tracing/core/a;->makeChild(Ljava/lang/String;)Lcom/bytedance/tracing/core/a;

    move-result-object p0

    invoke-virtual {p0}, Lcom/bytedance/tracing/core/a;->start()Lcom/bytedance/tracing/core/a;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/util/LinkedList;->push(Ljava/lang/Object;)V

    goto :goto_1

    :cond_4
    invoke-virtual {v0}, Lcom/bytedance/tracing/core/a;->getSpanId()J

    move-result-wide v3

    invoke-virtual {v2, p0, v3, v4}, Lcom/bytedance/tracing/core/a;->makeChildAndRef(Ljava/lang/String;J)Lcom/bytedance/tracing/core/a;

    move-result-object p0

    invoke-virtual {p0}, Lcom/bytedance/tracing/core/a;->start()Lcom/bytedance/tracing/core/a;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/util/LinkedList;->push(Ljava/lang/Object;)V

    goto :goto_1

    :cond_5
    invoke-virtual {v0, p0}, Lcom/bytedance/tracing/core/a;->makeChild(Ljava/lang/String;)Lcom/bytedance/tracing/core/a;

    move-result-object p0

    invoke-virtual {p0}, Lcom/bytedance/tracing/core/a;->start()Lcom/bytedance/tracing/core/a;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/util/LinkedList;->push(Ljava/lang/Object;)V

    :goto_1
    return-void
.end method

.method public static clearTraceContext()V
    .locals 3

    sget-object v0, Lcom/bytedance/tracing/core/c;->b:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/LinkedList;

    sget-object v1, Lcom/bytedance/tracing/core/c;->c:Ljava/lang/ThreadLocal;

    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/LinkedList;

    invoke-static {v0}, Lcom/bytedance/apm/util/m;->isEmpty(Ljava/util/List;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/util/LinkedList;->clear()V

    :goto_0
    invoke-static {v1}, Lcom/bytedance/apm/util/m;->isEmpty(Ljava/util/List;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v1}, Ljava/util/LinkedList;->clear()V

    :goto_1
    return-void
.end method

.method public static endSectionCurrentThread()V
    .locals 7

    sget-object v0, Lcom/bytedance/tracing/core/c;->b:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/LinkedList;

    invoke-static {v0}, Lcom/bytedance/apm/util/m;->isEmpty(Ljava/util/List;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/util/LinkedList;->peek()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/tracing/core/a;

    if-nez v1, :cond_1

    return-void

    :cond_1
    invoke-virtual {v1}, Lcom/bytedance/tracing/core/a;->getFinishTs()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-lez v6, :cond_2

    invoke-virtual {v0}, Ljava/util/LinkedList;->pop()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lcom/bytedance/tracing/core/a;

    :cond_2
    invoke-virtual {v1}, Lcom/bytedance/tracing/core/a;->getFinishTs()J

    invoke-virtual {v1}, Lcom/bytedance/tracing/core/a;->finish()V

    :goto_0
    return-void
.end method

.method public static endTrace()V
    .locals 2

    sget-object v0, Lcom/bytedance/tracing/core/c;->c:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/LinkedList;

    invoke-static {v0}, Lcom/bytedance/apm/util/m;->isEmpty(Ljava/util/List;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0}, Ljava/util/LinkedList;->pop()Ljava/lang/Object;

    return-void
.end method

.method public static getFrozenContext()Lcom/bytedance/tracing/core/c$a;
    .locals 3

    sget-object v0, Lcom/bytedance/tracing/core/c;->b:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/LinkedList;

    sget-object v1, Lcom/bytedance/tracing/core/c;->c:Ljava/lang/ThreadLocal;

    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/LinkedList;

    invoke-static {v0}, Lcom/bytedance/apm/util/m;->isEmpty(Ljava/util/List;)Z

    move-result v2

    if-nez v2, :cond_1

    invoke-static {v1}, Lcom/bytedance/apm/util/m;->isEmpty(Ljava/util/List;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    new-instance v2, Lcom/bytedance/tracing/core/c$a;

    invoke-virtual {v0}, Ljava/util/LinkedList;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/tracing/core/a;

    invoke-virtual {v1}, Ljava/util/LinkedList;->peek()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-direct {v2, v0, v1}, Lcom/bytedance/tracing/core/c$a;-><init>(Lcom/bytedance/tracing/core/a;Ljava/lang/String;)V

    return-object v2

    :cond_1
    :goto_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public static startTrace(Ljava/lang/String;)V
    .locals 2

    sget-object v0, Lcom/bytedance/tracing/core/c;->c:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/LinkedList;

    if-nez v1, :cond_0

    new-instance v1, Ljava/util/LinkedList;

    invoke-direct {v1}, Ljava/util/LinkedList;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    :cond_0
    invoke-virtual {v1, p0}, Ljava/util/LinkedList;->push(Ljava/lang/Object;)V

    return-void
.end method
