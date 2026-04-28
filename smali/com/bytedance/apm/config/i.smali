.class public Lcom/bytedance/apm/config/i;
.super Ljava/lang/Object;
.source "SlardarConfigFetcher.java"

# interfaces
.implements Lcom/bytedance/apm/thread/b$b;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/apm/config/i$a;
    }
.end annotation


# static fields
.field private static final a:Ljava/lang/String; = "SlardarConfigFetcher"

.field private static final b:J = 0xea60L

.field private static final c:Ljava/lang/String; = "com.apm.setting.update.action"

.field private static final d:Ljava/lang/String; = "PROCESS_NAME"


# instance fields
.field private volatile e:Z

.field private volatile f:Z

.field private volatile g:Lorg/json/JSONObject;

.field private volatile h:Lorg/json/JSONObject;

.field private volatile i:Lorg/json/JSONObject;

.field private j:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private volatile k:J

.field private volatile l:Landroid/content/SharedPreferences;

.field private m:Lcom/bytedance/apm/core/d;

.field private n:Lorg/json/JSONObject;

.field private o:Z

.field private p:J

.field private q:J

.field private r:J

.field private volatile s:Z

.field private t:Z

.field private u:Z

.field private v:J

.field private w:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/bytedance/services/slardar/config/a;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>()V
    .locals 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/apm/config/i;->f:Z

    sget-object v1, Lcom/bytedance/apm/constant/n;->FETCH_SETTING_LIST:Ljava/util/List;

    iput-object v1, p0, Lcom/bytedance/apm/config/i;->j:Ljava/util/List;

    const-wide/16 v1, 0x4b0

    iput-wide v1, p0, Lcom/bytedance/apm/config/i;->k:J

    const-wide/16 v1, -0x1

    iput-wide v1, p0, Lcom/bytedance/apm/config/i;->p:J

    const-wide/32 v3, 0xea60

    iput-wide v3, p0, Lcom/bytedance/apm/config/i;->q:J

    iput-wide v1, p0, Lcom/bytedance/apm/config/i;->r:J

    iput-boolean v0, p0, Lcom/bytedance/apm/config/i;->s:Z

    return-void
.end method

