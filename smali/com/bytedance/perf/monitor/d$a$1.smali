.class Lcom/bytedance/perf/monitor/d$a$1;
.super Ljava/lang/Object;
.source "EvilMethodTracer.java"

# interfaces
.implements Lcom/bytedance/perf/collector/a$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/perf/monitor/d$a;->a()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/perf/monitor/d$a;


# direct methods
.method constructor <init>(Lcom/bytedance/perf/monitor/d$a;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/perf/monitor/d$a$1;->a:Lcom/bytedance/perf/monitor/d$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public fallback(Ljava/util/List;I)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/bytedance/apm/block/trace/i;",
            ">;I)V"
        }
    .end annotation

    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result v0

    const/16 v1, 0x1e

    if-eqz v0, :cond_0

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v0, v2

    const/4 v2, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v0, v2

    const/4 v2, 0x2

    aput-object p1, v0, v2

    const-string v2, "EvilMethodTracer"

    const-string v3, "[fallback] size:%s targetSize:%s stack:%s"

    invoke-static {v2, v3, v0}, Lcom/bytedance/apm/logging/g;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_0
    invoke-static {p2, v1}, Ljava/lang/Math;->min(II)I

    move-result p2

    invoke-interface {p1, p2}, Ljava/util/List;->listIterator(I)Ljava/util/ListIterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    invoke-interface {p1}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public getFilterMaxCount()I
    .locals 1

    const/16 v0, 0x3c

    return v0
.end method

.method public isFilter(JI)Z
    .locals 2

    mul-int/lit8 p3, p3, 0x5

    int-to-long v0, p3

    cmp-long p3, p1, v0

    if-gez p3, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
