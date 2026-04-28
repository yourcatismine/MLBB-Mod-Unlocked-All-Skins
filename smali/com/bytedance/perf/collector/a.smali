.class public Lcom/bytedance/perf/collector/a;
.super Ljava/lang/Object;
.source "TraceDataUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/perf/collector/a$b;,
        Lcom/bytedance/perf/collector/a$a;
    }
.end annotation


# static fields
.field private static final a:Ljava/lang/String; = "TraceDataUtils"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a(Ljava/util/LinkedList;Lcom/bytedance/apm/block/trace/i;)I
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/LinkedList<",
            "Lcom/bytedance/apm/block/trace/i;",
            ">;",
            "Lcom/bytedance/apm/block/trace/i;",
            ")I"
        }
    .end annotation

    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "method:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TraceDataUtils"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    invoke-virtual {p0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Ljava/util/LinkedList;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/apm/block/trace/i;

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_3

    iget v1, v0, Lcom/bytedance/apm/block/trace/i;->methodId:I

    iget v2, p1, Lcom/bytedance/apm/block/trace/i;->methodId:I

    if-ne v1, v2, :cond_3

    iget v1, v0, Lcom/bytedance/apm/block/trace/i;->depth:I

    iget v2, p1, Lcom/bytedance/apm/block/trace/i;->depth:I

    if-ne v1, v2, :cond_3

    iget v1, p1, Lcom/bytedance/apm/block/trace/i;->depth:I

    if-eqz v1, :cond_3

    iget p0, p1, Lcom/bytedance/apm/block/trace/i;->durTime:I

    const/16 v1, 0x1388

    if-ne p0, v1, :cond_2

    iget p0, v0, Lcom/bytedance/apm/block/trace/i;->durTime:I

    goto :goto_1

    :cond_2
    iget p0, p1, Lcom/bytedance/apm/block/trace/i;->durTime:I

    :goto_1
    iput p0, p1, Lcom/bytedance/apm/block/trace/i;->durTime:I

    iget p0, p1, Lcom/bytedance/apm/block/trace/i;->durTime:I

    int-to-long p0, p0

    invoke-virtual {v0, p0, p1}, Lcom/bytedance/apm/block/trace/i;->mergeMore(J)V

    iget p0, v0, Lcom/bytedance/apm/block/trace/i;->durTime:I

    return p0

    :cond_3
    invoke-virtual {p0, p1}, Ljava/util/LinkedList;->push(Ljava/lang/Object;)V

    iget p0, p1, Lcom/bytedance/apm/block/trace/i;->durTime:I

    return p0
.end method

.method private static a(Lcom/bytedance/perf/collector/a$b;)V
    .locals 5

    iget-object v0, p0, Lcom/bytedance/perf/collector/a$b;->c:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/bytedance/perf/collector/a$b;->c:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    new-array v1, v0, [Lcom/bytedance/perf/collector/a$b;

    iget-object v2, p0, Lcom/bytedance/perf/collector/a$b;->c:Ljava/util/LinkedList;

    invoke-virtual {v2, v1}, Ljava/util/LinkedList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    iget-object v2, p0, Lcom/bytedance/perf/collector/a$b;->c:Ljava/util/LinkedList;

    invoke-virtual {v2}, Ljava/util/LinkedList;->clear()V

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    aget-object v3, v1, v2

    iget-object v4, p0, Lcom/bytedance/perf/collector/a$b;->c:Ljava/util/LinkedList;

    invoke-virtual {v4, v3}, Ljava/util/LinkedList;->addFirst(Ljava/lang/Object;)V

    invoke-static {v3}, Lcom/bytedance/perf/collector/a;->a(Lcom/bytedance/perf/collector/a$b;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private static a(Lcom/bytedance/perf/collector/a$b;Ljava/util/LinkedList;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bytedance/perf/collector/a$b;",
            "Ljava/util/LinkedList<",
            "Lcom/bytedance/apm/block/trace/i;",
            ">;)V"
        }
    .end annotation

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    :goto_0
    if-eqz p0, :cond_2

    iget-object v1, p0, Lcom/bytedance/perf/collector/a$b;->a:Lcom/bytedance/apm/block/trace/i;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/bytedance/perf/collector/a$b;->a:Lcom/bytedance/apm/block/trace/i;

    invoke-virtual {p1, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    :cond_0
    iget-object p0, p0, Lcom/bytedance/perf/collector/a$b;->c:Ljava/util/LinkedList;

    invoke-virtual {p0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {p0}, Ljava/util/LinkedList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    :goto_1
    if-ltz v1, :cond_1

    invoke-virtual {p0, v1}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, -0x1

    goto :goto_1

    :cond_1
    invoke-virtual {v0}, Ljava/util/LinkedList;->pollLast()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/bytedance/perf/collector/a$b;

    goto :goto_0

    :cond_2
    return-void
.end method

.method private static a(J)Z
    .locals 3

    const/16 v0, 0x3f

    shr-long/2addr p0, v0

    const-wide/16 v0, 0x1

    and-long/2addr p0, v0

    cmp-long v2, p0, v0

    if-nez v2, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static b(J)J
    .locals 2

    const-wide v0, 0x7ffffffffffL

    and-long/2addr p0, v0

    return-wide p0
.end method

.method public static countTreeNode(Lcom/bytedance/perf/collector/a$b;)I
    .locals 2

    iget-object v0, p0, Lcom/bytedance/perf/collector/a$b;->c:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    iget-object p0, p0, Lcom/bytedance/perf/collector/a$b;->c:Ljava/util/LinkedList;

    invoke-virtual {p0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/perf/collector/a$b;

    invoke-static {v1}, Lcom/bytedance/perf/collector/a;->countTreeNode(Lcom/bytedance/perf/collector/a$b;)I

    move-result v1

    add-int/2addr v0, v1

    goto :goto_0

    :cond_0
    return v0
.end method

.method public static getMethodId(J)I
    .locals 2

    const/16 v0, 0x2b

    shr-long/2addr p0, v0

    const-wide/32 v0, 0xfffff

    and-long/2addr p0, v0

    long-to-int p1, p0

    return p1
.end method

.method public static getTreeKey(Ljava/util/List;I)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/bytedance/apm/block/trace/i;",
            ">;I)",
            "Ljava/lang/String;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v1, Ljava/util/LinkedList;

    invoke-direct {v1, p0}, Ljava/util/LinkedList;-><init>(Ljava/util/Collection;)V

    new-instance p0, Lcom/bytedance/perf/collector/a$1;

    invoke-direct {p0, p1}, Lcom/bytedance/perf/collector/a$1;-><init>(I)V

    invoke-static {v1, p1, p0}, Lcom/bytedance/perf/collector/a;->trimStack(Ljava/util/List;ILcom/bytedance/perf/collector/a$a;)V

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/bytedance/apm/block/trace/i;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget p1, p1, Lcom/bytedance/apm/block/trace/i;->methodId:I

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string/jumbo p1, "|"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getTreeKey(Ljava/util/List;J)Ljava/lang/String;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/bytedance/apm/block/trace/i;",
            ">;J)",
            "Ljava/lang/String;"
        }
    .end annotation

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    long-to-float p1, p1

    const p2, 0x3e99999a    # 0.3f

    mul-float p1, p1, p2

    float-to-long p1, p1

    new-instance v1, Ljava/util/LinkedList;

    invoke-direct {v1}, Ljava/util/LinkedList;-><init>()V

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/bytedance/apm/block/trace/i;

    iget v4, v3, Lcom/bytedance/apm/block/trace/i;->durTime:I

    int-to-long v4, v4

    cmp-long v6, v4, p1

    if-ltz v6, :cond_0

    invoke-virtual {v1, v3}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    new-instance p1, Lcom/bytedance/perf/collector/a$2;

    invoke-direct {p1}, Lcom/bytedance/perf/collector/a$2;-><init>()V

    invoke-static {v1, p1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    invoke-virtual {v1}, Ljava/util/LinkedList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_2

    const/4 p1, 0x0

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/bytedance/apm/block/trace/i;

    invoke-virtual {v1, p0}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_2
    invoke-virtual {v1}, Ljava/util/LinkedList;->size()I

    move-result p0

    const/4 p1, 0x1

    if-le p0, p1, :cond_3

    invoke-virtual {v1}, Ljava/util/LinkedList;->peek()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/bytedance/apm/block/trace/i;

    iget p0, p0, Lcom/bytedance/apm/block/trace/i;->methodId:I

    const p1, 0xffffe

    if-ne p0, p1, :cond_3

    invoke-virtual {v1}, Ljava/util/LinkedList;->removeFirst()Ljava/lang/Object;

    :cond_3
    :goto_1
    invoke-virtual {v1}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/bytedance/apm/block/trace/i;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget p0, p0, Lcom/bytedance/apm/block/trace/i;->methodId:I

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "\n"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_4
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static printTree(Lcom/bytedance/perf/collector/a$b;ILjava/lang/StringBuilder;Ljava/lang/String;)V
    .locals 4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-gt v2, p1, :cond_0

    const-string v3, "    "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    :goto_1
    iget-object v2, p0, Lcom/bytedance/perf/collector/a$b;->c:Ljava/util/LinkedList;

    invoke-virtual {v2}, Ljava/util/LinkedList;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    iget-object v2, p0, Lcom/bytedance/perf/collector/a$b;->c:Ljava/util/LinkedList;

    invoke-virtual {v2, v1}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bytedance/perf/collector/a$b;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v2, Lcom/bytedance/perf/collector/a$b;->a:Lcom/bytedance/apm/block/trace/i;

    iget v3, v3, Lcom/bytedance/apm/block/trace/i;->methodId:I

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "["

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v2, Lcom/bytedance/perf/collector/a$b;->a:Lcom/bytedance/apm/block/trace/i;

    iget v3, v3, Lcom/bytedance/apm/block/trace/i;->durTime:I

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "]"

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\n"

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v2, Lcom/bytedance/perf/collector/a$b;->c:Ljava/util/LinkedList;

    invoke-virtual {v3}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1

    add-int/lit8 v3, p1, 0x1

    invoke-static {v2, v3, p2, p3}, Lcom/bytedance/perf/collector/a;->printTree(Lcom/bytedance/perf/collector/a$b;ILjava/lang/StringBuilder;Ljava/lang/String;)V

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_2
    return-void
.end method

.method public static printTree(Lcom/bytedance/perf/collector/a$b;Ljava/lang/StringBuilder;)V
    .locals 2

    const-string/jumbo v0, "|*   TraceStack: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\n"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v0, 0x0

    const-string/jumbo v1, "|*        "

    invoke-static {p0, v0, p1, v1}, Lcom/bytedance/perf/collector/a;->printTree(Lcom/bytedance/perf/collector/a$b;ILjava/lang/StringBuilder;Ljava/lang/String;)V

    return-void
.end method

.method public static simplyTrimStack(Ljava/util/List;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/bytedance/apm/block/trace/i;",
            ">;I)V"
        }
    .end annotation

    if-gez p1, :cond_0

    invoke-interface {p0}, Ljava/util/List;->clear()V

    return-void

    :cond_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    invoke-interface {p0, v0}, Ljava/util/List;->listIterator(I)Ljava/util/ListIterator;

    move-result-object p0

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/ListIterator;->hasPrevious()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/apm/block/trace/i;

    iget v0, v0, Lcom/bytedance/apm/block/trace/i;->durTime:I

    if-ge v0, p1, :cond_1

    invoke-interface {p0}, Ljava/util/ListIterator;->remove()V

    goto :goto_0

    :cond_2
    return-void
.end method

.method public static stackToString(Ljava/util/LinkedList;Ljava/lang/StringBuilder;)J
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/LinkedList<",
            "Lcom/bytedance/apm/block/trace/i;",
            ">;",
            "Ljava/lang/StringBuilder;",
            ")J"
        }
    .end annotation

    invoke-virtual {p0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const-wide/16 v0, 0x0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bytedance/apm/block/trace/i;

    invoke-virtual {v2}, Lcom/bytedance/apm/block/trace/i;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v3, 0xa

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget v3, v2, Lcom/bytedance/apm/block/trace/i;->durTime:I

    int-to-long v3, v3

    cmp-long v5, v0, v3

    if-gez v5, :cond_0

    iget v0, v2, Lcom/bytedance/apm/block/trace/i;->durTime:I

    int-to-long v0, v0

    goto :goto_0

    :cond_1
    return-wide v0
.end method

.method public static stackToTree(Ljava/util/LinkedList;Lcom/bytedance/perf/collector/a$b;)I
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/LinkedList<",
            "Lcom/bytedance/apm/block/trace/i;",
            ">;",
            "Lcom/bytedance/perf/collector/a$b;",
            ")I"
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/util/LinkedList;->listIterator(I)Ljava/util/ListIterator;

    move-result-object p0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/ListIterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_8

    new-instance v3, Lcom/bytedance/perf/collector/a$b;

    invoke-interface {p0}, Ljava/util/ListIterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/bytedance/apm/block/trace/i;

    invoke-direct {v3, v4, v1}, Lcom/bytedance/perf/collector/a$b;-><init>(Lcom/bytedance/apm/block/trace/i;Lcom/bytedance/perf/collector/a$b;)V

    add-int/lit8 v2, v2, 0x1

    if-nez v1, :cond_1

    invoke-static {v3}, Lcom/bytedance/perf/collector/a$b;->a(Lcom/bytedance/perf/collector/a$b;)I

    move-result v4

    if-eqz v4, :cond_1

    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result p0

    if-eqz p0, :cond_0

    const-string p0, "[stackToTree] SceneMethodsInfo begin error! why the first node\'depth is not 0!"

    new-array p1, v0, [Ljava/lang/Object;

    const-string v1, "TraceDataUtils"

    invoke-static {v1, p0, p1}, Lcom/bytedance/apm/logging/g;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_0
    return v0

    :cond_1
    invoke-static {v3}, Lcom/bytedance/perf/collector/a$b;->a(Lcom/bytedance/perf/collector/a$b;)I

    move-result v4

    if-eqz v1, :cond_6

    if-nez v4, :cond_2

    goto :goto_2

    :cond_2
    invoke-static {v1}, Lcom/bytedance/perf/collector/a$b;->a(Lcom/bytedance/perf/collector/a$b;)I

    move-result v5

    if-lt v5, v4, :cond_5

    :goto_1
    if-eqz v1, :cond_3

    invoke-static {v1}, Lcom/bytedance/perf/collector/a$b;->a(Lcom/bytedance/perf/collector/a$b;)I

    move-result v5

    if-le v5, v4, :cond_3

    iget-object v1, v1, Lcom/bytedance/perf/collector/a$b;->b:Lcom/bytedance/perf/collector/a$b;

    goto :goto_1

    :cond_3
    if-nez v1, :cond_4

    goto :goto_0

    :cond_4
    iget-object v4, v1, Lcom/bytedance/perf/collector/a$b;->b:Lcom/bytedance/perf/collector/a$b;

    if-eqz v4, :cond_7

    iget-object v4, v1, Lcom/bytedance/perf/collector/a$b;->b:Lcom/bytedance/perf/collector/a$b;

    iput-object v4, v3, Lcom/bytedance/perf/collector/a$b;->b:Lcom/bytedance/perf/collector/a$b;

    iget-object v1, v1, Lcom/bytedance/perf/collector/a$b;->b:Lcom/bytedance/perf/collector/a$b;

    invoke-static {v1, v3}, Lcom/bytedance/perf/collector/a$b;->a(Lcom/bytedance/perf/collector/a$b;Lcom/bytedance/perf/collector/a$b;)V

    goto :goto_3

    :cond_5
    invoke-static {v1, v3}, Lcom/bytedance/perf/collector/a$b;->a(Lcom/bytedance/perf/collector/a$b;Lcom/bytedance/perf/collector/a$b;)V

    goto :goto_3

    :cond_6
    :goto_2
    invoke-static {p1, v3}, Lcom/bytedance/perf/collector/a$b;->a(Lcom/bytedance/perf/collector/a$b;Lcom/bytedance/perf/collector/a$b;)V

    :cond_7
    :goto_3
    move-object v1, v3

    goto :goto_0

    :cond_8
    const/4 p0, 0x1

    new-array p0, p0, [Ljava/lang/Object;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, p0, v0

    const-string p1, "SceneMethodsInfo"

    const-string v0, "[stackToTree] count [%d] "

    invoke-static {p1, v0, p0}, Lcom/bytedance/apm/logging/g;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v2
.end method

.method public static structuredDataToStack(I[JLjava/util/LinkedList;ZJI)V
    .locals 24
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I[J",
            "Ljava/util/LinkedList<",
            "Lcom/bytedance/apm/block/trace/i;",
            ">;ZJI)V"
        }
    .end annotation

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move/from16 v2, p6

    if-eqz v0, :cond_1a

    array-length v3, v0

    if-nez v3, :cond_0

    goto/16 :goto_c

    :cond_0
    array-length v3, v0

    const/4 v4, 0x1

    sub-int/2addr v3, v4

    aget-wide v5, v0, v3

    const-wide/16 v7, 0x0

    cmp-long v3, v5, v7

    if-eqz v3, :cond_1

    array-length v3, v0

    sub-int/2addr v3, v4

    aget-wide v5, v0, v3

    invoke-static {v5, v6}, Lcom/bytedance/perf/collector/a;->b(J)J

    move-result-wide v5

    goto :goto_0

    :cond_1
    const-wide v5, 0x7fffffffffffffffL

    :goto_0
    const/4 v3, 0x0

    const/4 v9, 0x0

    :goto_1
    array-length v10, v0

    if-ge v9, v10, :cond_3

    aget-wide v10, v0, v9

    invoke-static {v10, v11}, Lcom/bytedance/perf/collector/a;->b(J)J

    move-result-wide v10

    cmp-long v12, v10, v5

    if-gez v12, :cond_2

    goto :goto_2

    :cond_2
    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    :cond_3
    :goto_2
    if-gtz p0, :cond_4

    const v5, 0xffffe

    goto :goto_3

    :cond_4
    move/from16 v5, p0

    :goto_3
    new-instance v6, Ljava/util/LinkedList;

    invoke-direct {v6}, Ljava/util/LinkedList;-><init>()V

    const/4 v10, 0x0

    const/4 v11, 0x0

    :goto_4
    array-length v12, v0

    const-string v13, "SceneMethodsInfo"

    const/4 v14, 0x2

    const-string v15, "TraceDataUtils"

    if-ge v9, v12, :cond_13

    aget-wide v16, v0, v9

    cmp-long v12, v7, v16

    if-nez v12, :cond_6

    :cond_5
    :goto_5
    move-wide/from16 v22, v7

    goto/16 :goto_9

    :cond_6
    if-eqz p3, :cond_8

    invoke-static/range {v16 .. v17}, Lcom/bytedance/perf/collector/a;->a(J)Z

    move-result v12

    if-eqz v12, :cond_7

    invoke-static/range {v16 .. v17}, Lcom/bytedance/perf/collector/a;->getMethodId(J)I

    move-result v12

    if-ne v5, v12, :cond_7

    const/4 v11, 0x1

    :cond_7
    if-nez v11, :cond_8

    invoke-static/range {v16 .. v17}, Lcom/bytedance/perf/collector/a;->getMethodId(J)I

    move-result v12

    const v15, 0xffdc0

    if-le v12, v15, :cond_5

    new-array v12, v14, [Ljava/lang/Object;

    invoke-static/range {v16 .. v17}, Lcom/bytedance/perf/collector/a;->getMethodId(J)I

    move-result v14

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    aput-object v14, v12, v3

    invoke-static/range {v16 .. v17}, Lcom/bytedance/perf/collector/a;->a(J)Z

    move-result v14

    invoke-static {v14}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v14

    aput-object v14, v12, v4

    const-string v14, "s2 pass this method[%s], isIn [%b] "

    invoke-static {v13, v14, v12}, Lcom/bytedance/apm/logging/g;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_5

    :cond_8
    invoke-static/range {v16 .. v17}, Lcom/bytedance/perf/collector/a;->a(J)Z

    move-result v12

    if-eqz v12, :cond_a

    invoke-static/range {v16 .. v17}, Lcom/bytedance/perf/collector/a;->getMethodId(J)I

    move-result v12

    int-to-long v12, v12

    int-to-long v14, v5

    cmp-long v18, v12, v14

    if-nez v18, :cond_9

    invoke-virtual {v6}, Ljava/util/LinkedList;->clear()V

    const/4 v10, 0x0

    :cond_9
    add-int/2addr v10, v4

    invoke-static/range {v16 .. v17}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    invoke-virtual {v6, v12}, Ljava/util/LinkedList;->push(Ljava/lang/Object;)V

    goto :goto_5

    :cond_a
    invoke-static/range {v16 .. v17}, Lcom/bytedance/perf/collector/a;->getMethodId(J)I

    move-result v12

    invoke-virtual {v6}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v13

    if-nez v13, :cond_11

    invoke-virtual {v6}, Ljava/util/LinkedList;->pop()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Long;

    invoke-virtual {v13}, Ljava/lang/Long;->longValue()J

    move-result-wide v18

    add-int/lit8 v10, v10, -0x1

    new-instance v13, Ljava/util/LinkedList;

    invoke-direct {v13}, Ljava/util/LinkedList;-><init>()V

    invoke-static/range {v18 .. v19}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-virtual {v13, v7}, Ljava/util/LinkedList;->push(Ljava/lang/Object;)V

    :goto_6
    invoke-static/range {v18 .. v19}, Lcom/bytedance/perf/collector/a;->getMethodId(J)I

    move-result v7

    if-eq v7, v12, :cond_c

    invoke-virtual {v6}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_c

    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result v8

    if-eqz v8, :cond_b

    new-array v8, v14, [Ljava/lang/Object;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v8, v3

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v8, v4

    const-string v7, "pop inMethodId[%s] to continue match ouMethodId[%s]"

    invoke-static {v15, v7, v8}, Lcom/bytedance/apm/logging/g;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_b
    invoke-virtual {v6}, Ljava/util/LinkedList;->pop()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Long;

    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v18

    add-int/lit8 v10, v10, -0x1

    invoke-static/range {v18 .. v19}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-virtual {v13, v7}, Ljava/util/LinkedList;->push(Ljava/lang/Object;)V

    goto :goto_6

    :cond_c
    if-eq v7, v12, :cond_d

    if-ne v7, v5, :cond_d

    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    invoke-virtual {v6, v13}, Ljava/util/LinkedList;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {v6}, Ljava/util/LinkedList;->size()I

    move-result v7

    add-int/2addr v10, v7

    goto :goto_8

    :cond_d
    invoke-static/range {v16 .. v17}, Lcom/bytedance/perf/collector/a;->b(J)J

    move-result-wide v7

    invoke-static {}, Lcom/bytedance/apm/block/trace/h;->getDiffTime()J

    move-result-wide v16

    add-long v7, v7, v16

    :goto_7
    invoke-virtual {v13}, Ljava/util/LinkedList;->size()I

    move-result v14

    if-eqz v14, :cond_10

    invoke-virtual {v13}, Ljava/util/LinkedList;->pop()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Long;

    invoke-virtual {v14}, Ljava/lang/Long;->longValue()J

    move-result-wide v16

    invoke-static/range {v16 .. v17}, Lcom/bytedance/perf/collector/a;->b(J)J

    move-result-wide v16

    invoke-static {}, Lcom/bytedance/apm/block/trace/h;->getDiffTime()J

    move-result-wide v18

    add-long v20, v16, v18

    sub-long v3, v7, v20

    const-wide/16 v22, 0x0

    cmp-long v14, v3, v22

    if-gez v14, :cond_f

    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v0, v3

    const-string v2, "[structuredDataToStack] trace during invalid:%d"

    invoke-static {v15, v2, v0}, Lcom/bytedance/apm/logging/g;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_e
    invoke-virtual {v6}, Ljava/util/LinkedList;->clear()V

    invoke-virtual/range {p2 .. p2}, Ljava/util/LinkedList;->clear()V

    return-void

    :cond_f
    new-instance v14, Lcom/bytedance/apm/block/trace/i;

    long-to-int v4, v3

    move-object/from16 v16, v14

    move/from16 v17, v12

    move/from16 v18, v4

    move-wide/from16 v19, v20

    move/from16 v21, v10

    invoke-direct/range {v16 .. v21}, Lcom/bytedance/apm/block/trace/i;-><init>(IIJI)V

    invoke-static {v1, v14}, Lcom/bytedance/perf/collector/a;->a(Ljava/util/LinkedList;Lcom/bytedance/apm/block/trace/i;)I

    const/4 v3, 0x0

    const/4 v4, 0x1

    goto :goto_7

    :cond_10
    :goto_8
    const-wide/16 v22, 0x0

    goto :goto_9

    :cond_11
    move-wide/from16 v22, v7

    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result v3

    if-eqz v3, :cond_12

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Object;

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v7, 0x0

    aput-object v3, v4, v7

    const-string v3, "[structuredDataToStack] method[%s] not found in! "

    invoke-static {v15, v3, v4}, Lcom/bytedance/apm/logging/g;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_12
    :goto_9
    add-int/lit8 v9, v9, 0x1

    move-wide/from16 v7, v22

    const/4 v3, 0x0

    const/4 v4, 0x1

    goto/16 :goto_4

    :cond_13
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "structuredDataToStack inner, result.size: "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual/range {p2 .. p2}, Ljava/util/LinkedList;->size()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/util/LinkedList;->size()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Object;

    invoke-static {v13, v0, v4}, Lcom/bytedance/apm/logging/g;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_14
    :goto_a
    invoke-virtual {v6}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_19

    invoke-virtual {v6}, Ljava/util/LinkedList;->pop()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/bytedance/perf/collector/a;->getMethodId(J)I

    move-result v17

    invoke-static {v3, v4}, Lcom/bytedance/perf/collector/a;->a(J)Z

    move-result v0

    invoke-static {v3, v4}, Lcom/bytedance/perf/collector/a;->b(J)J

    move-result-wide v3

    invoke-static {}, Lcom/bytedance/apm/block/trace/h;->getDiffTime()J

    move-result-wide v7

    add-long v19, v3, v7

    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result v3

    if-eqz v3, :cond_15

    const/4 v3, 0x5

    new-array v3, v3, [Ljava/lang/Object;

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    const/4 v5, 0x1

    aput-object v4, v3, v5

    invoke-static/range {v19 .. v20}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    aput-object v4, v3, v14

    const/4 v4, 0x3

    invoke-static/range {p4 .. p5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-virtual {v6}, Ljava/util/LinkedList;->size()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x4

    aput-object v4, v3, v5

    const-string v4, "[structuredDataToStack] has never out method[%s], isIn:%s, inTime:%s, endTime:%s,rawData size:%s"

    invoke-static {v15, v4, v3}, Lcom/bytedance/apm/logging/g;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_15
    if-nez v0, :cond_16

    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_14

    const/4 v0, 0x1

    new-array v3, v0, [Ljava/lang/Object;

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const-string v4, "[structuredDataToStack] why has out Method[%s]? is wrong! "

    invoke-static {v15, v4, v3}, Lcom/bytedance/apm/logging/g;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_a

    :cond_16
    const/4 v0, 0x1

    const/4 v5, 0x0

    if-lez v2, :cond_17

    const/4 v3, 0x1

    goto :goto_b

    :cond_17
    const/4 v3, 0x0

    :goto_b
    if-eqz v3, :cond_18

    if-gt v10, v2, :cond_14

    :cond_18
    new-instance v3, Lcom/bytedance/apm/block/trace/i;

    sub-long v7, p4, v19

    long-to-int v4, v7

    invoke-virtual {v6}, Ljava/util/LinkedList;->size()I

    move-result v21

    move-object/from16 v16, v3

    move/from16 v18, v4

    invoke-direct/range {v16 .. v21}, Lcom/bytedance/apm/block/trace/i;-><init>(IIJI)V

    invoke-static {v1, v3}, Lcom/bytedance/perf/collector/a;->a(Ljava/util/LinkedList;Lcom/bytedance/apm/block/trace/i;)I

    goto/16 :goto_a

    :cond_19
    new-instance v0, Lcom/bytedance/perf/collector/a$b;

    const/4 v2, 0x0

    invoke-direct {v0, v2, v2}, Lcom/bytedance/perf/collector/a$b;-><init>(Lcom/bytedance/apm/block/trace/i;Lcom/bytedance/perf/collector/a$b;)V

    invoke-static {v1, v0}, Lcom/bytedance/perf/collector/a;->stackToTree(Ljava/util/LinkedList;Lcom/bytedance/perf/collector/a$b;)I

    invoke-virtual/range {p2 .. p2}, Ljava/util/LinkedList;->clear()V

    invoke-static {v0, v1}, Lcom/bytedance/perf/collector/a;->a(Lcom/bytedance/perf/collector/a$b;Ljava/util/LinkedList;)V

    :cond_1a
    :goto_c
    return-void
.end method

.method public static structuredDataToStack([JLjava/util/LinkedList;JI)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([J",
            "Ljava/util/LinkedList<",
            "Lcom/bytedance/apm/block/trace/i;",
            ">;JI)V"
        }
    .end annotation

    const v0, 0xffffe

    const/4 v3, 0x1

    move-object v1, p0

    move-object v2, p1

    move-wide v4, p2

    move v6, p4

    invoke-static/range {v0 .. v6}, Lcom/bytedance/perf/collector/a;->structuredDataToStack(I[JLjava/util/LinkedList;ZJI)V

    return-void
.end method

.method public static structuredDataToStack([JLjava/util/LinkedList;ZJ)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([J",
            "Ljava/util/LinkedList<",
            "Lcom/bytedance/apm/block/trace/i;",
            ">;ZJ)V"
        }
    .end annotation

    const v0, 0xffffe

    const/4 v6, -0x1

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move-wide v4, p3

    invoke-static/range {v0 .. v6}, Lcom/bytedance/perf/collector/a;->structuredDataToStack(I[JLjava/util/LinkedList;ZJI)V

    return-void
.end method

.method public static trimStack(Ljava/util/List;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/bytedance/apm/block/trace/i;",
            ">;I)V"
        }
    .end annotation

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    invoke-interface {p0, v0}, Ljava/util/List;->listIterator(I)Ljava/util/ListIterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/ListIterator;->hasPrevious()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/apm/block/trace/i;

    if-eqz v0, :cond_0

    iget v0, v0, Lcom/bytedance/apm/block/trace/i;->durTime:I

    if-ge v0, p1, :cond_0

    invoke-interface {p0}, Ljava/util/ListIterator;->remove()V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public static trimStack(Ljava/util/List;ILcom/bytedance/perf/collector/a$a;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/bytedance/apm/block/trace/i;",
            ">;I",
            "Lcom/bytedance/perf/collector/a$a;",
            ")V"
        }
    .end annotation

    if-gez p1, :cond_0

    invoke-interface {p0}, Ljava/util/List;->clear()V

    return-void

    :cond_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    :cond_1
    if-le v0, p1, :cond_4

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    invoke-interface {p0, v2}, Ljava/util/List;->listIterator(I)Ljava/util/ListIterator;

    move-result-object v2

    :cond_2
    invoke-interface {v2}, Ljava/util/ListIterator;->hasPrevious()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/bytedance/apm/block/trace/i;

    iget v3, v3, Lcom/bytedance/apm/block/trace/i;->durTime:I

    int-to-long v3, v3

    invoke-interface {p2, v3, v4, v1}, Lcom/bytedance/perf/collector/a$a;->isFilter(JI)Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/ListIterator;->remove()V

    add-int/lit8 v0, v0, -0x1

    if-gt v0, p1, :cond_2

    return-void

    :cond_3
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v1, v1, 0x1

    invoke-interface {p2}, Lcom/bytedance/perf/collector/a$a;->getFilterMaxCount()I

    move-result v2

    if-ge v2, v1, :cond_1

    :cond_4
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    if-le v0, p1, :cond_5

    invoke-interface {p2, p0, v0}, Lcom/bytedance/perf/collector/a$a;->fallback(Ljava/util/List;I)V

    :cond_5
    return-void
.end method
