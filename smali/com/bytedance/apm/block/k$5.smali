.class Lcom/bytedance/apm/block/k$5;
.super Ljava/lang/Object;
.source "StackThread.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/block/k;->b()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:J

.field final synthetic b:Lcom/bytedance/apm/block/k;


# direct methods
.method constructor <init>(Lcom/bytedance/apm/block/k;J)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/block/k$5;->b:Lcom/bytedance/apm/block/k;

    iput-wide p2, p0, Lcom/bytedance/apm/block/k$5;->a:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    iget-object v0, p0, Lcom/bytedance/apm/block/k$5;->b:Lcom/bytedance/apm/block/k;

    iget-wide v1, p0, Lcom/bytedance/apm/block/k$5;->a:J

    invoke-static {v0, v1, v2}, Lcom/bytedance/apm/block/k;->a(Lcom/bytedance/apm/block/k;J)V

    iget-object v0, p0, Lcom/bytedance/apm/block/k$5;->b:Lcom/bytedance/apm/block/k;

    invoke-static {v0}, Lcom/bytedance/apm/block/k;->i(Lcom/bytedance/apm/block/k;)Ljava/util/LinkedList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/apm/data/type/d;

    :try_start_0
    invoke-virtual {v1}, Lcom/bytedance/apm/data/type/d;->getLogJson()Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "filters"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "before_anr"

    const-string v4, "true"

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v1}, Lcom/bytedance/apm/data/type/d;->forceSample()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    invoke-static {}, Lcom/bytedance/apm/data/pipeline/a;->getInstance()Lcom/bytedance/apm/data/pipeline/a;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/bytedance/apm/data/pipeline/a;->handle(Lcom/bytedance/apm/data/b;)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/block/k$5;->b:Lcom/bytedance/apm/block/k;

    invoke-static {v0}, Lcom/bytedance/apm/block/k;->i(Lcom/bytedance/apm/block/k;)Ljava/util/LinkedList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/LinkedList;->clear()V

    return-void
.end method
