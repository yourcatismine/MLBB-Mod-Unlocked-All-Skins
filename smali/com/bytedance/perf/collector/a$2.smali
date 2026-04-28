.class final Lcom/bytedance/perf/collector/a$2;
.super Ljava/lang/Object;
.source "TraceDataUtils.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/perf/collector/a;->getTreeKey(Ljava/util/List;J)Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/bytedance/apm/block/trace/i;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/bytedance/apm/block/trace/i;Lcom/bytedance/apm/block/trace/i;)I
    .locals 1

    iget v0, p2, Lcom/bytedance/apm/block/trace/i;->depth:I

    add-int/lit8 v0, v0, 0x1

    iget p2, p2, Lcom/bytedance/apm/block/trace/i;->durTime:I

    mul-int v0, v0, p2

    iget p2, p1, Lcom/bytedance/apm/block/trace/i;->depth:I

    add-int/lit8 p2, p2, 0x1

    iget p1, p1, Lcom/bytedance/apm/block/trace/i;->durTime:I

    mul-int p2, p2, p1

    invoke-static {v0, p2}, Ljava/lang/Integer;->compare(II)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    check-cast p1, Lcom/bytedance/apm/block/trace/i;

    check-cast p2, Lcom/bytedance/apm/block/trace/i;

    invoke-virtual {p0, p1, p2}, Lcom/bytedance/perf/collector/a$2;->compare(Lcom/bytedance/apm/block/trace/i;Lcom/bytedance/apm/block/trace/i;)I

    move-result p1

    return p1
.end method
