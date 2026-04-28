.class final Lcom/bytedance/apm/perf/j$1;
.super Ljava/lang/Object;
.source "ThreadCollector.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/perf/j;->reportThreadCount(Ljava/lang/String;Z)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic a:Z

.field final synthetic b:[I

.field final synthetic c:Ljava/lang/String;

.field final synthetic d:I

.field final synthetic e:Ljava/lang/ThreadGroup;


# direct methods
.method constructor <init>(Z[ILjava/lang/String;ILjava/lang/ThreadGroup;)V
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm/perf/j$1;->a:Z

    iput-object p2, p0, Lcom/bytedance/apm/perf/j$1;->b:[I

    iput-object p3, p0, Lcom/bytedance/apm/perf/j$1;->c:Ljava/lang/String;

    iput p4, p0, Lcom/bytedance/apm/perf/j$1;->d:I

    iput-object p5, p0, Lcom/bytedance/apm/perf/j$1;->e:Ljava/lang/ThreadGroup;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    iget-boolean v0, p0, Lcom/bytedance/apm/perf/j$1;->a:Z

    const-string v1, "thread"

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/bytedance/apm/perf/j$1;->b:[I

    aget v0, v0, v3

    invoke-static {}, Lcom/bytedance/apm/perf/j;->g()I

    move-result v4

    if-lt v0, v4, :cond_4

    invoke-static {}, Lcom/bytedance/apm/perf/j;->h()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/perf/j$1;->b:[I

    aget v4, v0, v3

    div-int/lit8 v5, v4, 0x2

    add-int/2addr v4, v5

    new-array v4, v4, [Ljava/lang/Thread;

    iget-object v5, p0, Lcom/bytedance/apm/perf/j$1;->e:Ljava/lang/ThreadGroup;

    invoke-virtual {v5, v4}, Ljava/lang/ThreadGroup;->enumerate([Ljava/lang/Thread;)I

    move-result v5

    aput v5, v0, v3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v5, 0x0

    :goto_0
    iget-object v6, p0, Lcom/bytedance/apm/perf/j$1;->b:[I

    aget v6, v6, v3

    if-ge v5, v6, :cond_2

    aget-object v6, v4, v5

    invoke-virtual {v6}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_1

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ","

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_2
    :try_start_0
    iget-object v3, p0, Lcom/bytedance/apm/perf/j$1;->c:Ljava/lang/String;

    iget v4, p0, Lcom/bytedance/apm/perf/j$1;->d:I

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v4, v6, v0}, Lcom/bytedance/apm/perf/j;->a(Ljava/lang/String;IILjava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-static {}, Lcom/bytedance/apm/data/pipeline/a;->getInstance()Lcom/bytedance/apm/data/pipeline/a;

    move-result-object v3

    new-instance v4, Lcom/bytedance/apm/data/type/f;

    invoke-direct {v4, v1, v2, v2, v0}, Lcom/bytedance/apm/data/type/f;-><init>(Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    invoke-virtual {v3, v4}, Lcom/bytedance/apm/data/pipeline/a;->handle(Lcom/bytedance/apm/data/b;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_3
    return-void

    :cond_4
    :goto_1
    :try_start_1
    iget-object v0, p0, Lcom/bytedance/apm/perf/j$1;->c:Ljava/lang/String;

    iget v4, p0, Lcom/bytedance/apm/perf/j$1;->d:I

    iget-object v5, p0, Lcom/bytedance/apm/perf/j$1;->b:[I

    aget v3, v5, v3

    invoke-static {v0, v4, v3, v2}, Lcom/bytedance/apm/perf/j;->a(Ljava/lang/String;IILjava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_5

    invoke-static {}, Lcom/bytedance/apm/data/pipeline/a;->getInstance()Lcom/bytedance/apm/data/pipeline/a;

    move-result-object v3

    new-instance v4, Lcom/bytedance/apm/data/type/f;

    invoke-direct {v4, v1, v2, v2, v0}, Lcom/bytedance/apm/data/type/f;-><init>(Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    invoke-virtual {v3, v4}, Lcom/bytedance/apm/data/pipeline/a;->handle(Lcom/bytedance/apm/data/b;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    :cond_5
    return-void
.end method
