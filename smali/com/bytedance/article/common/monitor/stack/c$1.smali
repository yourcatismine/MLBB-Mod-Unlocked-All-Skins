.class Lcom/bytedance/article/common/monitor/stack/c$1;
.super Ljava/lang/Object;
.source "ExceptionMonitorManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/article/common/monitor/stack/c;->c()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/article/common/monitor/stack/c;


# direct methods
.method constructor <init>(Lcom/bytedance/article/common/monitor/stack/c;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/article/common/monitor/stack/c$1;->a:Lcom/bytedance/article/common/monitor/stack/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    :try_start_0
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    invoke-static {}, Lcom/bytedance/article/common/monitor/stack/c;->a()Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    iget-object v2, p0, Lcom/bytedance/article/common/monitor/stack/c$1;->a:Lcom/bytedance/article/common/monitor/stack/c;

    invoke-static {v2}, Lcom/bytedance/article/common/monitor/stack/c;->a(Lcom/bytedance/article/common/monitor/stack/c;)Ljava/util/LinkedList;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/LinkedList;->addAll(Ljava/util/Collection;)Z

    iget-object v2, p0, Lcom/bytedance/article/common/monitor/stack/c$1;->a:Lcom/bytedance/article/common/monitor/stack/c;

    invoke-static {v2}, Lcom/bytedance/article/common/monitor/stack/c;->a(Lcom/bytedance/article/common/monitor/stack/c;)Ljava/util/LinkedList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/LinkedList;->clear()V

    iget-object v2, p0, Lcom/bytedance/article/common/monitor/stack/c$1;->a:Lcom/bytedance/article/common/monitor/stack/c;

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lcom/bytedance/article/common/monitor/stack/c;->a(Lcom/bytedance/article/common/monitor/stack/c;I)I

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    :cond_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    :cond_1
    :goto_0
    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_2

    invoke-virtual {v0}, Ljava/util/LinkedList;->poll()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/bytedance/article/common/monitor/stack/h;

    if-eqz v3, :cond_1

    new-instance v4, Lorg/json/JSONObject;

    iget-object v3, v3, Lcom/bytedance/article/common/monitor/stack/h;->value:Ljava/lang/String;

    invoke-direct {v4, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    :cond_2
    const-string v0, "data"

    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/bytedance/article/common/monitor/stack/c$1;->a:Lcom/bytedance/article/common/monitor/stack/c;

    invoke-static {v0}, Lcom/bytedance/article/common/monitor/stack/c;->b(Lcom/bytedance/article/common/monitor/stack/c;)Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/bytedance/article/common/monitor/stack/c$1;->a:Lcom/bytedance/article/common/monitor/stack/c;

    invoke-static {}, Lcom/bytedance/apm/c;->getHeader()Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/bytedance/article/common/monitor/stack/c;->a(Lcom/bytedance/article/common/monitor/stack/c;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    :cond_3
    const-string v0, "header"

    iget-object v2, p0, Lcom/bytedance/article/common/monitor/stack/c$1;->a:Lcom/bytedance/article/common/monitor/stack/c;

    invoke-static {v2}, Lcom/bytedance/article/common/monitor/stack/c;->b(Lcom/bytedance/article/common/monitor/stack/c;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/bytedance/article/common/monitor/stack/c$1;->a:Lcom/bytedance/article/common/monitor/stack/c;

    invoke-static {}, Lcom/bytedance/article/common/monitor/stack/c;->b()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v2, v1}, Lcom/bytedance/article/common/monitor/stack/c;->a(Lcom/bytedance/article/common/monitor/stack/c;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_1

    :catchall_0
    move-exception v0

    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_1
    return-void
.end method
