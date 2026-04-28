.class Lcom/bytedance/apm6/cpu/exception/normal/h;
.super Lcom/bytedance/apm6/cpu/exception/a;
.source "NormalThreadDetectState.java"


# static fields
.field private static final c:J = 0x3e8L

.field private static final d:I = 0x7530

.field private static final e:I = 0x28


# instance fields
.field private f:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation
.end field

.field private g:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/bytedance/apm6/cpu/exception/j;",
            ">;"
        }
    .end annotation
.end field

.field private h:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/bytedance/apm6/cpu/exception/j;",
            ">;"
        }
    .end annotation
.end field

.field private i:Lcom/bytedance/apm6/util/timetask/a;

.field private j:Lcom/bytedance/apm6/cpu/config/c;

.field private k:J

.field private l:Z


# direct methods
.method public constructor <init>(Lcom/bytedance/apm6/cpu/exception/d;)V
    .locals 6

    invoke-direct {p0, p1}, Lcom/bytedance/apm6/cpu/exception/a;-><init>(Lcom/bytedance/apm6/cpu/exception/d;)V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/bytedance/apm6/cpu/exception/normal/h;->k:J

    new-instance p1, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {p1}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object p1, p0, Lcom/bytedance/apm6/cpu/exception/normal/h;->f:Ljava/util/List;

    new-instance p1, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {p1}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object p1, p0, Lcom/bytedance/apm6/cpu/exception/normal/h;->h:Ljava/util/List;

    new-instance p1, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {p1}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object p1, p0, Lcom/bytedance/apm6/cpu/exception/normal/h;->g:Ljava/util/List;

    new-instance p1, Lcom/bytedance/apm6/cpu/exception/normal/h$1;

    const-wide/16 v2, 0x0

    const-wide/16 v4, 0x3e8

    move-object v0, p1

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/bytedance/apm6/cpu/exception/normal/h$1;-><init>(Lcom/bytedance/apm6/cpu/exception/normal/h;JJ)V

    iput-object p1, p0, Lcom/bytedance/apm6/cpu/exception/normal/h;->i:Lcom/bytedance/apm6/util/timetask/a;

    return-void
.end method

