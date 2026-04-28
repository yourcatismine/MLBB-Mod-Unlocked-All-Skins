.class Lcom/bytedance/apm/trace/fps/FpsTracer$4;
.super Ljava/lang/Object;
.source "FpsTracer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/trace/fps/FpsTracer;->l()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/util/List;

.field final synthetic b:Lcom/bytedance/apm/trace/fps/FpsTracer;


# direct methods
.method constructor <init>(Lcom/bytedance/apm/trace/fps/FpsTracer;Ljava/util/List;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/trace/fps/FpsTracer$4;->b:Lcom/bytedance/apm/trace/fps/FpsTracer;

    iput-object p2, p0, Lcom/bytedance/apm/trace/fps/FpsTracer$4;->a:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 12

    const-string v0, ","

    :try_start_0
    iget-object v1, p0, Lcom/bytedance/apm/trace/fps/FpsTracer$4;->a:Ljava/util/List;

    invoke-static {v1}, Lcom/bytedance/apm/util/m;->isEmpty(Ljava/util/List;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/bytedance/apm/util/j;->getFrameIntervalMillis()F

    move-result v1

    invoke-static {}, Lcom/bytedance/apm/util/j;->getRefreshRate()I

    move-result v2

    add-int/lit8 v3, v2, -0x1

    add-int/lit8 v4, v3, 0x0

    const/4 v5, 0x1

    add-int/2addr v4, v5

    new-array v4, v4, [I

    iget-object v6, p0, Lcom/bytedance/apm/trace/fps/FpsTracer$4;->a:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_1

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v10

    invoke-static {v10, v1}, Lcom/bytedance/apm/trace/fps/FpsTracer;->a(IF)I

    move-result v10

    invoke-static {v10, v3}, Ljava/lang/Math;->min(II)I

    move-result v10

    invoke-static {v10, v7}, Ljava/lang/Math;->max(II)I

    move-result v10

    aget v11, v4, v10

    add-int/2addr v11, v5

    aput v11, v4, v10

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    div-int/lit8 v9, v9, 0x64

    add-int/2addr v8, v9

    goto :goto_0

    :cond_1
    new-instance v9, Lorg/json/JSONObject;

    invoke-direct {v9}, Lorg/json/JSONObject;-><init>()V

    :goto_1
    if-gt v7, v3, :cond_3

    aget v6, v4, v7

    if-lez v6, :cond_2

    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    aget v10, v4, v7

    invoke-virtual {v9, v6, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    :cond_2
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_3
    iget-object v3, p0, Lcom/bytedance/apm/trace/fps/FpsTracer$4;->b:Lcom/bytedance/apm/trace/fps/FpsTracer;

    invoke-static {v3}, Lcom/bytedance/apm/trace/fps/FpsTracer;->g(Lcom/bytedance/apm/trace/fps/FpsTracer;)Lcom/bytedance/apm/trace/fps/FpsTracer$b;

    move-result-object v3

    if-eqz v3, :cond_4

    iget-object v3, p0, Lcom/bytedance/apm/trace/fps/FpsTracer$4;->b:Lcom/bytedance/apm/trace/fps/FpsTracer;

    invoke-static {v3}, Lcom/bytedance/apm/trace/fps/FpsTracer;->g(Lcom/bytedance/apm/trace/fps/FpsTracer;)Lcom/bytedance/apm/trace/fps/FpsTracer$b;

    move-result-object v3

    invoke-static {v9}, Lcom/bytedance/apm/util/l;->copyJson(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v4

    invoke-interface {v3, v4}, Lcom/bytedance/apm/trace/fps/FpsTracer$b;->dropFrame(Lorg/json/JSONObject;)V

    :cond_4
    new-instance v10, Lorg/json/JSONObject;

    invoke-direct {v10}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "scene"

    iget-object v4, p0, Lcom/bytedance/apm/trace/fps/FpsTracer$4;->b:Lcom/bytedance/apm/trace/fps/FpsTracer;

    invoke-static {v4}, Lcom/bytedance/apm/trace/fps/FpsTracer;->h(Lcom/bytedance/apm/trace/fps/FpsTracer;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v10, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance v11, Lorg/json/JSONObject;

    invoke-direct {v11}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "total_scroll_time"

    invoke-virtual {v11, v3, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string/jumbo v3, "velocity"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, p0, Lcom/bytedance/apm/trace/fps/FpsTracer$4;->b:Lcom/bytedance/apm/trace/fps/FpsTracer;

    invoke-static {v6}, Lcom/bytedance/apm/trace/fps/FpsTracer;->i(Lcom/bytedance/apm/trace/fps/FpsTracer;)F

    move-result v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/bytedance/apm/trace/fps/FpsTracer$4;->b:Lcom/bytedance/apm/trace/fps/FpsTracer;

    invoke-static {v6}, Lcom/bytedance/apm/trace/fps/FpsTracer;->j(Lcom/bytedance/apm/trace/fps/FpsTracer;)F

    move-result v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v11, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "distance"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, p0, Lcom/bytedance/apm/trace/fps/FpsTracer$4;->b:Lcom/bytedance/apm/trace/fps/FpsTracer;

    invoke-static {v6}, Lcom/bytedance/apm/trace/fps/FpsTracer;->k(Lcom/bytedance/apm/trace/fps/FpsTracer;)F

    move-result v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/bytedance/apm/trace/fps/FpsTracer$4;->b:Lcom/bytedance/apm/trace/fps/FpsTracer;

    invoke-static {v0}, Lcom/bytedance/apm/trace/fps/FpsTracer;->l(Lcom/bytedance/apm/trace/fps/FpsTracer;)F

    move-result v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/bytedance/apm/trace/fps/FpsTracer$4;->b:Lcom/bytedance/apm/trace/fps/FpsTracer;

    invoke-static {v0}, Lcom/bytedance/apm/trace/fps/FpsTracer;->m(Lcom/bytedance/apm/trace/fps/FpsTracer;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_5

    const-string v0, "extra"

    iget-object v3, p0, Lcom/bytedance/apm/trace/fps/FpsTracer$4;->b:Lcom/bytedance/apm/trace/fps/FpsTracer;

    invoke-static {v3}, Lcom/bytedance/apm/trace/fps/FpsTracer;->m(Lcom/bytedance/apm/trace/fps/FpsTracer;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v11, v0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_5
    int-to-float v0, v8

    div-float/2addr v0, v1

    float-to-int v0, v0

    iget-object v1, p0, Lcom/bytedance/apm/trace/fps/FpsTracer$4;->a:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const-string v3, "drop_time_rate"

    int-to-float v1, v1

    const/high16 v4, 0x3f800000    # 1.0f

    mul-float v1, v1, v4

    int-to-float v0, v0

    div-float/2addr v1, v0

    sub-float/2addr v4, v1

    float-to-double v0, v4

    invoke-virtual {v11, v3, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    new-instance v0, Lcom/bytedance/apm/data/type/f;

    const-string v7, "fps_drop"

    iget-object v1, p0, Lcom/bytedance/apm/trace/fps/FpsTracer$4;->b:Lcom/bytedance/apm/trace/fps/FpsTracer;

    invoke-static {v1}, Lcom/bytedance/apm/trace/fps/FpsTracer;->h(Lcom/bytedance/apm/trace/fps/FpsTracer;)Ljava/lang/String;

    move-result-object v8

    move-object v6, v0

    invoke-direct/range {v6 .. v11}, Lcom/bytedance/apm/data/type/f;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    invoke-static {v0, v5}, Lcom/bytedance/apm6/perf/base/c;->wrapFilters(Lcom/bytedance/apm/data/type/f;Z)V

    iget-object v1, v0, Lcom/bytedance/apm/data/type/f;->filters:Lorg/json/JSONObject;

    const-string v3, "refresh_rate"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    invoke-static {}, Lcom/bytedance/apm/data/pipeline/a;->getInstance()Lcom/bytedance/apm/data/pipeline/a;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/bytedance/apm/data/pipeline/a;->handle(Lcom/bytedance/apm/data/b;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_6
    :goto_2
    return-void
.end method
