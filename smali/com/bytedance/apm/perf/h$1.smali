.class Lcom/bytedance/apm/perf/h$1;
.super Ljava/lang/Object;
.source "StorageCollector.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/perf/h;->a(JJJJ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:J

.field final synthetic b:Ljava/util/List;

.field final synthetic c:Ljava/util/List;

.field final synthetic d:Ljava/util/List;

.field final synthetic e:Lcom/bytedance/apm/perf/h;


# direct methods
.method constructor <init>(Lcom/bytedance/apm/perf/h;JLjava/util/List;Ljava/util/List;Ljava/util/List;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/perf/h$1;->e:Lcom/bytedance/apm/perf/h;

    iput-wide p2, p0, Lcom/bytedance/apm/perf/h$1;->a:J

    iput-object p4, p0, Lcom/bytedance/apm/perf/h$1;->b:Ljava/util/List;

    iput-object p5, p0, Lcom/bytedance/apm/perf/h$1;->c:Ljava/util/List;

    iput-object p6, p0, Lcom/bytedance/apm/perf/h$1;->d:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    iget-object v0, p0, Lcom/bytedance/apm/perf/h$1;->e:Lcom/bytedance/apm/perf/h;

    invoke-static {v0}, Lcom/bytedance/apm/perf/h;->b(Lcom/bytedance/apm/perf/h;)Lcom/bytedance/apm/listener/e;

    move-result-object v1

    iget-object v0, p0, Lcom/bytedance/apm/perf/h$1;->e:Lcom/bytedance/apm/perf/h;

    invoke-static {v0}, Lcom/bytedance/apm/perf/h;->a(Lcom/bytedance/apm/perf/h;)J

    move-result-wide v2

    iget-wide v4, p0, Lcom/bytedance/apm/perf/h$1;->a:J

    iget-object v6, p0, Lcom/bytedance/apm/perf/h$1;->b:Ljava/util/List;

    iget-object v7, p0, Lcom/bytedance/apm/perf/h$1;->c:Ljava/util/List;

    iget-object v8, p0, Lcom/bytedance/apm/perf/h$1;->d:Ljava/util/List;

    invoke-interface/range {v1 .. v8}, Lcom/bytedance/apm/listener/e;->onDetectException(JJLjava/util/List;Ljava/util/List;Ljava/util/List;)V

    return-void
.end method
