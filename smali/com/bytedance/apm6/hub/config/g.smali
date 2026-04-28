.class public Lcom/bytedance/apm6/hub/config/g;
.super Ljava/lang/Object;
.source "SlardarHandlerConfigManager.java"

# interfaces
.implements Lcom/bytedance/apm6/consumer/slardar/config/b;


# static fields
.field public static final DEFAULT_LOG_MAX_SAVE_DAYS:I = 0x5

.field public static final DEFAULT_MAX_DB_SIZE_MB:I = 0x50


# instance fields
.field a:Ljava/lang/String;

.field b:Ljava/lang/String;

.field c:Ljava/lang/String;

.field d:Ljava/lang/String;

.field e:Ljava/lang/String;

.field f:Ljava/lang/String;

.field g:Ljava/lang/String;

.field h:Ljava/lang/String;

.field private volatile i:Lcom/bytedance/apm6/consumer/slardar/config/a;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "report_setting"

    iput-object v0, p0, Lcom/bytedance/apm6/hub/config/g;->a:Ljava/lang/String;

    const-string v0, "enable_encrypt"

    iput-object v0, p0, Lcom/bytedance/apm6/hub/config/g;->b:Ljava/lang/String;

    const-string v0, "hosts"

    iput-object v0, p0, Lcom/bytedance/apm6/hub/config/g;->c:Ljava/lang/String;

    const-string v0, "apm6_once_max_size_kb"

    iput-object v0, p0, Lcom/bytedance/apm6/hub/config/g;->d:Ljava/lang/String;

    const-string v0, "apm6_uploading_interval"

    iput-object v0, p0, Lcom/bytedance/apm6/hub/config/g;->e:Ljava/lang/String;

    const-string v0, "enable_report_internal_exception"

    iput-object v0, p0, Lcom/bytedance/apm6/hub/config/g;->f:Ljava/lang/String;

    const-string v0, "log_reserve_days"

    iput-object v0, p0, Lcom/bytedance/apm6/hub/config/g;->g:Ljava/lang/String;

    const-string v0, "log_max_size_mb"

    iput-object v0, p0, Lcom/bytedance/apm6/hub/config/g;->h:Ljava/lang/String;

    invoke-static {}, Lcom/bytedance/apm6/hub/config/internal/b;->getInstance()Lcom/bytedance/apm6/hub/config/internal/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm6/hub/config/internal/b;->init()V

    invoke-static {}, Lcom/bytedance/apm6/hub/config/internal/b;->getInstance()Lcom/bytedance/apm6/hub/config/internal/b;

    move-result-object v0

    new-instance v1, Lcom/bytedance/apm6/hub/config/g$1;

    invoke-direct {v1, p0}, Lcom/bytedance/apm6/hub/config/g$1;-><init>(Lcom/bytedance/apm6/hub/config/g;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm6/hub/config/internal/b;->registerConfigListener(Lcom/bytedance/apm6/hub/config/internal/c;)V

    return-void
.end method

.method private static a(Lorg/json/JSONArray;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONArray;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const-string v0, "APM-Setting"

    if-eqz p0, :cond_2

    :try_start_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-lez v1, :cond_2

    new-instance v1, Ljava/util/ArrayList;

    const/4 v2, 0x2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    new-instance v4, Ljava/net/URL;

    invoke-virtual {p0, v3}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_0

    const/16 v5, 0x2e

    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    if-lez v5, :cond_0

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return-object v1

    :catch_0
    move-exception p0

    const-string v1, "parse setting host malformedurl exception"

    invoke-static {v0, v1, p0}, Lcom/bytedance/apm6/util/log/b;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_1

    :catch_1
    move-exception p0

    const-string v1, "parse setting host json exception"

    invoke-static {v0, v1, p0}, Lcom/bytedance/apm6/util/log/b;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_2
    :goto_1
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static synthetic a(Lcom/bytedance/apm6/hub/config/g;Lorg/json/JSONObject;Z)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/bytedance/apm6/hub/config/g;->a(Lorg/json/JSONObject;Z)V

    return-void
.end method

.method private a(Lorg/json/JSONObject;Z)V
    .locals 13

    if-nez p1, :cond_0

    return-void

    :cond_0
    const-string p2, "slardar_api_settings"

    iget-object v0, p0, Lcom/bytedance/apm6/hub/config/g;->a:Ljava/lang/String;

    const-string v1, "general"

    invoke-static {p1, v1, p2, v0}, Lcom/bytedance/apm6/util/f;->optJSONObject(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    if-nez p2, :cond_1

    return-void

    :cond_1
    iget-object v0, p0, Lcom/bytedance/apm6/hub/config/g;->c:Ljava/lang/String;

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/apm6/hub/config/g;->a(Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object v0

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v0}, Lcom/bytedance/apm6/util/g;->isEmpty(Ljava/util/List;)Z

    move-result v3

    const/4 v4, 0x0

    if-nez v3, :cond_4

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move-object v3, v4

    :cond_2
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "https://"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "/monitor/collect/batch/"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-nez v4, :cond_3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "/monitor/collect/c/exception"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :cond_3
    if-nez v3, :cond_2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "/monitor/collect/c/trace_collect"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    :cond_4
    move-object v3, v4

    :cond_5
    iget-object v0, p0, Lcom/bytedance/apm6/hub/config/g;->b:Ljava/lang/String;

    const/4 v5, 0x1

    invoke-virtual {p2, v0, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iget-object v6, p0, Lcom/bytedance/apm6/hub/config/g;->d:Ljava/lang/String;

    const-wide/16 v7, -0x1

    invoke-virtual {p2, v6, v7, v8}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v9

    const-wide/16 v11, 0x400

    mul-long v9, v9, v11

    iget-object v6, p0, Lcom/bytedance/apm6/hub/config/g;->e:Ljava/lang/String;

    invoke-virtual {p2, v6, v7, v8}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v6

    const-wide/16 v11, 0x3e8

    mul-long v6, v6, v11

    iget-object v8, p0, Lcom/bytedance/apm6/hub/config/g;->f:Ljava/lang/String;

    invoke-static {p1, v1, v8}, Lcom/bytedance/apm6/util/f;->optInt(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)I

    move-result v8

    if-ne v8, v5, :cond_6

    goto :goto_1

    :cond_6
    const/4 v5, 0x0

    :goto_1
    new-instance v8, Lcom/bytedance/apm6/consumer/slardar/config/a;

    invoke-direct {v8}, Lcom/bytedance/apm6/consumer/slardar/config/a;-><init>()V

    invoke-virtual {v8, v2}, Lcom/bytedance/apm6/consumer/slardar/config/a;->setReportUrlList(Ljava/util/List;)V

    invoke-virtual {v8, v4}, Lcom/bytedance/apm6/consumer/slardar/config/a;->setExceptionUrl(Ljava/lang/String;)V

    invoke-virtual {v8, v3}, Lcom/bytedance/apm6/consumer/slardar/config/a;->setTraceReportUrl(Ljava/lang/String;)V

    invoke-virtual {v8, v9, v10}, Lcom/bytedance/apm6/consumer/slardar/config/a;->setOnceReportMaxSizeBytes(J)V

    invoke-virtual {v8, v0}, Lcom/bytedance/apm6/consumer/slardar/config/a;->setEncrypt(Z)V

    invoke-virtual {v8, v6, v7}, Lcom/bytedance/apm6/consumer/slardar/config/a;->setReportInterval(J)V

    invoke-virtual {v8, v5}, Lcom/bytedance/apm6/consumer/slardar/config/a;->setUploadInternalException(Z)V

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_7

    const-string v0, "cleanup"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_7

    iget-object v0, p0, Lcom/bytedance/apm6/hub/config/g;->h:Ljava/lang/String;

    const/16 v1, 0x50

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {v8, v0}, Lcom/bytedance/apm6/consumer/slardar/config/a;->setMaxSizeMB(I)V

    iget-object v0, p0, Lcom/bytedance/apm6/hub/config/g;->g:Ljava/lang/String;

    const/4 v1, 0x5

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    invoke-virtual {v8, p1}, Lcom/bytedance/apm6/consumer/slardar/config/a;->setKeepDays(I)V

    :cond_7
    iput-object v8, p0, Lcom/bytedance/apm6/hub/config/g;->i:Lcom/bytedance/apm6/consumer/slardar/config/a;

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result p1

    if-eqz p1, :cond_8

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "received reportSetting="

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "APM-Config"

    invoke-static {p2, p1}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "parsed SlardarHandlerConfig="

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/bytedance/apm6/hub/config/g;->i:Lcom/bytedance/apm6/consumer/slardar/config/a;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_8
    invoke-static {v5}, Lcom/bytedance/apm6/foundation/safety/b;->setEnableReport(Z)V

    invoke-static {v4}, Lcom/bytedance/apm6/foundation/safety/b;->setExceptionUrl(Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/f;->getInstance()Lcom/bytedance/apm6/consumer/slardar/f;

    move-result-object p1

    invoke-virtual {p0}, Lcom/bytedance/apm6/hub/config/g;->getConfig()Lcom/bytedance/apm6/consumer/slardar/config/a;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/bytedance/apm6/consumer/slardar/f;->setSlardarHandlerConfig(Lcom/bytedance/apm6/consumer/slardar/config/a;)V

    return-void
.end method


# virtual methods
.method public getConfig()Lcom/bytedance/apm6/consumer/slardar/config/a;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm6/hub/config/g;->i:Lcom/bytedance/apm6/consumer/slardar/config/a;

    return-object v0
.end method
