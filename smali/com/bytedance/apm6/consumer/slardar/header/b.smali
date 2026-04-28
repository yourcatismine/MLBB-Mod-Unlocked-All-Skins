.class public Lcom/bytedance/apm6/consumer/slardar/header/b;
.super Ljava/lang/Object;
.source "HeaderManager.java"


# static fields
.field private static volatile a:Lcom/bytedance/apm6/consumer/slardar/header/b;


# instance fields
.field private b:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/bytedance/apm6/consumer/slardar/header/a;",
            ">;"
        }
    .end annotation
.end field

.field private c:Lcom/bytedance/apm6/consumer/slardar/header/a;

.field private d:J

.field private e:J

.field private f:Lcom/bytedance/apm6/util/timetask/a;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/header/b;->b:Ljava/util/Map;

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/bytedance/apm6/consumer/slardar/header/b;->d:J

    iput-wide v0, p0, Lcom/bytedance/apm6/consumer/slardar/header/b;->e:J

    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm6/consumer/slardar/header/b;J)J
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm6/consumer/slardar/header/b;->e:J

    return-wide p1
.end method

.method static synthetic a(Lcom/bytedance/apm6/consumer/slardar/header/b;)Lcom/bytedance/apm6/util/timetask/a;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm6/consumer/slardar/header/b;->f:Lcom/bytedance/apm6/util/timetask/a;

    return-object p0
.end method

.method static synthetic a(Lcom/bytedance/apm6/consumer/slardar/header/b;Lcom/bytedance/apm6/util/timetask/a;)Lcom/bytedance/apm6/util/timetask/a;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm6/consumer/slardar/header/b;->f:Lcom/bytedance/apm6/util/timetask/a;

    return-object p1
.end method

.method private a(Lcom/bytedance/apm6/consumer/slardar/header/a;)V
    .locals 5

    if-nez p1, :cond_0

    return-void

    :cond_0
    invoke-virtual {p1}, Lcom/bytedance/apm6/consumer/slardar/header/a;->b()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->getDeviceId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/bytedance/apm6/consumer/slardar/header/a;->i(Ljava/lang/String;)V

    :cond_1
    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->getApmContextAdapter()Lcom/bytedance/apm6/foundation/context/b;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-interface {v0}, Lcom/bytedance/apm6/foundation/context/b;->getDynamicHeaderExtras()Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/bytedance/apm6/consumer/slardar/header/a;->setDynamicExtra(Lorg/json/JSONObject;)V

    :cond_2
    iget-wide v0, p0, Lcom/bytedance/apm6/consumer/slardar/header/b;->e:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-eqz v4, :cond_3

    invoke-virtual {p1, v0, v1}, Lcom/bytedance/apm6/consumer/slardar/header/a;->setNtpTime(J)V

    iget-wide v0, p0, Lcom/bytedance/apm6/consumer/slardar/header/b;->d:J

    invoke-virtual {p1, v0, v1}, Lcom/bytedance/apm6/consumer/slardar/header/a;->setNtpOffset(J)V

    goto :goto_0

    :cond_3
    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->getNtpTimeService()Lcom/bytedance/apm/listener/d;

    move-result-object v0

    if-eqz v0, :cond_4

    iget-object v1, p0, Lcom/bytedance/apm6/consumer/slardar/header/b;->f:Lcom/bytedance/apm6/util/timetask/a;

    if-nez v1, :cond_4

    const-class v1, Lcom/bytedance/apm6/consumer/slardar/header/b;

    monitor-enter v1

    :try_start_0
    new-instance v2, Lcom/bytedance/apm6/consumer/slardar/header/b$1;

    invoke-direct {v2, p0, v0}, Lcom/bytedance/apm6/consumer/slardar/header/b$1;-><init>(Lcom/bytedance/apm6/consumer/slardar/header/b;Lcom/bytedance/apm/listener/d;)V

    iput-object v2, p0, Lcom/bytedance/apm6/consumer/slardar/header/b;->f:Lcom/bytedance/apm6/util/timetask/a;

    sget-object v0, Lcom/bytedance/apm6/util/timetask/c;->LIGHT_WEIGHT:Lcom/bytedance/apm6/util/timetask/c;

    invoke-static {v0}, Lcom/bytedance/apm6/util/timetask/b;->getInstance(Lcom/bytedance/apm6/util/timetask/c;)Lcom/bytedance/apm6/util/timetask/b;

    move-result-object v0

    iget-object v2, p0, Lcom/bytedance/apm6/consumer/slardar/header/b;->f:Lcom/bytedance/apm6/util/timetask/a;

    invoke-virtual {v0, v2}, Lcom/bytedance/apm6/util/timetask/b;->sendTask(Lcom/bytedance/apm6/util/timetask/a;)V

    monitor-exit v1

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :cond_4
    :goto_0
    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_5

    sget-object v0, Lcom/bytedance/apm6/consumer/slardar/b;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "nptTime:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v2, p0, Lcom/bytedance/apm6/consumer/slardar/header/b;->e:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, " nptOffset:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p0, Lcom/bytedance/apm6/consumer/slardar/header/b;->d:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->getUserID()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/bytedance/apm6/consumer/slardar/header/a;->b(J)V

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->getConfigTime()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/bytedance/apm6/consumer/slardar/header/a;->d(J)V

    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/header/b;->c:Lcom/bytedance/apm6/consumer/slardar/header/a;

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Lcom/bytedance/apm6/consumer/slardar/header/a;->d()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/bytedance/apm6/consumer/slardar/header/a;->t(Ljava/lang/String;)V

    :cond_6
    return-void
