.class public final Lcom/bytedance/apm/config/e$a;
.super Ljava/lang/Object;
.source "ApmStartConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/apm/config/e;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field A:Lcom/bytedance/apm/listener/c;

.field B:Lcom/bytedance/services/apm/api/e;

.field C:Lcom/bytedance/apm/logging/c;

.field D:Lcom/bytedance/apm6/foundation/b;

.field E:Ljava/lang/String;

.field F:Lcom/bytedance/apm/listener/d;

.field a:Z

.field b:Z

.field c:Z

.field d:Z

.field e:Z

.field f:Z

.field g:J

.field h:Z

.field i:Z

.field j:Z

.field k:Z

.field l:Z

.field m:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field n:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field o:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field p:Lorg/json/JSONObject;

.field q:Lcom/bytedance/apm/core/c;

.field r:Lcom/bytedance/services/apm/api/IHttpService;

.field s:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/bytedance/services/apm/api/j;",
            ">;"
        }
    .end annotation
.end field

.field t:J

.field u:Lcom/bytedance/apm/listener/b;

.field v:Lcom/bytedance/apm/listener/a;

.field w:Lcom/bytedance/apm/listener/e;

.field x:Lcom/bytedance/apm/listener/f;

.field y:Lcom/bytedance/apm/core/d;

.field z:Ljava/util/concurrent/ExecutorService;


# direct methods
.method constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/apm/config/e$a;->e:Z

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/apm/config/e$a;->j:Z

    sget-object v0, Lcom/bytedance/apm/constant/n;->FETCH_SETTING_LIST:Ljava/util/List;

    iput-object v0, p0, Lcom/bytedance/apm/config/e$a;->m:Ljava/util/List;

    sget-object v0, Lcom/bytedance/apm/constant/n;->REPORT_URL_LIST:Ljava/util/List;

    iput-object v0, p0, Lcom/bytedance/apm/config/e$a;->n:Ljava/util/List;

    sget-object v0, Lcom/bytedance/apm/constant/n;->EXCEPTION_UPLOAD_URL_LIST:Ljava/util/List;

    iput-object v0, p0, Lcom/bytedance/apm/config/e$a;->o:Ljava/util/List;

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/config/e$a;->p:Lorg/json/JSONObject;

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/config/e$a;->s:Ljava/util/Set;

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/bytedance/apm/config/e$a;->t:J

    const-wide/16 v0, 0x9c4

    iput-wide v0, p0, Lcom/bytedance/apm/config/e$a;->g:J

    new-instance v0, Lcom/bytedance/apm/config/e$a$1;

    invoke-direct {v0, p0}, Lcom/bytedance/apm/config/e$a$1;-><init>(Lcom/bytedance/apm/config/e$a;)V

    iput-object v0, p0, Lcom/bytedance/apm/config/e$a;->B:Lcom/bytedance/services/apm/api/e;

    sget-boolean v0, Lcom/bytedance/apm/config/j;->BLOCK_COLLECT_ENABLE_SWITCH:Z

    iput-boolean v0, p0, Lcom/bytedance/apm/config/e$a;->d:Z

    sget-boolean v0, Lcom/bytedance/apm/config/j;->TEMPERATURE_COLLECT_ENABLE_SWITCH:Z

    iput-boolean v0, p0, Lcom/bytedance/apm/config/e$a;->h:Z

    sget-boolean v0, Lcom/bytedance/apm/config/j;->TRAFFIC_EXCEPTION_COLLECT_ENABLE_SWITCH:Z

    iput-boolean v0, p0, Lcom/bytedance/apm/config/e$a;->i:Z

    return-void
.end method

