.class public Lcom/bytedance/apm/internal/ApmDelegate;
.super Ljava/lang/Object;
.source "ApmDelegate.java"

# interfaces
.implements Lcom/bytedance/services/slardar/config/a;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/apm/internal/ApmDelegate$a;
    }
.end annotation


# static fields
.field private static m:J

.field private static n:Z

.field private static o:Z


# instance fields
.field a:Z

.field private b:Lcom/bytedance/apm/config/c;

.field private c:Lcom/bytedance/apm/trace/a;

.field private d:Lcom/bytedance/apm/trace/e;

.field private e:Lcom/bytedance/apm/config/e;

.field private f:Lcom/bytedance/apm/listener/b;

.field private g:Lcom/bytedance/services/apm/api/e;

.field private h:Lcom/bytedance/apm/config/SlardarConfigManagerImpl;

.field private volatile i:Z

.field private volatile j:Z

.field private volatile k:Z

.field private l:Z

.field private p:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/bytedance/services/apm/api/j;",
            ">;"
        }
    .end annotation
.end field

.field private q:Z

.field private r:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private s:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private t:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private u:J


# direct methods
.method private constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/apm/internal/ApmDelegate;->a:Z

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/apm/internal/ApmDelegate;->q:Z

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/bytedance/apm/internal/ApmDelegate;->u:J

    return-void
.end method