.end method

.method static synthetic b(Lcom/bytedance/apm6/consumer/slardar/header/b;J)J
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm6/consumer/slardar/header/b;->d:J

    return-wide p1
.end method

.method private b(Lcom/bytedance/apm6/consumer/slardar/header/a;)V
    .locals 2

    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/header/d;->getUniqueHeaderId()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/apm6/consumer/slardar/header/b;->b:Ljava/util/Map;

    invoke-interface {v1, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iput-object p1, p0, Lcom/bytedance/apm6/consumer/slardar/header/b;->c:Lcom/bytedance/apm6/consumer/slardar/header/a;

    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/header/c;->getInstance()Lcom/bytedance/apm6/consumer/slardar/header/c;

    move-result-object v1

    invoke-virtual {v1, v0, p1}, Lcom/bytedance/apm6/consumer/slardar/header/c;->a(Ljava/lang/String;Lcom/bytedance/apm6/consumer/slardar/header/a;)V

    return-void
.end method

.method public static getInstance()Lcom/bytedance/apm6/consumer/slardar/header/b;
    .locals 2

    sget-object v0, Lcom/bytedance/apm6/consumer/slardar/header/b;->a:Lcom/bytedance/apm6/consumer/slardar/header/b;

    if-nez v0, :cond_1

    const-class v0, Lcom/bytedance/apm6/consumer/slardar/header/b;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/bytedance/apm6/consumer/slardar/header/b;->a:Lcom/bytedance/apm6/consumer/slardar/header/b;

    if-nez v1, :cond_0

    new-instance v1, Lcom/bytedance/apm6/consumer/slardar/header/b;

    invoke-direct {v1}, Lcom/bytedance/apm6/consumer/slardar/header/b;-><init>()V

    sput-object v1, Lcom/bytedance/apm6/consumer/slardar/header/b;->a:Lcom/bytedance/apm6/consumer/slardar/header/b;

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
    sget-object v0, Lcom/bytedance/apm6/consumer/slardar/header/b;->a:Lcom/bytedance/apm6/consumer/slardar/header/b;

    return-object v0
.end method


# virtual methods
.method public getHeaderInfo(Ljava/lang/String;)Lcom/bytedance/apm6/consumer/slardar/header/a;
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/header/b;->b:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/header/b;->b:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/bytedance/apm6/consumer/slardar/header/a;

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/header/c;->getInstance()Lcom/bytedance/apm6/consumer/slardar/header/c;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/bytedance/apm6/consumer/slardar/header/c;->a(Ljava/lang/String;)Lcom/bytedance/apm6/consumer/slardar/header/a;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/bytedance/apm6/consumer/slardar/header/b;->b:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object p1, v0

    :goto_0
    invoke-direct {p0, p1}, Lcom/bytedance/apm6/consumer/slardar/header/b;->a(Lcom/bytedance/apm6/consumer/slardar/header/a;)V

    return-object p1

    :cond_1
    iget-object p1, p0, Lcom/bytedance/apm6/consumer/slardar/header/b;->c:Lcom/bytedance/apm6/consumer/slardar/header/a;

    return-object p1
.end method

.method public init()V
    .locals 8

    const-string v0, "manifest_version_code"

    const-string v1, "update_version_code"

    const-string v2, "uid"

    const-string v3, "app_version"

    const-string/jumbo v4, "version_code"

    new-instance v5, Lcom/bytedance/apm6/consumer/slardar/header/a;

    invoke-direct {v5}, Lcom/bytedance/apm6/consumer/slardar/header/a;-><init>()V

    const-string v6, "Android"

    invoke-virtual {v5, v6}, Lcom/bytedance/apm6/consumer/slardar/header/a;->a(Ljava/lang/String;)V

    const-string v6, "android"

    invoke-virtual {v5, v6}, Lcom/bytedance/apm6/consumer/slardar/header/a;->b(Ljava/lang/String;)V

    sget-object v6, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v5, v6}, Lcom/bytedance/apm6/consumer/slardar/header/a;->c(Ljava/lang/String;)V

    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v5, v6}, Lcom/bytedance/apm6/consumer/slardar/header/a;->a(I)V

    sget-object v6, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v5, v6}, Lcom/bytedance/apm6/consumer/slardar/header/a;->d(Ljava/lang/String;)V

    sget-object v6, Landroid/os/Build;->BRAND:Ljava/lang/String;

    invoke-virtual {v5, v6}, Lcom/bytedance/apm6/consumer/slardar/header/a;->e(Ljava/lang/String;)V

    sget-object v6, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v5, v6}, Lcom/bytedance/apm6/consumer/slardar/header/a;->f(Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->getCurrentProcessName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/bytedance/apm6/consumer/slardar/header/a;->g(Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->getStartId()J

    move-result-wide v6

    invoke-virtual {v5, v6, v7}, Lcom/bytedance/apm6/consumer/slardar/header/a;->a(J)V

    invoke-static {}, Lcom/bytedance/apm6/util/j;->getRomInfo()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/bytedance/apm6/consumer/slardar/header/a;->h(Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/g;->getReleaseBuild()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/bytedance/apm6/consumer/slardar/header/a;->s(Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->getInitTimeStamp()J

    move-result-wide v6

    invoke-virtual {v5, v6, v7}, Lcom/bytedance/apm6/consumer/slardar/header/a;->c(J)V

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->getChannel()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/bytedance/apm6/consumer/slardar/header/a;->j(Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->getAid()I

    move-result v6

    invoke-virtual {v5, v6}, Lcom/bytedance/apm6/consumer/slardar/header/a;->b(I)V

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->getUserID()J

    move-result-wide v6

    invoke-virtual {v5, v6, v7}, Lcom/bytedance/apm6/consumer/slardar/header/a;->b(J)V

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->getUpdateVersionCode()I

    move-result v6

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/bytedance/apm6/consumer/slardar/header/a;->k(Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->getVersionName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/bytedance/apm6/consumer/slardar/header/a;->o(Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->getVersionCode()I

    move-result v6

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/bytedance/apm6/consumer/slardar/header/a;->n(Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->getAppVersion()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/bytedance/apm6/consumer/slardar/header/a;->l(Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->getReleaseBuild()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/bytedance/apm6/consumer/slardar/header/a;->p(Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->getContext()Landroid/app/Application;

    move-result-object v6

    invoke-virtual {v6}, Landroid/app/Application;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/bytedance/apm6/consumer/slardar/header/a;->q(Ljava/lang/String;)V

    invoke-virtual {v5}, Lcom/bytedance/apm6/consumer/slardar/header/a;->d()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/bytedance/apm6/consumer/slardar/header/a;->t(Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->getManifestVersionCode()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/bytedance/apm6/consumer/slardar/header/a;->m(Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->getConfigTime()J

    move-result-wide v6

    invoke-virtual {v5, v6, v7}, Lcom/bytedance/apm6/consumer/slardar/header/a;->d(J)V

    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->getStableHeaderExtras()Lorg/json/JSONObject;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/bytedance/apm6/util/f;->copyJson2(Lorg/json/JSONObject;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    invoke-virtual {v6, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_0

    invoke-virtual {v6, v4}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    :cond_0
    invoke-virtual {v6, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-virtual {v6, v3}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    :cond_1
    invoke-virtual {v6, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-virtual {v6, v2}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    :cond_2
    invoke-virtual {v6, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-virtual {v6, v1}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    :cond_3
    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "header json exception"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "APM"

    invoke-static {v1, v0}, Lcom/bytedance/apm6/util/log/b;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    :goto_0
    invoke-virtual {v5, v6}, Lcom/bytedance/apm6/consumer/slardar/header/a;->setStableExtra(Lorg/json/JSONObject;)V

    const-string v0, "5.0.19.1-alpha.43"

    invoke-virtual {v5, v0}, Lcom/bytedance/apm6/consumer/slardar/header/a;->r(Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isMainProcess()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/header/c;->getInstance()Lcom/bytedance/apm6/consumer/slardar/header/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm6/consumer/slardar/header/c;->a()V

    :cond_5
    invoke-direct {p0, v5}, Lcom/bytedance/apm6/consumer/slardar/header/b;->b(Lcom/bytedance/apm6/consumer/slardar/header/a;)V

    return-void
.end method