.method private a()V
    .locals 6

    invoke-static {}, Lcom/bytedance/apm6/cpu/exception/b;->isNeedSkipJudge()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/bytedance/apm6/cpu/exception/normal/h;->f()V

    iget-object v0, p0, Lcom/bytedance/apm6/cpu/exception/normal/h;->a:Lcom/bytedance/apm6/cpu/exception/d;

    invoke-virtual {v0}, Lcom/bytedance/apm6/cpu/exception/d;->onProcessDetect()V

    return-void

    :cond_0
    invoke-direct {p0}, Lcom/bytedance/apm6/cpu/exception/normal/h;->e()Z

    move-result v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iget-wide v3, p0, Lcom/bytedance/apm6/cpu/exception/normal/h;->k:J

    sub-long/2addr v1, v3

    invoke-direct {p0}, Lcom/bytedance/apm6/cpu/exception/normal/h;->b()J

    move-result-wide v3

    cmp-long v5, v1, v3

    if-ltz v5, :cond_1

    invoke-direct {p0}, Lcom/bytedance/apm6/cpu/exception/normal/h;->d()V

    return-void

    :cond_1
    if-nez v0, :cond_2

    const-string v0, "not over process threshold"

    invoke-virtual {p0, v0}, Lcom/bytedance/apm6/cpu/exception/normal/h;->a(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/bytedance/apm6/cpu/exception/normal/h;->g:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void

    :cond_2
    invoke-direct {p0}, Lcom/bytedance/apm6/cpu/exception/normal/h;->c()V

    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm6/cpu/exception/normal/h;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/apm6/cpu/exception/normal/h;->a()V

    return-void
.end method

.method private b()J
    .locals 2

    const-wide/16 v0, 0x7530

    return-wide v0
.end method

.method private c()V
    .locals 13

    iget-object v0, p0, Lcom/bytedance/apm6/cpu/exception/normal/h;->g:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    iget-object v1, p0, Lcom/bytedance/apm6/cpu/exception/normal/h;->g:Ljava/util/List;

    invoke-static {v0, v1}, Lcom/bytedance/apm6/cpu/exception/i;->getThreadInfo(ILjava/util/List;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "over process threshold, first collect thread info, list size: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/bytedance/apm6/cpu/exception/normal/h;->g:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/bytedance/apm6/cpu/exception/normal/h;->a(Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    iget-object v1, p0, Lcom/bytedance/apm6/cpu/exception/normal/h;->g:Ljava/util/List;

    iget-object v2, p0, Lcom/bytedance/apm6/cpu/exception/normal/h;->j:Lcom/bytedance/apm6/cpu/config/c;

    invoke-virtual {v2}, Lcom/bytedance/apm6/cpu/config/c;->getMaxThreadCpuRate()D

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Lcom/bytedance/apm6/cpu/exception/i;->filterThreads(ILjava/util/List;D)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "over process threshold, second collect thread info, list size after filter is: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/bytedance/apm6/cpu/exception/normal/h;->g:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/bytedance/apm6/cpu/exception/normal/h;->a(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/bytedance/apm6/cpu/exception/normal/h;->g:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    iget-object v0, p0, Lcom/bytedance/apm6/cpu/exception/normal/h;->g:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/16 v1, 0xa

    if-le v0, v1, :cond_2

    iget-object v0, p0, Lcom/bytedance/apm6/cpu/exception/normal/h;->g:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void

    :cond_2
    invoke-static {}, Lcom/bytedance/apm6/cpu/exception/c;->getInstance()Lcom/bytedance/apm6/cpu/exception/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm6/cpu/exception/c;->needFetchStack()Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getThreadGroup()Ljava/lang/ThreadGroup;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ThreadGroup;->activeCount()I

    move-result v1

    div-int/lit8 v2, v1, 0x2

    add-int/2addr v1, v2

    new-array v2, v1, [Ljava/lang/Thread;

    invoke-virtual {v0, v2}, Ljava/lang/ThreadGroup;->enumerate([Ljava/lang/Thread;)I

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v1, :cond_c

    aget-object v5, v2, v4

    if-nez v5, :cond_3

    goto/16 :goto_5

    :cond_3
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v6

    if-ne v5, v6, :cond_4

    goto/16 :goto_4

    :cond_4
    iget-object v6, p0, Lcom/bytedance/apm6/cpu/exception/normal/h;->g:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->listIterator()Ljava/util/ListIterator;

    move-result-object v6

    :cond_5
    :goto_1
    invoke-interface {v6}, Ljava/util/ListIterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_b

    invoke-interface {v6}, Ljava/util/ListIterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/bytedance/apm6/cpu/exception/j;

    if-nez v7, :cond_6

    goto :goto_1

    :cond_6
    invoke-virtual {v7}, Lcom/bytedance/apm6/cpu/exception/j;->getThreadName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_7

    invoke-virtual {v5}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    const/16 v9, 0xf

    if-le v8, v9, :cond_5

    invoke-virtual {v7}, Lcom/bytedance/apm6/cpu/exception/j;->getThreadName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10, v3, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_5

    :cond_7
    invoke-virtual {v7}, Lcom/bytedance/apm6/cpu/exception/j;->getThreadId()I

    move-result v6

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v8

    if-ne v6, v8, :cond_8

    iget-object v6, p0, Lcom/bytedance/apm6/cpu/exception/normal/h;->j:Lcom/bytedance/apm6/cpu/config/c;

    invoke-virtual {v6}, Lcom/bytedance/apm6/cpu/config/c;->isCollectMainThread()Z

    move-result v6

    if-nez v6, :cond_8

    goto :goto_4

    :cond_8
    invoke-virtual {v5}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v5

    array-length v6, v5

    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_2
    const/4 v10, 0x1

    if-ge v8, v6, :cond_a

    aget-object v11, v5, v8

    add-int/2addr v9, v10

    const-string v12, "\tat "

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, "."

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, "("

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StackTraceElement;->getFileName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, ":"

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StackTraceElement;->getLineNumber()I

    move-result v11

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, ")\n"

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v11, 0x28

    if-le v9, v11, :cond_9

    goto :goto_3

    :cond_9
    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    :cond_a
    :goto_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v5}, Lcom/bytedance/apm6/cpu/exception/j;->setStack(Ljava/lang/String;)V

    invoke-virtual {v7}, Lcom/bytedance/apm6/cpu/exception/j;->getCpuUsage()D

    move-result-wide v5

    iget-object v8, p0, Lcom/bytedance/apm6/cpu/exception/normal/h;->j:Lcom/bytedance/apm6/cpu/config/c;

    invoke-virtual {v8}, Lcom/bytedance/apm6/cpu/config/c;->getMaxThreadCpuRate()D

    move-result-wide v8

    div-double/2addr v5, v8

    new-array v8, v10, [Ljava/lang/Object;

    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v5

    aput-object v5, v8, v3

    const-string v5, "%.2f"

    invoke-static {v5, v8}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v5}, Lcom/bytedance/apm6/cpu/exception/j;->setWeight(Ljava/lang/String;)V

    iget-object v5, p0, Lcom/bytedance/apm6/cpu/exception/normal/h;->h:Ljava/util/List;

    invoke-interface {v5, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->setLength(I)V

    :cond_b
    :goto_4
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_0

    :cond_c
    :goto_5
    iget-object v0, p0, Lcom/bytedance/apm6/cpu/exception/normal/h;->g:Ljava/util/List;

    new-instance v1, Lcom/bytedance/apm6/cpu/exception/normal/h$2;

    invoke-direct {v1, p0}, Lcom/bytedance/apm6/cpu/exception/normal/h$2;-><init>(Lcom/bytedance/apm6/cpu/exception/normal/h;)V

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iget-object v1, p0, Lcom/bytedance/apm6/cpu/exception/normal/h;->g:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_d

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bytedance/apm6/cpu/exception/j;

    new-instance v3, Lcom/bytedance/apm6/service/perf/a$a;

    invoke-virtual {v2}, Lcom/bytedance/apm6/cpu/exception/j;->getThreadName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2}, Lcom/bytedance/apm6/cpu/exception/j;->getCpuUsage()D

    move-result-wide v5

    invoke-virtual {v2}, Lcom/bytedance/apm6/cpu/exception/j;->getThreadId()I

    move-result v2

    invoke-direct {v3, v4, v5, v6, v2}, Lcom/bytedance/apm6/service/perf/a$a;-><init>(Ljava/lang/String;DI)V

    invoke-virtual {v0, v3}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    goto :goto_6

    :cond_d
    invoke-static {}, Lcom/bytedance/apm6/cpu/service/a;->getInstance()Lcom/bytedance/apm6/cpu/service/a;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/bytedance/apm6/cpu/service/a;->refreshExceptionTopThreadData(Ljava/util/LinkedList;)V

    iget-object v0, p0, Lcom/bytedance/apm6/cpu/exception/normal/h;->g:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void
.end method

.method private d()V
    .locals 15

    iget-object v0, p0, Lcom/bytedance/apm6/cpu/exception/normal/h;->f:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_14

    iget-object v0, p0, Lcom/bytedance/apm6/cpu/exception/normal/h;->h:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_6

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm6/cpu/exception/normal/h;->f:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const-wide/16 v1, 0x0

    move-wide v3, v1

    move-wide v8, v3

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Double;

    invoke-virtual {v5}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v5

    cmpg-double v7, v8, v5

    if-gez v7, :cond_1

    move-wide v8, v5

    :cond_1
    add-double/2addr v3, v5

    goto :goto_0

    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "report exception data, exception thread size is: "

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, p0, Lcom/bytedance/apm6/cpu/exception/normal/h;->h:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/bytedance/apm6/cpu/exception/normal/h;->a(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/bytedance/apm6/cpu/exception/normal/h;->f:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    int-to-double v5, v0

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    div-double v6, v3, v5

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    invoke-static {}, Lcom/bytedance/apm6/cpu/exception/b;->getCacheScene()Ljava/lang/String;

    move-result-object v3

    const-string v4, "#"

    invoke-virtual {v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    iget-boolean v5, p0, Lcom/bytedance/apm6/cpu/exception/normal/h;->l:Z

    const/4 v10, 0x0

    if-eqz v5, :cond_6

    iget-object v5, p0, Lcom/bytedance/apm6/cpu/exception/normal/h;->j:Lcom/bytedance/apm6/cpu/config/c;

    invoke-virtual {v5}, Lcom/bytedance/apm6/cpu/config/c;->getBackSceneMaxSpeedMap()Ljava/util/Map;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Map;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_a

    array-length v5, v3

    :goto_1
    if-ge v10, v5, :cond_a

    aget-object v11, v3, v10

    iget-object v12, p0, Lcom/bytedance/apm6/cpu/exception/normal/h;->j:Lcom/bytedance/apm6/cpu/config/c;

    invoke-virtual {v12}, Lcom/bytedance/apm6/cpu/config/c;->getBackSceneMaxSpeedMap()Ljava/util/Map;

    move-result-object v12

    invoke-interface {v12, v11}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_3

    goto :goto_2

    :cond_3
    iget-object v12, p0, Lcom/bytedance/apm6/cpu/exception/normal/h;->j:Lcom/bytedance/apm6/cpu/config/c;

    invoke-virtual {v12}, Lcom/bytedance/apm6/cpu/config/c;->getBackSceneMaxSpeedMap()Ljava/util/Map;

    move-result-object v12

    invoke-interface {v12, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Double;

    invoke-virtual {v12}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v12

    cmpg-double v14, v12, v1

    if-gez v14, :cond_4

    goto :goto_2

    :cond_4
    cmpl-double v14, v6, v12

    if-lez v14, :cond_5

    invoke-interface {v0, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_5
    :goto_2
    add-int/lit8 v10, v10, 0x1

    goto :goto_1

    :cond_6
    iget-object v5, p0, Lcom/bytedance/apm6/cpu/exception/normal/h;->j:Lcom/bytedance/apm6/cpu/config/c;

    invoke-virtual {v5}, Lcom/bytedance/apm6/cpu/config/c;->getForeSceneMaxSpeedMap()Ljava/util/Map;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Map;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_a

    array-length v5, v3

    :goto_3
    if-ge v10, v5, :cond_a

    aget-object v11, v3, v10

    iget-object v12, p0, Lcom/bytedance/apm6/cpu/exception/normal/h;->j:Lcom/bytedance/apm6/cpu/config/c;

    invoke-virtual {v12}, Lcom/bytedance/apm6/cpu/config/c;->getForeSceneMaxSpeedMap()Ljava/util/Map;

    move-result-object v12

    invoke-interface {v12, v11}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_7

    goto :goto_4

    :cond_7
    iget-object v12, p0, Lcom/bytedance/apm6/cpu/exception/normal/h;->j:Lcom/bytedance/apm6/cpu/config/c;

    invoke-virtual {v12}, Lcom/bytedance/apm6/cpu/config/c;->getForeSceneMaxSpeedMap()Ljava/util/Map;

    move-result-object v12

    invoke-interface {v12, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Double;

    invoke-virtual {v12}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v12

    cmpg-double v14, v12, v1

    if-gez v14, :cond_8

    goto :goto_4

    :cond_8
    cmpl-double v14, v6, v12

    if-lez v14, :cond_9

    invoke-interface {v0, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_9
    :goto_4
    add-int/lit8 v10, v10, 0x1

    goto :goto_3

    :cond_a
    invoke-static {}, Lcom/bytedance/apm6/cpu/exception/c;->getInstance()Lcom/bytedance/apm6/cpu/exception/c;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/apm6/cpu/exception/c;->needFetchStack()Z

    move-result v1

    if-eqz v1, :cond_13

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_c

    iget-boolean v1, p0, Lcom/bytedance/apm6/cpu/exception/normal/h;->l:Z

    if-eqz v1, :cond_b

    iget-object v1, p0, Lcom/bytedance/apm6/cpu/exception/normal/h;->j:Lcom/bytedance/apm6/cpu/config/c;

    invoke-virtual {v1}, Lcom/bytedance/apm6/cpu/config/c;->getMaxProcessBackCpuSpeed()D

    move-result-wide v1

    cmpl-double v3, v6, v1

    if-gtz v3, :cond_c

    :cond_b
    iget-boolean v1, p0, Lcom/bytedance/apm6/cpu/exception/normal/h;->l:Z

    if-nez v1, :cond_13

    iget-object v1, p0, Lcom/bytedance/apm6/cpu/exception/normal/h;->j:Lcom/bytedance/apm6/cpu/config/c;

    invoke-virtual {v1}, Lcom/bytedance/apm6/cpu/config/c;->getMaxProcessForeCpuSpeed()D

    move-result-wide v1

    cmpl-double v3, v6, v1

    if-lez v3, :cond_13

    :cond_c
    invoke-static {}, Lcom/bytedance/apm6/cpu/exception/c;->getInstance()Lcom/bytedance/apm6/cpu/exception/c;

    move-result-object v1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lcom/bytedance/apm6/cpu/exception/c;->setLastExceptionTimestamp(J)V

    invoke-static {}, Lcom/bytedance/apm6/cpu/exception/c;->getInstance()Lcom/bytedance/apm6/cpu/exception/c;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/apm6/cpu/exception/c;->getExceptionListener()Lcom/bytedance/apm6/cpu/a$c;

    move-result-object v1

    if-eqz v1, :cond_d

    invoke-interface {v1, v6, v7}, Lcom/bytedance/apm6/cpu/a$c;->onException(D)V

    :cond_d
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_10

    iget-boolean v0, p0, Lcom/bytedance/apm6/cpu/exception/normal/h;->l:Z

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/bytedance/apm6/cpu/exception/normal/h;->j:Lcom/bytedance/apm6/cpu/config/c;

    invoke-virtual {v0}, Lcom/bytedance/apm6/cpu/config/c;->getMaxProcessBackCpuSpeed()D

    move-result-wide v0

    cmpl-double v2, v6, v0

    if-lez v2, :cond_e

    const-string v0, "apm_max_background"

    goto :goto_5

    :cond_e
    iget-boolean v0, p0, Lcom/bytedance/apm6/cpu/exception/normal/h;->l:Z

    if-nez v0, :cond_f

    iget-object v0, p0, Lcom/bytedance/apm6/cpu/exception/normal/h;->j:Lcom/bytedance/apm6/cpu/config/c;

    invoke-virtual {v0}, Lcom/bytedance/apm6/cpu/config/c;->getMaxProcessForeCpuSpeed()D

    move-result-wide v0

    cmpl-double v2, v6, v0

    if-lez v2, :cond_f

    const-string v0, "apm_max_foreground"

    goto :goto_5

    :cond_f
    const-string v0, ""

    goto :goto_5

    :cond_10
    invoke-interface {v0}, Ljava/util/List;->toArray()[Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0, v4}, Lcom/bytedance/apm6/util/g;->arrayToString([Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-boolean v1, p0, Lcom/bytedance/apm6/cpu/exception/normal/h;->l:Z

    if-eqz v1, :cond_11

    iget-object v1, p0, Lcom/bytedance/apm6/cpu/exception/normal/h;->j:Lcom/bytedance/apm6/cpu/config/c;

    invoke-virtual {v1}, Lcom/bytedance/apm6/cpu/config/c;->getMaxProcessBackCpuSpeed()D

    move-result-wide v1

    cmpl-double v3, v6, v1

    if-lez v3, :cond_11

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "#apm_max_background"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_5

    :cond_11
    iget-boolean v1, p0, Lcom/bytedance/apm6/cpu/exception/normal/h;->l:Z

    if-nez v1, :cond_12

    iget-object v1, p0, Lcom/bytedance/apm6/cpu/exception/normal/h;->j:Lcom/bytedance/apm6/cpu/config/c;

    invoke-virtual {v1}, Lcom/bytedance/apm6/cpu/config/c;->getMaxProcessForeCpuSpeed()D

    move-result-wide v1

    cmpl-double v3, v6, v1

    if-lez v3, :cond_12

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "#apm_max_foreground"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_12
    :goto_5
    move-object v11, v0

    new-instance v0, Lcom/bytedance/apm6/cpu/exception/normal/b;

    iget-object v10, p0, Lcom/bytedance/apm6/cpu/exception/normal/h;->h:Ljava/util/List;

    iget-boolean v12, p0, Lcom/bytedance/apm6/cpu/exception/normal/h;->l:Z

    move-object v5, v0

    invoke-direct/range {v5 .. v12}, Lcom/bytedance/apm6/cpu/exception/normal/b;-><init>(DDLjava/util/List;Ljava/lang/String;Z)V

    invoke-static {v0}, Lcom/bytedance/apm6/monitor/b;->record(Lcom/bytedance/apm6/monitor/c;)V

    :cond_13
    invoke-direct {p0}, Lcom/bytedance/apm6/cpu/exception/normal/h;->f()V

    iget-object v0, p0, Lcom/bytedance/apm6/cpu/exception/normal/h;->a:Lcom/bytedance/apm6/cpu/exception/d;

    invoke-virtual {v0}, Lcom/bytedance/apm6/cpu/exception/d;->onCoolDown()V

    return-void

    :cond_14
    :goto_6
    const-string v0, "finish collect, but no exception thread is found"

    invoke-virtual {p0, v0}, Lcom/bytedance/apm6/cpu/exception/normal/h;->a(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/bytedance/apm6/cpu/exception/normal/h;->f()V

    iget-object v0, p0, Lcom/bytedance/apm6/cpu/exception/normal/h;->a:Lcom/bytedance/apm6/cpu/exception/d;

    invoke-virtual {v0}, Lcom/bytedance/apm6/cpu/exception/d;->onProcessDetect()V

    return-void
.end method

.method private e()Z
    .locals 4

    invoke-static {}, Lcom/bytedance/apm6/cpu/exception/e;->collectSpeed()D

    move-result-wide v0

    iget-object v2, p0, Lcom/bytedance/apm6/cpu/exception/normal/h;->f:Ljava/util/List;

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v2, p0, Lcom/bytedance/apm6/cpu/exception/normal/h;->j:Lcom/bytedance/apm6/cpu/config/c;

    iget-boolean v3, p0, Lcom/bytedance/apm6/cpu/exception/normal/h;->l:Z

    invoke-static {v2, v0, v1, v3}, Lcom/bytedance/apm6/cpu/exception/b;->judge(Lcom/bytedance/apm6/cpu/config/c;DZ)Z

    move-result v0

    return v0
.end method

.method private f()V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm6/cpu/exception/normal/h;->f:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    iget-object v0, p0, Lcom/bytedance/apm6/cpu/exception/normal/h;->h:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    iget-object v0, p0, Lcom/bytedance/apm6/cpu/exception/normal/h;->g:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/bytedance/apm6/cpu/exception/normal/h;->k:J

    sget-object v0, Lcom/bytedance/apm6/util/timetask/c;->IO:Lcom/bytedance/apm6/util/timetask/c;

    invoke-static {v0}, Lcom/bytedance/apm6/util/timetask/b;->getInstance(Lcom/bytedance/apm6/util/timetask/c;)Lcom/bytedance/apm6/util/timetask/b;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/apm6/cpu/exception/normal/h;->i:Lcom/bytedance/apm6/util/timetask/a;

    invoke-virtual {v0, v1}, Lcom/bytedance/apm6/util/timetask/b;->removeTask(Lcom/bytedance/apm6/util/timetask/a;)V

    return-void
.end method


# virtual methods
.method public onEnterThisState(Lcom/bytedance/apm6/cpu/config/c;Z)V
    .locals 2

    invoke-super {p0, p1, p2}, Lcom/bytedance/apm6/cpu/exception/a;->onEnterThisState(Lcom/bytedance/apm6/cpu/config/c;Z)V

    iput-object p1, p0, Lcom/bytedance/apm6/cpu/exception/normal/h;->j:Lcom/bytedance/apm6/cpu/config/c;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/apm6/cpu/exception/normal/h;->k:J

    iput-boolean p2, p0, Lcom/bytedance/apm6/cpu/exception/normal/h;->l:Z

    sget-object p1, Lcom/bytedance/apm6/util/timetask/c;->IO:Lcom/bytedance/apm6/util/timetask/c;

    invoke-static {p1}, Lcom/bytedance/apm6/util/timetask/b;->getInstance(Lcom/bytedance/apm6/util/timetask/c;)Lcom/bytedance/apm6/util/timetask/b;

    move-result-object p1

    iget-object p2, p0, Lcom/bytedance/apm6/cpu/exception/normal/h;->i:Lcom/bytedance/apm6/util/timetask/a;

    invoke-virtual {p1, p2}, Lcom/bytedance/apm6/util/timetask/b;->sendTask(Lcom/bytedance/apm6/util/timetask/a;)V

    return-void
.end method

.method public onLifeCycleChange(Z)V
    .locals 0

    invoke-super {p0, p1}, Lcom/bytedance/apm6/cpu/exception/a;->onLifeCycleChange(Z)V

    invoke-direct {p0}, Lcom/bytedance/apm6/cpu/exception/normal/h;->f()V

    iget-object p1, p0, Lcom/bytedance/apm6/cpu/exception/normal/h;->a:Lcom/bytedance/apm6/cpu/exception/d;

    invoke-virtual {p1}, Lcom/bytedance/apm6/cpu/exception/d;->onIdle()V

    return-void
.end method

.method public onStopDetect()V
    .locals 0

    invoke-super {p0}, Lcom/bytedance/apm6/cpu/exception/a;->onStopDetect()V

    invoke-direct {p0}, Lcom/bytedance/apm6/cpu/exception/normal/h;->f()V

    return-void
.end method

.method public provideType()Lcom/bytedance/apm6/cpu/exception/h;
    .locals 1

    sget-object v0, Lcom/bytedance/apm6/cpu/exception/h;->THREAD_DETECT:Lcom/bytedance/apm6/cpu/exception/h;

    return-object v0
.end method
