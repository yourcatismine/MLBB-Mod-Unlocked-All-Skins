.class Lcom/bytedance/apm/perf/memory/a$2;
.super Ljava/lang/Object;
.source "DetectActivityLeakTask.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/perf/memory/a;->a(Lcom/bytedance/apm/perf/memory/utils/b;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/apm/perf/memory/utils/b;

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Lcom/bytedance/apm/perf/memory/a;


# direct methods
.method constructor <init>(Lcom/bytedance/apm/perf/memory/a;Lcom/bytedance/apm/perf/memory/utils/b;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/perf/memory/a$2;->c:Lcom/bytedance/apm/perf/memory/a;

    iput-object p2, p0, Lcom/bytedance/apm/perf/memory/a$2;->a:Lcom/bytedance/apm/perf/memory/utils/b;

    iput-object p3, p0, Lcom/bytedance/apm/perf/memory/a$2;->b:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    const-string v0, "No Leak:"

    const-string v1, "No Leak First Check:"

    :try_start_0
    iget-object v2, p0, Lcom/bytedance/apm/perf/memory/a$2;->c:Lcom/bytedance/apm/perf/memory/a;

    invoke-static {v2}, Lcom/bytedance/apm/perf/memory/a;->c(Lcom/bytedance/apm/perf/memory/a;)V

    iget-object v2, p0, Lcom/bytedance/apm/perf/memory/a$2;->c:Lcom/bytedance/apm/perf/memory/a;

    iget-object v3, p0, Lcom/bytedance/apm/perf/memory/a$2;->a:Lcom/bytedance/apm/perf/memory/utils/b;

    invoke-static {v2, v3}, Lcom/bytedance/apm/perf/memory/a;->a(Lcom/bytedance/apm/perf/memory/a;Lcom/bytedance/apm/perf/memory/utils/b;)Z

    move-result v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v3, 0x0

    const/4 v4, 0x1

    const-string v5, "DetectActivityLeakTask"

    if-eqz v2, :cond_1

    :try_start_1
    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    new-array v0, v4, [Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/bytedance/apm/perf/memory/a$2;->b:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v3

    invoke-static {v5, v0}, Lcom/bytedance/apm/logging/e;->d(Ljava/lang/String;[Ljava/lang/String;)V

    :cond_0
    return-void

    :cond_1
    iget-object v1, p0, Lcom/bytedance/apm/perf/memory/a$2;->c:Lcom/bytedance/apm/perf/memory/a;

    invoke-static {v1}, Lcom/bytedance/apm/perf/memory/a;->d(Lcom/bytedance/apm/perf/memory/a;)Lcom/bytedance/apm/config/b;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/apm/config/b;->isGcDetect()Z

    move-result v1

    if-eqz v1, :cond_4

    iget-object v1, p0, Lcom/bytedance/apm/perf/memory/a$2;->c:Lcom/bytedance/apm/perf/memory/a;

    invoke-static {v1}, Lcom/bytedance/apm/perf/memory/a;->e(Lcom/bytedance/apm/perf/memory/a;)V

    iget-object v1, p0, Lcom/bytedance/apm/perf/memory/a$2;->c:Lcom/bytedance/apm/perf/memory/a;

    invoke-static {v1}, Lcom/bytedance/apm/perf/memory/a;->c(Lcom/bytedance/apm/perf/memory/a;)V

    iget-object v1, p0, Lcom/bytedance/apm/perf/memory/a$2;->c:Lcom/bytedance/apm/perf/memory/a;

    iget-object v2, p0, Lcom/bytedance/apm/perf/memory/a$2;->a:Lcom/bytedance/apm/perf/memory/utils/b;

    invoke-static {v1, v2}, Lcom/bytedance/apm/perf/memory/a;->a(Lcom/bytedance/apm/perf/memory/a;Lcom/bytedance/apm/perf/memory/utils/b;)Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result v1

    if-eqz v1, :cond_2

    new-array v1, v4, [Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/bytedance/apm/perf/memory/a$2;->b:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v1, v3

    invoke-static {v5, v1}, Lcom/bytedance/apm/logging/e;->d(Ljava/lang/String;[Ljava/lang/String;)V

    :cond_2
    return-void

    :cond_3
    iget-object v0, p0, Lcom/bytedance/apm/perf/memory/a$2;->c:Lcom/bytedance/apm/perf/memory/a;

    iget-object v1, p0, Lcom/bytedance/apm/perf/memory/a$2;->a:Lcom/bytedance/apm/perf/memory/utils/b;

    iget-object v2, p0, Lcom/bytedance/apm/perf/memory/a$2;->b:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/bytedance/apm/perf/memory/a;->b(Lcom/bytedance/apm/perf/memory/a;Lcom/bytedance/apm/perf/memory/utils/b;Ljava/lang/String;)V

    goto :goto_0

    :cond_4
    iget-object v0, p0, Lcom/bytedance/apm/perf/memory/a$2;->c:Lcom/bytedance/apm/perf/memory/a;

    iget-object v1, p0, Lcom/bytedance/apm/perf/memory/a$2;->a:Lcom/bytedance/apm/perf/memory/utils/b;

    iget-object v2, p0, Lcom/bytedance/apm/perf/memory/a$2;->b:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/bytedance/apm/perf/memory/a;->b(Lcom/bytedance/apm/perf/memory/a;Lcom/bytedance/apm/perf/memory/utils/b;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method
