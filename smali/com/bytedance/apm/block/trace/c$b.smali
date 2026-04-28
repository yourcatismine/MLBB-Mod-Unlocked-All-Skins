.class Lcom/bytedance/apm/block/trace/c$b;
.super Ljava/lang/Object;
.source "FrameTracer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/apm/block/trace/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "b"
.end annotation


# instance fields
.field a:Ljava/lang/String;

.field b:J

.field c:I

.field d:I

.field e:[I

.field f:I

.field final synthetic g:Lcom/bytedance/apm/block/trace/c;


# direct methods
.method constructor <init>(Lcom/bytedance/apm/block/trace/c;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/block/trace/c$b;->g:Lcom/bytedance/apm/block/trace/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    iput p1, p0, Lcom/bytedance/apm/block/trace/c$b;->c:I

    iput-object p2, p0, Lcom/bytedance/apm/block/trace/c$b;->a:Ljava/lang/String;

    invoke-static {}, Lcom/bytedance/apm/util/j;->getRefreshRate()I

    move-result p2

    add-int/lit8 p2, p2, -0x1

    iput p2, p0, Lcom/bytedance/apm/block/trace/c$b;->f:I

    sub-int/2addr p2, p1

    add-int/lit8 p2, p2, 0x1

    new-array p1, p2, [I

    iput-object p1, p0, Lcom/bytedance/apm/block/trace/c$b;->e:[I

    return-void
.end method


# virtual methods
.method a()V
    .locals 12

    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    :try_start_0
    invoke-static {}, Lcom/bytedance/apm/util/j;->getFrameIntervalMillis()F

    move-result v3

    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    const/4 v4, 0x0

    :goto_0
    iget v5, p0, Lcom/bytedance/apm/block/trace/c$b;->f:I

    if-gt v4, v5, :cond_1

    iget-object v5, p0, Lcom/bytedance/apm/block/trace/c$b;->e:[I

    aget v5, v5, v4

    if-lez v5, :cond_0

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lcom/bytedance/apm/block/trace/c$b;->e:[I

    aget v6, v6, v4

    invoke-virtual {v7, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    iget v4, p0, Lcom/bytedance/apm/block/trace/c$b;->c:I

    mul-int/lit8 v4, v4, 0x64

    invoke-static {}, Lcom/bytedance/apm/util/j;->getRefreshRate()I

    move-result v5

    mul-int v4, v4, v5

    iget v5, p0, Lcom/bytedance/apm/block/trace/c$b;->c:I

    iget v6, p0, Lcom/bytedance/apm/block/trace/c$b;->d:I

    add-int/2addr v5, v6

    div-int/2addr v4, v5

    invoke-static {}, Lcom/bytedance/apm/trace/fps/a;->getInstance()Lcom/bytedance/apm/trace/fps/a;

    move-result-object v5

    iget-object v6, p0, Lcom/bytedance/apm/block/trace/c$b;->a:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    int-to-double v8, v4

    const-wide/high16 v10, 0x4059000000000000L    # 100.0

    invoke-static {v8, v9}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v8, v10

    double-to-float v4, v8

    :try_start_1
    invoke-virtual {v5, v6, v4}, Lcom/bytedance/apm/trace/fps/a;->aggregate(Ljava/lang/String;F)V

    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8}, Lorg/json/JSONObject;-><init>()V

    const-string v4, "scene"

    iget-object v5, p0, Lcom/bytedance/apm/block/trace/c$b;->a:Ljava/lang/String;

    invoke-virtual {v8, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance v9, Lorg/json/JSONObject;

    invoke-direct {v9}, Lorg/json/JSONObject;-><init>()V

    const-string v4, "total_scroll_time"

    iget-wide v5, p0, Lcom/bytedance/apm/block/trace/c$b;->b:J

    invoke-virtual {v9, v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    iget-wide v4, p0, Lcom/bytedance/apm/block/trace/c$b;->b:J

    long-to-float v4, v4

    div-float/2addr v4, v3

    float-to-int v3, v4

    const-string v4, "drop_time_rate"

    iget v5, p0, Lcom/bytedance/apm/block/trace/c$b;->c:I

    int-to-float v5, v5

    const/high16 v6, 0x3f800000    # 1.0f

    mul-float v5, v5, v6

    int-to-float v3, v3

    div-float/2addr v5, v3

    sub-float/2addr v6, v5

    float-to-double v5, v6

    invoke-virtual {v9, v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v3, "refresh_rate"

    iget v4, p0, Lcom/bytedance/apm/block/trace/c$b;->f:I

    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v9, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    invoke-static {}, Lcom/bytedance/apm/data/pipeline/a;->getInstance()Lcom/bytedance/apm/data/pipeline/a;

    move-result-object v3

    new-instance v10, Lcom/bytedance/apm/data/type/f;

    const-string v5, "fps_drop"

    iget-object v6, p0, Lcom/bytedance/apm/block/trace/c$b;->a:Ljava/lang/String;

    move-object v4, v10

    invoke-direct/range {v4 .. v9}, Lcom/bytedance/apm/data/type/f;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    invoke-virtual {v3, v10}, Lcom/bytedance/apm/data/pipeline/a;->handle(Lcom/bytedance/apm/data/b;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    iput v2, p0, Lcom/bytedance/apm/block/trace/c$b;->c:I

    iput v2, p0, Lcom/bytedance/apm/block/trace/c$b;->d:I

    iput-wide v0, p0, Lcom/bytedance/apm/block/trace/c$b;->b:J

    return-void
.end method

.method a(JJ)V
    .locals 3

    invoke-static {}, Lcom/bytedance/apm/util/j;->getFrameIntervalMillis()F

    move-result v0

    iget-wide v1, p0, Lcom/bytedance/apm/block/trace/c$b;->b:J

    sub-long/2addr p3, p1

    add-long/2addr v1, p3

    iput-wide v1, p0, Lcom/bytedance/apm/block/trace/c$b;->b:J

    long-to-float p1, p3

    div-float/2addr p1, v0

    float-to-int p1, p1

    const/4 p2, 0x0

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    iget p2, p0, Lcom/bytedance/apm/block/trace/c$b;->f:I

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    iget-object p2, p0, Lcom/bytedance/apm/block/trace/c$b;->e:[I

    aget p3, p2, p1

    add-int/lit8 p3, p3, 0x1

    aput p3, p2, p1

    iget p2, p0, Lcom/bytedance/apm/block/trace/c$b;->d:I

    add-int/2addr p2, p1

    iput p2, p0, Lcom/bytedance/apm/block/trace/c$b;->d:I

    iget p1, p0, Lcom/bytedance/apm/block/trace/c$b;->c:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/bytedance/apm/block/trace/c$b;->c:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "visibleScene="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/bytedance/apm/block/trace/c$b;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", sumFrame="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/bytedance/apm/block/trace/c$b;->c:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", sumDroppedFrames="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/bytedance/apm/block/trace/c$b;->d:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", sumFrameCost="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm/block/trace/c$b;->b:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", dropLevel="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/apm/block/trace/c$b;->e:[I

    invoke-static {v1}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