.method private a(Ljava/util/List;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    :try_start_0
    invoke-static {p1}, Lcom/bytedance/apm/util/m;->isEmpty(Ljava/util/List;)Z

    move-result v0

    if-nez v0, :cond_2

    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    new-instance v3, Ljava/net/URL;

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-direct {v3, v4}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_0

    const/16 v4, 0x2e

    invoke-virtual {v3, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    if-lez v4, :cond_0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "https://"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "/monitor/appmonitor/v4/settings"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v0

    :catch_0
    :cond_2
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method private a(Lorg/json/JSONObject;)V
    .locals 5

    invoke-static {p1}, Lcom/bytedance/apm/util/l;->isEmpty(Lorg/json/JSONObject;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const-string v0, "general"

    const-string v1, "slardar_api_settings"

    invoke-static {p1, v0, v1}, Lcom/bytedance/apm/util/l;->optJSONObject(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_2

    const-string v1, "fetch_setting"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_1

    const-string v1, "fetch_setting_interval"

    const-wide/16 v2, 0x4b0

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/apm/config/i;->k:J

    :cond_1
    iget-wide v0, p0, Lcom/bytedance/apm/config/i;->k:J

    const-wide/16 v2, 0x258

    cmp-long v4, v0, v2

    if-gez v4, :cond_2

    iput-wide v2, p0, Lcom/bytedance/apm/config/i;->k:J

    :cond_2
    const-string v0, "custom_event_settings"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_3

    const-string v1, "allow_log_type"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    iput-object v1, p0, Lcom/bytedance/apm/config/i;->g:Lorg/json/JSONObject;

    const-string v1, "allow_metric_type"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    iput-object v1, p0, Lcom/bytedance/apm/config/i;->h:Lorg/json/JSONObject;

    const-string v1, "allow_service_name"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/apm/config/i;->i:Lorg/json/JSONObject;

    :cond_3
    iput-object p1, p0, Lcom/bytedance/apm/config/i;->n:Lorg/json/JSONObject;

    const-string p1, "exception_modules"

    invoke-virtual {p0, p1}, Lcom/bytedance/apm/config/i;->d(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    const/4 v0, 0x1

    if-eqz p1, :cond_5

    const-string v1, "exception"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_5

    const-string v1, "enable_upload"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p1

    if-ne p1, v0, :cond_4

    const/4 p1, 0x1

    goto :goto_0

    :cond_4
    const/4 p1, 0x0

    :goto_0
    iput-boolean p1, p0, Lcom/bytedance/apm/config/i;->f:Z

    :cond_5
    const-string p1, "apm_cost"

    invoke-virtual {p0, p1}, Lcom/bytedance/apm/config/i;->b(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_6

    new-instance p1, Lcom/bytedance/apm/config/i$2;

    invoke-direct {p1, p0}, Lcom/bytedance/apm/config/i$2;-><init>(Lcom/bytedance/apm/config/i;)V

    invoke-static {p1}, Lcom/bytedance/monitor/collector/j;->setReporter(Lcom/bytedance/monitor/collector/j$a;)V

    invoke-static {v0}, Lcom/bytedance/monitor/collector/j;->enableLooperCostMonitor(Z)V

    :cond_6
    return-void
.end method

.method private a(Lorg/json/JSONObject;Z)V
    .locals 3

    iget-object v0, p0, Lcom/bytedance/apm/config/i;->w:Ljava/util/List;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/services/slardar/config/a;

    :try_start_0
    invoke-interface {v1, p1, p2}, Lcom/bytedance/services/slardar/config/a;->onRefresh(Lorg/json/JSONObject;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_0
    invoke-static {v1}, Lcom/bytedance/services/apm/api/b;->ensureNotReachHere(Ljava/lang/Throwable;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method private a(Z)V
    .locals 7

    invoke-direct {p0}, Lcom/bytedance/apm/config/i;->j()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    if-nez p1, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-direct {p0, v3, v4}, Lcom/bytedance/apm/config/i;->a(J)Z

    move-result p1

    if-eqz p1, :cond_1

    :cond_0
    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    if-nez p1, :cond_2

    return-void

    :cond_2
    invoke-static {}, Lcom/bytedance/apm/c;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/bytedance/apm/util/s;->isNetworkAvailable(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object p1, p0, Lcom/bytedance/apm/config/i;->m:Lcom/bytedance/apm/core/d;

    if-eqz p1, :cond_a

    invoke-interface {p1}, Lcom/bytedance/apm/core/d;->getQueryParams()Ljava/util/Map;

    move-result-object p1

    if-eqz p1, :cond_a

    iget-object p1, p0, Lcom/bytedance/apm/config/i;->m:Lcom/bytedance/apm/core/d;

    invoke-interface {p1}, Lcom/bytedance/apm/core/d;->getQueryParams()Ljava/util/Map;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_4

    goto/16 :goto_3

    :cond_4
    new-instance p1, Ljava/util/HashMap;

    iget-object v0, p0, Lcom/bytedance/apm/config/i;->m:Lcom/bytedance/apm/core/d;

    invoke-interface {v0}, Lcom/bytedance/apm/core/d;->getQueryParams()Ljava/util/Map;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    iget-wide v3, p0, Lcom/bytedance/apm/config/i;->v:J

    invoke-static {v3, v4}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    const-string v3, "last_calculate_timestamp"

    invoke-virtual {p1, v3, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iget-wide v5, p0, Lcom/bytedance/apm/config/i;->v:J

    sub-long/2addr v3, v5

    const-wide/32 v5, 0x14997000

    cmp-long v0, v3, v5

    if-ltz v0, :cond_5

    const-string v0, "force_refresh"

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_5
    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_6

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "queryFromNet:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SlardarConfigFetcher"

    invoke-static {v1, v0}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_6
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/apm/config/i;->r:J

    iget-object v0, p0, Lcom/bytedance/apm/config/i;->j:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_7
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    :try_start_0
    new-instance v3, Lcom/bytedance/apm/config/i$a;

    invoke-direct {v3, v1}, Lcom/bytedance/apm/config/i$a;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Lcom/bytedance/apm/config/i$a;->a(Ljava/util/Map;)Lcom/bytedance/apm/impl/a;

    move-result-object v1

    iget-object v3, v1, Lcom/bytedance/apm/impl/a;->url:Ljava/lang/String;

    iget-object v1, v1, Lcom/bytedance/apm/impl/a;->headerMap:Ljava/util/Map;

    invoke-static {v3, v1}, Lcom/bytedance/apm/c;->doGet(Ljava/lang/String;Ljava/util/Map;)Lcom/bytedance/services/apm/api/d;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/bytedance/apm/config/i;->a(Lcom/bytedance/services/apm/api/d;)Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_7

    goto :goto_2

    :catchall_0
    nop

    goto :goto_1

    :cond_8
    :goto_2
    if-nez v2, :cond_9

    const-wide/16 v0, 0x2

    iget-wide v2, p0, Lcom/bytedance/apm/config/i;->q:J

    mul-long v2, v2, v0

    const-wide/32 v0, 0x927c0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/apm/config/i;->q:J

    goto :goto_3

    :cond_9
    const-wide/32 v0, 0xea60

    iput-wide v0, p0, Lcom/bytedance/apm/config/i;->q:J

    :cond_a
    :goto_3
    return-void
.end method

.method private a(J)Z
    .locals 7

    iget-wide v0, p0, Lcom/bytedance/apm/config/i;->q:J

    const-wide/32 v2, 0xea60

    const/4 v4, 0x1

    const/4 v5, 0x0

    cmp-long v6, v0, v2

    if-lez v6, :cond_1

    iget-wide v2, p0, Lcom/bytedance/apm/config/i;->r:J

    sub-long/2addr p1, v2

    cmp-long v2, p1, v0

    if-lez v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    :goto_0
    return v4

    :cond_1
    iget-wide v0, p0, Lcom/bytedance/apm/config/i;->p:J

    sub-long/2addr p1, v0

    iget-wide v0, p0, Lcom/bytedance/apm/config/i;->k:J

    const-wide/16 v2, 0x3e8

    mul-long v0, v0, v2

    cmp-long v2, p1, v0

    if-lez v2, :cond_2

    goto :goto_1

    :cond_2
    const/4 v4, 0x0

    :goto_1
    return v4
.end method

.method static synthetic a(Lcom/bytedance/apm/config/i;)Z
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/apm/config/i;->e()Z

    move-result p0

    return p0
.end method

.method private a(Lcom/bytedance/services/apm/api/d;)Z
    .locals 5

    const/4 v0, 0x0

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Lcom/bytedance/services/apm/api/d;->getStatusCode()I

    move-result v1

    const/16 v2, 0xc8

    if-ne v1, v2, :cond_3

    invoke-virtual {p1}, Lcom/bytedance/services/apm/api/d;->getResponseBytes()[B

    move-result-object p1

    if-nez p1, :cond_0

    return v0

    :cond_0
    new-instance v1, Lorg/json/JSONObject;

    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, p1}, Ljava/lang/String;-><init>([B)V

    invoke-direct {v1, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result p1

    if-eqz p1, :cond_1

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v2, "resultJSON:"

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v2, "SlardarConfigFetcher"

    invoke-static {v2, p1}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    const-string p1, "data"

    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    const/4 v2, 0x1

    if-eqz p1, :cond_2

    iput-boolean v0, p0, Lcom/bytedance/apm/config/i;->o:Z

    invoke-direct {p0, p1}, Lcom/bytedance/apm/config/i;->a(Lorg/json/JSONObject;)V

    invoke-direct {p0, p1, v0}, Lcom/bytedance/apm/config/i;->a(Lorg/json/JSONObject;Z)V

    invoke-direct {p0}, Lcom/bytedance/apm/config/i;->k()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/apm/config/i;->p:J

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v3, p0, Lcom/bytedance/apm/config/i;->p:J

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "config_time"

    invoke-static {v1, v0}, Lcom/bytedance/apm/c;->extendHeader(Ljava/lang/String;Ljava/lang/String;)Z

    iget-wide v0, p0, Lcom/bytedance/apm/config/i;->p:J

    invoke-static {v0, v1}, Lcom/bytedance/apm6/foundation/context/a;->setConfigTime(J)V

    invoke-direct {p0, p1}, Lcom/bytedance/apm/config/i;->b(Lorg/json/JSONObject;)V

    invoke-direct {p0}, Lcom/bytedance/apm/config/i;->g()V

    const-string p1, "apm_debug"

    const-string v0, "APM_SETTING_READY"

    invoke-static {p1, v0}, Lcom/bytedance/apm/logging/a;->i(Ljava/lang/String;Ljava/lang/String;)V

    return v2

    :cond_2
    const-string p1, "code"

    const/4 v3, -0x1

    invoke-virtual {v1, p1, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    if-ne p1, v2, :cond_3

    iget-object p1, p0, Lcom/bytedance/apm/config/i;->l:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "monitor_configure_refresh_time"

    iget-wide v3, p0, Lcom/bytedance/apm/config/i;->p:J

    invoke-interface {p1, v0, v3, v4}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return v2

    :cond_3
    return v0
.end method

.method private b(Lorg/json/JSONObject;)V
    .locals 3

    :try_start_0
    invoke-direct {p0, p1}, Lcom/bytedance/apm/config/i;->c(Lorg/json/JSONObject;)V

    iget-object v0, p0, Lcom/bytedance/apm/config/i;->l:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "monitor_net_config"

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string p1, "setting_version"

    const/4 v1, 0x3

    invoke-interface {v0, p1, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string p1, "monitor_configure_refresh_time"

    iget-wide v1, p0, Lcom/bytedance/apm/config/i;->p:J

    invoke-interface {v0, p1, v1, v2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    const-string p1, "monitor_last_calculate_timestamp"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-interface {v0, p1, v1, v2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const-string v0, "SlardarConfigFetcher"

    const-string v1, "saveToLocal"

    invoke-static {v0, v1, p1}, Lcom/bytedance/apm6/util/log/b;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method static synthetic b(Lcom/bytedance/apm/config/i;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/bytedance/apm/config/i;->u:Z

    return p0
.end method

.method private c(Lorg/json/JSONObject;)V
    .locals 7

    const-string v0, "general"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    const-string v2, "enable_salvage_log"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    xor-int/2addr v0, v1

    const/16 v2, 0x20

    invoke-static {v2, v0}, Lcom/bytedance/apm/internal/a;->updateSwitch(IZ)V

    :cond_0
    const-string v0, "smooth"

    const-string v2, "performance_modules"

    invoke-static {p1, v2, v0}, Lcom/bytedance/apm/util/l;->optJSONObject(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    const/4 v3, 0x0

    if-eqz v0, :cond_4

    const-string v4, "block_enable_upload"

    invoke-virtual {v0, v4, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    if-ne v4, v1, :cond_1

    const/4 v4, 0x1

    goto :goto_0

    :cond_1
    const/4 v4, 0x0

    :goto_0
    invoke-static {v1, v4}, Lcom/bytedance/apm/internal/a;->updateSwitch(IZ)V

    const-string v4, "enable_trace"

    invoke-virtual {v0, v4, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    if-ne v4, v1, :cond_2

    const/4 v4, 0x1

    goto :goto_1

    :cond_2
    const/4 v4, 0x0

    :goto_1
    const/4 v5, 0x2

    invoke-static {v5, v4}, Lcom/bytedance/apm/internal/a;->updateSwitch(IZ)V

    const-string v4, "enable_stack_sampling"

    invoke-virtual {v0, v4, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    if-ne v4, v1, :cond_3

    const/4 v4, 0x1

    goto :goto_2

    :cond_3
    const/4 v4, 0x0

    :goto_2
    const/16 v5, 0x40

    invoke-static {v5, v4}, Lcom/bytedance/apm/internal/a;->updateSwitch(IZ)V

    const-string v4, "atrace_tag"

    const-wide/16 v5, 0x0

    invoke-virtual {v0, v4, v5, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/bytedance/apm/internal/a;->updateAtraceFlags(J)V

    invoke-static {p1}, Lcom/bytedance/apm/block/g;->getMode(Lorg/json/JSONObject;)I

    move-result v4

    shl-int/lit8 v4, v4, 0x1d

    const/high16 v5, -0x20000000

    invoke-static {v5, v4}, Lcom/bytedance/apm/internal/a;->updateSwitch(II)V

    :cond_4
    const-string v4, "start_trace"

    invoke-static {p1, v2, v4}, Lcom/bytedance/apm/util/l;->optJSONObject(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_8

    const-string v2, "enable_perf_data_collect"

    invoke-virtual {p1, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    if-ne v2, v1, :cond_5

    const/4 v2, 0x1

    goto :goto_3

    :cond_5
    const/4 v2, 0x0

    :goto_3
    const/4 v4, 0x4

    invoke-static {v4, v2}, Lcom/bytedance/apm/internal/a;->updateSwitch(IZ)V

    const-string v2, "enable_lock_data_collect"

    invoke-virtual {p1, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    if-ne v2, v1, :cond_6

    const/4 v2, 0x1

    goto :goto_4

    :cond_6
    const/4 v2, 0x0

    :goto_4
    const/16 v4, 0x8

    invoke-static {v4, v2}, Lcom/bytedance/apm/internal/a;->updateSwitch(IZ)V

    const-string v2, "enable_long_sleep_data_collect"

    invoke-virtual {p1, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    if-ne v2, v1, :cond_7

    goto :goto_5

    :cond_7
    const/4 v1, 0x0

    :goto_5
    const/16 v2, 0x10

    invoke-static {v2, v1}, Lcom/bytedance/apm/internal/a;->updateSwitch(IZ)V

    :cond_8
    if-nez v0, :cond_9

    if-eqz p1, :cond_a

    :cond_9
    invoke-static {}, Lcom/bytedance/apm/internal/a;->saveToSp()V

    :cond_a
    return-void
.end method

.method private d()V
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/config/i;->s:Z

    if-nez v0, :cond_1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/apm/config/i;->s:Z

    invoke-direct {p0}, Lcom/bytedance/apm/config/i;->j()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/bytedance/apm/thread/b;->addTimeTask(Lcom/bytedance/apm/thread/b$b;)V

    :cond_0
    invoke-direct {p0}, Lcom/bytedance/apm/config/i;->f()V

    :cond_1
    return-void
.end method

.method private e()Z
    .locals 9

    const-string v0, "lastCalculateTimestamp:"

    invoke-virtual {p0}, Lcom/bytedance/apm/config/i;->c()Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lcom/bytedance/apm/logging/a;->getInnerLogger()Lcom/bytedance/apm/logging/c;

    move-result-object v2

    const-string v3, "SlardarConfigFetcher"

    if-eqz v2, :cond_0

    :try_start_0
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const-string v4, "updateFromLocal"

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    invoke-virtual {v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    invoke-static {}, Lcom/bytedance/apm/logging/a;->getInnerLogger()Lcom/bytedance/apm/logging/c;

    move-result-object v4

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v4, v3, v2}, Lcom/bytedance/apm/logging/c;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    nop

    :cond_0
    :goto_0
    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result v2

    if-eqz v2, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "configStr:"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    const/4 v4, 0x1

    if-nez v2, :cond_3

    :try_start_1
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    iput-boolean v4, p0, Lcom/bytedance/apm/config/i;->o:Z

    iget-object v1, p0, Lcom/bytedance/apm/config/i;->l:Landroid/content/SharedPreferences;

    const-string v5, "setting_version"

    const/4 v6, 0x0

    invoke-interface {v1, v5, v6}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    const/4 v5, 0x3

    if-ne v1, v5, :cond_3

    invoke-direct {p0}, Lcom/bytedance/apm/config/i;->h()J

    move-result-wide v7

    iput-wide v7, p0, Lcom/bytedance/apm/config/i;->p:J

    iget-object v1, p0, Lcom/bytedance/apm/config/i;->l:Landroid/content/SharedPreferences;

    const-string v5, "monitor_last_calculate_timestamp"

    const-wide/16 v7, 0x0

    invoke-interface {v1, v5, v7, v8}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v7

    iput-wide v7, p0, Lcom/bytedance/apm/config/i;->v:J

    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result v1

    if-eqz v1, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v7, p0, Lcom/bytedance/apm/config/i;->v:J

    invoke-virtual {v1, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    const-string v0, "config_time"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v7, p0, Lcom/bytedance/apm/config/i;->p:J

    invoke-virtual {v1, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, ""

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/bytedance/apm/c;->extendHeader(Ljava/lang/String;Ljava/lang/String;)Z

    iget-wide v0, p0, Lcom/bytedance/apm/config/i;->p:J

    invoke-static {v0, v1}, Lcom/bytedance/apm6/foundation/context/a;->setConfigTime(J)V

    invoke-direct {p0, v2}, Lcom/bytedance/apm/config/i;->a(Lorg/json/JSONObject;)V

    invoke-direct {p0, v2, v4}, Lcom/bytedance/apm/config/i;->a(Lorg/json/JSONObject;Z)V

    invoke-direct {p0}, Lcom/bytedance/apm/config/i;->k()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    const/4 v4, 0x0

    goto :goto_1

    :catch_1
    sget-object v0, Lcom/bytedance/apm/logging/b;->TAG_SETTING:Ljava/lang/String;

    const-string v1, "config read error"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/bytedance/apm/logging/e;->e(Ljava/lang/String;[Ljava/lang/String;)V

    :cond_3
    :goto_1
    return v4
.end method

.method private f()V
    .locals 4

    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "com.apm.setting.update.action"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    new-instance v1, Lcom/bytedance/apm/config/SlardarConfigFetcher$1;

    invoke-direct {v1, p0}, Lcom/bytedance/apm/config/SlardarConfigFetcher$1;-><init>(Lcom/bytedance/apm/config/i;)V

    invoke-static {}, Lcom/bytedance/apm/c;->getContext()Landroid/content/Context;

    move-result-object v2

    if-eqz v2, :cond_1

    :try_start_0
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x21

    if-le v2, v3, :cond_0

    invoke-static {}, Lcom/bytedance/apm/c;->getContext()Landroid/content/Context;

    move-result-object v2

    const/4 v3, 0x2

    invoke-virtual {v2, v1, v0, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/bytedance/apm/c;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2, v1, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    const-string v1, "SlardarConfigFetcher"

    const-string v2, "registerBroadUpdateSetting"

    invoke-static {v1, v2, v0}, Lcom/bytedance/apm6/util/log/b;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private g()V
    .locals 4

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v0

    new-instance v1, Lcom/bytedance/apm/config/i$1;

    invoke-direct {v1, p0}, Lcom/bytedance/apm/config/i$1;-><init>(Lcom/bytedance/apm/config/i;)V

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Lcom/bytedance/apm/thread/b;->postDelay(Ljava/lang/Runnable;J)V

    return-void
.end method

.method private h()J
    .locals 4

    iget-object v0, p0, Lcom/bytedance/apm/config/i;->l:Landroid/content/SharedPreferences;

    const-string v1, "monitor_configure_refresh_time"

    const-wide/16 v2, 0x0

    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    return-wide v0
.end method

.method private i()V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm/config/i;->l:Landroid/content/SharedPreferences;

    if-nez v0, :cond_1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm/config/i;->l:Landroid/content/SharedPreferences;

    if-nez v0, :cond_0

    invoke-static {}, Lcom/bytedance/apm/c;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "monitor_config"

    invoke-static {v0, v1}, Lcom/bytedance/apm/core/e;->getSharedPreferences(Landroid/content/Context;Ljava/lang/String;)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/apm/config/i;->l:Landroid/content/SharedPreferences;

    :cond_0
    monitor-exit p0

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    :cond_1
    :goto_0
    return-void
.end method

.method private j()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/config/i;->u:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/bytedance/apm/config/i;->t:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method private k()V
    .locals 3

    iget-boolean v0, p0, Lcom/bytedance/apm/config/i;->e:Z

    if-nez v0, :cond_1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/apm/config/i;->e:Z

    iget-object v0, p0, Lcom/bytedance/apm/config/i;->w:Ljava/util/List;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/services/slardar/config/a;

    :try_start_0
    invoke-interface {v1}, Lcom/bytedance/services/slardar/config/a;->onReady()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_0
    invoke-static {v1}, Lcom/bytedance/services/apm/api/b;->ensureNotReachHere(Ljava/lang/Throwable;)V

    goto :goto_0

    :cond_1
    return-void
.end method


# virtual methods
.method a(Ljava/lang/String;I)I
    .locals 1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/apm/config/i;->n:Lorg/json/JSONObject;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    return p1

    :cond_1
    :goto_0
    return p2
.end method

.method a()V
    .locals 6

    invoke-direct {p0}, Lcom/bytedance/apm/config/i;->e()Z

    move-result v0

    invoke-static {}, Lcom/bytedance/apm/c;->isMainProcess()Z

    move-result v1

    if-eqz v1, :cond_1

    iget-wide v1, p0, Lcom/bytedance/apm/config/i;->p:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    cmp-long v5, v1, v3

    if-lez v5, :cond_0

    const/4 v0, 0x1

    :cond_0
    invoke-direct {p0, v0}, Lcom/bytedance/apm/config/i;->a(Z)V

    :cond_1
    return-void
.end method

.method a(Lcom/bytedance/services/slardar/config/a;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/config/i;->w:Ljava/util/List;

    if-nez v0, :cond_1

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/config/i;->w:Ljava/util/List;

    :cond_1
    iget-object v0, p0, Lcom/bytedance/apm/config/i;->w:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/bytedance/apm/config/i;->w:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    iget-boolean v0, p0, Lcom/bytedance/apm/config/i;->e:Z

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/bytedance/apm/config/i;->n:Lorg/json/JSONObject;

    iget-boolean v1, p0, Lcom/bytedance/apm/config/i;->o:Z

    invoke-interface {p1, v0, v1}, Lcom/bytedance/services/slardar/config/a;->onRefresh(Lorg/json/JSONObject;Z)V

    invoke-interface {p1}, Lcom/bytedance/services/slardar/config/a;->onReady()V

    :cond_3
    return-void
.end method

.method a(Ljava/lang/String;)Z
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm/config/i;->h:Lorg/json/JSONObject;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/config/i;->h:Lorg/json/JSONObject;

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    const/4 v1, 0x1

    :cond_1
    :goto_0
    return v1
.end method

.method b(Lcom/bytedance/services/slardar/config/a;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/config/i;->w:Ljava/util/List;

    if-eqz v0, :cond_1

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    :cond_1
    return-void
.end method

.method b()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/config/i;->e:Z

    return v0
.end method

.method b(Ljava/lang/String;)Z
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm/config/i;->i:Lorg/json/JSONObject;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/config/i;->i:Lorg/json/JSONObject;

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    const/4 v1, 0x1

    :cond_1
    :goto_0
    return v1
.end method

.method c()Ljava/lang/String;
    .locals 3

    invoke-direct {p0}, Lcom/bytedance/apm/config/i;->i()V

    iget-object v0, p0, Lcom/bytedance/apm/config/i;->l:Landroid/content/SharedPreferences;

    const-string v1, "monitor_net_config"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method c(Ljava/lang/String;)Z
    .locals 1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/apm/config/i;->n:Lorg/json/JSONObject;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result p1

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method d(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/apm/config/i;->n:Lorg/json/JSONObject;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    return-object p1

    :cond_1
    :goto_0
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    return-object p1
.end method

.method public forceUpdateFromRemote(Lcom/bytedance/apm/core/d;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bytedance/apm/core/d;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Lcom/bytedance/apm/config/i;->i()V

    if-eqz p1, :cond_0

    iput-object p1, p0, Lcom/bytedance/apm/config/i;->m:Lcom/bytedance/apm/core/d;

    :cond_0
    invoke-static {p2}, Lcom/bytedance/apm/util/m;->isEmpty(Ljava/util/List;)Z

    move-result p1

    if-nez p1, :cond_1

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1, p2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object p1, p0, Lcom/bytedance/apm/config/i;->j:Ljava/util/List;

    :cond_1
    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lcom/bytedance/apm/config/i;->a(Z)V

    return-void
.end method

.method public getConfigData()Lorg/json/JSONObject;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/config/i;->n:Lorg/json/JSONObject;

    return-object v0
.end method

.method public getLogTypeSwitch(Ljava/lang/String;)Z
    .locals 2

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    const-string v0, "block_monitor"

    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p1, "caton_monitor"

    :cond_1
    const-string v0, "core_exception_monitor"

    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-boolean p1, p0, Lcom/bytedance/apm/config/i;->f:Z

    return p1

    :cond_2
    iget-object v0, p0, Lcom/bytedance/apm/config/i;->g:Lorg/json/JSONObject;

    if-nez v0, :cond_3

    return v1

    :cond_3
    iget-object v0, p0, Lcom/bytedance/apm/config/i;->g:Lorg/json/JSONObject;

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_4

    const/4 v1, 0x1

    :cond_4
    return v1
.end method

.method public initParams(ZLcom/bytedance/apm/core/d;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Lcom/bytedance/apm/core/d;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iput-boolean p1, p0, Lcom/bytedance/apm/config/i;->t:Z

    invoke-static {}, Lcom/bytedance/apm/c;->isMainProcess()Z

    move-result p1

    iput-boolean p1, p0, Lcom/bytedance/apm/config/i;->u:Z

    invoke-direct {p0}, Lcom/bytedance/apm/config/i;->i()V

    iput-object p2, p0, Lcom/bytedance/apm/config/i;->m:Lcom/bytedance/apm/core/d;

    invoke-static {p3}, Lcom/bytedance/apm/util/m;->isEmpty(Ljava/util/List;)Z

    move-result p1

    if-nez p1, :cond_0

    invoke-direct {p0, p3}, Lcom/bytedance/apm/config/i;->a(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/apm/config/i;->j:Ljava/util/List;

    :cond_0
    invoke-direct {p0}, Lcom/bytedance/apm/config/i;->d()V

    return-void
.end method

.method public onTimeEvent(J)V
    .locals 0

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/bytedance/apm/config/i;->a(Z)V

    return-void
.end method
