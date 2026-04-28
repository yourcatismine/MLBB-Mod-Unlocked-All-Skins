.class public Lcom/bytedance/apm6/foundation/context/a;
.super Lcom/bytedance/apm6/util/a;
.source "ApmContext.java"


# static fields
.field private static a:Lcom/bytedance/apm6/foundation/context/b; = null

.field private static b:Ljava/lang/String; = null

.field private static c:Ljava/lang/Boolean; = null

.field private static d:Ljava/lang/String; = null

.field private static e:I = -0x1

.field private static f:Ljava/lang/String; = null

.field private static g:I = -0x1

.field private static h:Ljava/lang/String; = null

.field private static i:Ljava/lang/String; = null

.field private static j:J = -0x1L

.field private static k:J = 0x0L

.field private static l:I = -0x1

.field private static m:Lorg/json/JSONObject; = null

.field private static n:Ljava/util/Map; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static o:J = -0x1L

.field private static p:Lcom/bytedance/apm/listener/d;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/apm6/util/a;-><init>()V

    return-void
.end method

.method public static doGet(Ljava/lang/String;Ljava/util/Map;)Lcom/bytedance/services/apm/api/d;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/bytedance/services/apm/api/d;"
        }
    .end annotation

    const-class v0, Lcom/bytedance/services/apm/api/IHttpService;

    invoke-static {v0}, Lcom/bytedance/apm6/service/d;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/services/apm/api/IHttpService;

    invoke-interface {v0, p0, p1}, Lcom/bytedance/services/apm/api/IHttpService;->doGet(Ljava/lang/String;Ljava/util/Map;)Lcom/bytedance/services/apm/api/d;

    move-result-object p0

    return-object p0
.end method

