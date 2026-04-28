.class Lcom/bytedance/apm6/cpu/collect/d$2;
.super Ljava/lang/Object;
.source "CpuDataCollector.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm6/cpu/collect/d;->a(FLjava/util/Map;Ljava/util/Map;Lcom/bytedance/watson/assist/api/c$a;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/bytedance/apm6/service/perf/a$a;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/apm6/cpu/collect/d;


# direct methods
.method constructor <init>(Lcom/bytedance/apm6/cpu/collect/d;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm6/cpu/collect/d$2;->a:Lcom/bytedance/apm6/cpu/collect/d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/bytedance/apm6/service/perf/a$a;Lcom/bytedance/apm6/service/perf/a$a;)I
    .locals 4

    invoke-virtual {p2}, Lcom/bytedance/apm6/service/perf/a$a;->getCpuUsage()D

    move-result-wide v0

    const-wide/high16 v2, 0x4059000000000000L    # 100.0

    mul-double v0, v0, v2

    invoke-virtual {p1}, Lcom/bytedance/apm6/service/perf/a$a;->getCpuUsage()D

    move-result-wide p1

    mul-double p1, p1, v2

    sub-double/2addr v0, p1

    double-to-int p1, v0

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    check-cast p1, Lcom/bytedance/apm6/service/perf/a$a;

    check-cast p2, Lcom/bytedance/apm6/service/perf/a$a;

    invoke-virtual {p0, p1, p2}, Lcom/bytedance/apm6/cpu/collect/d$2;->compare(Lcom/bytedance/apm6/service/perf/a$a;Lcom/bytedance/apm6/service/perf/a$a;)I

    move-result p1

    return p1
.end method
