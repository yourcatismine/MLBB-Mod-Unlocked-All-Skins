.class public Lcom/bytedance/apm/c;
.super Ljava/lang/Object;
.source "ApmContext.java"


# static fields
.field private static A:Ljava/lang/String;

.field private static B:Z

.field private static C:Lcom/bytedance/apm/g;

.field private static D:Z

.field private static E:Lcom/bytedance/apm/e;

.field private static F:Lcom/bytedance/apm/core/d;

.field private static a:Landroid/content/Context;

.field private static b:Z

.field private static c:Z

.field private static d:Z

.field private static e:Z

.field private static f:J

.field private static g:J

.field private static h:Lorg/json/JSONObject;

.field private static i:Lcom/bytedance/apm/core/c;

.field private static j:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static k:Lcom/bytedance/services/apm/api/IHttpService;

.field private static l:J

.field private static volatile m:I

.field private static n:Z

.field private static o:Z

.field private static p:J

.field private static q:J

.field private static r:J

.field private static s:J

.field private static t:Ljava/lang/String;

.field private static u:Z

.field private static v:Z

.field private static w:Z

.field private static x:J

.field private static y:Z

.field private static z:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    sput-object v0, Lcom/bytedance/apm/c;->h:Lorg/json/JSONObject;

    new-instance v0, Lcom/bytedance/apm/core/b;

    invoke-direct {v0}, Lcom/bytedance/apm/core/b;-><init>()V

    sput-object v0, Lcom/bytedance/apm/c;->i:Lcom/bytedance/apm/core/c;

    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lcom/bytedance/apm/c;->j:Ljava/util/Map;

    new-instance v0, Lcom/bytedance/apm/net/DefaultHttpServiceImpl;

    invoke-direct {v0}, Lcom/bytedance/apm/net/DefaultHttpServiceImpl;-><init>()V

    sput-object v0, Lcom/bytedance/apm/c;->k:Lcom/bytedance/services/apm/api/IHttpService;

    const-wide/16 v0, -0x1

    sput-wide v0, Lcom/bytedance/apm/c;->l:J

    const/4 v0, -0x1

    sput v0, Lcom/bytedance/apm/c;->m:I

    const/4 v0, 0x0

    sput-boolean v0, Lcom/bytedance/apm/c;->n:Z

    const-wide/16 v1, 0x0

    sput-wide v1, Lcom/bytedance/apm/c;->x:J

    const/4 v1, 0x1

    sput-boolean v1, Lcom/bytedance/apm/c;->y:Z

    sput-boolean v1, Lcom/bytedance/apm/c;->B:Z

    sput-boolean v0, Lcom/bytedance/apm/c;->D:Z

    const/4 v0, 0x0

    sput-object v0, Lcom/bytedance/apm/c;->E:Lcom/bytedance/apm/e;

    sput-object v0, Lcom/bytedance/apm/c;->F:Lcom/bytedance/apm/core/d;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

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

    sget-object v0, Lcom/bytedance/apm/c;->k:Lcom/bytedance/services/apm/api/IHttpService;

    invoke-interface {v0, p0, p1}, Lcom/bytedance/services/apm/api/IHttpService;->doGet(Ljava/lang/String;Ljava/util/Map;)Lcom/bytedance/services/apm/api/d;

    move-result-object p0

    return-object p0
.end method

