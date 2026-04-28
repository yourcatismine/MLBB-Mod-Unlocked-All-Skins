.class public final Lcom/bytedance/perf/collector/a$b;
.super Ljava/lang/Object;
.source "TraceDataUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/perf/collector/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field a:Lcom/bytedance/apm/block/trace/i;

.field b:Lcom/bytedance/perf/collector/a$b;

.field c:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lcom/bytedance/perf/collector/a$b;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lcom/bytedance/apm/block/trace/i;Lcom/bytedance/perf/collector/a$b;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/perf/collector/a$b;->c:Ljava/util/LinkedList;

    iput-object p1, p0, Lcom/bytedance/perf/collector/a$b;->a:Lcom/bytedance/apm/block/trace/i;

    iput-object p2, p0, Lcom/bytedance/perf/collector/a$b;->b:Lcom/bytedance/perf/collector/a$b;

    return-void
.end method

.method private a()I
    .locals 1

    iget-object v0, p0, Lcom/bytedance/perf/collector/a$b;->a:Lcom/bytedance/apm/block/trace/i;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    iget v0, v0, Lcom/bytedance/apm/block/trace/i;->depth:I

    :goto_0
    return v0
.end method

.method static synthetic a(Lcom/bytedance/perf/collector/a$b;)I
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/perf/collector/a$b;->a()I

    move-result p0

    return p0
.end method

.method static synthetic a(Lcom/bytedance/perf/collector/a$b;Lcom/bytedance/perf/collector/a$b;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/bytedance/perf/collector/a$b;->b(Lcom/bytedance/perf/collector/a$b;)V

    return-void
.end method

.method private b(Lcom/bytedance/perf/collector/a$b;)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/perf/collector/a$b;->c:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->addFirst(Ljava/lang/Object;)V

    return-void
.end method

.method private b()Z
    .locals 1

    iget-object v0, p0, Lcom/bytedance/perf/collector/a$b;->c:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v0

    return v0
.end method
