.class public Lcom/bytedance/apm/config/e;
.super Ljava/lang/Object;
.source "ApmStartConfig.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/apm/config/e$a;
    }
.end annotation


# instance fields
.field private final A:Lcom/bytedance/services/apm/api/e;

.field private final B:Ljava/lang/String;

.field private final C:Lcom/bytedance/apm/listener/f;

.field private final D:Lcom/bytedance/apm/listener/d;

.field private a:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private b:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private c:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private d:Lcom/bytedance/apm/listener/c;

.field private final e:Z

.field private final f:Z

.field private final g:Z

.field private final h:Z

.field private final i:Z

.field private final j:Z

.field private final k:J

.field private final l:Z

.field private final m:Z

.field private final n:Z

.field private final o:Z

.field private final p:Z

.field private final q:Lorg/json/JSONObject;

.field private final r:Lcom/bytedance/apm/core/c;

.field private final s:Lcom/bytedance/apm/core/d;

.field private final t:Lcom/bytedance/services/apm/api/IHttpService;

.field private final u:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/bytedance/services/apm/api/j;",
            ">;"
        }
    .end annotation
.end field

.field private final v:J

.field private final w:Lcom/bytedance/apm/listener/b;

.field private final x:Lcom/bytedance/apm/listener/a;

.field private final y:Lcom/bytedance/apm/listener/e;

.field private final z:Ljava/util/concurrent/ExecutorService;