.method public static doPost(Ljava/lang/String;[BLjava/util/Map;)Lcom/bytedance/services/apm/api/d;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[B",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/bytedance/services/apm/api/d;"
        }
    .end annotation

    sget-object v0, Lcom/bytedance/apm/c;->k:Lcom/bytedance/services/apm/api/IHttpService;

    invoke-interface {v0, p0, p1, p2}, Lcom/bytedance/services/apm/api/IHttpService;->doPost(Ljava/lang/String;[BLjava/util/Map;)Lcom/bytedance/services/apm/api/d;

    move-result-object p0

    return-object p0
.end method

.method public static extendHeader(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 2

    sget-object v0, Lcom/bytedance/apm/c;->h:Lorg/json/JSONObject;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    :try_start_0
    invoke-virtual {v0, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p0, 0x1

    return p0

    :catch_0
    return v1
.end method

.method public static getAlogFilesDir()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/bytedance/apm/c;->A:Ljava/lang/String;

    return-object v0
.end method

.method public static getAppLaunchStartTimestamp()J
    .locals 2

    sget-wide v0, Lcom/bytedance/apm/c;->p:J

    return-wide v0
.end method

.method public static getContext()Landroid/content/Context;
    .locals 1

    sget-object v0, Lcom/bytedance/apm/c;->a:Landroid/content/Context;

    return-object v0
.end method

.method public static getCurrentProcessName()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/bytedance/apm/c;->t:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Lcom/bytedance/apm/util/b;->getProcessName(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/bytedance/apm/c;->t:Ljava/lang/String;

    :cond_0
    sget-object v0, Lcom/bytedance/apm/c;->t:Ljava/lang/String;

    return-object v0
.end method

.method public static getDeltaTime()J
    .locals 4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    sub-long/2addr v0, v2

    return-wide v0
.end method

.method public static getDynamicParams()Lcom/bytedance/apm/core/c;
    .locals 1

    sget-object v0, Lcom/bytedance/apm/c;->i:Lcom/bytedance/apm/core/c;

    return-object v0
.end method

.method public static getHeader()Lorg/json/JSONObject;
    .locals 1

    sget-object v0, Lcom/bytedance/apm/c;->h:Lorg/json/JSONObject;

    return-object v0
.end method

.method public static getHttpService()Lcom/bytedance/services/apm/api/IHttpService;
    .locals 1

    sget-object v0, Lcom/bytedance/apm/c;->k:Lcom/bytedance/services/apm/api/IHttpService;

    return-object v0
.end method

.method public static getInitCostTime()J
    .locals 2

    sget-wide v0, Lcom/bytedance/apm/c;->f:J

    return-wide v0
.end method

.method public static getInitTimeStamp()J
    .locals 5

    sget-wide v0, Lcom/bytedance/apm/c;->q:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/bytedance/apm/c;->q:J

    :cond_0
    sget-wide v0, Lcom/bytedance/apm/c;->q:J

    return-wide v0
.end method

.method public static getInitUpTimestamp()J
    .locals 2

    sget-wide v0, Lcom/bytedance/apm/c;->r:J

    return-wide v0
.end method

.method public static getLaunchMode()I
    .locals 1

    sget v0, Lcom/bytedance/apm/c;->m:I

    return v0
.end method

.method public static getNetType()Ljava/lang/String;
    .locals 2

    sget-object v0, Lcom/bytedance/apm/c;->k:Lcom/bytedance/services/apm/api/IHttpService;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "DefaultTTNetImpl"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v0, "ttnet"

    :cond_0
    return-object v0
.end method

.method public static getPackageName()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/bytedance/apm/c;->a:Landroid/content/Context;

    if-nez v0, :cond_0

    const-string v0, ""

    return-object v0

    :cond_0
    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static declared-synchronized getParams()Lcom/bytedance/apm/g;
    .locals 2

    const-class v0, Lcom/bytedance/apm/c;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/bytedance/apm/c;->C:Lcom/bytedance/apm/g;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized getParamsExtras()Ljava/util/Map;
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

    const-class v0, Lcom/bytedance/apm/c;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/bytedance/apm/c;->F:Lcom/bytedance/apm/core/d;

    if-eqz v1, :cond_1

    invoke-interface {v1}, Lcom/bytedance/apm/core/d;->getQueryParams()Ljava/util/Map;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v2

    if-lez v2, :cond_1

    sget-object v2, Lcom/bytedance/apm/c;->C:Lcom/bytedance/apm/g;

    invoke-virtual {v2}, Lcom/bytedance/apm/g;->getParamExtras()Ljava/util/Map;

    move-result-object v2

    if-eqz v2, :cond_0

    new-instance v2, Ljava/util/HashMap;

    sget-object v3, Lcom/bytedance/apm/c;->C:Lcom/bytedance/apm/g;

    invoke-virtual {v3}, Lcom/bytedance/apm/g;->getParamExtras()Ljava/util/Map;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    invoke-virtual {v2, v1}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v2

    :cond_0
    monitor-exit v0

    return-object v1

    :cond_1
    :try_start_1
    sget-object v1, Lcom/bytedance/apm/c;->C:Lcom/bytedance/apm/g;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Lcom/bytedance/apm/g;->getParamExtras()Ljava/util/Map;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return-object v1

    :cond_2
    monitor-exit v0

    const/4 v0, 0x0

    return-object v0

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static getProgressListener()Lcom/bytedance/apm/e;
    .locals 1

    sget-object v0, Lcom/bytedance/apm/c;->E:Lcom/bytedance/apm/e;

    return-object v0
.end method

.method public static declared-synchronized getQueryParams()Lcom/bytedance/apm/core/d;
    .locals 2

    const-class v0, Lcom/bytedance/apm/c;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/bytedance/apm/c;->F:Lcom/bytedance/apm/core/d;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized getQueryParamsMap()Ljava/util/Map;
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

    const-class v0, Lcom/bytedance/apm/c;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/bytedance/apm/c;->F:Lcom/bytedance/apm/core/d;

    if-eqz v1, :cond_0

    invoke-interface {v1}, Lcom/bytedance/apm/core/d;->getQueryParams()Ljava/util/Map;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v2

    if-lez v2, :cond_0

    new-instance v2, Ljava/util/HashMap;

    sget-object v3, Lcom/bytedance/apm/c;->j:Ljava/util/Map;

    invoke-direct {v2, v3}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    invoke-virtual {v2, v1}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v2

    :cond_0
    :try_start_1
    sget-object v1, Lcom/bytedance/apm/c;->j:Ljava/util/Map;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static getReportSeqNo()J
    .locals 4

    sget-wide v0, Lcom/bytedance/apm/c;->x:J

    const-wide/16 v2, 0x1

    add-long/2addr v2, v0

    sput-wide v2, Lcom/bytedance/apm/c;->x:J

    return-wide v0
.end method

.method public static getSlardarConfigUrls()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/bytedance/apm/c;->z:Ljava/util/List;

    return-object v0
.end method

.method public static getStartCostTime()J
    .locals 2

    sget-wide v0, Lcom/bytedance/apm/c;->g:J

    return-wide v0
.end method

.method public static getStartId()J
    .locals 5

    sget-wide v0, Lcom/bytedance/apm/c;->l:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/bytedance/apm/c;->l:J

    :cond_0
    sget-wide v0, Lcom/bytedance/apm/c;->l:J

    return-wide v0
.end method

.method public static getStartTimeStamp()J
    .locals 2

    sget-wide v0, Lcom/bytedance/apm/c;->s:J

    return-wide v0
.end method

.method public static getTimeRange(J)Ljava/lang/String;
    .locals 3

    sget-wide v0, Lcom/bytedance/apm/c;->q:J

    sub-long/2addr p0, v0

    const-wide/16 v0, 0x7530

    cmp-long v2, p0, v0

    if-gez v2, :cond_0

    const-string p0, "0 - 30s"

    return-object p0

    :cond_0
    const-wide/32 v0, 0xea60

    cmp-long v2, p0, v0

    if-gez v2, :cond_1

    const-string p0, "30s - 1min"

    return-object p0

    :cond_1
    const-wide/32 v0, 0x1d4c0

    cmp-long v2, p0, v0

    if-gez v2, :cond_2

    const-string p0, "1min - 2min"

    return-object p0

    :cond_2
    const-wide/32 v0, 0x493e0

    cmp-long v2, p0, v0

    if-gez v2, :cond_3

    const-string p0, "2min - 5min"

    return-object p0

    :cond_3
    const-wide/32 v0, 0x927c0

    cmp-long v2, p0, v0

    if-gez v2, :cond_4

    const-string p0, "5min - 10min"

    return-object p0

    :cond_4
    const-wide/32 v0, 0x1b7740

    cmp-long v2, p0, v0

    if-gez v2, :cond_5

    const-string p0, "10min - 30min"

    return-object p0

    :cond_5
    const-wide/32 v0, 0x36ee80

    cmp-long v2, p0, v0

    if-gez v2, :cond_6

    const-string p0, "30min - 1h"

    return-object p0

    :cond_6
    const-string p0, "1h - "

    return-object p0
.end method

.method public static isAutomationTest()Z
    .locals 1

    sget-boolean v0, Lcom/bytedance/apm/c;->e:Z

    return v0
.end method

.method public static isDebugMode()Z
    .locals 1

    sget-boolean v0, Lcom/bytedance/apm/c;->b:Z

    if-nez v0, :cond_1

    sget-boolean v0, Lcom/bytedance/apm/c;->d:Z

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

.method public static isDeviceInfoOnPerfDataEnabled()Z
    .locals 1

    sget-boolean v0, Lcom/bytedance/apm/c;->v:Z

    return v0
.end method

.method public static isExceptionTrafficSwitchOn()Z
    .locals 1

    sget-boolean v0, Lcom/bytedance/apm/c;->o:Z

    return v0
.end method

.method public static isInitFinish()Z
    .locals 1

    sget-boolean v0, Lcom/bytedance/apm/c;->D:Z

    return v0
.end method

.method public static isInternalTest()Z
    .locals 1

    sget-boolean v0, Lcom/bytedance/apm/c;->c:Z

    return v0
.end method

.method public static isLocalChannel()Z
    .locals 2

    sget-object v0, Lcom/bytedance/apm/c;->h:Lorg/json/JSONObject;

    if-eqz v0, :cond_1

    const-string v1, "channel"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/bytedance/apm/c;->h:Lorg/json/JSONObject;

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "local"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x0

    return v0
.end method

.method public static isMainProcess()Z
    .locals 4

    sget-boolean v0, Lcom/bytedance/apm/c;->u:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    sget-object v0, Lcom/bytedance/apm/c;->a:Landroid/content/Context;

    if-nez v0, :cond_1

    invoke-static {}, Lcom/bytedance/apm/c;->isMainProcessSimple()Z

    move-result v0

    return v0

    :cond_1
    invoke-static {}, Lcom/bytedance/apm/c;->getCurrentProcessName()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    const-string v3, ":"

    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_2

    sput-boolean v2, Lcom/bytedance/apm/c;->u:Z

    goto :goto_1

    :cond_2
    if-eqz v0, :cond_3

    sget-object v3, Lcom/bytedance/apm/c;->a:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_0

    :cond_3
    const/4 v1, 0x0

    :goto_0
    sput-boolean v1, Lcom/bytedance/apm/c;->u:Z

    :goto_1
    sget-boolean v0, Lcom/bytedance/apm/c;->u:Z

    return v0
.end method

.method public static isMainProcessSimple()Z
    .locals 3

    sget-boolean v0, Lcom/bytedance/apm/c;->u:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    invoke-static {}, Lcom/bytedance/apm/c;->getCurrentProcessName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    const-string v2, ":"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    return v0

    :cond_1
    return v1
.end method

.method public static isNeedSalvage()Z
    .locals 1

    sget-boolean v0, Lcom/bytedance/apm/c;->y:Z

    return v0
.end method

.method public static isStopWhenBackground()Z
    .locals 1

    sget-boolean v0, Lcom/bytedance/apm/c;->n:Z

    return v0
.end method

.method public static setAlogFilesDir(Ljava/lang/String;)V
    .locals 0

    sput-object p0, Lcom/bytedance/apm/c;->A:Ljava/lang/String;

    return-void
.end method

.method public static setAppLaunchStartTimestamp(J)V
    .locals 5

    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-gtz v2, :cond_0

    return-void

    :cond_0
    sget-wide v2, Lcom/bytedance/apm/c;->p:J

    cmp-long v4, v2, v0

    if-eqz v4, :cond_1

    cmp-long v0, p0, v2

    if-gez v0, :cond_2

    :cond_1
    sput-wide p0, Lcom/bytedance/apm/c;->p:J

    :cond_2
    return-void
.end method

.method public static setAutomationTest(Z)V
    .locals 0

    sput-boolean p0, Lcom/bytedance/apm/c;->e:Z

    return-void
.end method

.method public static setContext(Landroid/content/Context;)V
    .locals 0

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-static {p0}, Lcom/bytedance/apm/util/b;->getApplication(Landroid/content/Context;)Landroid/app/Application;

    move-result-object p0

    sput-object p0, Lcom/bytedance/apm/c;->a:Landroid/content/Context;

    return-void
.end method

.method public static setCurrentProcessName(Ljava/lang/String;)V
    .locals 0

    sput-object p0, Lcom/bytedance/apm/c;->t:Ljava/lang/String;

    return-void
.end method

.method public static setDebugMode(Z)V
    .locals 0

    sput-boolean p0, Lcom/bytedance/apm/c;->b:Z

    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result p0

    invoke-static {p0}, Lcom/bytedance/apm6/foundation/context/a;->setDebugMode(Z)V

    return-void
.end method

.method public static setDeviceInfoOnPerfDataEnabled(Z)V
    .locals 0

    sput-boolean p0, Lcom/bytedance/apm/c;->v:Z

    return-void
.end method

.method public static setDoctorDebugMode(Z)V
    .locals 0

    sput-boolean p0, Lcom/bytedance/apm/c;->d:Z

    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result p0

    invoke-static {p0}, Lcom/bytedance/apm6/foundation/context/a;->setDebugMode(Z)V

    return-void
.end method

.method public static declared-synchronized setDynamicParams(Lcom/bytedance/apm/core/c;)V
    .locals 4

    const-class v0, Lcom/bytedance/apm/c;

    monitor-enter v0

    :try_start_0
    sput-object p0, Lcom/bytedance/apm/c;->i:Lcom/bytedance/apm/core/c;

    invoke-interface {p0}, Lcom/bytedance/apm/core/c;->getCommonParams()Ljava/util/Map;

    move-result-object p0

    sput-object p0, Lcom/bytedance/apm/c;->j:Ljava/util/Map;

    if-nez p0, :cond_0

    new-instance p0, Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    sput-object p0, Lcom/bytedance/apm/c;->j:Ljava/util/Map;

    :cond_0
    sget-object p0, Lcom/bytedance/apm/c;->j:Ljava/util/Map;

    const-string v1, "aid"

    invoke-interface {p0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    sget-object p0, Lcom/bytedance/apm/c;->j:Ljava/util/Map;

    const-string v1, "aid"

    sget-object v2, Lcom/bytedance/apm/c;->h:Lorg/json/JSONObject;

    const-string v3, "aid"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    sget-object p0, Lcom/bytedance/apm/c;->j:Ljava/util/Map;

    const-string v1, "device_id"

    invoke-interface {p0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    sget-object p0, Lcom/bytedance/apm/c;->j:Ljava/util/Map;

    const-string v1, "device_id"

    sget-object v2, Lcom/bytedance/apm/c;->h:Lorg/json/JSONObject;

    const-string v3, "device_id"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    sget-object p0, Lcom/bytedance/apm/c;->j:Ljava/util/Map;

    const-string v1, "device_platform"

    invoke-interface {p0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    sget-object p0, Lcom/bytedance/apm/c;->j:Ljava/util/Map;

    const-string v1, "device_platform"

    const-string v2, "android"

    invoke-interface {p0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    sget-object p0, Lcom/bytedance/apm/c;->j:Ljava/util/Map;

    const-string v1, "os"

    const-string v2, "Android"

    invoke-interface {p0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p0, Lcom/bytedance/apm/c;->j:Ljava/util/Map;

    const-string v1, "update_version_code"

    invoke-interface {p0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    sget-object p0, Lcom/bytedance/apm/c;->j:Ljava/util/Map;

    const-string v1, "update_version_code"

    sget-object v2, Lcom/bytedance/apm/c;->h:Lorg/json/JSONObject;

    const-string v3, "update_version_code"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4
    sget-object p0, Lcom/bytedance/apm/c;->j:Ljava/util/Map;

    const-string/jumbo v1, "version_code"

    invoke-interface {p0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5

    sget-object p0, Lcom/bytedance/apm/c;->j:Ljava/util/Map;

    const-string/jumbo v1, "version_code"

    sget-object v2, Lcom/bytedance/apm/c;->h:Lorg/json/JSONObject;

    const-string/jumbo v3, "version_code"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_5
    sget-object p0, Lcom/bytedance/apm/c;->j:Ljava/util/Map;

    const-string v1, "channel"

    invoke-interface {p0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6

    sget-object p0, Lcom/bytedance/apm/c;->j:Ljava/util/Map;

    const-string v1, "channel"

    sget-object v2, Lcom/bytedance/apm/c;->h:Lorg/json/JSONObject;

    const-string v3, "channel"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_6
    sget-object p0, Lcom/bytedance/apm/c;->j:Ljava/util/Map;

    const-string v1, "os_api"

    invoke-interface {p0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_7

    sget-object p0, Lcom/bytedance/apm/c;->j:Ljava/util/Map;

    const-string v1, "os_api"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_7
    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result p0

    if-eqz p0, :cond_8

    sget-object p0, Lcom/bytedance/apm/c;->j:Ljava/util/Map;

    const-string v1, "_log_level"

    invoke-interface {p0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_8

    sget-object p0, Lcom/bytedance/apm/c;->j:Ljava/util/Map;

    const-string v1, "_log_level"

    const-string v2, "debug"

    invoke-interface {p0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_8
    sget-object p0, Lcom/bytedance/apm/c;->C:Lcom/bytedance/apm/g;

    if-nez p0, :cond_9

    new-instance p0, Lcom/bytedance/apm/g;

    invoke-direct {p0}, Lcom/bytedance/apm/g;-><init>()V

    sput-object p0, Lcom/bytedance/apm/c;->C:Lcom/bytedance/apm/g;

    :cond_9
    sget-object p0, Lcom/bytedance/apm/c;->C:Lcom/bytedance/apm/g;

    new-instance v1, Ljava/util/HashMap;

    sget-object v2, Lcom/bytedance/apm/c;->j:Ljava/util/Map;

    invoke-direct {v1, v2}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    invoke-virtual {p0, v1}, Lcom/bytedance/apm/g;->setParamExtras(Ljava/util/Map;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static setExceptionTrafficDetect(Z)V
    .locals 0

    sput-boolean p0, Lcom/bytedance/apm/c;->o:Z

    return-void
.end method

.method public static declared-synchronized setHeaderInfo(Lorg/json/JSONObject;)V
    .locals 5

    const-class v0, Lcom/bytedance/apm/c;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/bytedance/apm/c;->C:Lcom/bytedance/apm/g;

    if-nez v1, :cond_0

    new-instance v1, Lcom/bytedance/apm/g;

    invoke-direct {v1}, Lcom/bytedance/apm/g;-><init>()V

    sput-object v1, Lcom/bytedance/apm/c;->C:Lcom/bytedance/apm/g;

    :cond_0
    const-string v1, "os"

    const-string v2, "Android"

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "device_platform"

    const-string v2, "android"

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "os_version"

    sget-object v2, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "os_api"

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "device_model"

    sget-object v2, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "device_brand"

    sget-object v2, Landroid/os/Build;->BRAND:Ljava/lang/String;

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "device_manufacturer"

    sget-object v2, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "process_name"

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v2

    invoke-static {v2}, Lcom/bytedance/apm/util/b;->getProcessName(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "sid"

    invoke-static {}, Lcom/bytedance/apm/c;->getStartId()J

    move-result-wide v2

    invoke-virtual {p0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v1, "phone_startup_time"

    invoke-static {}, Lcom/bytedance/apm/c;->getInitTimeStamp()J

    move-result-wide v2

    invoke-virtual {p0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string/jumbo v1, "verify_info"

    invoke-static {}, Lcom/bytedance/apm/util/ae;->getReleaseBuild()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "rom_version"

    invoke-static {}, Lcom/bytedance/apm/util/ad;->getRomInfo()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string/jumbo v1, "version_name"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_1

    invoke-static {}, Lcom/bytedance/apm/c;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-static {}, Lcom/bytedance/apm/c;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    const-string/jumbo v3, "version_name"

    iget-object v4, v1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-virtual {p0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    const-string v3, "app_version"

    invoke-virtual {p0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_2

    const-string v3, "app_version"

    const-string/jumbo v4, "version_name"

    invoke-virtual {p0, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_2
    const-string/jumbo v3, "version_code"

    invoke-virtual {p0, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_4

    if-nez v1, :cond_3

    invoke-static {}, Lcom/bytedance/apm/c;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-static {}, Lcom/bytedance/apm/c;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    :cond_3
    const-string/jumbo v2, "version_code"

    iget v1, v1, Landroid/content/pm/PackageInfo;->versionCode:I

    invoke-virtual {p0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    :cond_4
    const-string v1, "package"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_5

    const-string v1, "package"

    invoke-static {}, Lcom/bytedance/apm/c;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_5
    const-string v1, "monitor_version"

    const-string v2, "5.0.19.1-alpha.43"

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    goto/16 :goto_5

    :catch_0
    :goto_1
    :try_start_1
    sget-object v1, Lcom/bytedance/apm/c;->C:Lcom/bytedance/apm/g;

    const-string v2, "process_name"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/bytedance/apm/g;->setProcessName(Ljava/lang/String;)V

    sget-object v1, Lcom/bytedance/apm/c;->C:Lcom/bytedance/apm/g;

    const-string v2, "device_id"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/bytedance/apm/g;->setDeviceId(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    sget-object v1, Lcom/bytedance/apm/c;->C:Lcom/bytedance/apm/g;

    const-string v2, "aid"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/bytedance/apm/g;->setAid(I)V

    sget-object v1, Lcom/bytedance/apm/c;->C:Lcom/bytedance/apm/g;

    const-string v2, "channel"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/bytedance/apm/g;->setChannel(Ljava/lang/String;)V

    const-string v1, "update_version_code"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_7

    const-string v1, "update_version_code"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    instance-of v1, v1, Ljava/lang/String;

    if-eqz v1, :cond_6

    sget-object v1, Lcom/bytedance/apm/c;->C:Lcom/bytedance/apm/g;

    const-string v2, "update_version_code"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/bytedance/apm/g;->setUpdateVersionCode(I)V

    goto :goto_2

    :cond_6
    sget-object v1, Lcom/bytedance/apm/c;->C:Lcom/bytedance/apm/g;

    const-string v2, "update_version_code"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/bytedance/apm/g;->setUpdateVersionCode(I)V

    :cond_7
    :goto_2
    const-string/jumbo v1, "version_name"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_8

    sget-object v1, Lcom/bytedance/apm/c;->C:Lcom/bytedance/apm/g;

    const-string/jumbo v2, "version_name"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/bytedance/apm/g;->setVersionName(Ljava/lang/String;)V

    :cond_8
    const-string v1, "manifest_version_code"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_a

    const-string v1, "manifest_version_code"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    instance-of v1, v1, Ljava/lang/String;

    if-eqz v1, :cond_9

    sget-object v1, Lcom/bytedance/apm/c;->C:Lcom/bytedance/apm/g;

    const-string v2, "manifest_version_code"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/bytedance/apm/g;->setManifestVersionCode(I)V

    goto :goto_3

    :cond_9
    sget-object v1, Lcom/bytedance/apm/c;->C:Lcom/bytedance/apm/g;

    const-string v2, "manifest_version_code"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/bytedance/apm/g;->setManifestVersionCode(I)V

    :cond_a
    :goto_3
    const-string/jumbo v1, "version_code"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_c

    const-string/jumbo v1, "version_code"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    instance-of v1, v1, Ljava/lang/String;

    if-eqz v1, :cond_b

    sget-object v1, Lcom/bytedance/apm/c;->C:Lcom/bytedance/apm/g;

    const-string/jumbo v2, "version_code"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/bytedance/apm/g;->setVersionCode(I)V

    goto :goto_4

    :cond_b
    sget-object v1, Lcom/bytedance/apm/c;->C:Lcom/bytedance/apm/g;

    const-string/jumbo v2, "version_code"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/bytedance/apm/g;->setVersionCode(I)V

    :cond_c
    :goto_4
    const-string v1, "app_version"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_d

    sget-object v1, Lcom/bytedance/apm/c;->C:Lcom/bytedance/apm/g;

    const-string v2, "app_version"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/bytedance/apm/g;->setAppVersion(Ljava/lang/String;)V

    :cond_d
    const-string v1, "release_build"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_e

    sget-object v1, Lcom/bytedance/apm/c;->C:Lcom/bytedance/apm/g;

    const-string v2, "release_build"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/bytedance/apm/g;->setReleaseBuild(Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catch_1
    :cond_e
    :try_start_3
    sget-object v1, Lcom/bytedance/apm/c;->C:Lcom/bytedance/apm/g;

    invoke-static {p0}, Lcom/bytedance/apm/util/l;->deepCopy(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/bytedance/apm/g;->setStaticHeaderExtras(Lorg/json/JSONObject;)V

    sput-object p0, Lcom/bytedance/apm/c;->h:Lorg/json/JSONObject;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    monitor-exit v0

    return-void

    :goto_5
    monitor-exit v0

    throw p0
.end method

.method public static setHttpService(Lcom/bytedance/services/apm/api/IHttpService;)V
    .locals 0

    if-eqz p0, :cond_0

    sput-object p0, Lcom/bytedance/apm/c;->k:Lcom/bytedance/services/apm/api/IHttpService;

    :cond_0
    return-void
.end method

.method public static setInitCostTime(J)V
    .locals 0

    sput-wide p0, Lcom/bytedance/apm/c;->f:J

    return-void
.end method

.method public static setInitTimeStamp(J)V
    .locals 0

    sput-wide p0, Lcom/bytedance/apm/c;->q:J

    return-void
.end method

.method public static setInitUpTimestamp(J)V
    .locals 0

    sput-wide p0, Lcom/bytedance/apm/c;->r:J

    return-void
.end method

.method public static setInternalTest(Z)V
    .locals 0

    sput-boolean p0, Lcom/bytedance/apm/c;->c:Z

    return-void
.end method

.method public static setIsInitFinish(Z)V
    .locals 0

    sput-boolean p0, Lcom/bytedance/apm/c;->D:Z

    return-void
.end method

.method public static setLaunchMode(I)V
    .locals 0

    sput p0, Lcom/bytedance/apm/c;->m:I

    return-void
.end method

.method public static setNeedSalvage(Z)V
    .locals 0

    sput-boolean p0, Lcom/bytedance/apm/c;->y:Z

    return-void
.end method

.method public static setProgressListener(Lcom/bytedance/apm/e;)V
    .locals 0

    sput-object p0, Lcom/bytedance/apm/c;->E:Lcom/bytedance/apm/e;

    return-void
.end method

.method public static declared-synchronized setQueryParams(Lcom/bytedance/apm/core/d;)V
    .locals 1

    const-class v0, Lcom/bytedance/apm/c;

    monitor-enter v0

    :try_start_0
    sput-object p0, Lcom/bytedance/apm/c;->F:Lcom/bytedance/apm/core/d;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static setSlardarConfigUrls(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    sput-object p0, Lcom/bytedance/apm/c;->z:Ljava/util/List;

    return-void
.end method

.method public static setStartCostTime(J)V
    .locals 0

    sput-wide p0, Lcom/bytedance/apm/c;->g:J

    return-void
.end method

.method public static setStartTimeStamp(J)V
    .locals 0

    sput-wide p0, Lcom/bytedance/apm/c;->s:J

    return-void
.end method

.method public static setStopWhenBackground(Z)V
    .locals 0

    sput-boolean p0, Lcom/bytedance/apm/c;->n:Z

    return-void
.end method

.method public static setSupportMultiFrameRate(Z)V
    .locals 0

    sput-boolean p0, Lcom/bytedance/apm/c;->w:Z

    return-void
.end method

.method public static supportMultiFrameRate()Z
    .locals 1

    sget-boolean v0, Lcom/bytedance/apm/c;->w:Z

    return v0
.end method

.method public static uploadFiles(Ljava/lang/String;Ljava/util/List;Ljava/util/Map;)Lcom/bytedance/services/apm/api/d;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/bytedance/services/apm/api/d;"
        }
    .end annotation

    sget-object v0, Lcom/bytedance/apm/c;->k:Lcom/bytedance/services/apm/api/IHttpService;

    invoke-interface {v0, p0, p1, p2}, Lcom/bytedance/services/apm/api/IHttpService;->uploadFiles(Ljava/lang/String;Ljava/util/List;Ljava/util/Map;)Lcom/bytedance/services/apm/api/d;

    move-result-object p0

    return-object p0
.end method
