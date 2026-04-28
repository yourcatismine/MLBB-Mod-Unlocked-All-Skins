.class public Lcom/bytedance/apm/trace/fps/a;
.super Ljava/lang/Object;
.source "FpsAggregateManger.java"

# interfaces
.implements Lcom/bytedance/apm/thread/b$b;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/apm/trace/fps/a$b;,
        Lcom/bytedance/apm/trace/fps/a$a;
    }
.end annotation


# static fields
.field private static final a:Ljava/lang/String; = "FpsAggregateManger"

.field private static final d:J = 0x1d4c0L


# instance fields
.field private b:Z

.field private final c:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/bytedance/apm/trace/fps/a$a;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/trace/fps/a;->c:Ljava/util/HashMap;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/apm/trace/fps/a;->b:Z

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/bytedance/apm/thread/b;->addTimeTask(Lcom/bytedance/apm/thread/b$b;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/bytedance/apm/trace/fps/a$1;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/apm/trace/fps/a;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm/trace/fps/a;)Ljava/util/HashMap;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/trace/fps/a;->c:Ljava/util/HashMap;

    return-object p0
.end method

.method public static getInstance()Lcom/bytedance/apm/trace/fps/a;
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/trace/fps/a$b;->a()Lcom/bytedance/apm/trace/fps/a;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public aggregate(Ljava/lang/String;F)V
    .locals 2

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v0

    new-instance v1, Lcom/bytedance/apm/trace/fps/a$1;

    invoke-direct {v1, p0, p1, p2}, Lcom/bytedance/apm/trace/fps/a$1;-><init>(Lcom/bytedance/apm/trace/fps/a;Ljava/lang/String;F)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/thread/b;->post(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onTimeEvent(J)V
    .locals 12

    iget-object v0, p0, Lcom/bytedance/apm/trace/fps/a;->c:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_6

    iget-object v0, p0, Lcom/bytedance/apm/trace/fps/a;->c:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-static {}, Lcom/bytedance/apm/util/j;->getRefreshRate()I

    move-result v1

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    move-object v6, v3

    check-cast v6, Ljava/lang/String;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bytedance/apm/trace/fps/a$a;

    invoke-virtual {v2, p1, p2}, Lcom/bytedance/apm/trace/fps/a$a;->a(J)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    invoke-virtual {v2}, Lcom/bytedance/apm/trace/fps/a$a;->a()F

    move-result v2

    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result v3

    const/4 v10, 0x0

    const/4 v11, 0x1

    if-eqz v3, :cond_1

    sget-object v3, Lcom/bytedance/apm/logging/b;->TAG_PERF:Ljava/lang/String;

    new-array v4, v11, [Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v7, "aggregate fps: "

    invoke-direct {v5, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " , value: "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v10

    invoke-static {v3, v4}, Lcom/bytedance/apm/logging/e;->i(Ljava/lang/String;[Ljava/lang/String;)V

    :cond_1
    const/4 v3, 0x0

    cmpg-float v3, v2, v3

    if-gtz v3, :cond_2

    goto :goto_0

    :cond_2
    int-to-float v3, v1

    cmpl-float v4, v2, v3

    if-lez v4, :cond_3

    move v2, v3

    :cond_3
    :try_start_0
    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "fps"

    float-to-double v4, v2

    invoke-virtual {v7, v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "scene"

    invoke-virtual {v8, v2, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance v2, Lcom/bytedance/apm/data/type/f;

    const-string v5, "fps"

    const/4 v9, 0x0

    move-object v4, v2

    invoke-direct/range {v4 .. v9}, Lcom/bytedance/apm/data/type/f;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    invoke-static {v2, v11}, Lcom/bytedance/apm6/perf/base/c;->wrapFilters(Lcom/bytedance/apm/data/type/f;Z)V

    iget-object v3, v2, Lcom/bytedance/apm/data/type/f;->filters:Lorg/json/JSONObject;

    const-string v4, "refresh_rate"

    invoke-virtual {v3, v4, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    iget-boolean v4, p0, Lcom/bytedance/apm/trace/fps/a;->b:Z

    if-eqz v4, :cond_5

    iput-boolean v10, p0, Lcom/bytedance/apm/trace/fps/a;->b:Z

    const-string v4, "device_max_refresh_rate"

    invoke-static {}, Lcom/bytedance/apm/util/j;->getDeviceMaxRefreshRate()I

    move-result v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v4, "refresh_rate_restricted"

    invoke-static {}, Lcom/bytedance/apm/util/j;->isUsingMaxRefreshRate()Z

    move-result v5

    if-nez v5, :cond_4

    const/4 v10, 0x1

    :cond_4
    invoke-virtual {v3, v4, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    :cond_5
    invoke-static {}, Lcom/bytedance/apm/data/pipeline/a;->getInstance()Lcom/bytedance/apm/data/pipeline/a;

    move-result-object v3

    invoke-virtual {v3, v2}, Lcom/bytedance/apm/data/pipeline/a;->handle(Lcom/bytedance/apm/data/b;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_0

    :catch_0
    nop

    goto/16 :goto_0

    :cond_6
    return-void
.end method