.method public static doPost(Ljava/lang/String;Ljava/util/Map;[B)Lcom/bytedance/services/apm/api/d;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;[B)",
            "Lcom/bytedance/services/apm/api/d;"
        }
    .end annotation

    const-class v0, Lcom/bytedance/services/apm/api/IHttpService;

    invoke-static {v0}, Lcom/bytedance/apm6/service/d;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/services/apm/api/IHttpService;

    invoke-interface {v0, p0, p2, p1}, Lcom/bytedance/services/apm/api/IHttpService;->doPost(Ljava/lang/String;[BLjava/util/Map;)Lcom/bytedance/services/apm/api/d;

    move-result-object p0

    return-object p0
.end method

.method public static getAid()I
    .locals 1

    sget-object v0, Lcom/bytedance/apm6/foundation/context/a;->a:Lcom/bytedance/apm6/foundation/context/b;

    invoke-interface {v0}, Lcom/bytedance/apm6/foundation/context/b;->getAid()I

    move-result v0

    return v0
.end method

.method public static getApmContextAdapter()Lcom/bytedance/apm6/foundation/context/b;
    .locals 1

    sget-object v0, Lcom/bytedance/apm6/foundation/context/a;->a:Lcom/bytedance/apm6/foundation/context/b;

    return-object v0
.end method

.method public static getAppVersion()Ljava/lang/String;
    .locals 2

    sget-object v0, Lcom/bytedance/apm6/foundation/context/a;->h:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-class v0, Lcom/bytedance/apm6/foundation/context/a;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/bytedance/apm6/foundation/context/a;->h:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object v1, Lcom/bytedance/apm6/foundation/context/a;->a:Lcom/bytedance/apm6/foundation/context/b;

    invoke-interface {v1}, Lcom/bytedance/apm6/foundation/context/b;->getAppVersion()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/bytedance/apm6/foundation/context/a;->h:Ljava/lang/String;

    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_1
    :goto_0
    sget-object v0, Lcom/bytedance/apm6/foundation/context/a;->h:Ljava/lang/String;

    return-object v0
.end method

.method public static getChannel()Ljava/lang/String;
    .locals 2

    sget-object v0, Lcom/bytedance/apm6/foundation/context/a;->d:Ljava/lang/String;

    if-nez v0, :cond_1

    const-class v0, Lcom/bytedance/apm6/foundation/context/a;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/bytedance/apm6/foundation/context/a;->d:Ljava/lang/String;

    if-nez v1, :cond_0

    sget-object v1, Lcom/bytedance/apm6/foundation/context/a;->a:Lcom/bytedance/apm6/foundation/context/b;

    invoke-interface {v1}, Lcom/bytedance/apm6/foundation/context/b;->getChannel()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/bytedance/apm6/foundation/context/a;->d:Ljava/lang/String;

    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_1
    :goto_0
    sget-object v0, Lcom/bytedance/apm6/foundation/context/a;->d:Ljava/lang/String;

    return-object v0
.end method

.method public static getConfigTime()J
    .locals 2

    sget-wide v0, Lcom/bytedance/apm6/foundation/context/a;->o:J

    return-wide v0
.end method

.method public static getCurrentProcessName()Ljava/lang/String;
    .locals 2

    sget-object v0, Lcom/bytedance/apm6/foundation/context/a;->b:Ljava/lang/String;

    if-nez v0, :cond_1

    const-class v0, Lcom/bytedance/apm6/foundation/context/a;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/bytedance/apm6/foundation/context/a;->b:Ljava/lang/String;

    if-nez v1, :cond_0

    sget-object v1, Lcom/bytedance/apm6/foundation/context/a;->a:Lcom/bytedance/apm6/foundation/context/b;

    invoke-interface {v1}, Lcom/bytedance/apm6/foundation/context/b;->getProcessName()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/bytedance/apm6/foundation/context/a;->b:Ljava/lang/String;

    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_1
    :goto_0
    sget-object v0, Lcom/bytedance/apm6/foundation/context/a;->b:Ljava/lang/String;

    return-object v0
.end method

.method public static getDeviceId()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/bytedance/apm6/foundation/context/a;->a:Lcom/bytedance/apm6/foundation/context/b;

    invoke-interface {v0}, Lcom/bytedance/apm6/foundation/context/b;->getDeviceId()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getInitTimeStamp()J
    .locals 5

    sget-wide v0, Lcom/bytedance/apm6/foundation/context/a;->k:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gtz v4, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/bytedance/apm6/foundation/context/a;->k:J

    :cond_0
    sget-wide v0, Lcom/bytedance/apm6/foundation/context/a;->k:J

    return-wide v0
.end method

.method public static getManifestVersionCode()Ljava/lang/String;
    .locals 3

    sget v0, Lcom/bytedance/apm6/foundation/context/a;->l:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_1

    const-class v0, Lcom/bytedance/apm6/foundation/context/a;

    monitor-enter v0

    :try_start_0
    sget v2, Lcom/bytedance/apm6/foundation/context/a;->l:I

    if-ne v2, v1, :cond_0

    sget-object v1, Lcom/bytedance/apm6/foundation/context/a;->a:Lcom/bytedance/apm6/foundation/context/b;

    invoke-interface {v1}, Lcom/bytedance/apm6/foundation/context/b;->getManifestVersionCode()I

    move-result v1

    sput v1, Lcom/bytedance/apm6/foundation/context/a;->l:I

    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_1
    :goto_0
    sget v0, Lcom/bytedance/apm6/foundation/context/a;->l:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getNtpTimeService()Lcom/bytedance/apm/listener/d;
    .locals 1

    sget-object v0, Lcom/bytedance/apm6/foundation/context/a;->p:Lcom/bytedance/apm/listener/d;

    return-object v0
.end method

.method public static getReleaseBuild()Ljava/lang/String;
    .locals 2

    sget-object v0, Lcom/bytedance/apm6/foundation/context/a;->i:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-class v0, Lcom/bytedance/apm6/foundation/context/a;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/bytedance/apm6/foundation/context/a;->i:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object v1, Lcom/bytedance/apm6/foundation/context/a;->a:Lcom/bytedance/apm6/foundation/context/b;

    invoke-interface {v1}, Lcom/bytedance/apm6/foundation/context/b;->getReleaseBuild()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/bytedance/apm6/foundation/context/a;->i:Ljava/lang/String;

    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_1
    :goto_0
    sget-object v0, Lcom/bytedance/apm6/foundation/context/a;->i:Ljava/lang/String;

    return-object v0
.end method

.method public static getSessionId()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/bytedance/apm6/foundation/context/a;->a:Lcom/bytedance/apm6/foundation/context/b;

    invoke-interface {v0}, Lcom/bytedance/apm6/foundation/context/b;->getSessionId()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getStableHeaderExtras()Lorg/json/JSONObject;
    .locals 2

    sget-object v0, Lcom/bytedance/apm6/foundation/context/a;->m:Lorg/json/JSONObject;

    if-nez v0, :cond_1

    const-class v0, Lcom/bytedance/apm6/foundation/context/a;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/bytedance/apm6/foundation/context/a;->m:Lorg/json/JSONObject;

    if-nez v1, :cond_0

    sget-object v1, Lcom/bytedance/apm6/foundation/context/a;->a:Lcom/bytedance/apm6/foundation/context/b;

    invoke-interface {v1}, Lcom/bytedance/apm6/foundation/context/b;->getStableHeaderExtras()Lorg/json/JSONObject;

    move-result-object v1

    sput-object v1, Lcom/bytedance/apm6/foundation/context/a;->m:Lorg/json/JSONObject;

    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_1
    :goto_0
    sget-object v0, Lcom/bytedance/apm6/foundation/context/a;->m:Lorg/json/JSONObject;

    return-object v0
.end method

.method public static getStartId()J
    .locals 5

    sget-wide v0, Lcom/bytedance/apm6/foundation/context/a;->j:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gez v4, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/bytedance/apm6/foundation/context/a;->j:J

    :cond_0
    sget-wide v0, Lcom/bytedance/apm6/foundation/context/a;->j:J

    return-wide v0
.end method

.method public static getUpdateVersionCode()I
    .locals 3

    sget v0, Lcom/bytedance/apm6/foundation/context/a;->e:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_1

    const-class v0, Lcom/bytedance/apm6/foundation/context/a;

    monitor-enter v0

    :try_start_0
    sget v2, Lcom/bytedance/apm6/foundation/context/a;->e:I

    if-ne v2, v1, :cond_0

    sget-object v1, Lcom/bytedance/apm6/foundation/context/a;->a:Lcom/bytedance/apm6/foundation/context/b;

    invoke-interface {v1}, Lcom/bytedance/apm6/foundation/context/b;->getUpdateVersionCode()I

    move-result v1

    sput v1, Lcom/bytedance/apm6/foundation/context/a;->e:I

    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_1
    :goto_0
    sget v0, Lcom/bytedance/apm6/foundation/context/a;->e:I

    return v0
.end method

.method public static getUrlParams()Ljava/util/Map;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/bytedance/apm6/foundation/context/a;->n:Ljava/util/Map;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/bytedance/apm6/foundation/context/a;->n:Ljava/util/Map;

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->getAid()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "aid"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/bytedance/apm6/foundation/context/a;->n:Ljava/util/Map;

    const-string v1, "os"

    const-string v2, "Android"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/bytedance/apm6/foundation/context/a;->n:Ljava/util/Map;

    const-string v1, "device_platform"

    const-string v2, "android"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/bytedance/apm6/foundation/context/a;->n:Ljava/util/Map;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "os_api"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/bytedance/apm6/foundation/context/a;->n:Ljava/util/Map;

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->getUpdateVersionCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "update_version_code"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/bytedance/apm6/foundation/context/a;->n:Ljava/util/Map;

    const-string/jumbo v1, "version_code"

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->getAppVersion()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/bytedance/apm6/foundation/context/a;->n:Ljava/util/Map;

    const-string v1, "channel"

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->getChannel()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/bytedance/apm6/foundation/context/a;->n:Ljava/util/Map;

    const-string v1, "device_model"

    sget-object v2, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/bytedance/apm6/foundation/context/a;->n:Ljava/util/Map;

    const-string v1, "device_brand"

    sget-object v2, Landroid/os/Build;->BRAND:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    sget-object v0, Lcom/bytedance/apm6/foundation/context/a;->n:Ljava/util/Map;

    const-string v1, "device_id"

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->getDeviceId()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lcom/bytedance/apm6/foundation/context/a;->n:Ljava/util/Map;

    const-string v1, "_log_level"

    const-string v2, "debug"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    :try_start_0
    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->getApmContextAdapter()Lcom/bytedance/apm6/foundation/context/b;

    move-result-object v0

    invoke-interface {v0}, Lcom/bytedance/apm6/foundation/context/b;->getParamsExtras()Ljava/util/Map;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v1

    if-lez v1, :cond_2

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    sget-object v2, Lcom/bytedance/apm6/foundation/context/a;->n:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v2, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    :cond_2
    sget-object v0, Lcom/bytedance/apm6/foundation/context/a;->n:Ljava/util/Map;

    return-object v0
.end method

.method public static getUserID()J
    .locals 2

    sget-object v0, Lcom/bytedance/apm6/foundation/context/a;->a:Lcom/bytedance/apm6/foundation/context/b;

    invoke-interface {v0}, Lcom/bytedance/apm6/foundation/context/b;->getUid()J

    move-result-wide v0

    return-wide v0
.end method

.method public static getVersionCode()I
    .locals 3

    sget v0, Lcom/bytedance/apm6/foundation/context/a;->g:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_1

    const-class v0, Lcom/bytedance/apm6/foundation/context/a;

    monitor-enter v0

    :try_start_0
    sget v2, Lcom/bytedance/apm6/foundation/context/a;->g:I

    if-ne v2, v1, :cond_0

    sget-object v1, Lcom/bytedance/apm6/foundation/context/a;->a:Lcom/bytedance/apm6/foundation/context/b;

    invoke-interface {v1}, Lcom/bytedance/apm6/foundation/context/b;->getVersionCode()I

    move-result v1

    sput v1, Lcom/bytedance/apm6/foundation/context/a;->g:I

    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_1
    :goto_0
    sget v0, Lcom/bytedance/apm6/foundation/context/a;->g:I

    return v0
.end method

.method public static getVersionName()Ljava/lang/String;
    .locals 2

    sget-object v0, Lcom/bytedance/apm6/foundation/context/a;->f:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-class v0, Lcom/bytedance/apm6/foundation/context/a;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/bytedance/apm6/foundation/context/a;->f:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object v1, Lcom/bytedance/apm6/foundation/context/a;->a:Lcom/bytedance/apm6/foundation/context/b;

    invoke-interface {v1}, Lcom/bytedance/apm6/foundation/context/b;->getVersionName()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/bytedance/apm6/foundation/context/a;->f:Ljava/lang/String;

    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_1
    :goto_0
    sget-object v0, Lcom/bytedance/apm6/foundation/context/a;->f:Ljava/lang/String;

    return-object v0
.end method

.method public static isMainProcess()Z
    .locals 4

    sget-object v0, Lcom/bytedance/apm6/foundation/context/a;->c:Ljava/lang/Boolean;

    if-nez v0, :cond_3

    const-class v0, Lcom/bytedance/apm6/foundation/context/a;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/bytedance/apm6/foundation/context/a;->c:Ljava/lang/Boolean;

    if-nez v1, :cond_2

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->getCurrentProcessName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    const-string v3, ":"

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    sput-object v1, Lcom/bytedance/apm6/foundation/context/a;->c:Ljava/lang/Boolean;

    goto :goto_0

    :cond_0
    if-eqz v1, :cond_1

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->getContext()Landroid/app/Application;

    move-result-object v3

    invoke-virtual {v3}, Landroid/app/Application;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v2, 0x1

    :cond_1
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    sput-object v1, Lcom/bytedance/apm6/foundation/context/a;->c:Ljava/lang/Boolean;

    :cond_2
    :goto_0
    monitor-exit v0

    goto :goto_1

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_3
    :goto_1
    sget-object v0, Lcom/bytedance/apm6/foundation/context/a;->c:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public static setApmContextAdapter(Lcom/bytedance/apm6/foundation/context/b;)V
    .locals 1

    if-eqz p0, :cond_0

    sput-object p0, Lcom/bytedance/apm6/foundation/context/a;->a:Lcom/bytedance/apm6/foundation/context/b;

    invoke-interface {p0}, Lcom/bytedance/apm6/foundation/context/b;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/bytedance/apm6/util/a;->setContext(Landroid/content/Context;)V

    return-void

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "apmAdapter cannot be null!"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static setConfigTime(J)V
    .locals 0

    sput-wide p0, Lcom/bytedance/apm6/foundation/context/a;->o:J

    return-void
.end method

.method public static setInitTimeStamp(J)V
    .locals 0

    sput-wide p0, Lcom/bytedance/apm6/foundation/context/a;->k:J

    return-void
.end method

.method public static setNtpTimeService(Lcom/bytedance/apm/listener/d;)V
    .locals 0

    sput-object p0, Lcom/bytedance/apm6/foundation/context/a;->p:Lcom/bytedance/apm/listener/d;

    return-void
.end method

.method public static setStartId(J)V
    .locals 0

    sput-wide p0, Lcom/bytedance/apm6/foundation/context/a;->j:J

    return-void
.end method