.method constructor <init>(Lcom/bytedance/apm/config/e;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/apm/config/e$a;->e:Z

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/apm/config/e$a;->j:Z

    invoke-static {p1}, Lcom/bytedance/apm/config/e;->a(Lcom/bytedance/apm/config/e;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/apm/config/e$a;->m:Ljava/util/List;

    invoke-static {p1}, Lcom/bytedance/apm/config/e;->b(Lcom/bytedance/apm/config/e;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/apm/config/e$a;->n:Ljava/util/List;

    invoke-static {p1}, Lcom/bytedance/apm/config/e;->c(Lcom/bytedance/apm/config/e;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/apm/config/e$a;->o:Ljava/util/List;

    invoke-static {p1}, Lcom/bytedance/apm/config/e;->d(Lcom/bytedance/apm/config/e;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/bytedance/apm/config/e$a;->d:Z

    invoke-static {p1}, Lcom/bytedance/apm/config/e;->e(Lcom/bytedance/apm/config/e;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/bytedance/apm/config/e$a;->e:Z

    invoke-static {p1}, Lcom/bytedance/apm/config/e;->f(Lcom/bytedance/apm/config/e;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/bytedance/apm/config/e$a;->f:Z

    invoke-static {p1}, Lcom/bytedance/apm/config/e;->g(Lcom/bytedance/apm/config/e;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/apm/config/e$a;->g:J

    invoke-static {p1}, Lcom/bytedance/apm/config/e;->h(Lcom/bytedance/apm/config/e;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/bytedance/apm/config/e$a;->h:Z

    invoke-static {p1}, Lcom/bytedance/apm/config/e;->i(Lcom/bytedance/apm/config/e;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/bytedance/apm/config/e$a;->k:Z

    invoke-static {p1}, Lcom/bytedance/apm/config/e;->j(Lcom/bytedance/apm/config/e;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/bytedance/apm/config/e$a;->l:Z

    invoke-static {p1}, Lcom/bytedance/apm/config/e;->k(Lcom/bytedance/apm/config/e;)Lorg/json/JSONObject;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/apm/config/e$a;->p:Lorg/json/JSONObject;

    invoke-static {p1}, Lcom/bytedance/apm/config/e;->l(Lcom/bytedance/apm/config/e;)Lcom/bytedance/apm/core/c;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/apm/config/e$a;->q:Lcom/bytedance/apm/core/c;

    invoke-static {p1}, Lcom/bytedance/apm/config/e;->m(Lcom/bytedance/apm/config/e;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/apm/config/e$a;->s:Ljava/util/Set;

    invoke-static {p1}, Lcom/bytedance/apm/config/e;->n(Lcom/bytedance/apm/config/e;)Lcom/bytedance/services/apm/api/IHttpService;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/apm/config/e$a;->r:Lcom/bytedance/services/apm/api/IHttpService;

    invoke-virtual {p1}, Lcom/bytedance/apm/config/e;->getApmLogListener()Lcom/bytedance/apm/listener/a;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/apm/config/e$a;->v:Lcom/bytedance/apm/listener/a;

    invoke-static {p1}, Lcom/bytedance/apm/config/e;->o(Lcom/bytedance/apm/config/e;)Lcom/bytedance/apm/listener/c;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/apm/config/e$a;->A:Lcom/bytedance/apm/listener/c;

    invoke-static {p1}, Lcom/bytedance/apm/config/e;->p(Lcom/bytedance/apm/config/e;)Lcom/bytedance/services/apm/api/e;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/apm/config/e$a;->B:Lcom/bytedance/services/apm/api/e;

    invoke-static {p1}, Lcom/bytedance/apm/config/e;->q(Lcom/bytedance/apm/config/e;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/bytedance/apm/config/e$a;->c:Z

    invoke-static {p1}, Lcom/bytedance/apm/config/e;->r(Lcom/bytedance/apm/config/e;)Lcom/bytedance/apm/listener/d;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/apm/config/e$a;->F:Lcom/bytedance/apm/listener/d;

    invoke-static {p1}, Lcom/bytedance/apm/config/e;->s(Lcom/bytedance/apm/config/e;)Lcom/bytedance/apm/core/d;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/apm/config/e$a;->y:Lcom/bytedance/apm/core/d;

    return-void
.end method


# virtual methods
.method public aid(I)Lcom/bytedance/apm/config/e$a;
    .locals 1

    const-string v0, "aid"

    invoke-virtual {p0, v0, p1}, Lcom/bytedance/apm/config/e$a;->param(Ljava/lang/String;I)Lcom/bytedance/apm/config/e$a;

    move-result-object p1

    return-object p1
.end method

.method public apmLogListener(Lcom/bytedance/apm/listener/a;)Lcom/bytedance/apm/config/e$a;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/config/e$a;->v:Lcom/bytedance/apm/listener/a;

    return-object p0
.end method

.method public apmStartListener(Lcom/bytedance/apm/listener/b;)Lcom/bytedance/apm/config/e$a;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/config/e$a;->u:Lcom/bytedance/apm/listener/b;

    return-object p0
.end method

.method public appVersion(Ljava/lang/String;)Lcom/bytedance/apm/config/e$a;
    .locals 1

    const-string v0, "app_version"

    invoke-virtual {p0, v0, p1}, Lcom/bytedance/apm/config/e$a;->param(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/apm/config/e$a;

    move-result-object p1

    return-object p1
.end method

.method public batteryDetect(Z)Lcom/bytedance/apm/config/e$a;
    .locals 1

    if-eqz p1, :cond_0

    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x15

    if-lt p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-boolean p1, p0, Lcom/bytedance/apm/config/e$a;->l:Z

    return-object p0
.end method

.method public blockDetect(Z)Lcom/bytedance/apm/config/e$a;
    .locals 1

    if-eqz p1, :cond_0

    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x15

    if-lt p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-boolean p1, p0, Lcom/bytedance/apm/config/e$a;->d:Z

    return-object p0
.end method

.method public blockDetectOnlySampled(Z)Lcom/bytedance/apm/config/e$a;
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm/config/e$a;->e:Z

    return-object p0
.end method

.method public blockThresholdMs(J)Lcom/bytedance/apm/config/e$a;
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/config/e$a;->g:J

    return-object p0
.end method

.method public build()Lcom/bytedance/apm/config/e;
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm/config/e$a;->p:Lorg/json/JSONObject;

    const-string v1, "aid"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1}, Lcom/bytedance/apm/util/y;->checkNotEmpty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p0, Lcom/bytedance/apm/config/e$a;->p:Lorg/json/JSONObject;

    const-string v1, "app_version"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1}, Lcom/bytedance/apm/util/y;->checkNotEmptySafely(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p0, Lcom/bytedance/apm/config/e$a;->p:Lorg/json/JSONObject;

    const-string v1, "update_version_code"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1}, Lcom/bytedance/apm/util/y;->checkNotEmptySafely(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p0, Lcom/bytedance/apm/config/e$a;->p:Lorg/json/JSONObject;

    const-string v1, "device_id"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1}, Lcom/bytedance/apm/util/y;->checkNotEmptySafely(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    new-instance v0, Lcom/bytedance/apm/config/e;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/bytedance/apm/config/e;-><init>(Lcom/bytedance/apm/config/e$a;Lcom/bytedance/apm/config/e$1;)V

    return-object v0
.end method

.method public channel(Ljava/lang/String;)Lcom/bytedance/apm/config/e$a;
    .locals 1

    const-string v0, "channel"

    invoke-virtual {p0, v0, p1}, Lcom/bytedance/apm/config/e$a;->param(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/apm/config/e$a;

    move-result-object p1

    return-object p1
.end method

.method public configFetchUrl(Ljava/util/List;)Lcom/bytedance/apm/config/e$a;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/bytedance/apm/config/e$a;"
        }
    .end annotation

    iput-object p1, p0, Lcom/bytedance/apm/config/e$a;->m:Ljava/util/List;

    return-object p0
.end method

.method public defaultReportUrls(Ljava/util/List;)Lcom/bytedance/apm/config/e$a;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/bytedance/apm/config/e$a;"
        }
    .end annotation

    iput-object p1, p0, Lcom/bytedance/apm/config/e$a;->n:Ljava/util/List;

    return-object p0
.end method

.method public delayReport(J)Lcom/bytedance/apm/config/e$a;
    .locals 2

    const-wide/16 v0, 0x1e

    invoke-static {p1, p2, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p1

    iput-wide p1, p0, Lcom/bytedance/apm/config/e$a;->t:J

    return-object p0
.end method

.method public deviceId(Ljava/lang/String;)Lcom/bytedance/apm/config/e$a;
    .locals 1

    const-string v0, "device_id"

    invoke-virtual {p0, v0, p1}, Lcom/bytedance/apm/config/e$a;->param(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/apm/config/e$a;

    move-result-object p1

    return-object p1
.end method

.method public dynamicParams(Lcom/bytedance/apm/core/c;)Lcom/bytedance/apm/config/e$a;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/config/e$a;->q:Lcom/bytedance/apm/core/c;

    return-object p0
.end method

.method public enableMultiProcessRequestSetting(Z)Lcom/bytedance/apm/config/e$a;
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm/config/e$a;->b:Z

    return-object p0
.end method

.method public enableNetMonitorWithDisconnected(Z)Lcom/bytedance/apm/config/e$a;
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm/config/e$a;->c:Z

    return-object p0
.end method

.method public enableTrafficDetect(Z)Lcom/bytedance/apm/config/e$a;
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm/config/e$a;->j:Z

    return-object p0
.end method

.method public exceptionLogDefaultReportUrls(Ljava/util/List;)Lcom/bytedance/apm/config/e$a;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/bytedance/apm/config/e$a;"
        }
    .end annotation

    iput-object p1, p0, Lcom/bytedance/apm/config/e$a;->o:Ljava/util/List;

    return-object p0
.end method

.method public exceptionTrafficDetect(Z)Lcom/bytedance/apm/config/e$a;
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm/config/e$a;->i:Z

    return-object p0
.end method

.method public forceUpdateSlardarSetting(Z)Lcom/bytedance/apm/config/e$a;
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm/config/e$a;->a:Z

    return-object p0
.end method

.method public injectExecutor(Ljava/util/concurrent/ExecutorService;)Lcom/bytedance/apm/config/e$a;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/config/e$a;->z:Ljava/util/concurrent/ExecutorService;

    return-object p0
.end method

.method public memoryReachTop(Lcom/bytedance/apm/listener/c;)Lcom/bytedance/apm/config/e$a;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/config/e$a;->A:Lcom/bytedance/apm/listener/c;

    return-object p0
.end method

.method public param(Ljava/lang/String;I)Lcom/bytedance/apm/config/e$a;
    .locals 1

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm/config/e$a;->p:Lorg/json/JSONObject;

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-object p0
.end method

.method public param(Ljava/lang/String;J)Lcom/bytedance/apm/config/e$a;
    .locals 1

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm/config/e$a;->p:Lorg/json/JSONObject;

    invoke-virtual {v0, p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-object p0
.end method

.method public param(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/apm/config/e$a;
    .locals 1

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm/config/e$a;->p:Lorg/json/JSONObject;

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-object p0
.end method

.method public params(Lorg/json/JSONObject;)Lcom/bytedance/apm/config/e$a;
    .locals 1

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm/config/e$a;->p:Lorg/json/JSONObject;

    invoke-static {v0, p1}, Lcom/bytedance/apm/util/l;->copyJson2(Lorg/json/JSONObject;Lorg/json/JSONObject;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-object p0
.end method

.method public queryParams(Lcom/bytedance/apm/core/d;)Lcom/bytedance/apm/config/e$a;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/config/e$a;->y:Lcom/bytedance/apm/core/d;

    return-object p0
.end method

.method public releaseBuild(Ljava/lang/String;)Lcom/bytedance/apm/config/e$a;
    .locals 1

    const-string v0, "release_build"

    invoke-virtual {p0, v0, p1}, Lcom/bytedance/apm/config/e$a;->param(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/apm/config/e$a;

    move-result-object p1

    return-object p1
.end method

.method public seriousBlockDetect(Z)Lcom/bytedance/apm/config/e$a;
    .locals 1

    if-eqz p1, :cond_0

    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x15

    if-lt p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-boolean p1, p0, Lcom/bytedance/apm/config/e$a;->f:Z

    return-object p0
.end method

.method public setAlogFilesDir(Ljava/lang/String;)Lcom/bytedance/apm/config/e$a;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/config/e$a;->E:Ljava/lang/String;

    return-object p0
.end method

.method public setAlogInstance(Lcom/bytedance/apm/logging/c;)Lcom/bytedance/apm/config/e$a;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/config/e$a;->C:Lcom/bytedance/apm/logging/c;

    return-object p0
.end method

.method public setEncrypt(Lcom/bytedance/services/apm/api/e;)Lcom/bytedance/apm/config/e$a;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/config/e$a;->B:Lcom/bytedance/services/apm/api/e;

    return-object p0
.end method

.method public setNptTimeService(Lcom/bytedance/apm/listener/d;)Lcom/bytedance/apm/config/e$a;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/config/e$a;->F:Lcom/bytedance/apm/listener/d;

    return-object p0
.end method

.method public setStorageCheckListener(Lcom/bytedance/apm/listener/e;)Lcom/bytedance/apm/config/e$a;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/config/e$a;->w:Lcom/bytedance/apm/listener/e;

    return-object p0
.end method

.method public setTrafficCallback(Lcom/bytedance/apm/listener/f;)Lcom/bytedance/apm/config/e$a;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/config/e$a;->x:Lcom/bytedance/apm/listener/f;

    return-object p0
.end method

.method public setUnSampleListener(Lcom/bytedance/apm6/foundation/b;)Lcom/bytedance/apm/config/e$a;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/config/e$a;->D:Lcom/bytedance/apm6/foundation/b;

    return-object p0
.end method

.method public temperatureDetect(Z)Lcom/bytedance/apm/config/e$a;
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm/config/e$a;->h:Z

    return-object p0
.end method

.method public updateVersionCode(Ljava/lang/String;)Lcom/bytedance/apm/config/e$a;
    .locals 1

    const-string v0, "update_version_code"

    invoke-virtual {p0, v0, p1}, Lcom/bytedance/apm/config/e$a;->param(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/apm/config/e$a;

    move-result-object p1

    return-object p1
.end method

.method public useDefaultTTNetImpl(Z)Lcom/bytedance/apm/config/e$a;
    .locals 0

    if-eqz p1, :cond_0

    new-instance p1, Lcom/bytedance/apm/impl/DefaultTTNetImpl;

    invoke-direct {p1}, Lcom/bytedance/apm/impl/DefaultTTNetImpl;-><init>()V

    iput-object p1, p0, Lcom/bytedance/apm/config/e$a;->r:Lcom/bytedance/services/apm/api/IHttpService;

    :cond_0
    return-object p0
.end method

.method public useHttpService(Lcom/bytedance/services/apm/api/IHttpService;)Lcom/bytedance/apm/config/e$a;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/config/e$a;->r:Lcom/bytedance/services/apm/api/IHttpService;

    return-object p0
.end method

.method public webViewTrafficDetect(Z)Lcom/bytedance/apm/config/e$a;
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm/config/e$a;->k:Z

    return-object p0
.end method

.method public widget(Lcom/bytedance/services/apm/api/j;)Lcom/bytedance/apm/config/e$a;
    .locals 1

    if-eqz p1, :cond_1

    invoke-static {}, Lcom/bytedance/apm/c;->isMainProcess()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-interface {p1}, Lcom/bytedance/services/apm/api/j;->isOnlyMainProcess()Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/config/e$a;->s:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_1
    return-object p0
.end method
