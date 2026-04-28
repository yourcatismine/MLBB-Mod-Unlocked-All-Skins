.class public Lcom/bytedance/crash/runtime/config/a;
.super Ljava/lang/Object;
.source "ConfigCommon.java"


# static fields
.field protected static a:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/bytedance/crash/runtime/config/a;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field protected b:Lorg/json/JSONObject;

.field protected c:Z

.field private d:Lorg/json/JSONObject;

.field private e:Lorg/json/JSONObject;

.field private f:Lorg/json/JSONObject;

.field private final g:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/bytedance/crash/runtime/config/a;->a:Ljava/util/HashMap;

    return-void
.end method

.method public constructor <init>(Lorg/json/JSONObject;Ljava/lang/String;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/bytedance/crash/runtime/config/a;->g:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/bytedance/crash/runtime/config/a;->b(Lorg/json/JSONObject;)V

    sget-object p1, Lcom/bytedance/crash/runtime/config/a;->a:Ljava/util/HashMap;

    invoke-virtual {p1, p2, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "after update aid "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    return-void
.end method

.method private b(Lorg/json/JSONObject;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/crash/runtime/config/a;->b:Lorg/json/JSONObject;

    invoke-virtual {p0, p1}, Lcom/bytedance/crash/runtime/config/a;->a(Lorg/json/JSONObject;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/bytedance/crash/runtime/config/a;->c:Z

    return-void
.end method

.method public static configInterval(Ljava/lang/String;)J
    .locals 2

    sget-object v0, Lcom/bytedance/crash/runtime/config/a;->a:Ljava/util/HashMap;

    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/bytedance/crash/runtime/config/a;

    const-wide/32 v0, 0x36ee80

    if-eqz p0, :cond_0

    :try_start_0
    invoke-virtual {p0}, Lcom/bytedance/crash/runtime/config/a;->configInterval()J

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    nop

    :catchall_0
    :cond_0
    return-wide v0
.end method

.method public static enableEnsure(Ljava/lang/String;)Z
    .locals 1

    sget-object v0, Lcom/bytedance/crash/runtime/config/a;->a:Ljava/util/HashMap;

    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/bytedance/crash/runtime/config/a;

    if-eqz p0, :cond_1

    iget-boolean p0, p0, Lcom/bytedance/crash/runtime/config/a;->c:Z

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public static get(Ljava/lang/String;)Lcom/bytedance/crash/runtime/config/a;
    .locals 1

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    sget-object v0, Lcom/bytedance/crash/runtime/config/a;->a:Ljava/util/HashMap;

    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/bytedance/crash/runtime/config/a;

    return-object p0
.end method

.method public static getAppConfig()Lcom/bytedance/crash/runtime/config/a;
    .locals 1

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getCommonParams()Lcom/bytedance/crash/runtime/d;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/runtime/d;->getAid()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/runtime/config/a;->get(Ljava/lang/String;)Lcom/bytedance/crash/runtime/config/a;

    move-result-object v0

    return-object v0
.end method

.method public static getByToken(Ljava/lang/Object;)Lcom/bytedance/crash/runtime/config/a;
    .locals 0

    invoke-static {p0}, Lcom/bytedance/crash/entity/c;->getAidByToken(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/bytedance/crash/runtime/config/a;->get(Ljava/lang/String;)Lcom/bytedance/crash/runtime/config/a;

    move-result-object p0

    return-object p0
.end method

.method public static getOriginConfig()Lorg/json/JSONArray;
    .locals 5

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    sget-object v1, Lcom/bytedance/crash/runtime/config/a;->a:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bytedance/crash/runtime/config/a;

    invoke-virtual {v2}, Lcom/bytedance/crash/runtime/config/a;->getRawJson()Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {v3, v4, v2}, Lcom/bytedance/crash/util/q;->jsonPutWithCatch(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public static getRawJson(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 1

    sget-object v0, Lcom/bytedance/crash/runtime/config/a;->a:Ljava/util/HashMap;

    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/bytedance/crash/runtime/config/a;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/bytedance/crash/runtime/config/a;->getRawJson()Lorg/json/JSONObject;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public static isInited(Ljava/lang/String;)Z
    .locals 1

    sget-object v0, Lcom/bytedance/crash/runtime/config/a;->a:Ljava/util/HashMap;

    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static updateConfigWithAid(Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 1

    sget-object v0, Lcom/bytedance/crash/runtime/config/a;->a:Ljava/util/HashMap;

    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/crash/runtime/config/a;

    if-eqz v0, :cond_0

    invoke-direct {v0, p1}, Lcom/bytedance/crash/runtime/config/a;->b(Lorg/json/JSONObject;)V

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/bytedance/crash/runtime/e;

    invoke-direct {v0, p1, p0}, Lcom/bytedance/crash/runtime/e;-><init>(Lorg/json/JSONObject;Ljava/lang/String;)V

    :goto_0
    return-void
.end method


# virtual methods
.method protected a(Lorg/json/JSONObject;)Z
    .locals 4

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    const-string v1, "exception"

    const-string v2, "enable_upload"

    const-string v3, "exception_modules"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v0, v1}, Lcom/bytedance/crash/util/q;->getIntFromParent(Lorg/json/JSONObject;I[Ljava/lang/String;)I

    move-result p1

    const/4 v1, 0x1

    if-ne p1, v1, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0
.end method

.method public configInterval()J
    .locals 4

    invoke-virtual {p0}, Lcom/bytedance/crash/runtime/config/a;->getRawJson()Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "over_all"

    const-string v2, "get_settings_interval"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/bytedance/crash/util/q;->getStringFromParent(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->decode(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    mul-long v0, v0, v2

    return-wide v0
.end method

.method public enableANR()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public enableJavaCrash()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public enableLaunchCrash()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public enableNativeCrash()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public ensureEnable()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/crash/runtime/config/a;->c:Z

    return v0
.end method

.method public getExceptionMessageSampled(Ljava/lang/String;)Z
    .locals 7

    invoke-static {}, Lcom/bytedance/crash/entity/e;->exceptionNoLimit()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    iget-object v0, p0, Lcom/bytedance/crash/runtime/config/a;->b:Lorg/json/JSONObject;

    const/4 v2, 0x0

    if-nez v0, :cond_1

    return v2

    :cond_1
    iget-object v3, p0, Lcom/bytedance/crash/runtime/config/a;->e:Lorg/json/JSONObject;

    if-nez v3, :cond_2

    const-string v3, "metric_sampling"

    const-string v4, "test"

    const-string v5, "exception_modules"

    const-string v6, "exception"

    filled-new-array {v5, v6, v3, v4}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/bytedance/crash/util/q;->getJsonFromParent(Lorg/json/JSONObject;[Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/crash/runtime/config/a;->e:Lorg/json/JSONObject;

    if-nez v0, :cond_2

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iput-object v0, p0, Lcom/bytedance/crash/runtime/config/a;->e:Lorg/json/JSONObject;

    :cond_2
    iget-object v0, p0, Lcom/bytedance/crash/runtime/config/a;->e:Lorg/json/JSONObject;

    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    invoke-virtual {v0, p1, v3, v4}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v3

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v5

    cmpg-double p1, v5, v3

    if-gtz p1, :cond_3

    goto :goto_0

    :cond_3
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public getLogTypeSwitch(Ljava/lang/String;)Z
    .locals 6

    invoke-static {}, Lcom/bytedance/crash/entity/e;->exceptionNoLimit()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    iget-object v0, p0, Lcom/bytedance/crash/runtime/config/a;->b:Lorg/json/JSONObject;

    const/4 v2, 0x0

    if-nez v0, :cond_1

    return v2

    :cond_1
    const-string v0, "block_monitor"

    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string p1, "caton_monitor"

    :cond_2
    const-string v0, "core_exception_monitor"

    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-boolean p1, p0, Lcom/bytedance/crash/runtime/config/a;->c:Z

    return p1

    :cond_3
    iget-object v0, p0, Lcom/bytedance/crash/runtime/config/a;->d:Lorg/json/JSONObject;

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/bytedance/crash/runtime/config/a;->b:Lorg/json/JSONObject;

    const-string v3, "allow_log_type"

    const-string v4, "test"

    const-string v5, "custom_event_settings"

    filled-new-array {v5, v3, v4}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/bytedance/crash/util/q;->getJsonFromParent(Lorg/json/JSONObject;[Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/crash/runtime/config/a;->d:Lorg/json/JSONObject;

    if-nez v0, :cond_4

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iput-object v0, p0, Lcom/bytedance/crash/runtime/config/a;->d:Lorg/json/JSONObject;

    :cond_4
    iget-object v0, p0, Lcom/bytedance/crash/runtime/config/a;->d:Lorg/json/JSONObject;

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p1

    if-ne p1, v1, :cond_5

    goto :goto_0

    :cond_5
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public getRawJson()Lorg/json/JSONObject;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/runtime/config/a;->b:Lorg/json/JSONObject;

    return-object v0
.end method

.method public getServiceNameSwitch(Ljava/lang/String;)Z
    .locals 5

    iget-object v0, p0, Lcom/bytedance/crash/runtime/config/a;->b:Lorg/json/JSONObject;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    iget-object v2, p0, Lcom/bytedance/crash/runtime/config/a;->f:Lorg/json/JSONObject;

    if-nez v2, :cond_1

    const-string v2, "allow_service_name"

    const-string v3, "test"

    const-string v4, "custom_event_settings"

    filled-new-array {v4, v2, v3}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/bytedance/crash/util/q;->getJsonFromParent(Lorg/json/JSONObject;[Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/crash/runtime/config/a;->f:Lorg/json/JSONObject;

    if-nez v0, :cond_1

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iput-object v0, p0, Lcom/bytedance/crash/runtime/config/a;->f:Lorg/json/JSONObject;

    :cond_1
    iget-object v0, p0, Lcom/bytedance/crash/runtime/config/a;->f:Lorg/json/JSONObject;

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_2

    const/4 v1, 0x1

    :cond_2
    return v1
.end method

.method public isInited()Z
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/runtime/config/a;->b:Lorg/json/JSONObject;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