.method synthetic constructor <init>(Lcom/bytedance/apm/internal/ApmDelegate$1;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/apm/internal/ApmDelegate;-><init>()V

    return-void
.end method

.method private a()V
    .locals 4

    :try_start_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    iget-object v2, p0, Lcom/bytedance/apm/internal/ApmDelegate;->e:Lcom/bytedance/apm/config/e;

    invoke-virtual {v2}, Lcom/bytedance/apm/config/e;->getNtpTimeService()Lcom/bytedance/apm/listener/d;

    move-result-object v2

    invoke-static {v2}, Lcom/bytedance/apm6/foundation/context/a;->setNtpTimeService(Lcom/bytedance/apm/listener/d;)V

    invoke-direct {p0}, Lcom/bytedance/apm/internal/ApmDelegate;->b()V

    iget-boolean v2, p0, Lcom/bytedance/apm/internal/ApmDelegate;->l:Z

    if-eqz v2, :cond_2

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    sub-long/2addr v2, v0

    invoke-static {v2, v3}, Lcom/bytedance/apm/c;->setStartCostTime(J)V

    invoke-direct {p0}, Lcom/bytedance/apm/internal/ApmDelegate;->i()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    invoke-static {}, Lcom/bytedance/apm/doctor/c;->getInstance()Lcom/bytedance/apm/doctor/c;

    move-result-object v1

    const-string v2, "APM_START_ERROR"

    invoke-static {v0}, Lcom/bytedance/apm/util/ag;->getStack(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/bytedance/apm/doctor/c;->onEvent(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    invoke-static {}, Lcom/bytedance/apm/logging/a;->getInnerLogger()Lcom/bytedance/apm/logging/c;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-static {}, Lcom/bytedance/apm/logging/a;->getInnerLogger()Lcom/bytedance/apm/logging/c;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "APM_START_ERROR:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/bytedance/apm/util/ag;->getStack(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "apm_debug"

    invoke-interface {v1, v2, v0}, Lcom/bytedance/apm/logging/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :try_start_1
    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/thread/b;->stopTimer()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    :cond_2
    :goto_0
    return-void
.end method

.method private a(Landroid/app/Application;)V
    .locals 0

    return-void
.end method

.method private a(Landroid/content/Context;)V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm/internal/ApmDelegate;->p:Ljava/util/Set;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/services/apm/api/j;

    :try_start_0
    invoke-interface {v1, p1}, Lcom/bytedance/services/apm/api/j;->init(Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    nop

    goto :goto_0

    :cond_1
    return-void
.end method

.method private a(Lcom/bytedance/apm/config/e;)V
    .locals 8

    invoke-virtual {p1}, Lcom/bytedance/apm/config/e;->getDefaultLogReportUrls()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/apm/util/m;->isEmpty(Ljava/util/List;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_2

    :try_start_0
    new-instance v1, Ljava/net/URL;

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-direct {v1, v3}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/bytedance/apm/report/b;->setUploadHost(Ljava/lang/String;)V

    invoke-static {v1}, Lcom/bytedance/apm/report/b;->setMappingFileUploadHost(Ljava/lang/String;)V

    invoke-static {v1}, Lcom/bytedance/apm/alog/net/a;->setUploadHost(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    new-instance v1, Ljava/util/ArrayList;

    const/4 v3, 0x2

    invoke-direct {v1, v3}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_1

    :try_start_1
    new-instance v5, Ljava/net/URL;

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-direct {v5, v6}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_0

    const/16 v6, 0x2e

    invoke-virtual {v5, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    if-lez v6, :cond_0

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "https://"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "/monitor/collect/batch/"

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/send/c;->getInstance()Lcom/bytedance/apm6/consumer/slardar/send/c;

    move-result-object v3

    invoke-virtual {v3, v1}, Lcom/bytedance/apm6/consumer/slardar/send/c;->setDefaultReportUrlList(Ljava/util/List;)V

    :cond_2
    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/send/c;->getInstance()Lcom/bytedance/apm6/consumer/slardar/send/c;

    move-result-object v1

    sget-object v3, Lcom/bytedance/apm/constant/n;->REPORT_TRACING_URL_LIST:Ljava/util/List;

    invoke-virtual {v1, v3}, Lcom/bytedance/apm6/consumer/slardar/send/c;->setTraceReportUrlList(Ljava/util/List;)V

    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/send/c;->getInstance()Lcom/bytedance/apm6/consumer/slardar/send/c;

    move-result-object v1

    sget-object v3, Lcom/bytedance/apm/constant/n;->EXCEPTION_UPLOAD_URL_LIST:Ljava/util/List;

    invoke-virtual {v1, v3}, Lcom/bytedance/apm6/consumer/slardar/send/c;->setDefaultExceptionUrlList(Ljava/util/List;)V

    invoke-virtual {p1}, Lcom/bytedance/apm/config/e;->getExceptionLogReportUrls()Ljava/util/List;

    move-result-object p1

    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/send/c;->getInstance()Lcom/bytedance/apm6/consumer/slardar/send/c;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/bytedance/apm6/consumer/slardar/send/c;->setDefaultExceptionUrlList(Ljava/util/List;)V

    invoke-static {v0}, Lcom/bytedance/apm/util/m;->isEmpty(Ljava/util/List;)Z

    move-result v0

    if-nez v0, :cond_3

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lcom/bytedance/article/common/monitor/stack/b;->setUploadUrl(Ljava/lang/String;)V

    :cond_3
    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm/internal/ApmDelegate;Lcom/bytedance/apm/config/e;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/bytedance/apm/internal/ApmDelegate;->b(Lcom/bytedance/apm/config/e;)V

    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm/internal/ApmDelegate;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/bytedance/apm/internal/ApmDelegate;->l:Z

    return p0
.end method

.method private b()V
    .locals 6

    invoke-static {}, Lcom/bytedance/apm/internal/c;->getInstance()Lcom/bytedance/apm/internal/c;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/bytedance/apm/c;->setStartTimeStamp(J)V

    iget-object v0, p0, Lcom/bytedance/apm/internal/ApmDelegate;->e:Lcom/bytedance/apm/config/e;

    invoke-virtual {v0}, Lcom/bytedance/apm/config/e;->getQueryParams()Lcom/bytedance/apm/core/d;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/apm/c;->setQueryParams(Lcom/bytedance/apm/core/d;)V

    invoke-direct {p0}, Lcom/bytedance/apm/internal/ApmDelegate;->f()V

    new-instance v0, Lcom/bytedance/apm/sampler/a;

    invoke-direct {v0}, Lcom/bytedance/apm/sampler/a;-><init>()V

    invoke-static {v0}, Lcom/bytedance/apm/samplers/c;->setSampler(Lcom/bytedance/apm/samplers/b;)V

    invoke-static {}, Lcom/bytedance/apm/l;->getInstance()Lcom/bytedance/apm/l;

    move-result-object v0

    new-instance v1, Lcom/bytedance/apm/internal/ApmDelegate$16;

    invoke-direct {v1, p0}, Lcom/bytedance/apm/internal/ApmDelegate$16;-><init>(Lcom/bytedance/apm/internal/ApmDelegate;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/l;->setExceptionCallback(Lcom/bytedance/apm/l$a;)V

    iget-object v0, p0, Lcom/bytedance/apm/internal/ApmDelegate;->e:Lcom/bytedance/apm/config/e;

    invoke-virtual {v0}, Lcom/bytedance/apm/config/e;->getHeader()Lorg/json/JSONObject;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/apm/c;->setHeaderInfo(Lorg/json/JSONObject;)V

    iget-object v0, p0, Lcom/bytedance/apm/internal/ApmDelegate;->e:Lcom/bytedance/apm/config/e;

    invoke-virtual {v0}, Lcom/bytedance/apm/config/e;->getDynamicParams()Lcom/bytedance/apm/core/c;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/apm/c;->setDynamicParams(Lcom/bytedance/apm/core/c;)V

    iget-object v0, p0, Lcom/bytedance/apm/internal/ApmDelegate;->e:Lcom/bytedance/apm/config/e;

    invoke-virtual {v0}, Lcom/bytedance/apm/config/e;->getHttpService()Lcom/bytedance/services/apm/api/IHttpService;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/apm/c;->setHttpService(Lcom/bytedance/services/apm/api/IHttpService;)V

    iget-object v0, p0, Lcom/bytedance/apm/internal/ApmDelegate;->e:Lcom/bytedance/apm/config/e;

    invoke-virtual {v0}, Lcom/bytedance/apm/config/e;->getSlardarConfigUrls()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/apm/c;->setSlardarConfigUrls(Ljava/util/List;)V

    iget-object v0, p0, Lcom/bytedance/apm/internal/ApmDelegate;->e:Lcom/bytedance/apm/config/e;

    invoke-virtual {v0}, Lcom/bytedance/apm/config/e;->getAlogFilesDir()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/apm/c;->setAlogFilesDir(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/bytedance/apm/internal/ApmDelegate;->e:Lcom/bytedance/apm/config/e;

    invoke-virtual {v0}, Lcom/bytedance/apm/config/e;->getEncryptor()Lcom/bytedance/services/apm/api/e;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/apm/internal/ApmDelegate;->g:Lcom/bytedance/services/apm/api/e;

    iget-object v0, p0, Lcom/bytedance/apm/internal/ApmDelegate;->e:Lcom/bytedance/apm/config/e;

    invoke-virtual {v0}, Lcom/bytedance/apm/config/e;->getWidgets()Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/apm/internal/ApmDelegate;->p:Ljava/util/Set;

    invoke-direct {p0}, Lcom/bytedance/apm/internal/ApmDelegate;->d()V

    invoke-static {}, Lcom/bytedance/apm/observer/a;->getInstance()Lcom/bytedance/apm/observer/a;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/apm/internal/ApmDelegate;->e:Lcom/bytedance/apm/config/e;

    invoke-virtual {v1}, Lcom/bytedance/apm/config/e;->getApmLogListener()Lcom/bytedance/apm/listener/a;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/observer/a;->addLogObserver(Lcom/bytedance/apm/listener/a;)V

    invoke-static {}, Lcom/bytedance/apm/data/pipeline/a;->getInstance()Lcom/bytedance/apm/data/pipeline/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/data/pipeline/a;->init()V

    invoke-static {}, Lcom/bytedance/apm/data/pipeline/d;->getInstance()Lcom/bytedance/apm/data/pipeline/d;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/data/pipeline/d;->init()V

    invoke-static {}, Lcom/bytedance/apm/data/pipeline/d;->getInstance()Lcom/bytedance/apm/data/pipeline/d;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/apm/internal/ApmDelegate;->e:Lcom/bytedance/apm/config/e;

    invoke-virtual {v1}, Lcom/bytedance/apm/config/e;->getNetMonitorWithDisconnected()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/data/pipeline/d;->setNetMonitorWithDisconnected(Z)V

    invoke-static {}, Lcom/bytedance/apm/c;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/apm/internal/ApmDelegate;->b:Lcom/bytedance/apm/config/c;

    invoke-virtual {v1}, Lcom/bytedance/apm/config/c;->getAlogUploadStrategy()Lcom/bytedance/apm/alog/f;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/bytedance/apm/alog/a;->init(Landroid/content/Context;Lcom/bytedance/apm/alog/f;)V

    invoke-static {}, Lcom/bytedance/apm/internal/ApmDelegate;->c()V

    iget-object v0, p0, Lcom/bytedance/apm/internal/ApmDelegate;->e:Lcom/bytedance/apm/config/e;

    invoke-virtual {v0}, Lcom/bytedance/apm/config/e;->getDelayRequestSeconds()J

    move-result-wide v0

    new-instance v2, Lcom/bytedance/apm/internal/ApmDelegate$17;

    invoke-direct {v2, p0}, Lcom/bytedance/apm/internal/ApmDelegate$17;-><init>(Lcom/bytedance/apm/internal/ApmDelegate;)V

    const-wide/16 v3, 0x0

    cmp-long v5, v0, v3

    if-gtz v5, :cond_0

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v3

    invoke-virtual {v3, v2}, Lcom/bytedance/apm/thread/b;->post(Ljava/lang/Runnable;)V

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v3

    const-wide/16 v4, 0x3e8

    mul-long v4, v4, v0

    invoke-virtual {v3, v2, v4, v5}, Lcom/bytedance/apm/thread/b;->postDelay(Ljava/lang/Runnable;J)V

    :goto_0
    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result v2

    const-string v3, "apm_debug"

    if-eqz v2, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "delayRequestSeconds:"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/bytedance/apm/logging/a;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    iget-boolean v0, p0, Lcom/bytedance/apm/internal/ApmDelegate;->l:Z

    if-eqz v0, :cond_2

    invoke-direct {p0}, Lcom/bytedance/apm/internal/ApmDelegate;->g()V

    :cond_2
    invoke-static {}, Lcom/bytedance/apm/c;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/bytedance/apm/internal/ApmDelegate;->a(Landroid/content/Context;)V

    new-instance v0, Lcom/bytedance/services/apm/api/l;

    invoke-direct {v0}, Lcom/bytedance/services/apm/api/l;-><init>()V

    iget-object v1, p0, Lcom/bytedance/apm/internal/ApmDelegate;->e:Lcom/bytedance/apm/config/e;

    invoke-virtual {v1}, Lcom/bytedance/apm/config/e;->getDefaultLogReportUrls()Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytedance/services/apm/api/l;->setReportDomain(Ljava/util/List;)V

    invoke-virtual {p0, v0}, Lcom/bytedance/apm/internal/ApmDelegate;->notifyPluginsParams(Lcom/bytedance/services/apm/api/l;)V

    invoke-virtual {p0}, Lcom/bytedance/apm/internal/ApmDelegate;->startAllPlugins()V

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/apm/internal/ApmDelegate;->e:Lcom/bytedance/apm/config/e;

    invoke-virtual {v1}, Lcom/bytedance/apm/config/e;->getExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/thread/b;->injectExecutor(Ljava/util/concurrent/ExecutorService;)V

    iget-object v0, p0, Lcom/bytedance/apm/internal/ApmDelegate;->e:Lcom/bytedance/apm/config/e;

    invoke-direct {p0, v0}, Lcom/bytedance/apm/internal/ApmDelegate;->a(Lcom/bytedance/apm/config/e;)V

    iget-object v0, p0, Lcom/bytedance/apm/internal/ApmDelegate;->e:Lcom/bytedance/apm/config/e;

    invoke-virtual {v0}, Lcom/bytedance/apm/config/e;->getApmStartListener()Lcom/bytedance/apm/listener/b;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/apm/internal/ApmDelegate;->f:Lcom/bytedance/apm/listener/b;

    if-eqz v0, :cond_3

    invoke-interface {v0}, Lcom/bytedance/apm/listener/b;->onStartComplete()V

    :cond_3
    invoke-static {}, Lcom/bytedance/apm/agent/tracing/a;->reportStats()V

    const-class v0, Lcom/bytedance/services/apm/api/IHttpService;

    new-instance v1, Lcom/bytedance/apm/internal/ApmDelegate$7;

    invoke-direct {v1, p0}, Lcom/bytedance/apm/internal/ApmDelegate$7;-><init>(Lcom/bytedance/apm/internal/ApmDelegate;)V

    invoke-static {v0, v1}, Lcom/bytedance/news/common/service/manager/e;->registerService(Ljava/lang/Class;Ljava/lang/Object;)V

    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result v0

    const-string v1, "APM_START"

    if-eqz v0, :cond_5

    iget-boolean v0, p0, Lcom/bytedance/apm/internal/ApmDelegate;->l:Z

    const/4 v2, 0x0

    if-eqz v0, :cond_4

    invoke-static {}, Lcom/bytedance/apm/doctor/c;->getInstance()Lcom/bytedance/apm/doctor/c;

    move-result-object v0

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/apm/doctor/c;->onEvent(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_4
    invoke-static {}, Lcom/bytedance/apm/doctor/c;->getInstance()Lcom/bytedance/apm/doctor/c;

    move-result-object v0

    const-string v4, "APM_START_OTHER_PROCESS"

    invoke-virtual {v0, v4, v2}, Lcom/bytedance/apm/doctor/c;->onEvent(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    :goto_1
    invoke-static {}, Lcom/bytedance/apm/logging/a;->getInnerLogger()Lcom/bytedance/apm/logging/c;

    move-result-object v0

    if-eqz v0, :cond_6

    invoke-static {}, Lcom/bytedance/apm/logging/a;->getInnerLogger()Lcom/bytedance/apm/logging/c;

    move-result-object v0

    invoke-interface {v0, v3, v1}, Lcom/bytedance/apm/logging/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_6
    return-void
.end method

.method private b(Lcom/bytedance/apm/config/e;)V
    .locals 4

    iput-object p1, p0, Lcom/bytedance/apm/internal/ApmDelegate;->e:Lcom/bytedance/apm/config/e;

    invoke-virtual {p1}, Lcom/bytedance/apm/config/e;->getQueryParams()Lcom/bytedance/apm/core/d;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/apm/c;->setQueryParams(Lcom/bytedance/apm/core/d;)V

    invoke-virtual {p1}, Lcom/bytedance/apm/config/e;->getHeader()Lorg/json/JSONObject;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/apm/c;->setHeaderInfo(Lorg/json/JSONObject;)V

    invoke-virtual {p1}, Lcom/bytedance/apm/config/e;->getDynamicParams()Lcom/bytedance/apm/core/c;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/apm/c;->setDynamicParams(Lcom/bytedance/apm/core/c;)V

    invoke-virtual {p1}, Lcom/bytedance/apm/config/e;->getHttpService()Lcom/bytedance/services/apm/api/IHttpService;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/apm/c;->setHttpService(Lcom/bytedance/services/apm/api/IHttpService;)V

    invoke-virtual {p1}, Lcom/bytedance/apm/config/e;->getEncryptor()Lcom/bytedance/services/apm/api/e;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/apm/internal/ApmDelegate;->g:Lcom/bytedance/services/apm/api/e;

    iget-boolean v0, p0, Lcom/bytedance/apm/internal/ApmDelegate;->l:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/apm/internal/ApmDelegate;->h:Lcom/bytedance/apm/config/SlardarConfigManagerImpl;

    new-instance v1, Lcom/bytedance/apm/internal/ApmDelegate$18;

    invoke-direct {v1, p0}, Lcom/bytedance/apm/internal/ApmDelegate$18;-><init>(Lcom/bytedance/apm/internal/ApmDelegate;)V

    invoke-virtual {p1}, Lcom/bytedance/apm/config/e;->getSlardarConfigUrls()Ljava/util/List;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/apm/config/SlardarConfigManagerImpl;->forceUpdateFromRemote(Lcom/bytedance/apm/core/d;Ljava/util/List;)V

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lcom/bytedance/apm/config/e;->isEnableMultiProcessRequestSetting()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/apm/internal/ApmDelegate;->h:Lcom/bytedance/apm/config/SlardarConfigManagerImpl;

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Lcom/bytedance/apm/config/e;->isEnableMultiProcessRequestSetting()Z

    move-result v1

    new-instance v2, Lcom/bytedance/apm/internal/ApmDelegate$19;

    invoke-direct {v2, p0}, Lcom/bytedance/apm/internal/ApmDelegate$19;-><init>(Lcom/bytedance/apm/internal/ApmDelegate;)V

    invoke-virtual {p1}, Lcom/bytedance/apm/config/e;->getSlardarConfigUrls()Ljava/util/List;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Lcom/bytedance/apm/config/SlardarConfigManagerImpl;->initParams(ZLcom/bytedance/apm/core/d;Ljava/util/List;)V

    :cond_1
    :goto_0
    invoke-static {}, Lcom/bytedance/apm/data/pipeline/d;->getInstance()Lcom/bytedance/apm/data/pipeline/d;

    move-result-object v0

    invoke-virtual {p1}, Lcom/bytedance/apm/config/e;->getNetMonitorWithDisconnected()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/data/pipeline/d;->setNetMonitorWithDisconnected(Z)V

    iget-object v0, p0, Lcom/bytedance/apm/internal/ApmDelegate;->e:Lcom/bytedance/apm/config/e;

    invoke-direct {p0, v0}, Lcom/bytedance/apm/internal/ApmDelegate;->a(Lcom/bytedance/apm/config/e;)V

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v0

    invoke-virtual {p1}, Lcom/bytedance/apm/config/e;->getExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/bytedance/apm/thread/b;->injectExecutor(Ljava/util/concurrent/ExecutorService;)V

    return-void
.end method

.method static synthetic b(Lcom/bytedance/apm/internal/ApmDelegate;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/apm/internal/ApmDelegate;->a()V

    return-void
.end method

.method static synthetic c(Lcom/bytedance/apm/internal/ApmDelegate;)Lcom/bytedance/apm/config/e;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/internal/ApmDelegate;->e:Lcom/bytedance/apm/config/e;

    return-object p0
.end method

.method private static c()V
    .locals 3

    :try_start_0
    invoke-static {}, Lcom/bytedance/crash/NpthApi;->getByTraceID()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-static {}, Lcom/bytedance/apm/c;->getHeader()Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "bytrace_id"

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-static {}, Lcom/bytedance/apm/c;->getHeader()Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "pid"

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method static synthetic d(Lcom/bytedance/apm/internal/ApmDelegate;)Lcom/bytedance/apm/config/SlardarConfigManagerImpl;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/internal/ApmDelegate;->h:Lcom/bytedance/apm/config/SlardarConfigManagerImpl;

    return-object p0
.end method

.method private d()V
    .locals 2

    invoke-static {}, Lcom/bytedance/apm6/memory/c;->getInstance()Lcom/bytedance/apm6/memory/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm6/memory/c;->initGCInfo()V

    iget-boolean v0, p0, Lcom/bytedance/apm/internal/ApmDelegate;->l:Z

    if-eqz v0, :cond_0

    new-instance v0, Lcom/bytedance/apm/perf/h;

    invoke-direct {v0}, Lcom/bytedance/apm/perf/h;-><init>()V

    iget-object v1, p0, Lcom/bytedance/apm/internal/ApmDelegate;->e:Lcom/bytedance/apm/config/e;

    invoke-virtual {v1}, Lcom/bytedance/apm/config/e;->getStorageCheckListener()Lcom/bytedance/apm/listener/e;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/perf/h;->setStorageCheckListener(Lcom/bytedance/apm/listener/e;)V

    invoke-virtual {v0}, Lcom/bytedance/apm/perf/h;->init()V

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/internal/ApmDelegate;->e:Lcom/bytedance/apm/config/e;

    invoke-virtual {v0}, Lcom/bytedance/apm/config/e;->getTrafficCallback()Lcom/bytedance/apm/listener/f;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/apm/perf/traffic/g;->setCallback(Lcom/bytedance/apm/listener/f;)V

    invoke-static {}, Lcom/bytedance/apm6/disk/c;->getInstance()Lcom/bytedance/apm6/disk/c;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/apm/internal/ApmDelegate;->e:Lcom/bytedance/apm/config/e;

    invoke-virtual {v1}, Lcom/bytedance/apm/config/e;->getStorageCheckListener()Lcom/bytedance/apm/listener/e;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytedance/apm6/disk/c;->setDiskCheckListener(Lcom/bytedance/apm/listener/e;)V

    invoke-static {}, Lcom/bytedance/apm6/memory/c;->getInstance()Lcom/bytedance/apm6/memory/c;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/apm/internal/ApmDelegate;->e:Lcom/bytedance/apm/config/e;

    invoke-virtual {v1}, Lcom/bytedance/apm/config/e;->getMemoryReachTopListener()Lcom/bytedance/apm/listener/c;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytedance/apm6/memory/c;->registerReachTopListener(Lcom/bytedance/apm/listener/c;)V

    iget-object v0, p0, Lcom/bytedance/apm/internal/ApmDelegate;->e:Lcom/bytedance/apm/config/e;

    invoke-virtual {v0}, Lcom/bytedance/apm/config/e;->isWithBlockDetect()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/apm/internal/ApmDelegate;->e:Lcom/bytedance/apm/config/e;

    invoke-virtual {v0}, Lcom/bytedance/apm/config/e;->isEnableBlockOnlySampled()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-direct {p0}, Lcom/bytedance/apm/internal/ApmDelegate;->e()V

    :cond_1
    return-void
.end method

.method static synthetic e(Lcom/bytedance/apm/internal/ApmDelegate;)Ljava/util/Set;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/internal/ApmDelegate;->p:Ljava/util/Set;

    return-object p0
.end method

.method private e()V
    .locals 3

    iget-boolean v0, p0, Lcom/bytedance/apm/internal/ApmDelegate;->a:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/apm/internal/ApmDelegate;->a:Z

    invoke-static {}, Lcom/bytedance/apm/thread/a;->getDefaultMainHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/bytedance/apm/internal/ApmDelegate$2;

    invoke-direct {v1, p0}, Lcom/bytedance/apm/internal/ApmDelegate$2;-><init>(Lcom/bytedance/apm/internal/ApmDelegate;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    new-instance v0, Lcom/bytedance/apm/block/c;

    invoke-direct {v0}, Lcom/bytedance/apm/block/c;-><init>()V

    iget-object v1, p0, Lcom/bytedance/apm/internal/ApmDelegate;->e:Lcom/bytedance/apm/config/e;

    invoke-virtual {v1}, Lcom/bytedance/apm/config/e;->getBlockThresholdMs()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/apm/block/c;->setBlockThresholdMs(J)V

    iget-object v1, p0, Lcom/bytedance/apm/internal/ApmDelegate;->e:Lcom/bytedance/apm/config/e;

    invoke-virtual {v1}, Lcom/bytedance/apm/config/e;->isWithSeriousBlockDetect()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/block/c;->setWithSeriousBlockDetect(Z)V

    invoke-virtual {v0}, Lcom/bytedance/apm/block/c;->init()V

    invoke-static {}, Lcom/bytedance/apm/core/ActivityLifeObserver;->getInstance()Lcom/bytedance/apm/core/ActivityLifeObserver;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/apm/core/ActivityLifeObserver;->isForeground()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Lcom/bytedance/apm/block/c;->start()V

    :cond_1
    return-void
.end method

.method private f()V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm/internal/ApmDelegate;->e:Lcom/bytedance/apm/config/e;

    invoke-virtual {v0}, Lcom/bytedance/apm/config/e;->getSlardarConfigUrls()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/apm/util/m;->isEmpty(Ljava/util/List;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/apm/internal/ApmDelegate;->r:Ljava/util/List;

    invoke-static {v0}, Lcom/bytedance/apm/util/m;->isEmpty(Ljava/util/List;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/apm/internal/ApmDelegate;->e:Lcom/bytedance/apm/config/e;

    iget-object v1, p0, Lcom/bytedance/apm/internal/ApmDelegate;->r:Ljava/util/List;

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/config/e;->setSlardarConfigUrlsCompat(Ljava/util/List;)V

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/internal/ApmDelegate;->e:Lcom/bytedance/apm/config/e;

    invoke-virtual {v0}, Lcom/bytedance/apm/config/e;->getDefaultLogReportUrls()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/apm/util/m;->isEmpty(Ljava/util/List;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/apm/internal/ApmDelegate;->s:Ljava/util/List;

    invoke-static {v0}, Lcom/bytedance/apm/util/m;->isEmpty(Ljava/util/List;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/apm/internal/ApmDelegate;->e:Lcom/bytedance/apm/config/e;

    iget-object v1, p0, Lcom/bytedance/apm/internal/ApmDelegate;->s:Ljava/util/List;

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/config/e;->setDefaultLogReportUrlsCompat(Ljava/util/List;)V

    :cond_1
    iget-object v0, p0, Lcom/bytedance/apm/internal/ApmDelegate;->e:Lcom/bytedance/apm/config/e;

    invoke-virtual {v0}, Lcom/bytedance/apm/config/e;->getExceptionLogReportUrls()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/apm/util/m;->isEmpty(Ljava/util/List;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/bytedance/apm/internal/ApmDelegate;->t:Ljava/util/List;

    invoke-static {v0}, Lcom/bytedance/apm/util/m;->isEmpty(Ljava/util/List;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/bytedance/apm/internal/ApmDelegate;->e:Lcom/bytedance/apm/config/e;

    iget-object v1, p0, Lcom/bytedance/apm/internal/ApmDelegate;->t:Ljava/util/List;

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/config/e;->setExceptionLogReportUrlsCompat(Ljava/util/List;)V

    :cond_2
    return-void
.end method

.method private g()V
    .locals 3

    invoke-static {}, Lcom/bytedance/apm/internal/c;->getInstance()Lcom/bytedance/apm/internal/c;

    move-result-object v0

    const-string v1, "update_version_code"

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/internal/c;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/bytedance/apm/c;->getHeader()Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    invoke-static {v0}, Lcom/bytedance/apm/c;->setLaunchMode(I)V

    invoke-static {}, Lcom/bytedance/apm/internal/c;->getInstance()Lcom/bytedance/apm/internal/c;

    move-result-object v0

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/apm/internal/c;->saveAsync(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    invoke-static {v0}, Lcom/bytedance/apm/c;->setLaunchMode(I)V

    :goto_0
    return-void
.end method

.method public static getInstance()Lcom/bytedance/apm/internal/ApmDelegate;
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/internal/ApmDelegate$a;->a()Lcom/bytedance/apm/internal/ApmDelegate;

    move-result-object v0

    return-object v0
.end method

.method private h()V
    .locals 2

    new-instance v0, Lcom/bytedance/apm/config/SlardarConfigManagerImpl;

    invoke-direct {v0}, Lcom/bytedance/apm/config/SlardarConfigManagerImpl;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/internal/ApmDelegate;->h:Lcom/bytedance/apm/config/SlardarConfigManagerImpl;

    invoke-virtual {v0, p0}, Lcom/bytedance/apm/config/SlardarConfigManagerImpl;->registerConfigListener(Lcom/bytedance/services/slardar/config/a;)V

    const-class v0, Lcom/bytedance/services/slardar/config/IConfigManager;

    iget-object v1, p0, Lcom/bytedance/apm/internal/ApmDelegate;->h:Lcom/bytedance/apm/config/SlardarConfigManagerImpl;

    invoke-static {v0, v1}, Lcom/bytedance/news/common/service/manager/e;->registerService(Ljava/lang/Class;Ljava/lang/Object;)V

    const-class v0, Lcom/bytedance/services/apm/api/IMonitorLogManager;

    new-instance v1, Lcom/bytedance/apm/internal/ApmDelegate$5;

    invoke-direct {v1, p0}, Lcom/bytedance/apm/internal/ApmDelegate$5;-><init>(Lcom/bytedance/apm/internal/ApmDelegate;)V

    invoke-static {v0, v1}, Lcom/bytedance/news/common/service/manager/e;->registerService(Ljava/lang/Class;Lcom/bytedance/news/common/service/manager/b;)V

    const-class v0, Lcom/bytedance/services/apm/api/IActivityLifeManager;

    new-instance v1, Lcom/bytedance/apm/internal/ApmDelegate$6;

    invoke-direct {v1, p0}, Lcom/bytedance/apm/internal/ApmDelegate$6;-><init>(Lcom/bytedance/apm/internal/ApmDelegate;)V

    invoke-static {v0, v1}, Lcom/bytedance/news/common/service/manager/e;->registerService(Ljava/lang/Class;Lcom/bytedance/news/common/service/manager/b;)V

    const-class v0, Lcom/bytedance/services/apm/api/IApmAgent;

    new-instance v1, Lcom/bytedance/apm/internal/ApmDelegate$8;

    invoke-direct {v1, p0}, Lcom/bytedance/apm/internal/ApmDelegate$8;-><init>(Lcom/bytedance/apm/internal/ApmDelegate;)V

    invoke-static {v0, v1}, Lcom/bytedance/news/common/service/manager/e;->registerService(Ljava/lang/Class;Lcom/bytedance/news/common/service/manager/b;)V

    const-class v0, Lcom/bytedance/services/apm/api/ILaunchTrace;

    new-instance v1, Lcom/bytedance/apm/internal/ApmDelegate$9;

    invoke-direct {v1, p0}, Lcom/bytedance/apm/internal/ApmDelegate$9;-><init>(Lcom/bytedance/apm/internal/ApmDelegate;)V

    invoke-static {v0, v1}, Lcom/bytedance/news/common/service/manager/e;->registerService(Ljava/lang/Class;Lcom/bytedance/news/common/service/manager/b;)V

    return-void
.end method

.method private i()V
    .locals 4

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "switch_sp"

    iget-wide v2, p0, Lcom/bytedance/apm/internal/ApmDelegate;->u:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v1, "init"

    invoke-static {}, Lcom/bytedance/apm/c;->getInitCostTime()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v1, "start"

    invoke-static {}, Lcom/bytedance/apm/c;->getStartCostTime()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "is_main_process"

    iget-boolean v3, p0, Lcom/bytedance/apm/internal/ApmDelegate;->l:Z

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v2, "apm_cost"

    const/4 v3, 0x0

    invoke-static {v2, v1, v0, v3}, Lcom/bytedance/apm/b;->monitorEvent(Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private initEvilMethodTraceInject()V
    .locals 0

    return-void
.end method

.method private static initTraceEvilMethod()V
    .locals 3

    sget-wide v0, Lcom/bytedance/apm/internal/ApmDelegate;->m:J

    invoke-static {v0, v1}, Lcom/bytedance/perf/monitor/d;->setEvilThresholdMs(J)V

    sget-boolean v0, Lcom/bytedance/apm/internal/ApmDelegate;->n:Z

    invoke-static {v0}, Lcom/bytedance/perf/monitor/d;->setIsEvilMethodTraceEnable(Z)V

    const/4 v0, 0x1

    sput-boolean v0, Lcom/bytedance/perf/monitor/d;->isMethodTraced:Z

    invoke-static {}, Lcom/bytedance/apm/block/trace/g;->getMonitor()Lcom/bytedance/apm/block/trace/g;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/apm/block/trace/g;->init()V

    invoke-static {}, Lcom/bytedance/apm/block/trace/h;->getInstance()Lcom/bytedance/apm/block/trace/h;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/apm/block/trace/h;->onStart()V

    new-instance v1, Lcom/bytedance/perf/monitor/d;

    sget-boolean v2, Lcom/bytedance/apm/internal/ApmDelegate;->o:Z

    invoke-direct {v1, v2}, Lcom/bytedance/perf/monitor/d;-><init>(Z)V

    invoke-virtual {v1}, Lcom/bytedance/perf/monitor/d;->startTrace()V

    invoke-static {}, Lcom/bytedance/monitor/collector/o;->getInstance()Lcom/bytedance/monitor/collector/o;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/bytedance/monitor/collector/o;->setEvilMethodEnable(Z)V

    return-void
.end method


# virtual methods
.method public activeUploadAlog(Ljava/lang/String;JJLjava/lang/String;Lcom/bytedance/apm/alog/e;Lcom/bytedance/apm/alog/d;)V
    .locals 13

    move-object v10, p0

    move-object/from16 v9, p8

    iget-boolean v0, v10, Lcom/bytedance/apm/internal/ApmDelegate;->q:Z

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v11

    new-instance v12, Lcom/bytedance/apm/internal/ApmDelegate$10;

    move-object v0, v12

    move-object v1, p0

    move-object v2, p1

    move-wide v3, p2

    move-wide/from16 v5, p4

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    invoke-direct/range {v0 .. v9}, Lcom/bytedance/apm/internal/ApmDelegate$10;-><init>(Lcom/bytedance/apm/internal/ApmDelegate;Ljava/lang/String;JJLjava/lang/String;Lcom/bytedance/apm/alog/e;Lcom/bytedance/apm/alog/d;)V

    invoke-virtual {v11, v12}, Lcom/bytedance/apm/thread/b;->submitTask(Ljava/lang/Runnable;)V

    goto :goto_0

    :cond_0
    if-eqz v9, :cond_1

    const/16 v0, 0x9

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {v1, v0, v2, v2}, Lcom/bytedance/apm/alog/b;->getResult(ZILjava/lang/Exception;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-interface {v9, v1, v0}, Lcom/bytedance/apm/alog/d;->onCallback(ZLorg/json/JSONObject;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public clearBufferLog()V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    return-void
.end method

.method public clearBufferLogSync()V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    return-void
.end method

.method public clearLegacyLog(J)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    return-void
.end method

.method public clearLegacyLogSync(J)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    return-void
.end method

.method public destroyAllPlugins()V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm/internal/ApmDelegate;->p:Ljava/util/Set;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v0

    new-instance v1, Lcom/bytedance/apm/internal/ApmDelegate$4;

    invoke-direct {v1, p0}, Lcom/bytedance/apm/internal/ApmDelegate$4;-><init>(Lcom/bytedance/apm/internal/ApmDelegate;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/thread/b;->post(Ljava/lang/Runnable;)V

    return-void
.end method

.method public getApmInitConfig()Lcom/bytedance/apm/config/c;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/internal/ApmDelegate;->b:Lcom/bytedance/apm/config/c;

    if-nez v0, :cond_0

    invoke-static {}, Lcom/bytedance/apm/config/c;->builder()Lcom/bytedance/apm/config/c$a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/config/c$a;->build()Lcom/bytedance/apm/config/c;

    move-result-object v0

    :cond_0
    return-object v0
.end method

.method public getEncrypt()Lcom/bytedance/services/apm/api/e;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/internal/ApmDelegate;->g:Lcom/bytedance/services/apm/api/e;

    return-object v0
.end method

.method public getLogTypeSwitch(Ljava/lang/String;)Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/internal/ApmDelegate;->i:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/apm/internal/ApmDelegate;->h:Lcom/bytedance/apm/config/SlardarConfigManagerImpl;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0, p1}, Lcom/bytedance/apm/config/SlardarConfigManagerImpl;->getLogTypeSwitch(Ljava/lang/String;)Z

    move-result p1

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method public getMetricsTypeSwitch(Ljava/lang/String;)Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/internal/ApmDelegate;->i:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/apm/internal/ApmDelegate;->h:Lcom/bytedance/apm/config/SlardarConfigManagerImpl;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0, p1}, Lcom/bytedance/apm/config/SlardarConfigManagerImpl;->getMetricTypeSwitch(Ljava/lang/String;)Z

    move-result p1

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method public getServiceNameSwitch(Ljava/lang/String;)Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/internal/ApmDelegate;->i:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/apm/internal/ApmDelegate;->h:Lcom/bytedance/apm/config/SlardarConfigManagerImpl;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0, p1}, Lcom/bytedance/apm/config/SlardarConfigManagerImpl;->getServiceSwitch(Ljava/lang/String;)Z

    move-result p1

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method public init(Landroid/content/Context;)V
    .locals 3

    invoke-static {}, Lcom/bytedance/apm/config/c;->builder()Lcom/bytedance/apm/config/c$a;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/apm/internal/ApmDelegate;->c:Lcom/bytedance/apm/trace/a;

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/config/c$a;->pageTraceListener(Lcom/bytedance/apm/trace/a;)Lcom/bytedance/apm/config/c$a;

    iget-object v1, p0, Lcom/bytedance/apm/internal/ApmDelegate;->d:Lcom/bytedance/apm/trace/e;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/bytedance/apm/trace/e;->isPageAnnotationTraceTimeSwitchOn()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/config/c$a;->viewIdMonitorPageSwitch(Z)Lcom/bytedance/apm/config/c$a;

    iget-object v1, p0, Lcom/bytedance/apm/internal/ApmDelegate;->d:Lcom/bytedance/apm/trace/e;

    invoke-virtual {v1}, Lcom/bytedance/apm/trace/e;->getMaxWaitViewShowTimeMs()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/apm/config/c$a;->maxValidPageLoadTimeMs(J)Lcom/bytedance/apm/config/c$a;

    iget-object v1, p0, Lcom/bytedance/apm/internal/ApmDelegate;->d:Lcom/bytedance/apm/trace/e;

    invoke-virtual {v1}, Lcom/bytedance/apm/trace/e;->isDropFrameReportEvilMethodSwitch()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/config/c$a;->reportEvilMethodSwitch(Z)Lcom/bytedance/apm/config/c$a;

    iget-object v1, p0, Lcom/bytedance/apm/internal/ApmDelegate;->d:Lcom/bytedance/apm/trace/e;

    invoke-virtual {v1}, Lcom/bytedance/apm/trace/e;->getEvilMethodThresholdMs()I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/apm/config/c$a;->evilMethodThresholdMs(J)Lcom/bytedance/apm/config/c$a;

    :cond_0
    invoke-virtual {v0}, Lcom/bytedance/apm/config/c$a;->build()Lcom/bytedance/apm/config/c;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/bytedance/apm/internal/ApmDelegate;->init(Landroid/content/Context;Lcom/bytedance/apm/config/c;)V

    return-void
.end method

.method public init(Landroid/content/Context;Lcom/bytedance/apm/config/c;)V
    .locals 7

    iget-boolean v0, p0, Lcom/bytedance/apm/internal/ApmDelegate;->j:Z

    if-nez v0, :cond_9

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/bytedance/apm/internal/ApmDelegate;->j:Z

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v3

    sub-long/2addr v3, v0

    iput-wide v3, p0, Lcom/bytedance/apm/internal/ApmDelegate;->u:J

    invoke-static {}, Lcom/bytedance/apm/c;->getStartId()J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/bytedance/apm/c;->setInitTimeStamp(J)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    sub-long/2addr v3, v5

    invoke-static {v3, v4}, Lcom/bytedance/apm/c;->setInitUpTimestamp(J)V

    iput-object p2, p0, Lcom/bytedance/apm/internal/ApmDelegate;->b:Lcom/bytedance/apm/config/c;

    iget-object v3, p0, Lcom/bytedance/apm/internal/ApmDelegate;->c:Lcom/bytedance/apm/trace/a;

    if-eqz v3, :cond_0

    invoke-virtual {p2, v3}, Lcom/bytedance/apm/config/c;->setTraceListener(Lcom/bytedance/apm/trace/a;)V

    :cond_0
    iget-object v3, p0, Lcom/bytedance/apm/internal/ApmDelegate;->d:Lcom/bytedance/apm/trace/e;

    if-eqz v3, :cond_1

    iget-object v4, p0, Lcom/bytedance/apm/internal/ApmDelegate;->b:Lcom/bytedance/apm/config/c;

    invoke-virtual {v3}, Lcom/bytedance/apm/trace/e;->isPageAnnotationTraceTimeSwitchOn()Z

    move-result v3

    invoke-virtual {v4, v3}, Lcom/bytedance/apm/config/c;->setViewIdmonitorPageSwitch(Z)V

    iget-object v3, p0, Lcom/bytedance/apm/internal/ApmDelegate;->b:Lcom/bytedance/apm/config/c;

    iget-object v4, p0, Lcom/bytedance/apm/internal/ApmDelegate;->d:Lcom/bytedance/apm/trace/e;

    invoke-virtual {v4}, Lcom/bytedance/apm/trace/e;->getMaxWaitViewShowTimeMs()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Lcom/bytedance/apm/config/c;->setMaxValidPageLoadTimeMs(J)V

    iget-object v3, p0, Lcom/bytedance/apm/internal/ApmDelegate;->b:Lcom/bytedance/apm/config/c;

    iget-object v4, p0, Lcom/bytedance/apm/internal/ApmDelegate;->d:Lcom/bytedance/apm/trace/e;

    invoke-virtual {v4}, Lcom/bytedance/apm/trace/e;->isDropFrameReportEvilMethodSwitch()Z

    move-result v4

    invoke-virtual {v3, v4}, Lcom/bytedance/apm/config/c;->setReportEvilMethodSwitch(Z)V

    iget-object v3, p0, Lcom/bytedance/apm/internal/ApmDelegate;->b:Lcom/bytedance/apm/config/c;

    iget-object v4, p0, Lcom/bytedance/apm/internal/ApmDelegate;->d:Lcom/bytedance/apm/trace/e;

    invoke-virtual {v4}, Lcom/bytedance/apm/trace/e;->getEvilMethodThresholdMs()I

    move-result v4

    int-to-long v4, v4

    invoke-virtual {v3, v4, v5}, Lcom/bytedance/apm/config/c;->setEvilMethodThresholdMs(J)V

    :cond_1
    invoke-virtual {p2}, Lcom/bytedance/apm/config/c;->getCacheBufferCount()I

    move-result v3

    invoke-static {v3}, Lcom/bytedance/apm/data/a;->setCacheBufferMaxSize(I)V

    invoke-virtual {p2}, Lcom/bytedance/apm/config/c;->isReportCacheException()Z

    move-result v3

    invoke-static {v3}, Lcom/bytedance/apm/data/a;->setReportFullException(Z)V

    invoke-virtual {p2}, Lcom/bytedance/apm/config/c;->isReportCacheException()Z

    move-result v3

    invoke-static {v3}, Lcom/bytedance/apm6/commonevent/b;->setReportFullException(Z)V

    invoke-virtual {p2}, Lcom/bytedance/apm/config/c;->getTraceExtraFlag()I

    move-result v3

    invoke-static {v3}, Lcom/bytedance/apm/trace/b;->setLaunchCollectExtraInfoFlag(I)V

    invoke-virtual {p2}, Lcom/bytedance/apm/config/c;->getTraceExtraCollectTimeMs()J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/bytedance/apm/trace/b;->setLaunchCollectExtraInfoTimeMs(J)V

    invoke-static {p1}, Lcom/bytedance/apm/util/b;->getApplication(Landroid/content/Context;)Landroid/app/Application;

    move-result-object v3

    invoke-static {v3}, Lcom/bytedance/apm/c;->setContext(Landroid/content/Context;)V

    invoke-static {v3}, Lcom/bytedance/apm/core/ActivityLifeObserver;->init(Landroid/app/Application;)V

    invoke-direct {p0}, Lcom/bytedance/apm/internal/ApmDelegate;->h()V

    invoke-static {}, Lcom/bytedance/apm/c;->getProgressListener()Lcom/bytedance/apm/e;

    move-result-object v4

    if-eqz v4, :cond_2

    invoke-virtual {v4}, Lcom/bytedance/apm/e;->afterRegisterService()V

    :cond_2
    invoke-virtual {p2}, Lcom/bytedance/apm/config/c;->getProcessName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/bytedance/apm/c;->setCurrentProcessName(Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/apm/c;->isMainProcess()Z

    move-result v4

    iput-boolean v4, p0, Lcom/bytedance/apm/internal/ApmDelegate;->l:Z

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v4

    new-instance v5, Lcom/bytedance/apm/internal/ApmDelegate$1;

    invoke-direct {v5, p0, p1, p2}, Lcom/bytedance/apm/internal/ApmDelegate$1;-><init>(Lcom/bytedance/apm/internal/ApmDelegate;Landroid/content/Context;Lcom/bytedance/apm/config/c;)V

    invoke-virtual {v4, v5}, Lcom/bytedance/apm/thread/b;->post(Ljava/lang/Runnable;)V

    iget-boolean v4, p0, Lcom/bytedance/apm/internal/ApmDelegate;->l:Z

    if-eqz v4, :cond_5

    iget-object v4, p0, Lcom/bytedance/apm/internal/ApmDelegate;->b:Lcom/bytedance/apm/config/c;

    invoke-virtual {v4}, Lcom/bytedance/apm/config/c;->getActivityLeakDetectConfig()Lcom/bytedance/apm/config/b;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/bytedance/apm/perf/memory/a;->init(Landroid/app/Application;Lcom/bytedance/apm/config/b;)V

    invoke-virtual {p2}, Lcom/bytedance/apm/config/c;->isViewIdmonitorPageSwitch()Z

    move-result v4

    if-eqz v4, :cond_3

    new-instance v4, Lcom/bytedance/apm/trace/d;

    invoke-direct {v4}, Lcom/bytedance/apm/trace/d;-><init>()V

    invoke-virtual {v4}, Lcom/bytedance/apm/trace/d;->init()V

    :cond_3
    invoke-virtual {p2}, Lcom/bytedance/apm/config/c;->getMaxValidPageLoadTimeMs()J

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/bytedance/apm/agent/tracing/AutoPageTraceHelper;->setMaxValidTimeMs(J)V

    invoke-virtual {p2}, Lcom/bytedance/apm/config/c;->getMaxValidLaunchTimeMs()J

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/bytedance/apm/agent/tracing/a;->setMaxValidTimeMs(J)V

    invoke-direct {p0, v3}, Lcom/bytedance/apm/internal/ApmDelegate;->a(Landroid/app/Application;)V

    invoke-virtual {p2}, Lcom/bytedance/apm/config/c;->isLimitEvilMethodDepth()Z

    move-result v3

    sput-boolean v3, Lcom/bytedance/apm/internal/ApmDelegate;->o:Z

    invoke-virtual {p2}, Lcom/bytedance/apm/config/c;->getEvilMethodThresholdMs()J

    move-result-wide v3

    sput-wide v3, Lcom/bytedance/apm/internal/ApmDelegate;->m:J

    invoke-virtual {p2}, Lcom/bytedance/apm/config/c;->isReportEvilMethodSwitch()Z

    move-result v3

    sput-boolean v3, Lcom/bytedance/apm/internal/ApmDelegate;->n:Z

    invoke-virtual {p2}, Lcom/bytedance/apm/config/c;->isFullFpsTracer()Z

    move-result v3

    invoke-static {}, Lcom/bytedance/apm/block/trace/g;->getMonitor()Lcom/bytedance/apm/block/trace/g;

    move-result-object v4

    invoke-virtual {v4}, Lcom/bytedance/apm/block/trace/g;->init()V

    if-eqz v3, :cond_4

    new-instance v3, Lcom/bytedance/apm/block/trace/c;

    invoke-direct {v3}, Lcom/bytedance/apm/block/trace/c;-><init>()V

    invoke-static {v3}, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->setFrameTracer(Lcom/bytedance/apm/block/trace/c;)V

    new-instance v4, Lcom/bytedance/apm/internal/ApmDelegate$13;

    invoke-direct {v4, p0, v3}, Lcom/bytedance/apm/internal/ApmDelegate$13;-><init>(Lcom/bytedance/apm/internal/ApmDelegate;Lcom/bytedance/apm/block/trace/c;)V

    invoke-static {v4}, Lcom/bytedance/perf/monitor/d;->setBlockListener(Lcom/bytedance/perf/monitor/e;)V

    invoke-static {}, Lcom/bytedance/apm/block/trace/g;->getMonitor()Lcom/bytedance/apm/block/trace/g;

    move-result-object v4

    invoke-virtual {v4, v3}, Lcom/bytedance/apm/block/trace/g;->addObserver(Lcom/bytedance/apm/block/a;)V

    :cond_4
    invoke-direct {p0}, Lcom/bytedance/apm/internal/ApmDelegate;->initEvilMethodTraceInject()V

    invoke-static {}, Lcom/bytedance/apm/launch/evil/b;->registerEvilMethodConfig()V

    invoke-static {}, Lcom/bytedance/apm/launch/b;->getInstance()Lcom/bytedance/apm/launch/b;

    move-result-object v3

    invoke-virtual {p2}, Lcom/bytedance/apm/config/c;->getLaunchConfig()Lcom/bytedance/apm/launch/f;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/bytedance/apm/launch/b;->setConfig(Lcom/bytedance/apm/launch/f;)V

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v3

    sub-long/2addr v3, v0

    invoke-static {v3, v4}, Lcom/bytedance/apm/c;->setInitCostTime(J)V

    invoke-virtual {p2}, Lcom/bytedance/apm/config/c;->isDeviceInfoOnPerfDataEnabled()Z

    move-result v0

    invoke-static {v0}, Lcom/bytedance/apm/c;->setDeviceInfoOnPerfDataEnabled(Z)V

    invoke-virtual {p2}, Lcom/bytedance/apm/config/c;->supportMultiFrameRate()Z

    move-result v0

    invoke-static {v0}, Lcom/bytedance/apm/c;->setSupportMultiFrameRate(Z)V

    :cond_5
    invoke-static {}, Lcom/bytedance/apm/block/g;->getInstance()Lcom/bytedance/apm/block/g;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/block/g;->init()V

    invoke-virtual {p2}, Lcom/bytedance/apm/config/c;->a()Z

    move-result p2

    sput-boolean p2, Lcom/bytedance/apm6/cpu/collect/b;->l:Z

    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result p2

    if-eqz p2, :cond_7

    iget-boolean p2, p0, Lcom/bytedance/apm/internal/ApmDelegate;->l:Z

    const/4 v0, 0x0

    if-eqz p2, :cond_6

    invoke-static {}, Lcom/bytedance/apm/doctor/c;->getInstance()Lcom/bytedance/apm/doctor/c;

    move-result-object p2

    const-string v1, "APM_INIT"

    invoke-virtual {p2, v1, v0}, Lcom/bytedance/apm/doctor/c;->onEvent(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_6
    invoke-static {}, Lcom/bytedance/apm/doctor/c;->getInstance()Lcom/bytedance/apm/doctor/c;

    move-result-object p2

    const-string v1, "APM_INIT_OTHER_PROCESS"

    invoke-virtual {p2, v1, v0}, Lcom/bytedance/apm/doctor/c;->onEvent(Ljava/lang/String;Ljava/lang/String;)V

    :cond_7
    :goto_0
    invoke-static {p1}, Lcom/bytedance/apm6/a;->init(Landroid/content/Context;)V

    invoke-static {}, Lcom/bytedance/apm/logging/a;->getInnerLogger()Lcom/bytedance/apm/logging/c;

    move-result-object p1

    if-eqz p1, :cond_8

    invoke-static {}, Lcom/bytedance/apm/logging/a;->getInnerLogger()Lcom/bytedance/apm/logging/c;

    move-result-object p1

    const-string p2, "apm_debug"

    const-string v0, "apm_init"

    invoke-interface {p1, p2, v0}, Lcom/bytedance/apm/logging/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_8
    invoke-static {v2}, Lcom/bytedance/apm/c;->setIsInitFinish(Z)V

    :cond_9
    return-void
.end method

.method public isConfigReady()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/internal/ApmDelegate;->i:Z

    return v0
.end method

.method public isInited()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/internal/ApmDelegate;->j:Z

    return v0
.end method

.method public isStarted()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/internal/ApmDelegate;->k:Z

    return v0
.end method

.method public newStartConfigBuilder()Lcom/bytedance/apm/config/e$a;
    .locals 2

    iget-boolean v0, p0, Lcom/bytedance/apm/internal/ApmDelegate;->k:Z

    if-nez v0, :cond_0

    const-string v0, "apm sdk only can get startconfigBuilder after start finished"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "ERROR"

    invoke-static {v1, v0}, Lcom/bytedance/apm/logging/e;->e(Ljava/lang/String;[Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/apm/config/e;->builder()Lcom/bytedance/apm/config/e$a;

    move-result-object v0

    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/internal/ApmDelegate;->e:Lcom/bytedance/apm/config/e;

    invoke-static {v0}, Lcom/bytedance/apm/config/e;->builder(Lcom/bytedance/apm/config/e;)Lcom/bytedance/apm/config/e$a;

    move-result-object v0

    return-object v0
.end method

.method public notifyPluginsParams(Lcom/bytedance/services/apm/api/l;)V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm/internal/ApmDelegate;->p:Ljava/util/Set;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/services/apm/api/j;

    :try_start_0
    invoke-interface {v1, p1}, Lcom/bytedance/services/apm/api/j;->notifyParams(Lcom/bytedance/services/apm/api/l;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    nop

    goto :goto_0

    :cond_1
    return-void
.end method

.method public onReady()V
    .locals 6

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/apm/internal/ApmDelegate;->i:Z

    iget-object v1, p0, Lcom/bytedance/apm/internal/ApmDelegate;->f:Lcom/bytedance/apm/listener/b;

    if-eqz v1, :cond_0

    invoke-interface {v1}, Lcom/bytedance/apm/listener/b;->onReady()V

    :cond_0
    iget-object v1, p0, Lcom/bytedance/apm/internal/ApmDelegate;->h:Lcom/bytedance/apm/config/SlardarConfigManagerImpl;

    invoke-virtual {v1}, Lcom/bytedance/apm/config/SlardarConfigManagerImpl;->getConfig()Lorg/json/JSONObject;

    move-result-object v1

    iget-boolean v2, p0, Lcom/bytedance/apm/internal/ApmDelegate;->l:Z

    const/4 v3, 0x0

    const-string v4, "performance_modules"

    if-eqz v2, :cond_2

    new-instance v2, Lcom/bytedance/apm/perf/j;

    invoke-direct {v2}, Lcom/bytedance/apm/perf/j;-><init>()V

    invoke-virtual {v2}, Lcom/bytedance/apm/perf/j;->init()V

    const-string v2, "traffic"

    const-string v5, "enable_collect"

    invoke-static {v1, v4, v2, v5}, Lcom/bytedance/apm/util/l;->optInt(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    if-ne v2, v0, :cond_1

    const/4 v2, 0x1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    if-eqz v2, :cond_2

    invoke-static {}, Lcom/bytedance/apm/perf/traffic/g;->getInstance()Lcom/bytedance/apm/perf/traffic/g;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bytedance/apm/perf/traffic/g;->init()V

    :cond_2
    iget-object v2, p0, Lcom/bytedance/apm/internal/ApmDelegate;->e:Lcom/bytedance/apm/config/e;

    invoke-virtual {v2}, Lcom/bytedance/apm/config/e;->isWithBatteryDetect()Z

    move-result v2

    if-eqz v2, :cond_4

    const-string v2, "battery"

    const-string v5, "enable_upload"

    invoke-static {v1, v4, v2, v5}, Lcom/bytedance/apm/util/l;->optInt(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    if-ne v1, v0, :cond_3

    goto :goto_1

    :cond_3
    const/4 v0, 0x0

    :goto_1
    if-eqz v0, :cond_4

    invoke-static {}, Lcom/bytedance/apm/battery/d;->init()V

    :cond_4
    iget-object v0, p0, Lcom/bytedance/apm/internal/ApmDelegate;->e:Lcom/bytedance/apm/config/e;

    invoke-virtual {v0}, Lcom/bytedance/apm/config/e;->isEnableBlockOnlySampled()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-static {}, Lcom/bytedance/apm/perf/e;->getInstance()Lcom/bytedance/apm/perf/e;

    move-result-object v0

    const-string v1, "block_monitor"

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/perf/e;->getPerfSecondStageSwitch(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-direct {p0}, Lcom/bytedance/apm/internal/ApmDelegate;->e()V

    :cond_5
    return-void
.end method

.method public onRefresh(Lorg/json/JSONObject;Z)V
    .locals 1

    const-string p2, "general"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    const/4 p2, 0x1

    if-eqz p1, :cond_0

    const-string v0, "enable_active_upload_alog"

    invoke-virtual {p1, v0, p2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lcom/bytedance/apm/internal/ApmDelegate;->q:Z

    goto :goto_0

    :cond_0
    iput-boolean p2, p0, Lcom/bytedance/apm/internal/ApmDelegate;->q:Z

    :goto_0
    return-void
.end method

.method public pause()V
    .locals 2

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v0

    new-instance v1, Lcom/bytedance/apm/internal/ApmDelegate$11;

    invoke-direct {v1, p0}, Lcom/bytedance/apm/internal/ApmDelegate$11;-><init>(Lcom/bytedance/apm/internal/ApmDelegate;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/thread/b;->post(Ljava/lang/Runnable;)V

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/thread/b;->stopTimer()V

    return-void
.end method

.method public restart(Lcom/bytedance/apm/config/e;)V
    .locals 2

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v0

    new-instance v1, Lcom/bytedance/apm/internal/ApmDelegate$15;

    invoke-direct {v1, p0, p1}, Lcom/bytedance/apm/internal/ApmDelegate$15;-><init>(Lcom/bytedance/apm/internal/ApmDelegate;Lcom/bytedance/apm/config/e;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/thread/b;->post(Ljava/lang/Runnable;)V

    return-void
.end method

.method public resume()V
    .locals 2

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/thread/b;->resumeTimer()V

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v0

    new-instance v1, Lcom/bytedance/apm/internal/ApmDelegate$12;

    invoke-direct {v1, p0}, Lcom/bytedance/apm/internal/ApmDelegate$12;-><init>(Lcom/bytedance/apm/internal/ApmDelegate;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/thread/b;->post(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setConfigUrlCompat(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iget-boolean v0, p0, Lcom/bytedance/apm/internal/ApmDelegate;->k:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {p1}, Lcom/bytedance/apm/util/m;->isEmpty(Ljava/util/List;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    iput-object p1, p0, Lcom/bytedance/apm/internal/ApmDelegate;->r:Ljava/util/List;

    return-void
.end method

.method public setDefaultLogReportUrlsCompat(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iget-boolean v0, p0, Lcom/bytedance/apm/internal/ApmDelegate;->k:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {p1}, Lcom/bytedance/apm/util/m;->isEmpty(Ljava/util/List;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    iput-object p1, p0, Lcom/bytedance/apm/internal/ApmDelegate;->s:Ljava/util/List;

    return-void
.end method

.method public setExceptionLogReportUrlsCompat(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iget-boolean v0, p0, Lcom/bytedance/apm/internal/ApmDelegate;->k:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {p1}, Lcom/bytedance/apm/util/m;->isEmpty(Ljava/util/List;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    iput-object p1, p0, Lcom/bytedance/apm/internal/ApmDelegate;->t:Ljava/util/List;

    return-void
.end method

.method public setReportConfig(Lcom/bytedance/apm/config/d;)V
    .locals 0

    return-void
.end method

.method public setTraceConfig(Lcom/bytedance/apm/trace/e;)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    if-eqz p1, :cond_0

    iput-object p1, p0, Lcom/bytedance/apm/internal/ApmDelegate;->d:Lcom/bytedance/apm/trace/e;

    :cond_0
    return-void
.end method

.method public setTraceListener(Lcom/bytedance/apm/trace/a;)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    iput-object p1, p0, Lcom/bytedance/apm/internal/ApmDelegate;->c:Lcom/bytedance/apm/trace/a;

    return-void
.end method

.method public start(Lcom/bytedance/apm/config/e;)V
    .locals 3

    invoke-static {}, Lcom/bytedance/apm/logging/a;->getInnerLogger()Lcom/bytedance/apm/logging/c;

    move-result-object v0

    if-eqz v0, :cond_0

    :try_start_0
    invoke-static {}, Lcom/bytedance/apm/logging/a;->getInnerLogger()Lcom/bytedance/apm/logging/c;

    move-result-object v0

    const-string v1, "apm_debug"

    const-string v2, "start"

    invoke-interface {v0, v1, v2}, Lcom/bytedance/apm/logging/c;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    nop

    :cond_0
    :goto_0
    iget-boolean v0, p0, Lcom/bytedance/apm/internal/ApmDelegate;->j:Z

    if-eqz v0, :cond_3

    if-eqz p1, :cond_2

    iget-boolean v0, p0, Lcom/bytedance/apm/internal/ApmDelegate;->k:Z

    if-eqz v0, :cond_1

    return-void

    :cond_1
    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/thread/b;->resumeTimer()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/apm/internal/ApmDelegate;->k:Z

    iput-object p1, p0, Lcom/bytedance/apm/internal/ApmDelegate;->e:Lcom/bytedance/apm/config/e;

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object p1

    new-instance v0, Lcom/bytedance/apm/internal/ApmDelegate$14;

    invoke-direct {v0, p0}, Lcom/bytedance/apm/internal/ApmDelegate$14;-><init>(Lcom/bytedance/apm/internal/ApmDelegate;)V

    invoke-virtual {p1, v0}, Lcom/bytedance/apm/thread/b;->post(Ljava/lang/Runnable;)V

    return-void

    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "startConfig must not be allowed"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "You must call Apm.getInstance().init() on Application.onCreate from version 5.x.x, pls call init() before start(). If you have any questions, pls lark wangkai.android"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public startAllPlugins()V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm/internal/ApmDelegate;->p:Ljava/util/Set;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/services/apm/api/j;

    :try_start_0
    invoke-interface {v1}, Lcom/bytedance/services/apm/api/j;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    nop

    goto :goto_0

    :cond_1
    return-void
.end method

.method public stop()V
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/thread/b;->stopTimer()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/apm/internal/ApmDelegate;->k:Z

    return-void
.end method

.method public stopAllPlugins()V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm/internal/ApmDelegate;->p:Ljava/util/Set;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v0

    new-instance v1, Lcom/bytedance/apm/internal/ApmDelegate$3;

    invoke-direct {v1, p0}, Lcom/bytedance/apm/internal/ApmDelegate$3;-><init>(Lcom/bytedance/apm/internal/ApmDelegate;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/thread/b;->post(Ljava/lang/Runnable;)V

    return-void
.end method
