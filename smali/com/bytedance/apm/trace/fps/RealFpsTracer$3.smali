.class Lcom/bytedance/apm/trace/fps/RealFpsTracer$3;
.super Ljava/lang/Object;
.source "RealFpsTracer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/trace/fps/RealFpsTracer;->a(JJ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/util/List;

.field final synthetic b:Lcom/bytedance/apm/block/trace/c$a;

.field final synthetic c:Lcom/bytedance/apm/trace/fps/RealFpsTracer;


# direct methods
.method constructor <init>(Lcom/bytedance/apm/trace/fps/RealFpsTracer;Ljava/util/List;Lcom/bytedance/apm/block/trace/c$a;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer$3;->c:Lcom/bytedance/apm/trace/fps/RealFpsTracer;

    iput-object p2, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer$3;->a:Ljava/util/List;

    iput-object p3, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer$3;->b:Lcom/bytedance/apm/block/trace/c$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 18

    move-object/from16 v1, p0

    const-string v0, ","

    :try_start_0
    iget-object v2, v1, Lcom/bytedance/apm/trace/fps/RealFpsTracer$3;->a:Ljava/util/List;

    invoke-static {v2}, Lcom/bytedance/apm/util/m;->isEmpty(Ljava/util/List;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/bytedance/apm/util/j;->getFrameIntervalMillis()F

    move-result v2

    invoke-static {}, Lcom/bytedance/apm/util/j;->getRefreshRate()I

    move-result v3

    add-int/lit8 v4, v3, -0x1

    add-int/lit8 v5, v4, 0x0

    const/4 v6, 0x1

    add-int/2addr v5, v6

    new-array v5, v5, [I

    iget-object v7, v1, Lcom/bytedance/apm/trace/fps/RealFpsTracer$3;->a:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_2

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Integer;

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v12

    invoke-static {v12, v2}, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->a(IF)I

    move-result v12

    if-lez v12, :cond_1

    add-int/2addr v9, v12

    :cond_1
    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    invoke-static {v12, v4}, Ljava/lang/Math;->min(II)I

    move-result v12

    invoke-static {v12, v8}, Ljava/lang/Math;->max(II)I

    move-result v12

    aget v13, v5, v12

    add-int/2addr v13, v6

    aput v13, v5, v12

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v11

    div-int/lit8 v11, v11, 0x64

    add-int/2addr v10, v11

    goto :goto_0

    :cond_2
    iget-object v7, v1, Lcom/bytedance/apm/trace/fps/RealFpsTracer$3;->a:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    mul-int/lit8 v7, v7, 0x64

    mul-int v7, v7, v3

    iget-object v11, v1, Lcom/bytedance/apm/trace/fps/RealFpsTracer$3;->a:Ljava/util/List;

    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v11

    add-int/2addr v11, v9

    div-int/2addr v7, v11

    iget-object v11, v1, Lcom/bytedance/apm/trace/fps/RealFpsTracer$3;->c:Lcom/bytedance/apm/trace/fps/RealFpsTracer;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    int-to-double v12, v7

    const-wide/high16 v14, 0x4059000000000000L    # 100.0

    invoke-static {v12, v13}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v12, v14

    double-to-float v7, v12

    :try_start_1
    invoke-static {v11, v7}, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->a(Lcom/bytedance/apm/trace/fps/RealFpsTracer;F)V

    new-instance v15, Lorg/json/JSONObject;

    invoke-direct {v15}, Lorg/json/JSONObject;-><init>()V

    :goto_1
    if-gt v8, v4, :cond_4

    aget v7, v5, v8

    if-lez v7, :cond_3

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    aget v11, v5, v8

    invoke-virtual {v15, v7, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    aget v7, v5, v8

    :cond_3
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    :cond_4
    iget-object v4, v1, Lcom/bytedance/apm/trace/fps/RealFpsTracer$3;->c:Lcom/bytedance/apm/trace/fps/RealFpsTracer;

    invoke-static {v4}, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->c(Lcom/bytedance/apm/trace/fps/RealFpsTracer;)Lcom/bytedance/apm/trace/fps/FpsTracer$b;

    move-result-object v4

    if-eqz v4, :cond_5

    iget-object v4, v1, Lcom/bytedance/apm/trace/fps/RealFpsTracer$3;->c:Lcom/bytedance/apm/trace/fps/RealFpsTracer;

    invoke-static {v4}, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->c(Lcom/bytedance/apm/trace/fps/RealFpsTracer;)Lcom/bytedance/apm/trace/fps/FpsTracer$b;

    move-result-object v4

    invoke-static {v15}, Lcom/bytedance/apm/util/l;->copyJson(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v5

    invoke-interface {v4, v5}, Lcom/bytedance/apm/trace/fps/FpsTracer$b;->dropFrame(Lorg/json/JSONObject;)V

    :cond_5
    iget-object v4, v1, Lcom/bytedance/apm/trace/fps/RealFpsTracer$3;->c:Lcom/bytedance/apm/trace/fps/RealFpsTracer;

    invoke-static {v4}, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->d(Lcom/bytedance/apm/trace/fps/RealFpsTracer;)Lcom/bytedance/apm/trace/fps/FpsTracer$a;

    move-result-object v4

    if-eqz v4, :cond_6

    iget-object v4, v1, Lcom/bytedance/apm/trace/fps/RealFpsTracer$3;->c:Lcom/bytedance/apm/trace/fps/RealFpsTracer;

    invoke-static {v4}, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->d(Lcom/bytedance/apm/trace/fps/RealFpsTracer;)Lcom/bytedance/apm/trace/fps/FpsTracer$a;

    move-result-object v4

    iget-object v5, v1, Lcom/bytedance/apm/trace/fps/RealFpsTracer$3;->b:Lcom/bytedance/apm/block/trace/c$a;

    iget-wide v7, v5, Lcom/bytedance/apm/block/trace/c$a;->blockDuration:J

    iget-object v5, v1, Lcom/bytedance/apm/trace/fps/RealFpsTracer$3;->b:Lcom/bytedance/apm/block/trace/c$a;

    iget v5, v5, Lcom/bytedance/apm/block/trace/c$a;->blockCount:I

    invoke-interface {v4, v7, v8, v5}, Lcom/bytedance/apm/trace/fps/FpsTracer$a;->blockTimeCallBack(JI)V

    :cond_6
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    const-string v5, "scene"

    iget-object v7, v1, Lcom/bytedance/apm/trace/fps/RealFpsTracer$3;->c:Lcom/bytedance/apm/trace/fps/RealFpsTracer;

    invoke-static {v7}, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->e(Lcom/bytedance/apm/trace/fps/RealFpsTracer;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v5, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    const-string v7, "total_scroll_time"

    invoke-virtual {v5, v7, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string/jumbo v7, "velocity"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v11, v1, Lcom/bytedance/apm/trace/fps/RealFpsTracer$3;->c:Lcom/bytedance/apm/trace/fps/RealFpsTracer;

    invoke-static {v11}, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->f(Lcom/bytedance/apm/trace/fps/RealFpsTracer;)F

    move-result v11

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v11, v1, Lcom/bytedance/apm/trace/fps/RealFpsTracer$3;->c:Lcom/bytedance/apm/trace/fps/RealFpsTracer;

    invoke-static {v11}, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->g(Lcom/bytedance/apm/trace/fps/RealFpsTracer;)F

    move-result v11

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v7, "distance"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v11, v1, Lcom/bytedance/apm/trace/fps/RealFpsTracer$3;->c:Lcom/bytedance/apm/trace/fps/RealFpsTracer;

    invoke-static {v11}, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->h(Lcom/bytedance/apm/trace/fps/RealFpsTracer;)F

    move-result v11

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v1, Lcom/bytedance/apm/trace/fps/RealFpsTracer$3;->c:Lcom/bytedance/apm/trace/fps/RealFpsTracer;

    invoke-static {v0}, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->i(Lcom/bytedance/apm/trace/fps/RealFpsTracer;)F

    move-result v0

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v7, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "frame_count"

    iget-object v7, v1, Lcom/bytedance/apm/trace/fps/RealFpsTracer$3;->a:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    invoke-virtual {v5, v0, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v0, "drop_count"

    invoke-virtual {v5, v0, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    iget-object v0, v1, Lcom/bytedance/apm/trace/fps/RealFpsTracer$3;->c:Lcom/bytedance/apm/trace/fps/RealFpsTracer;

    invoke-static {v0}, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->j(Lcom/bytedance/apm/trace/fps/RealFpsTracer;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_7

    const-string v0, "extra"

    iget-object v7, v1, Lcom/bytedance/apm/trace/fps/RealFpsTracer$3;->c:Lcom/bytedance/apm/trace/fps/RealFpsTracer;

    invoke-static {v7}, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->j(Lcom/bytedance/apm/trace/fps/RealFpsTracer;)Lorg/json/JSONObject;

    move-result-object v7

    invoke-virtual {v5, v0, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_7
    int-to-float v0, v10

    div-float/2addr v0, v2

    float-to-int v0, v0

    iget-object v2, v1, Lcom/bytedance/apm/trace/fps/RealFpsTracer$3;->a:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const-string v7, "drop_time_rate"

    int-to-float v2, v2

    const/high16 v8, 0x3f800000    # 1.0f

    mul-float v2, v2, v8

    int-to-float v0, v0

    div-float/2addr v2, v0

    sub-float/2addr v8, v2

    float-to-double v8, v8

    invoke-virtual {v5, v7, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    new-instance v0, Lcom/bytedance/apm/data/type/f;

    const-string v13, "fps_drop"

    iget-object v2, v1, Lcom/bytedance/apm/trace/fps/RealFpsTracer$3;->c:Lcom/bytedance/apm/trace/fps/RealFpsTracer;

    invoke-static {v2}, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->e(Lcom/bytedance/apm/trace/fps/RealFpsTracer;)Ljava/lang/String;

    move-result-object v14

    move-object v12, v0

    move-object/from16 v16, v4

    move-object/from16 v17, v5

    invoke-direct/range {v12 .. v17}, Lcom/bytedance/apm/data/type/f;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    invoke-static {v0, v6}, Lcom/bytedance/apm6/perf/base/c;->wrapFilters(Lcom/bytedance/apm/data/type/f;Z)V

    iget-object v2, v0, Lcom/bytedance/apm/data/type/f;->filters:Lorg/json/JSONObject;

    const-string v4, "refresh_rate"

    invoke-virtual {v2, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    invoke-static {}, Lcom/bytedance/apm/data/pipeline/a;->getInstance()Lcom/bytedance/apm/data/pipeline/a;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/bytedance/apm/data/pipeline/a;->handle(Lcom/bytedance/apm/data/b;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result v2

    if-eqz v2, :cond_8

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_8
    :goto_2
    return-void
.end method
