.class public Lcom/bytedance/perf/monitor/b;
.super Ljava/lang/Object;
.source "AnrEntryManager.java"


# static fields
.field public static FOUND_DURATION:J = 0x927c0L

.field public static MAX_ANR_SIZE:I = 0x3

.field public static MAX_QUEUE_SIZE:I = 0xa

.field public static mAnrEntries:Ljava/util/concurrent/LinkedBlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/LinkedBlockingQueue<",
            "Lcom/bytedance/perf/monitor/a;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    sget v1, Lcom/bytedance/perf/monitor/b;->MAX_QUEUE_SIZE:I

    invoke-direct {v0, v1}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>(I)V

    sput-object v0, Lcom/bytedance/perf/monitor/b;->mAnrEntries:Ljava/util/concurrent/LinkedBlockingQueue;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a(Lcom/bytedance/perf/monitor/a;)Z
    .locals 1

    sget-object v0, Lcom/bytedance/perf/monitor/b;->mAnrEntries:Ljava/util/concurrent/LinkedBlockingQueue;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    if-eqz p0, :cond_1

    const/4 p0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static clear()V
    .locals 1

    sget-object v0, Lcom/bytedance/perf/monitor/b;->mAnrEntries:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->clear()V

    return-void
.end method

.method public static getCostTop2Stack(Lcom/bytedance/perf/monitor/a;)Ljava/lang/String;
    .locals 4

    invoke-static {p0}, Lcom/bytedance/perf/monitor/b;->a(Lcom/bytedance/perf/monitor/a;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/bytedance/perf/monitor/a;->stack:Ljava/lang/String;

    return-object p0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    if-nez p0, :cond_1

    const-string p0, ""

    goto :goto_0

    :cond_1
    iget-object p0, p0, Lcom/bytedance/perf/monitor/a;->stack:Ljava/lang/String;

    :goto_0
    invoke-direct {v0, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    sget-object v1, Lcom/bytedance/perf/monitor/b;->mAnrEntries:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v1}, Ljava/util/concurrent/LinkedBlockingQueue;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_2
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bytedance/perf/monitor/a;

    if-eqz v2, :cond_2

    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_3
    invoke-static {p0}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    sget v1, Lcom/bytedance/perf/monitor/b;->MAX_ANR_SIZE:I

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/4 v2, 0x0

    :goto_2
    add-int/lit8 v3, v1, -0x1

    if-ge v2, v3, :cond_5

    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_4

    const-string v3, "\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/bytedance/perf/monitor/a;

    iget-object v3, v3, Lcom/bytedance/perf/monitor/a;->stack:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_5
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static putAnr(Lcom/bytedance/perf/monitor/a;)V
    .locals 2

    sget-object v0, Lcom/bytedance/perf/monitor/b;->mAnrEntries:Ljava/util/concurrent/LinkedBlockingQueue;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    sget v1, Lcom/bytedance/perf/monitor/b;->MAX_QUEUE_SIZE:I

    invoke-direct {v0, v1}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>(I)V

    sput-object v0, Lcom/bytedance/perf/monitor/b;->mAnrEntries:Ljava/util/concurrent/LinkedBlockingQueue;

    :cond_0
    :try_start_0
    sget-object v0, Lcom/bytedance/perf/monitor/b;->mAnrEntries:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->size()I

    move-result v0

    sget v1, Lcom/bytedance/perf/monitor/b;->MAX_QUEUE_SIZE:I

    if-ne v0, v1, :cond_1

    sget-object v0, Lcom/bytedance/perf/monitor/b;->mAnrEntries:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->take()Ljava/lang/Object;

    :cond_1
    sget-object v0, Lcom/bytedance/perf/monitor/b;->mAnrEntries:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/LinkedBlockingQueue;->put(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/InterruptedException;->printStackTrace()V

    :goto_0
    return-void
.end method
