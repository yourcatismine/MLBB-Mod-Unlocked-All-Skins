.class public Lcom/bytedance/apm/perf/traffic/g;
.super Lcom/bytedance/apm/perf/a;
.source "TrafficCollector.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/apm/perf/traffic/g$a;
    }
.end annotation


# static fields
.field private static final c:Ljava/lang/String; = "TrafficCollector"

.field private static final d:I = -0x1

.field private static n:I = 0x0

.field private static o:I = 0x1

.field private static p:I = 0x2

.field private static r:Ljava/lang/String; = "bg_never_front"


# instance fields
.field private e:J

.field private f:J

.field private g:J

.field private h:J

.field private i:J

.field private j:J

.field private k:J

.field private l:J

.field private m:J

.field private q:I

.field private s:J

.field private t:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/bytedance/apm/util/v<",
            "Ljava/lang/Long;",
            "Ljava/lang/Long;",
            ">;>;"
        }
    .end annotation
.end field

.field private u:J

.field private v:Lcom/bytedance/apm/perf/traffic/h;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    invoke-direct {p0}, Lcom/bytedance/apm/perf/a;-><init>()V

    const-wide/32 v0, 0x1dcd6500

    iput-wide v0, p0, Lcom/bytedance/apm/perf/traffic/g;->e:J

    const-wide/16 v0, 0x1

    iput-wide v0, p0, Lcom/bytedance/apm/perf/traffic/g;->f:J

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/bytedance/apm/perf/traffic/g;->g:J

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/bytedance/apm/perf/traffic/g;->h:J

    iput-wide v0, p0, Lcom/bytedance/apm/perf/traffic/g;->i:J

    iput-wide v0, p0, Lcom/bytedance/apm/perf/traffic/g;->j:J

    iput-wide v0, p0, Lcom/bytedance/apm/perf/traffic/g;->k:J

    iput-wide v0, p0, Lcom/bytedance/apm/perf/traffic/g;->m:J

    sget v0, Lcom/bytedance/apm/perf/traffic/g;->n:I

    iput v0, p0, Lcom/bytedance/apm/perf/traffic/g;->q:I

    const-string v0, "traffic"

    iput-object v0, p0, Lcom/bytedance/apm/perf/traffic/g;->a:Ljava/lang/String;

    invoke-static {}, Lcom/bytedance/apm/perf/traffic/h;->getInstance()Lcom/bytedance/apm/perf/traffic/h;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/apm/perf/traffic/g;->v:Lcom/bytedance/apm/perf/traffic/h;

    invoke-virtual {p0}, Lcom/bytedance/apm/perf/traffic/g;->f()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/perf/traffic/h;->a(Z)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/bytedance/apm/perf/traffic/g$1;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/apm/perf/traffic/g;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm/perf/traffic/g;)Ljava/util/Map;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/perf/traffic/g;->t:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic a(Lcom/bytedance/apm/perf/traffic/g;Ljava/util/Map;)Ljava/util/Map;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/perf/traffic/g;->t:Ljava/util/Map;

    return-object p1
.end method

.method static synthetic a(Lcom/bytedance/apm/perf/traffic/g;Lcom/bytedance/apm/data/type/f;)V
    .locals 0

    invoke-virtual {p0, p1}, Lcom/bytedance/apm/perf/traffic/g;->a(Lcom/bytedance/apm/data/type/f;)V

    return-void
.end method

.method static synthetic b(Lcom/bytedance/apm/perf/traffic/g;)Lcom/bytedance/apm/perf/traffic/h;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/perf/traffic/g;->v:Lcom/bytedance/apm/perf/traffic/h;

    return-object p0
.end method