# direct methods
.method private constructor <init>(Lcom/bytedance/apm/config/e$a;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget-object v0, p1, Lcom/bytedance/apm/config/e$a;->p:Lorg/json/JSONObject;

    iput-object v0, p0, Lcom/bytedance/apm/config/e;->q:Lorg/json/JSONObject;

    iget-boolean v0, p1, Lcom/bytedance/apm/config/e$a;->a:Z

    iput-boolean v0, p0, Lcom/bytedance/apm/config/e;->n:Z

    iget-boolean v0, p1, Lcom/bytedance/apm/config/e$a;->b:Z

    iput-boolean v0, p0, Lcom/bytedance/apm/config/e;->o:Z

    iget-object v0, p1, Lcom/bytedance/apm/config/e$a;->q:Lcom/bytedance/apm/core/c;

    iput-object v0, p0, Lcom/bytedance/apm/config/e;->r:Lcom/bytedance/apm/core/c;

    iget-object v0, p1, Lcom/bytedance/apm/config/e$a;->m:Ljava/util/List;

    iput-object v0, p0, Lcom/bytedance/apm/config/e;->a:Ljava/util/List;

    iget-object v0, p1, Lcom/bytedance/apm/config/e$a;->r:Lcom/bytedance/services/apm/api/IHttpService;

    iput-object v0, p0, Lcom/bytedance/apm/config/e;->t:Lcom/bytedance/services/apm/api/IHttpService;

    iget-boolean v0, p1, Lcom/bytedance/apm/config/e$a;->j:Z

    iput-boolean v0, p0, Lcom/bytedance/apm/config/e;->f:Z

    iget-boolean v0, p1, Lcom/bytedance/apm/config/e$a;->i:Z

    iput-boolean v0, p0, Lcom/bytedance/apm/config/e;->e:Z

    iget-boolean v0, p1, Lcom/bytedance/apm/config/e$a;->d:Z

    iput-boolean v0, p0, Lcom/bytedance/apm/config/e;->h:Z

    iget-boolean v0, p1, Lcom/bytedance/apm/config/e$a;->e:Z

    iput-boolean v0, p0, Lcom/bytedance/apm/config/e;->i:Z

    iget-boolean v0, p1, Lcom/bytedance/apm/config/e$a;->f:Z

    iput-boolean v0, p0, Lcom/bytedance/apm/config/e;->j:Z

    iget-wide v0, p1, Lcom/bytedance/apm/config/e$a;->g:J

    iput-wide v0, p0, Lcom/bytedance/apm/config/e;->k:J

    iget-boolean v0, p1, Lcom/bytedance/apm/config/e$a;->l:Z

    iput-boolean v0, p0, Lcom/bytedance/apm/config/e;->m:Z

    iget-object v0, p1, Lcom/bytedance/apm/config/e$a;->s:Ljava/util/Set;

    iput-object v0, p0, Lcom/bytedance/apm/config/e;->u:Ljava/util/Set;

    iget-object v0, p1, Lcom/bytedance/apm/config/e$a;->n:Ljava/util/List;

    iput-object v0, p0, Lcom/bytedance/apm/config/e;->b:Ljava/util/List;

    iget-object v0, p1, Lcom/bytedance/apm/config/e$a;->o:Ljava/util/List;

    iput-object v0, p0, Lcom/bytedance/apm/config/e;->c:Ljava/util/List;

    iget-wide v0, p1, Lcom/bytedance/apm/config/e$a;->t:J

    iput-wide v0, p0, Lcom/bytedance/apm/config/e;->v:J

    iget-boolean v0, p1, Lcom/bytedance/apm/config/e$a;->h:Z

    iput-boolean v0, p0, Lcom/bytedance/apm/config/e;->l:Z

    iget-boolean v0, p1, Lcom/bytedance/apm/config/e$a;->k:Z

    iput-boolean v0, p0, Lcom/bytedance/apm/config/e;->g:Z

    iget-object v0, p1, Lcom/bytedance/apm/config/e$a;->v:Lcom/bytedance/apm/listener/a;

    iput-object v0, p0, Lcom/bytedance/apm/config/e;->x:Lcom/bytedance/apm/listener/a;

    iget-object v0, p1, Lcom/bytedance/apm/config/e$a;->u:Lcom/bytedance/apm/listener/b;

    iput-object v0, p0, Lcom/bytedance/apm/config/e;->w:Lcom/bytedance/apm/listener/b;

    iget-object v0, p1, Lcom/bytedance/apm/config/e$a;->w:Lcom/bytedance/apm/listener/e;

    iput-object v0, p0, Lcom/bytedance/apm/config/e;->y:Lcom/bytedance/apm/listener/e;

    iget-object v0, p1, Lcom/bytedance/apm/config/e$a;->z:Ljava/util/concurrent/ExecutorService;

    iput-object v0, p0, Lcom/bytedance/apm/config/e;->z:Ljava/util/concurrent/ExecutorService;

    iget-object v0, p1, Lcom/bytedance/apm/config/e$a;->A:Lcom/bytedance/apm/listener/c;

    iput-object v0, p0, Lcom/bytedance/apm/config/e;->d:Lcom/bytedance/apm/listener/c;

    iget-object v0, p1, Lcom/bytedance/apm/config/e$a;->B:Lcom/bytedance/services/apm/api/e;

    iput-object v0, p0, Lcom/bytedance/apm/config/e;->A:Lcom/bytedance/services/apm/api/e;

    iget-boolean v0, p1, Lcom/bytedance/apm/config/e$a;->c:Z

    iput-boolean v0, p0, Lcom/bytedance/apm/config/e;->p:Z

    iget-object v0, p1, Lcom/bytedance/apm/config/e$a;->E:Ljava/lang/String;

    iput-object v0, p0, Lcom/bytedance/apm/config/e;->B:Ljava/lang/String;

    iget-object v0, p1, Lcom/bytedance/apm/config/e$a;->x:Lcom/bytedance/apm/listener/f;

    iput-object v0, p0, Lcom/bytedance/apm/config/e;->C:Lcom/bytedance/apm/listener/f;

    iget-object v0, p1, Lcom/bytedance/apm/config/e$a;->F:Lcom/bytedance/apm/listener/d;

    iput-object v0, p0, Lcom/bytedance/apm/config/e;->D:Lcom/bytedance/apm/listener/d;

    iget-object v0, p1, Lcom/bytedance/apm/config/e$a;->y:Lcom/bytedance/apm/core/d;

    iput-object v0, p0, Lcom/bytedance/apm/config/e;->s:Lcom/bytedance/apm/core/d;

    iget-object v0, p1, Lcom/bytedance/apm/config/e$a;->C:Lcom/bytedance/apm/logging/c;

    invoke-static {v0}, Lcom/bytedance/apm/logging/a;->setApmLogger(Lcom/bytedance/apm/logging/c;)V

    iget-object p1, p1, Lcom/bytedance/apm/config/e$a;->D:Lcom/bytedance/apm6/foundation/b;

    invoke-static {p1}, Lcom/bytedance/apm/logging/a;->setUnSampleListener(Lcom/bytedance/apm6/foundation/b;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/bytedance/apm/config/e$a;Lcom/bytedance/apm/config/e$1;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/bytedance/apm/config/e;-><init>(Lcom/bytedance/apm/config/e$a;)V

    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm/config/e;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/config/e;->a:Ljava/util/List;

    return-object p0
.end method

.method static synthetic b(Lcom/bytedance/apm/config/e;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/config/e;->b:Ljava/util/List;

    return-object p0
.end method

.method public static builder()Lcom/bytedance/apm/config/e$a;
    .locals 1

    new-instance v0, Lcom/bytedance/apm/config/e$a;

    invoke-direct {v0}, Lcom/bytedance/apm/config/e$a;-><init>()V

    return-object v0
.end method

.method public static builder(Lcom/bytedance/apm/config/e;)Lcom/bytedance/apm/config/e$a;
    .locals 1

    new-instance v0, Lcom/bytedance/apm/config/e$a;

    invoke-direct {v0, p0}, Lcom/bytedance/apm/config/e$a;-><init>(Lcom/bytedance/apm/config/e;)V

    return-object v0
.end method

.method static synthetic c(Lcom/bytedance/apm/config/e;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/config/e;->c:Ljava/util/List;

    return-object p0
.end method

.method static synthetic d(Lcom/bytedance/apm/config/e;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/bytedance/apm/config/e;->h:Z

    return p0
.end method

.method static synthetic e(Lcom/bytedance/apm/config/e;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/bytedance/apm/config/e;->i:Z

    return p0
.end method

.method static synthetic f(Lcom/bytedance/apm/config/e;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/bytedance/apm/config/e;->j:Z

    return p0
.end method

.method static synthetic g(Lcom/bytedance/apm/config/e;)J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/config/e;->k:J

    return-wide v0
.end method

.method static synthetic h(Lcom/bytedance/apm/config/e;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/bytedance/apm/config/e;->l:Z

    return p0
.end method

.method static synthetic i(Lcom/bytedance/apm/config/e;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/bytedance/apm/config/e;->g:Z

    return p0
.end method

.method static synthetic j(Lcom/bytedance/apm/config/e;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/bytedance/apm/config/e;->m:Z

    return p0
.end method

.method static synthetic k(Lcom/bytedance/apm/config/e;)Lorg/json/JSONObject;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/config/e;->q:Lorg/json/JSONObject;

    return-object p0
.end method

.method static synthetic l(Lcom/bytedance/apm/config/e;)Lcom/bytedance/apm/core/c;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/config/e;->r:Lcom/bytedance/apm/core/c;

    return-object p0
.end method

.method static synthetic m(Lcom/bytedance/apm/config/e;)Ljava/util/Set;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/config/e;->u:Ljava/util/Set;

    return-object p0
.end method

.method static synthetic n(Lcom/bytedance/apm/config/e;)Lcom/bytedance/services/apm/api/IHttpService;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/config/e;->t:Lcom/bytedance/services/apm/api/IHttpService;

    return-object p0
.end method

.method static synthetic o(Lcom/bytedance/apm/config/e;)Lcom/bytedance/apm/listener/c;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/config/e;->d:Lcom/bytedance/apm/listener/c;

    return-object p0
.end method

.method static synthetic p(Lcom/bytedance/apm/config/e;)Lcom/bytedance/services/apm/api/e;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/config/e;->A:Lcom/bytedance/services/apm/api/e;

    return-object p0
.end method

.method static synthetic q(Lcom/bytedance/apm/config/e;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/bytedance/apm/config/e;->p:Z

    return p0
.end method

.method static synthetic r(Lcom/bytedance/apm/config/e;)Lcom/bytedance/apm/listener/d;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/config/e;->D:Lcom/bytedance/apm/listener/d;

    return-object p0
.end method

.method static synthetic s(Lcom/bytedance/apm/config/e;)Lcom/bytedance/apm/core/d;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/config/e;->s:Lcom/bytedance/apm/core/d;

    return-object p0
.end method


# virtual methods
.method public getAlogFilesDir()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/config/e;->B:Ljava/lang/String;

    return-object v0
.end method

.method public getApmLogListener()Lcom/bytedance/apm/listener/a;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/config/e;->x:Lcom/bytedance/apm/listener/a;

    return-object v0
.end method

.method public getApmStartListener()Lcom/bytedance/apm/listener/b;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/config/e;->w:Lcom/bytedance/apm/listener/b;

    return-object v0
.end method

.method public getBlockThresholdMs()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/config/e;->k:J

    return-wide v0
.end method

.method public getDefaultLogReportUrls()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/apm/config/e;->b:Ljava/util/List;

    return-object v0
.end method

.method public getDelayRequestSeconds()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/config/e;->v:J

    return-wide v0
.end method

.method public getDeviceId()J
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm/config/e;->q:Lorg/json/JSONObject;

    const-string v1, "device_id"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v0

    return-wide v0
.end method

.method public getDynamicParams()Lcom/bytedance/apm/core/c;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/config/e;->r:Lcom/bytedance/apm/core/c;

    return-object v0
.end method

.method public getEncryptor()Lcom/bytedance/services/apm/api/e;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/config/e;->A:Lcom/bytedance/services/apm/api/e;

    return-object v0
.end method

.method public getExceptionLogReportUrls()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/apm/config/e;->c:Ljava/util/List;

    return-object v0
.end method

.method public getExecutor()Ljava/util/concurrent/ExecutorService;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/config/e;->z:Ljava/util/concurrent/ExecutorService;

    return-object v0
.end method

.method public getHeader()Lorg/json/JSONObject;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/config/e;->q:Lorg/json/JSONObject;

    return-object v0
.end method

.method public getHttpService()Lcom/bytedance/services/apm/api/IHttpService;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/config/e;->t:Lcom/bytedance/services/apm/api/IHttpService;

    return-object v0
.end method

.method public getMemoryReachTopListener()Lcom/bytedance/apm/listener/c;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/config/e;->d:Lcom/bytedance/apm/listener/c;

    return-object v0
.end method

.method public getNetMonitorWithDisconnected()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/config/e;->p:Z

    return v0
.end method

.method public getNtpTimeService()Lcom/bytedance/apm/listener/d;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/config/e;->D:Lcom/bytedance/apm/listener/d;

    return-object v0
.end method

.method public getQueryParams()Lcom/bytedance/apm/core/d;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/config/e;->s:Lcom/bytedance/apm/core/d;

    return-object v0
.end method

.method public getSlardarConfigUrls()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/apm/config/e;->a:Ljava/util/List;

    return-object v0
.end method

.method public getStorageCheckListener()Lcom/bytedance/apm/listener/e;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/config/e;->y:Lcom/bytedance/apm/listener/e;

    return-object v0
.end method

.method public getTrafficCallback()Lcom/bytedance/apm/listener/f;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/config/e;->C:Lcom/bytedance/apm/listener/f;

    return-object v0
.end method

.method public getWidgets()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lcom/bytedance/services/apm/api/j;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/apm/config/e;->u:Ljava/util/Set;

    return-object v0
.end method

.method public isEnableBlockOnlySampled()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/config/e;->i:Z

    return v0
.end method

.method public isEnableMultiProcessRequestSetting()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/config/e;->o:Z

    return v0
.end method

.method public isEnableTrafficDetect()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/config/e;->f:Z

    return v0
.end method

.method public isForceUpdateSlardarSetting()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/config/e;->n:Z

    return v0
.end method

.method public isWithBatteryDetect()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/config/e;->m:Z

    return v0
.end method

.method public isWithBlockDetect()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/config/e;->h:Z

    return v0
.end method

.method public isWithExceptionTrafficDetect()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/config/e;->e:Z

    return v0
.end method

.method public isWithSeriousBlockDetect()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/config/e;->j:Z

    return v0
.end method

.method public isWithTemperatureDetect()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/config/e;->l:Z

    return v0
.end method

.method public isWithWebViewDetect()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/config/e;->g:Z

    return v0
.end method

.method public setDefaultLogReportUrlsCompat(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/bytedance/apm/config/e;->b:Ljava/util/List;

    return-void
.end method

.method public setExceptionLogReportUrlsCompat(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/bytedance/apm/config/e;->c:Ljava/util/List;

    return-void
.end method

.method public setSlardarConfigUrlsCompat(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/bytedance/apm/config/e;->a:Ljava/util/List;

    return-void
.end method
