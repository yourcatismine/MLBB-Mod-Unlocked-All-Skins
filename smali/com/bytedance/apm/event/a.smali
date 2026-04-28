.class public Lcom/bytedance/apm/event/a;
.super Lcom/bytedance/apm6/perf/base/model/b;
.source "FpsDropEvent.java"


# static fields
.field public static final MIN_DROP_FRAME:I = 0x0

.field private static final j:Ljava/lang/String; = "fps_drop"

.field private static final k:Ljava/lang/String; = "scene"

.field private static final l:Ljava/lang/String; = "total_scroll_time"

.field private static final m:Ljava/lang/String; = "drop_time_rate"

.field private static final n:Ljava/lang/String; = "refresh_rate"


# instance fields
.field private o:I

.field private p:[I

.field private q:I

.field private r:Ljava/lang/String;

.field private s:J


# direct methods
.method public constructor <init>(I[IILjava/lang/String;J)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/apm6/perf/base/model/b;-><init>()V

    iput p1, p0, Lcom/bytedance/apm/event/a;->o:I

    iput-object p2, p0, Lcom/bytedance/apm/event/a;->p:[I

    iput p3, p0, Lcom/bytedance/apm/event/a;->q:I

    iput-object p4, p0, Lcom/bytedance/apm/event/a;->r:Ljava/lang/String;

    iput-wide p5, p0, Lcom/bytedance/apm/event/a;->s:J

    return-void
.end method


# virtual methods
.method protected a()Ljava/lang/String;
    .locals 1

    const-string v0, "fps_drop"

    return-object v0
.end method

.method protected b()Lorg/json/JSONObject;
    .locals 4

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const/4 v1, 0x0

    :goto_0
    iget v2, p0, Lcom/bytedance/apm/event/a;->o:I

    if-gt v1, v2, :cond_1

    iget-object v2, p0, Lcom/bytedance/apm/event/a;->p:[I

    aget v2, v2, v1

    if-lez v2, :cond_0

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/bytedance/apm/event/a;->p:[I

    aget v3, v3, v1

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :catchall_0
    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method protected c()Lorg/json/JSONObject;
    .locals 3

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "scene"

    iget-object v2, p0, Lcom/bytedance/apm/event/a;->r:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    const/4 v0, 0x0

    return-object v0
.end method

.method protected d()Lorg/json/JSONObject;
    .locals 5

    :try_start_0
    invoke-static {}, Lcom/bytedance/apm/util/j;->getFrameIntervalMillis()F

    move-result v0

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "total_scroll_time"

    iget-wide v3, p0, Lcom/bytedance/apm/event/a;->s:J

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    iget-wide v2, p0, Lcom/bytedance/apm/event/a;->s:J

    long-to-float v2, v2

    div-float/2addr v2, v0

    float-to-int v0, v2

    const-string v2, "drop_time_rate"

    iget v3, p0, Lcom/bytedance/apm/event/a;->q:I

    int-to-float v3, v3

    const/high16 v4, 0x3f800000    # 1.0f

    mul-float v3, v3, v4

    int-to-float v0, v0

    div-float/2addr v3, v0

    sub-float/2addr v4, v3

    float-to-double v3, v4

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v0, "refresh_rate"

    iget v2, p0, Lcom/bytedance/apm/event/a;->o:I

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    invoke-super {p0}, Lcom/bytedance/apm6/perf/base/model/b;->d()Lorg/json/JSONObject;

    move-result-object v0

    return-object v0
.end method

.method protected getFilters()Lorg/json/JSONObject;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public isValid()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method