.method static synthetic c(Lcom/bytedance/apm/perf/traffic/g;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/perf/traffic/g;->a:Ljava/lang/String;

    return-object p0
.end method

.method public static getInstance()Lcom/bytedance/apm/perf/traffic/g;
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/perf/traffic/g$a;->a()Lcom/bytedance/apm/perf/traffic/g;

    move-result-object v0

    return-object v0
.end method

.method public static setCallback(Lcom/bytedance/apm/listener/f;)V
    .locals 0

    return-void
.end method


# virtual methods
.method protected a(Lorg/json/JSONObject;)V
    .locals 4

    invoke-super {p0, p1}, Lcom/bytedance/apm/perf/a;->a(Lorg/json/JSONObject;)V

    const-string v0, "cause_analysis"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    if-eqz v1, :cond_1

    invoke-static {}, Lcom/bytedance/apm/perf/traffic/b;->getInstance()Lcom/bytedance/apm/perf/traffic/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/perf/traffic/b;->start()V

    const-string v0, "exception_threshold_mb"

    const/16 v1, 0x1f4

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    mul-int/lit16 v0, v0, 0x3e8

    mul-int/lit16 v0, v0, 0x3e8

    int-to-long v2, v0

    iput-wide v2, p0, Lcom/bytedance/apm/perf/traffic/g;->e:J

    const-string v0, "exception_threshold_bg_mb"

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    mul-int/lit16 v0, v0, 0x3e8

    mul-int/lit16 v0, v0, 0x3e8

    int-to-long v0, v0

    iput-wide v0, p0, Lcom/bytedance/apm/perf/traffic/g;->f:J

    const-string v0, "high_freq_threshold"

    const/16 v1, 0xc8

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    int-to-long v0, v0

    iput-wide v0, p0, Lcom/bytedance/apm/perf/traffic/g;->s:J

    const-string v0, "large_usage_threshold_mb"

    const-wide/high16 v1, 0x4024000000000000L    # 10.0

    invoke-virtual {p1, v0, v1, v2}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v0

    const-wide v2, 0x408f400000000000L    # 1000.0

    mul-double v0, v0, v2

    mul-double v0, v0, v2

    invoke-static {}, Lcom/bytedance/apm/perf/traffic/b;->getInstance()Lcom/bytedance/apm/perf/traffic/b;

    move-result-object p1

    invoke-virtual {p1, v0, v1}, Lcom/bytedance/apm/perf/traffic/b;->setSingleRequestTrafficThresholdBytes(D)V

    :cond_1
    return-void
.end method

.method protected a()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method protected b()J
    .locals 2

    const-wide/32 v0, 0x927c0

    return-wide v0
.end method

.method public onBackground(Landroid/app/Activity;)V
    .locals 1

    invoke-super {p0, p1}, Lcom/bytedance/apm/perf/a;->onBackground(Landroid/app/Activity;)V

    iget-object p1, p0, Lcom/bytedance/apm/perf/traffic/g;->v:Lcom/bytedance/apm/perf/traffic/h;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/bytedance/apm/perf/traffic/h;->a(Z)V

    return-void
.end method

.method public onFront(Landroid/app/Activity;)V
    .locals 1

    invoke-super {p0, p1}, Lcom/bytedance/apm/perf/a;->onFront(Landroid/app/Activity;)V

    const-string p1, "bg_ever_front"

    sput-object p1, Lcom/bytedance/apm/perf/traffic/g;->r:Ljava/lang/String;

    iget-object p1, p0, Lcom/bytedance/apm/perf/traffic/g;->v:Lcom/bytedance/apm/perf/traffic/h;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/bytedance/apm/perf/traffic/h;->a(Z)V

    return-void
.end method

.method protected onInit()V
    .locals 25

    move-object/from16 v0, p0

    const-string v1, ""

    const-string v2, "biz_usage"

    invoke-static {}, Lcom/bytedance/apm/c;->getContext()Landroid/content/Context;

    move-result-object v3

    const-string v4, "traffic_monitor_info"

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    const-string v4, "init"

    const-wide/16 v5, -0x1

    invoke-interface {v3, v4, v5, v6}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v7

    const-string v9, "init_ts"

    const-wide/16 v10, 0x0

    invoke-interface {v3, v9, v10, v11}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v12

    const-string v14, "usage"

    cmp-long v15, v7, v5

    if-lez v15, :cond_2

    invoke-interface {v3, v14, v10, v11}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v5

    const-string v15, "usage_ts"

    move-object/from16 v16, v1

    invoke-interface {v3, v15, v10, v11}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    move-object/from16 v17, v2

    move-object/from16 v18, v3

    sub-long v2, v5, v7

    cmp-long v19, v2, v10

    if-lez v19, :cond_1

    :try_start_0
    new-instance v10, Lorg/json/JSONObject;

    invoke-direct {v10}, Lorg/json/JSONObject;-><init>()V

    const-string v11, "total_usage"

    invoke-virtual {v10, v11, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "total_usage_duration"

    sub-long v20, v0, v12

    const-wide/16 v22, 0x3e8

    div-long v20, v20, v22

    const-wide/16 v22, 0x3c

    move-object/from16 v24, v10

    div-long v10, v20, v22

    invoke-virtual {v2, v3, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v3, v9, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    invoke-virtual {v3, v15, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_1

    move-object/from16 v1, v17

    move-object/from16 v0, v18

    const-wide/16 v10, 0x0

    :try_start_1
    invoke-interface {v0, v1, v10, v11}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v12

    invoke-virtual {v3, v1, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    invoke-virtual {v3, v4, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    invoke-virtual {v3, v14, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v1, "biz_json"

    move-object/from16 v5, v16

    invoke-interface {v0, v1, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eq v1, v5, :cond_0

    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    new-instance v6, Lorg/json/JSONArray;

    invoke-direct {v6, v1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v14, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "detail"

    invoke-virtual {v3, v1, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_0
    new-instance v1, Lcom/bytedance/apm/data/type/f;

    invoke-direct {v1}, Lcom/bytedance/apm/data/type/f;-><init>()V
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    move-object/from16 v5, p0

    :try_start_2
    iget-object v6, v5, Lcom/bytedance/apm/perf/traffic/g;->a:Ljava/lang/String;

    invoke-virtual {v1, v6}, Lcom/bytedance/apm/data/type/f;->serviceName(Ljava/lang/String;)Lcom/bytedance/apm/data/type/f;

    move-result-object v6

    move-object/from16 v7, v24

    invoke-virtual {v6, v7}, Lcom/bytedance/apm/data/type/f;->extraValues(Lorg/json/JSONObject;)Lcom/bytedance/apm/data/type/f;

    move-result-object v6

    invoke-virtual {v6, v2}, Lcom/bytedance/apm/data/type/f;->extraStatus(Lorg/json/JSONObject;)Lcom/bytedance/apm/data/type/f;

    move-result-object v2

    invoke-virtual {v2, v3}, Lcom/bytedance/apm/data/type/f;->extraLog(Lorg/json/JSONObject;)Lcom/bytedance/apm/data/type/f;

    invoke-virtual {v5, v1}, Lcom/bytedance/apm/perf/traffic/g;->a(Lcom/bytedance/apm/data/type/f;)V
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_0

    :catch_0
    move-object/from16 v5, p0

    goto :goto_0

    :catch_1
    :cond_1
    move-object/from16 v5, p0

    move-object/from16 v0, v18

    goto :goto_0

    :cond_2
    move-object v5, v0

    move-object v0, v3

    :catch_2
    :goto_0
    iget-object v1, v5, Lcom/bytedance/apm/perf/traffic/g;->v:Lcom/bytedance/apm/perf/traffic/h;

    invoke-virtual {v1}, Lcom/bytedance/apm/perf/traffic/h;->getTotalBytes()J

    move-result-wide v1

    iput-wide v1, v5, Lcom/bytedance/apm/perf/traffic/g;->m:J

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-wide v1, v5, Lcom/bytedance/apm/perf/traffic/g;->m:J

    invoke-interface {v0, v4, v1, v2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-interface {v0, v9, v1, v2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    const-wide/16 v1, 0x0

    invoke-interface {v0, v14, v1, v2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method protected onStart()V
    .locals 33

    move-object/from16 v0, p0

    const-string v1, "detail"

    const-string v2, "usage_ts"

    const-string v3, "biz_usage"

    invoke-super/range {p0 .. p0}, Lcom/bytedance/apm/perf/a;->onStart()V

    invoke-virtual/range {p0 .. p0}, Lcom/bytedance/apm/perf/traffic/g;->f()Z

    move-result v4

    if-nez v4, :cond_0

    const-string v4, "bg_ever_front"

    sput-object v4, Lcom/bytedance/apm/perf/traffic/g;->r:Ljava/lang/String;

    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    iget-object v6, v0, Lcom/bytedance/apm/perf/traffic/g;->v:Lcom/bytedance/apm/perf/traffic/h;

    invoke-virtual {v6}, Lcom/bytedance/apm/perf/traffic/h;->getTotalBytes()J

    move-result-wide v6

    iget-object v8, v0, Lcom/bytedance/apm/perf/traffic/g;->v:Lcom/bytedance/apm/perf/traffic/h;

    invoke-virtual {v8}, Lcom/bytedance/apm/perf/traffic/h;->getMobileBackBytes()J

    move-result-wide v8

    iget-object v10, v0, Lcom/bytedance/apm/perf/traffic/g;->v:Lcom/bytedance/apm/perf/traffic/h;

    invoke-virtual {v10}, Lcom/bytedance/apm/perf/traffic/h;->getMobileFrontBytes()J

    move-result-wide v10

    iget-object v12, v0, Lcom/bytedance/apm/perf/traffic/g;->v:Lcom/bytedance/apm/perf/traffic/h;

    invoke-virtual {v12}, Lcom/bytedance/apm/perf/traffic/h;->getWifiBackBytes()J

    move-result-wide v12

    iget-object v14, v0, Lcom/bytedance/apm/perf/traffic/g;->v:Lcom/bytedance/apm/perf/traffic/h;

    invoke-virtual {v14}, Lcom/bytedance/apm/perf/traffic/h;->getWifiFrontBytes()J

    move-result-wide v14

    move-object/from16 v16, v2

    move-object/from16 v17, v3

    iget-wide v2, v0, Lcom/bytedance/apm/perf/traffic/g;->g:J

    const-wide/16 v18, -0x1

    cmp-long v20, v2, v18

    if-nez v20, :cond_1

    iput-wide v6, v0, Lcom/bytedance/apm/perf/traffic/g;->g:J

    iput-wide v8, v0, Lcom/bytedance/apm/perf/traffic/g;->h:J

    iput-wide v10, v0, Lcom/bytedance/apm/perf/traffic/g;->i:J

    iput-wide v12, v0, Lcom/bytedance/apm/perf/traffic/g;->j:J

    iput-wide v14, v0, Lcom/bytedance/apm/perf/traffic/g;->k:J

    iput-wide v4, v0, Lcom/bytedance/apm/perf/traffic/g;->l:J

    return-void

    :cond_1
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    move-wide/from16 v18, v4

    iget-wide v3, v0, Lcom/bytedance/apm/perf/traffic/g;->g:J

    sub-long v3, v6, v3

    move-wide/from16 v20, v6

    iget-wide v5, v0, Lcom/bytedance/apm/perf/traffic/g;->h:J

    sub-long v5, v8, v5

    move-wide/from16 v22, v8

    iget-wide v7, v0, Lcom/bytedance/apm/perf/traffic/g;->i:J

    sub-long v7, v10, v7

    move-wide/from16 v24, v7

    iget-wide v7, v0, Lcom/bytedance/apm/perf/traffic/g;->j:J

    sub-long v7, v12, v7

    move-wide/from16 v26, v10

    iget-wide v9, v0, Lcom/bytedance/apm/perf/traffic/g;->k:J

    sub-long v9, v14, v9

    move-wide/from16 v28, v9

    iget-wide v9, v0, Lcom/bytedance/apm/perf/traffic/g;->e:J

    const-wide/16 v30, 0x0

    cmp-long v11, v9, v30

    if-lez v11, :cond_2

    cmp-long v11, v3, v9

    if-lez v11, :cond_2

    const-string v9, "total_usage_abnormal"

    invoke-virtual {v2, v9}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    :cond_2
    iget-wide v9, v0, Lcom/bytedance/apm/perf/traffic/g;->f:J

    cmp-long v11, v9, v30

    if-lez v11, :cond_4

    add-long v30, v5, v7

    cmp-long v11, v30, v9

    if-lez v11, :cond_4

    sget-object v9, Lcom/bytedance/apm/perf/traffic/g;->r:Ljava/lang/String;

    const-string v10, "bg_never_front"

    invoke-static {v9, v10}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_3

    const-string v9, "never_front_usage_abnormal"

    invoke-virtual {v2, v9}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    :cond_3
    const-string v9, "bg_usage_abnormal"

    invoke-virtual {v2, v9}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    :cond_4
    :goto_0
    invoke-static {}, Lcom/bytedance/apm/perf/traffic/b;->getInstance()Lcom/bytedance/apm/perf/traffic/b;

    move-result-object v9

    invoke-virtual {v9}, Lcom/bytedance/apm/perf/traffic/b;->getTopPathTraffic()Lcom/bytedance/apm/util/ak;

    move-result-object v9

    if-eqz v9, :cond_5

    invoke-virtual {v9}, Lcom/bytedance/apm/util/ak;->size()I

    move-result v10

    if-lez v10, :cond_5

    const-string v10, "large_request"

    invoke-virtual {v2, v10}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    :cond_5
    invoke-static {}, Lcom/bytedance/apm/perf/traffic/d;->getInstance()Lcom/bytedance/apm/perf/traffic/d;

    move-result-object v10

    invoke-virtual {v10}, Lcom/bytedance/apm/perf/traffic/d;->getMaxFreq()I

    move-result v10

    int-to-long v10, v10

    move-wide/from16 v30, v7

    iget-wide v7, v0, Lcom/bytedance/apm/perf/traffic/g;->s:J

    cmp-long v32, v10, v7

    if-lez v32, :cond_6

    const-string v7, "high_feq_request"

    invoke-virtual {v2, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    :cond_6
    move-wide/from16 v7, v20

    iput-wide v7, v0, Lcom/bytedance/apm/perf/traffic/g;->g:J

    iput-wide v14, v0, Lcom/bytedance/apm/perf/traffic/g;->k:J

    iput-wide v12, v0, Lcom/bytedance/apm/perf/traffic/g;->j:J

    move-wide/from16 v10, v22

    iput-wide v10, v0, Lcom/bytedance/apm/perf/traffic/g;->h:J

    move-wide/from16 v10, v26

    iput-wide v10, v0, Lcom/bytedance/apm/perf/traffic/g;->i:J

    new-instance v10, Lorg/json/JSONObject;

    invoke-direct {v10}, Lorg/json/JSONObject;-><init>()V

    invoke-static {}, Lcom/bytedance/apm/perf/traffic/b;->getInstance()Lcom/bytedance/apm/perf/traffic/b;

    move-result-object v11

    invoke-virtual {v11}, Lcom/bytedance/apm/perf/traffic/b;->getBizTraffic()Ljava/util/Map;

    move-result-object v11

    const-string v12, "usage"

    if-eqz v11, :cond_8

    invoke-interface {v11}, Ljava/util/Map;->size()I

    move-result v13

    if-lez v13, :cond_8

    new-instance v13, Lorg/json/JSONArray;

    invoke-direct {v13}, Lorg/json/JSONArray;-><init>()V

    invoke-interface {v11}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v11

    :try_start_0
    invoke-interface {v11}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_1
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_7

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/util/Map$Entry;

    invoke-interface {v14}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/bytedance/apm/perf/traffic/b$a;

    invoke-virtual {v14}, Lcom/bytedance/apm/perf/traffic/b$a;->toJSONObject()Lorg/json/JSONObject;

    move-result-object v14

    invoke-virtual {v13, v14}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_1

    :cond_7
    invoke-virtual {v10, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_8
    :try_start_1
    new-instance v11, Lorg/json/JSONObject;

    invoke-direct {v11}, Lorg/json/JSONObject;-><init>()V

    const-string v13, "usage_10_minutes"

    invoke-virtual {v11, v13, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v3, "mobile_back"

    invoke-virtual {v11, v3, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v3, "mobile_front"

    move-wide/from16 v4, v24

    invoke-virtual {v11, v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string/jumbo v3, "wifi_back"

    move-wide/from16 v4, v30

    invoke-virtual {v11, v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string/jumbo v3, "wifi_front"

    move-wide/from16 v14, v28

    invoke-virtual {v11, v3, v14, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    new-instance v4, Lcom/bytedance/apm/data/type/f;

    invoke-direct {v4}, Lcom/bytedance/apm/data/type/f;-><init>()V

    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v5, v1, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-static {}, Lcom/bytedance/apm/perf/traffic/b;->getInstance()Lcom/bytedance/apm/perf/traffic/b;

    move-result-object v6

    invoke-virtual {v6}, Lcom/bytedance/apm/perf/traffic/b;->getBizIntervalTotalBytes()J

    move-result-wide v13
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_3

    move-object/from16 v6, v17

    :try_start_2
    invoke-virtual {v5, v6, v13, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v13, "init_ts"

    iget-wide v14, v0, Lcom/bytedance/apm/perf/traffic/g;->l:J

    invoke-virtual {v5, v13, v14, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_2

    move-object/from16 v15, v16

    move-wide/from16 v13, v18

    :try_start_3
    invoke-virtual {v5, v15, v13, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_3
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_3} :catch_1

    move-object/from16 v16, v15

    :try_start_4
    iget-object v15, v0, Lcom/bytedance/apm/perf/traffic/g;->a:Ljava/lang/String;

    invoke-virtual {v4, v15}, Lcom/bytedance/apm/data/type/f;->serviceName(Ljava/lang/String;)Lcom/bytedance/apm/data/type/f;

    move-result-object v15

    invoke-virtual {v15, v3}, Lcom/bytedance/apm/data/type/f;->extraStatus(Lorg/json/JSONObject;)Lcom/bytedance/apm/data/type/f;

    move-result-object v15

    invoke-virtual {v15, v11}, Lcom/bytedance/apm/data/type/f;->extraValues(Lorg/json/JSONObject;)Lcom/bytedance/apm/data/type/f;

    move-result-object v15

    invoke-virtual {v15, v5}, Lcom/bytedance/apm/data/type/f;->extraLog(Lorg/json/JSONObject;)Lcom/bytedance/apm/data/type/f;

    invoke-virtual {v0, v4}, Lcom/bytedance/apm/perf/traffic/g;->a(Lcom/bytedance/apm/data/type/f;)V

    iput-wide v13, v0, Lcom/bytedance/apm/perf/traffic/g;->l:J

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-lez v4, :cond_e

    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    const-string v5, "exception"

    const/4 v13, 0x1

    invoke-virtual {v4, v5, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v5, "exception_type"

    invoke-virtual {v4, v5, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-static {}, Lcom/bytedance/apm/perf/traffic/d;->getInstance()Lcom/bytedance/apm/perf/traffic/d;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bytedance/apm/perf/traffic/d;->getHighFreqMap()Ljava/util/Map;

    move-result-object v2
    :try_end_4
    .catch Lorg/json/JSONException; {:try_start_4 .. :try_end_4} :catch_2

    const-string v5, "biz"

    const-string v13, "path"

    if-eqz v2, :cond_b

    :try_start_5
    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    new-instance v14, Lorg/json/JSONArray;

    invoke-direct {v14}, Lorg/json/JSONArray;-><init>()V

    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/util/Map$Entry;

    invoke-interface {v15}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v17

    move-object/from16 v18, v2

    move-object/from16 v2, v17

    check-cast v2, Lcom/bytedance/apm/perf/traffic/i;

    iget v2, v2, Lcom/bytedance/apm/perf/traffic/i;->requestCount:I
    :try_end_5
    .catch Lorg/json/JSONException; {:try_start_5 .. :try_end_5} :catch_2

    move-wide/from16 v20, v7

    int-to-long v7, v2

    move-object/from16 v17, v3

    :try_start_6
    iget-wide v2, v0, Lcom/bytedance/apm/perf/traffic/g;->s:J

    cmp-long v19, v7, v2

    if-lez v19, :cond_9

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    invoke-interface {v15}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/bytedance/apm/perf/traffic/i;

    iget-object v3, v3, Lcom/bytedance/apm/perf/traffic/i;->path:Ljava/lang/String;

    invoke-virtual {v2, v13, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "freq"

    invoke-interface {v15}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/bytedance/apm/perf/traffic/i;

    iget v7, v7, Lcom/bytedance/apm/perf/traffic/i;->requestCount:I

    invoke-virtual {v2, v3, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    invoke-interface {v15}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/bytedance/apm/perf/traffic/i;

    iget-object v3, v3, Lcom/bytedance/apm/perf/traffic/i;->clientType:Ljava/lang/String;

    invoke-virtual {v2, v5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v14, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    :cond_9
    move-object/from16 v3, v17

    move-object/from16 v2, v18

    move-wide/from16 v7, v20

    goto :goto_2

    :cond_a
    move-object/from16 v17, v3

    move-wide/from16 v20, v7

    const-string v2, "high_freq"

    invoke-virtual {v10, v2, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_3

    :cond_b
    move-object/from16 v17, v3

    move-wide/from16 v20, v7

    :goto_3
    if-eqz v9, :cond_d

    invoke-virtual {v9}, Lcom/bytedance/apm/util/ak;->sortedList()Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_d

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    if-lez v3, :cond_d

    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3}, Lorg/json/JSONArray;-><init>()V

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_4
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/bytedance/apm/perf/traffic/i;

    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8}, Lorg/json/JSONObject;-><init>()V

    iget-object v9, v7, Lcom/bytedance/apm/perf/traffic/i;->path:Ljava/lang/String;

    invoke-virtual {v8, v13, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-wide v14, v7, Lcom/bytedance/apm/perf/traffic/i;->trafficBytes:J

    invoke-virtual {v8, v12, v14, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    iget-object v7, v7, Lcom/bytedance/apm/perf/traffic/i;->clientType:Ljava/lang/String;

    invoke-virtual {v8, v5, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v3, v8}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_4

    :cond_c
    const-string v2, "large_usage"

    invoke-virtual {v10, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_d
    invoke-virtual {v4, v1, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-static {}, Lcom/bytedance/apm/perf/traffic/b;->getInstance()Lcom/bytedance/apm/perf/traffic/b;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/apm/perf/traffic/b;->getBizIntervalTotalBytes()J

    move-result-wide v1

    invoke-virtual {v4, v6, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    new-instance v1, Lcom/bytedance/apm/data/type/f;

    invoke-direct {v1}, Lcom/bytedance/apm/data/type/f;-><init>()V

    iget-object v2, v0, Lcom/bytedance/apm/perf/traffic/g;->a:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/bytedance/apm/data/type/f;->serviceName(Ljava/lang/String;)Lcom/bytedance/apm/data/type/f;

    move-result-object v2

    move-object/from16 v3, v17

    invoke-virtual {v2, v3}, Lcom/bytedance/apm/data/type/f;->extraStatus(Lorg/json/JSONObject;)Lcom/bytedance/apm/data/type/f;

    move-result-object v2

    invoke-virtual {v2, v11}, Lcom/bytedance/apm/data/type/f;->extraValues(Lorg/json/JSONObject;)Lcom/bytedance/apm/data/type/f;

    move-result-object v2

    invoke-virtual {v2, v4}, Lcom/bytedance/apm/data/type/f;->extraLog(Lorg/json/JSONObject;)Lcom/bytedance/apm/data/type/f;

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/perf/traffic/g;->a(Lcom/bytedance/apm/data/type/f;)V
    :try_end_6
    .catch Lorg/json/JSONException; {:try_start_6 .. :try_end_6} :catch_4

    goto :goto_6

    :cond_e
    move-wide/from16 v20, v7

    goto :goto_6

    :catch_1
    move-wide/from16 v20, v7

    move-object/from16 v16, v15

    goto :goto_5

    :catch_2
    move-wide/from16 v20, v7

    goto :goto_5

    :catch_3
    move-wide/from16 v20, v7

    move-object/from16 v6, v17

    :catch_4
    :goto_5
    nop

    :goto_6
    invoke-static {}, Lcom/bytedance/apm/c;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "traffic_monitor_info"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    move-wide/from16 v2, v20

    invoke-interface {v1, v12, v2, v3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    iget-wide v4, v0, Lcom/bytedance/apm/perf/traffic/g;->u:J

    invoke-static {}, Lcom/bytedance/apm/perf/traffic/b;->getInstance()Lcom/bytedance/apm/perf/traffic/b;

    move-result-object v7

    invoke-virtual {v7}, Lcom/bytedance/apm/perf/traffic/b;->getBizIntervalTotalBytes()J

    move-result-wide v7

    add-long/2addr v4, v7

    iput-wide v4, v0, Lcom/bytedance/apm/perf/traffic/g;->u:J

    invoke-interface {v1, v6, v4, v5}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    move-object/from16 v6, v16

    invoke-interface {v1, v6, v4, v5}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    invoke-static {}, Lcom/bytedance/apm/perf/traffic/b;->getInstance()Lcom/bytedance/apm/perf/traffic/b;

    move-result-object v4

    invoke-virtual {v4}, Lcom/bytedance/apm/perf/traffic/b;->getTotalBizTraffic()Ljava/util/Map;

    move-result-object v4

    if-eqz v4, :cond_10

    invoke-interface {v4}, Ljava/util/Map;->size()I

    move-result v5

    if-lez v5, :cond_10

    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5}, Lorg/json/JSONArray;-><init>()V

    invoke-interface {v4}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_7
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_f

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map$Entry;

    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/bytedance/apm/perf/traffic/b$a;

    invoke-virtual {v6}, Lcom/bytedance/apm/perf/traffic/b$a;->toJSONObject()Lorg/json/JSONObject;

    move-result-object v6

    invoke-virtual {v5, v6}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_7

    :cond_f
    const-string v4, "biz_json"

    invoke-virtual {v5}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v1, v4, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :cond_10
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result v1

    if-eqz v1, :cond_11

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "traffic since app boot: "

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v4, v0, Lcom/bytedance/apm/perf/traffic/g;->m:J

    sub-long v6, v2, v4

    invoke-virtual {v1, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "TrafficCollector"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "traffic stats from biz (include ttnet/ok/httpurl plus trafficStats): "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/apm/perf/traffic/b;->getInstance()Lcom/bytedance/apm/perf/traffic/b;

    move-result-object v3

    invoke-virtual {v3}, Lcom/bytedance/apm/perf/traffic/b;->getBizIntervalTotalBytes()J

    move-result-wide v3

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_11
    invoke-static {}, Lcom/bytedance/apm/perf/traffic/b;->getInstance()Lcom/bytedance/apm/perf/traffic/b;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/apm/perf/traffic/b;->clear()V

    invoke-static {}, Lcom/bytedance/apm/perf/traffic/d;->getInstance()Lcom/bytedance/apm/perf/traffic/d;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/apm/perf/traffic/d;->clear()V

    return-void
.end method

.method public declared-synchronized startMetric(Ljava/lang/String;Z)V
    .locals 2

    monitor-enter p0

    :try_start_0
    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v0

    new-instance v1, Lcom/bytedance/apm/perf/traffic/g$1;

    invoke-direct {v1, p0, p1, p2}, Lcom/bytedance/apm/perf/traffic/g$1;-><init>(Lcom/bytedance/apm/perf/traffic/g;Ljava/lang/String;Z)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/thread/b;->post(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized stopMetric(Ljava/lang/String;)V
    .locals 2

    monitor-enter p0

    :try_start_0
    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v0

    new-instance v1, Lcom/bytedance/apm/perf/traffic/g$2;

    invoke-direct {v1, p0, p1}, Lcom/bytedance/apm/perf/traffic/g$2;-><init>(Lcom/bytedance/apm/perf/traffic/g;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/thread/b;->post(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
