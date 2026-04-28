.class Lcom/bytedance/apm/perf/memory/a$1;
.super Lcom/bytedance/apm/perf/memory/utils/d;
.source "DetectActivityLeakTask.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/perf/memory/a;->a(Landroid/app/Application;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/apm/perf/memory/a;


# direct methods
.method constructor <init>(Lcom/bytedance/apm/perf/memory/a;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/perf/memory/a$1;->a:Lcom/bytedance/apm/perf/memory/a;

    invoke-direct {p0}, Lcom/bytedance/apm/perf/memory/utils/d;-><init>()V

    return-void
.end method


# virtual methods
.method public onActivityDestroyed(Landroid/app/Activity;)V
    .locals 7

    const-string v0, "activity_leak_switch"

    invoke-static {v0}, Lcom/bytedance/apm/samplers/c;->getServiceSwitch(Ljava/lang/String;)Z

    move-result v0

    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    const-string v4, "DetectActivityLeakTask"

    if-eqz v1, :cond_0

    new-array v1, v3, [Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "activity_leak_switch : "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v1, v2

    invoke-static {v4, v1}, Lcom/bytedance/apm/logging/e;->i(Ljava/lang/String;[Ljava/lang/String;)V

    :cond_0
    if-eqz v0, :cond_2

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/apm/perf/memory/a$1;->a:Lcom/bytedance/apm/perf/memory/a;

    invoke-static {v1}, Lcom/bytedance/apm/perf/memory/a;->a(Lcom/bytedance/apm/perf/memory/a;)Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    new-instance v1, Lcom/bytedance/apm/perf/memory/utils/b;

    iget-object v5, p0, Lcom/bytedance/apm/perf/memory/a$1;->a:Lcom/bytedance/apm/perf/memory/a;

    invoke-static {v5}, Lcom/bytedance/apm/perf/memory/a;->b(Lcom/bytedance/apm/perf/memory/a;)Ljava/lang/ref/ReferenceQueue;

    move-result-object v5

    const-string v6, ""

    invoke-direct {v1, p1, v0, v6, v5}, Lcom/bytedance/apm/perf/memory/utils/b;-><init>(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/ref/ReferenceQueue;)V

    iget-object v0, p0, Lcom/bytedance/apm/perf/memory/a$1;->a:Lcom/bytedance/apm/perf/memory/a;

    invoke-static {v0, p1}, Lcom/bytedance/apm/perf/memory/a;->a(Lcom/bytedance/apm/perf/memory/a;Landroid/app/Activity;)Ljava/lang/String;

    move-result-object p1

    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_1

    new-array v0, v3, [Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "Wait Check Leak:"

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v0, v2

    invoke-static {v4, v0}, Lcom/bytedance/apm/logging/e;->i(Ljava/lang/String;[Ljava/lang/String;)V

    :cond_1
    iget-object v0, p0, Lcom/bytedance/apm/perf/memory/a$1;->a:Lcom/bytedance/apm/perf/memory/a;

    invoke-static {v0, v1, p1}, Lcom/bytedance/apm/perf/memory/a;->a(Lcom/bytedance/apm/perf/memory/a;Lcom/bytedance/apm/perf/memory/utils/b;Ljava/lang/String;)V

    :cond_2
    return-void
.end method
