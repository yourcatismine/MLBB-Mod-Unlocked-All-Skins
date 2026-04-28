.class public Lcom/alibaba/sdk/android/httpdns/d/g;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/alibaba/sdk/android/httpdns/HttpDnsService;
.implements Lcom/alibaba/sdk/android/httpdns/SyncService;
.implements Lcom/alibaba/sdk/android/httpdns/h/a$a;
.implements Lcom/alibaba/sdk/android/httpdns/net/a$b;


# instance fields
.field private a:Lcom/alibaba/sdk/android/httpdns/d/c;

.field protected a:Lcom/alibaba/sdk/android/httpdns/d/d;

.field private a:Lcom/alibaba/sdk/android/httpdns/d/j;

.field private a:Lcom/alibaba/sdk/android/httpdns/e/b;

.field protected a:Lcom/alibaba/sdk/android/httpdns/e/g;

.field private a:Lcom/alibaba/sdk/android/httpdns/e/j;

.field protected a:Lcom/alibaba/sdk/android/httpdns/e/k;

.field protected a:Lcom/alibaba/sdk/android/httpdns/e/o;

.field protected a:Lcom/alibaba/sdk/android/httpdns/h/a;

.field protected a:Lcom/alibaba/sdk/android/httpdns/probe/b;

.field private e:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 20

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v2, p2

    const-string v3, "httpdns service is inited "

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    const/4 v4, 0x1

    iput-boolean v4, v1, Lcom/alibaba/sdk/android/httpdns/d/g;->e:Z

    new-instance v4, Lcom/alibaba/sdk/android/httpdns/d/c;

    invoke-direct {v4}, Lcom/alibaba/sdk/android/httpdns/d/c;-><init>()V

    iput-object v4, v1, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/d/c;

    :try_start_0
    new-instance v4, Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-direct {v4, v0, v2}, Lcom/alibaba/sdk/android/httpdns/d/d;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v4, v1, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    new-instance v4, Lcom/alibaba/sdk/android/httpdns/e/b;

    invoke-direct {v4}, Lcom/alibaba/sdk/android/httpdns/e/b;-><init>()V

    iput-object v4, v1, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/e/b;

    new-instance v4, Lcom/alibaba/sdk/android/httpdns/d/j;

    move-object/from16 v5, p3

    invoke-direct {v4, v5}, Lcom/alibaba/sdk/android/httpdns/d/j;-><init>(Ljava/lang/String;)V

    iput-object v4, v1, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/d/j;

    new-instance v4, Lcom/alibaba/sdk/android/httpdns/probe/b;

    iget-object v5, v1, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-direct {v4, v5}, Lcom/alibaba/sdk/android/httpdns/probe/b;-><init>(Lcom/alibaba/sdk/android/httpdns/d/d;)V

    iput-object v4, v1, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/probe/b;

    new-instance v5, Lcom/alibaba/sdk/android/httpdns/e/j;

    iget-object v6, v1, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    new-instance v7, Lcom/alibaba/sdk/android/httpdns/a/b;

    iget-object v8, v1, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {v8}, Lcom/alibaba/sdk/android/httpdns/d/d;->getContext()Landroid/content/Context;

    move-result-object v8

    iget-object v9, v1, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {v9}, Lcom/alibaba/sdk/android/httpdns/d/d;->getAccountId()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v7, v8, v9}, Lcom/alibaba/sdk/android/httpdns/a/b;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    new-instance v8, Lcom/alibaba/sdk/android/httpdns/e/d;

    invoke-direct {v8}, Lcom/alibaba/sdk/android/httpdns/e/d;-><init>()V

    invoke-direct {v5, v6, v4, v7, v8}, Lcom/alibaba/sdk/android/httpdns/e/j;-><init>(Lcom/alibaba/sdk/android/httpdns/d/d;Lcom/alibaba/sdk/android/httpdns/probe/b;Lcom/alibaba/sdk/android/httpdns/a/b;Lcom/alibaba/sdk/android/httpdns/e/d;)V

    iput-object v5, v1, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/e/j;

    new-instance v4, Lcom/alibaba/sdk/android/httpdns/h/a;

    iget-object v5, v1, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-direct {v4, v5, v1}, Lcom/alibaba/sdk/android/httpdns/h/a;-><init>(Lcom/alibaba/sdk/android/httpdns/d/d;Lcom/alibaba/sdk/android/httpdns/h/a$a;)V

    iput-object v4, v1, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/h/a;

    new-instance v9, Lcom/alibaba/sdk/android/httpdns/e/g;

    iget-object v5, v1, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    iget-object v6, v1, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/d/j;

    invoke-direct {v9, v5, v4, v6}, Lcom/alibaba/sdk/android/httpdns/e/g;-><init>(Lcom/alibaba/sdk/android/httpdns/d/d;Lcom/alibaba/sdk/android/httpdns/h/a;Lcom/alibaba/sdk/android/httpdns/d/j;)V

    iput-object v9, v1, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/e/g;

    new-instance v4, Lcom/alibaba/sdk/android/httpdns/e/k;

    iget-object v7, v1, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    iget-object v8, v1, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/probe/b;

    iget-object v10, v1, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/e/j;

    iget-object v11, v1, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/e/b;

    iget-object v12, v1, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/d/c;

    move-object v6, v4

    invoke-direct/range {v6 .. v12}, Lcom/alibaba/sdk/android/httpdns/e/k;-><init>(Lcom/alibaba/sdk/android/httpdns/d/d;Lcom/alibaba/sdk/android/httpdns/probe/b;Lcom/alibaba/sdk/android/httpdns/e/g;Lcom/alibaba/sdk/android/httpdns/e/j;Lcom/alibaba/sdk/android/httpdns/e/b;Lcom/alibaba/sdk/android/httpdns/d/c;)V

    iput-object v4, v1, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/e/k;

    new-instance v4, Lcom/alibaba/sdk/android/httpdns/e/o;

    iget-object v14, v1, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    iget-object v15, v1, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/e/j;

    iget-object v5, v1, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/e/g;

    iget-object v6, v1, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/probe/b;

    iget-object v7, v1, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/e/b;

    iget-object v8, v1, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/d/c;

    move-object v13, v4

    move-object/from16 v16, v5

    move-object/from16 v17, v6

    move-object/from16 v18, v7

    move-object/from16 v19, v8

    invoke-direct/range {v13 .. v19}, Lcom/alibaba/sdk/android/httpdns/e/o;-><init>(Lcom/alibaba/sdk/android/httpdns/d/d;Lcom/alibaba/sdk/android/httpdns/e/j;Lcom/alibaba/sdk/android/httpdns/e/g;Lcom/alibaba/sdk/android/httpdns/probe/b;Lcom/alibaba/sdk/android/httpdns/e/b;Lcom/alibaba/sdk/android/httpdns/d/c;)V

    iput-object v4, v1, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/e/o;

    iget-object v4, v1, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-static {}, Lcom/alibaba/sdk/android/httpdns/net/HttpDnsNetworkDetector;->getInstance()Lcom/alibaba/sdk/android/httpdns/net/HttpDnsNetworkDetector;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/alibaba/sdk/android/httpdns/d/d;->a(Lcom/alibaba/sdk/android/httpdns/HttpDnsSettings$NetworkDetector;)V

    invoke-virtual/range {p0 .. p0}, Lcom/alibaba/sdk/android/httpdns/d/g;->b()V

    invoke-direct {v1, v2}, Lcom/alibaba/sdk/android/httpdns/d/g;->c(Ljava/lang/String;)V

    iget-object v4, v1, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {v1, v0, v4}, Lcom/alibaba/sdk/android/httpdns/d/g;->c(Landroid/content/Context;Lcom/alibaba/sdk/android/httpdns/d/d;)V

    iget-object v4, v1, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {v4}, Lcom/alibaba/sdk/android/httpdns/d/d;->isEnabled()Z

    move-result v4

    if-nez v4, :cond_0

    const-string v0, "init fail, crashdefend"

    invoke-static {v0}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->w(Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-static {}, Lcom/alibaba/sdk/android/httpdns/net/a;->a()Lcom/alibaba/sdk/android/httpdns/net/a;

    move-result-object v4

    invoke-virtual {v4, v0}, Lcom/alibaba/sdk/android/httpdns/net/a;->a(Landroid/content/Context;)V

    invoke-static {}, Lcom/alibaba/sdk/android/httpdns/net/a;->a()Lcom/alibaba/sdk/android/httpdns/net/a;

    move-result-object v4

    invoke-virtual {v4, v1}, Lcom/alibaba/sdk/android/httpdns/net/a;->a(Lcom/alibaba/sdk/android/httpdns/net/a$b;)V

    iget-object v4, v1, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {v4}, Lcom/alibaba/sdk/android/httpdns/d/d;->a()Lcom/alibaba/sdk/android/httpdns/b/c;

    move-result-object v4

    invoke-virtual {v4}, Lcom/alibaba/sdk/android/httpdns/b/c;->a()Z

    move-result v4

    if-nez v4, :cond_1

    iget-object v4, v1, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {v4}, Lcom/alibaba/sdk/android/httpdns/d/d;->b()Z

    move-result v4

    if-nez v4, :cond_2

    :cond_1
    iget-object v4, v1, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/h/a;

    invoke-virtual {v4}, Lcom/alibaba/sdk/android/httpdns/h/a;->h()V

    :cond_2
    invoke-virtual/range {p0 .. p2}, Lcom/alibaba/sdk/android/httpdns/d/g;->a(Landroid/content/Context;Ljava/lang/String;)V

    invoke-static {}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->e()Z

    move-result v0

    if-eqz v0, :cond_3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->d(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_3
    :goto_0
    return-void
.end method

.method private a(Lcom/alibaba/sdk/android/httpdns/HttpDnsSettings$NetworkDetector;Lcom/alibaba/sdk/android/httpdns/RequestIpType;)Lcom/alibaba/sdk/android/httpdns/RequestIpType;
    .locals 1

    sget-object v0, Lcom/alibaba/sdk/android/httpdns/RequestIpType;->auto:Lcom/alibaba/sdk/android/httpdns/RequestIpType;

    if-ne p2, v0, :cond_3

    if-eqz p1, :cond_2

    sget-object p2, Lcom/alibaba/sdk/android/httpdns/d/g$3;->d:[I

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/d/d;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/alibaba/sdk/android/httpdns/HttpDnsSettings$NetworkDetector;->getNetType(Landroid/content/Context;)Lcom/alibaba/sdk/android/httpdns/NetType;

    move-result-object p1

    invoke-virtual {p1}, Lcom/alibaba/sdk/android/httpdns/NetType;->ordinal()I

    move-result p1

    aget p1, p2, p1

    const/4 p2, 0x1

    if-eq p1, p2, :cond_1

    const/4 p2, 0x2

    if-eq p1, p2, :cond_0

    sget-object p1, Lcom/alibaba/sdk/android/httpdns/RequestIpType;->both:Lcom/alibaba/sdk/android/httpdns/RequestIpType;

    return-object p1

    :cond_0
    sget-object p1, Lcom/alibaba/sdk/android/httpdns/RequestIpType;->v4:Lcom/alibaba/sdk/android/httpdns/RequestIpType;

    return-object p1

    :cond_1
    sget-object p1, Lcom/alibaba/sdk/android/httpdns/RequestIpType;->v6:Lcom/alibaba/sdk/android/httpdns/RequestIpType;

    return-object p1

    :cond_2
    sget-object p1, Lcom/alibaba/sdk/android/httpdns/RequestIpType;->both:Lcom/alibaba/sdk/android/httpdns/RequestIpType;

    return-object p1

    :cond_3
    return-object p2
.end method

.method static synthetic a(Lcom/alibaba/sdk/android/httpdns/d/g;)Lcom/alibaba/sdk/android/httpdns/e/j;
    .locals 0

    iget-object p0, p0, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/e/j;

    return-object p0
.end method

.method static synthetic a(Lcom/alibaba/sdk/android/httpdns/d/g;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/alibaba/sdk/android/httpdns/d/g;->e:Z

    return p0
.end method

.method private c(Ljava/lang/String;)V
    .locals 2

    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/InitConfig;->getInitConfig(Ljava/lang/String;)Lcom/alibaba/sdk/android/httpdns/InitConfig;

    move-result-object p1

    if-eqz p1, :cond_2

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {p1}, Lcom/alibaba/sdk/android/httpdns/InitConfig;->getTimeout()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/alibaba/sdk/android/httpdns/d/d;->setTimeout(I)V

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {p1}, Lcom/alibaba/sdk/android/httpdns/InitConfig;->isEnableHttps()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/alibaba/sdk/android/httpdns/d/d;->a(Z)Z

    invoke-virtual {p1}, Lcom/alibaba/sdk/android/httpdns/InitConfig;->isEnableExpiredIp()Z

    move-result v0

    invoke-virtual {p0, v0}, Lcom/alibaba/sdk/android/httpdns/d/g;->setExpiredIPEnabled(Z)V

    invoke-virtual {p1}, Lcom/alibaba/sdk/android/httpdns/InitConfig;->getIpProbeItems()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/alibaba/sdk/android/httpdns/InitConfig;->getIpProbeItems()Ljava/util/List;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/alibaba/sdk/android/httpdns/d/g;->setIPProbeList(Ljava/util/List;)V

    :cond_0
    invoke-virtual {p1}, Lcom/alibaba/sdk/android/httpdns/InitConfig;->getRegion()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/alibaba/sdk/android/httpdns/InitConfig;->NOT_SET:Ljava/lang/String;

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {p1}, Lcom/alibaba/sdk/android/httpdns/InitConfig;->getRegion()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/alibaba/sdk/android/httpdns/d/d;->a(Ljava/lang/String;)Z

    :cond_1
    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/e/j;

    invoke-virtual {p1}, Lcom/alibaba/sdk/android/httpdns/InitConfig;->getHostListWithFixedIp()Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/alibaba/sdk/android/httpdns/e/j;->c(Ljava/util/List;)V

    invoke-virtual {p1}, Lcom/alibaba/sdk/android/httpdns/InitConfig;->isEnableCacheIp()Z

    move-result v0

    invoke-virtual {p0, v0}, Lcom/alibaba/sdk/android/httpdns/d/g;->setCachedIPEnabled(Z)V

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/e/j;

    invoke-virtual {p1}, Lcom/alibaba/sdk/android/httpdns/InitConfig;->getCacheTtlChanger()Lcom/alibaba/sdk/android/httpdns/CacheTtlChanger;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/alibaba/sdk/android/httpdns/e/j;->a(Lcom/alibaba/sdk/android/httpdns/CacheTtlChanger;)V

    :cond_2
    return-void
.end method


# virtual methods
.method protected a(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method protected b()V
    .locals 0

    return-void
.end method

.method protected c(Landroid/content/Context;Lcom/alibaba/sdk/android/httpdns/d/d;)V
    .locals 6

    const-string v1, "httpdns"

    const-string v2, "2.3.0"

    const/4 v3, 0x2

    const/4 v4, 0x7

    new-instance v5, Lcom/alibaba/sdk/android/httpdns/d/g$1;

    invoke-direct {v5, p0, p2}, Lcom/alibaba/sdk/android/httpdns/d/g$1;-><init>(Lcom/alibaba/sdk/android/httpdns/d/g;Lcom/alibaba/sdk/android/httpdns/d/d;)V

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Lcom/alibaba/sdk/android/crashdefend/CrashDefendApi;->registerCrashDefendSdk(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;IILcom/alibaba/sdk/android/crashdefend/CrashDefendCallback;)V

    return-void
.end method

.method public c(Z)V
    .locals 1

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/d/d;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/e/j;

    invoke-virtual {p1}, Lcom/alibaba/sdk/android/httpdns/e/j;->f()V

    :cond_1
    iget-object p1, p0, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/e/g;

    invoke-virtual {p1}, Lcom/alibaba/sdk/android/httpdns/e/g;->e()V

    return-void
.end method

.method public cleanHostCache(Ljava/util/ArrayList;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/e/j;

    invoke-virtual {v0, p1}, Lcom/alibaba/sdk/android/httpdns/e/j;->a(Ljava/util/ArrayList;)V

    goto :goto_1

    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/e/j;

    invoke-virtual {p1}, Lcom/alibaba/sdk/android/httpdns/e/j;->clear()V

    :goto_1
    return-void
.end method

.method public clearSdnsGlobalParams()V
    .locals 1

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/d/d;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/e/g;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/e/g;->clearSdnsGlobalParams()V

    return-void
.end method

.method public enableIPv6(Z)V
    .locals 0

    return-void
.end method

.method public f(Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/d/d;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_1

    const-string v0, ""

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    const-string v0, "set empty secret!?"

    invoke-static {v0}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->e(Ljava/lang/String;)V

    :cond_2
    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/d/j;

    invoke-virtual {v0, p1}, Lcom/alibaba/sdk/android/httpdns/d/j;->f(Ljava/lang/String;)V

    return-void
.end method

.method public g(Ljava/lang/String;)V
    .locals 1

    iget-object p1, p0, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {p1}, Lcom/alibaba/sdk/android/httpdns/d/d;->isEnabled()Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    :cond_0
    :try_start_0
    iget-object p1, p0, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {p1}, Lcom/alibaba/sdk/android/httpdns/d/d;->a()Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    new-instance v0, Lcom/alibaba/sdk/android/httpdns/d/g$2;

    invoke-direct {v0, p0}, Lcom/alibaba/sdk/android/httpdns/d/g$2;-><init>(Lcom/alibaba/sdk/android/httpdns/d/g;)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public getAllByHostAsync(Ljava/lang/String;)Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;
    .locals 3

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/d/d;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    const-string p1, "service is disabled"

    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->i(Ljava/lang/String;)V

    sget-object p1, Lcom/alibaba/sdk/android/httpdns/j/b;->a:Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;

    return-object p1

    :cond_0
    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/j/a;->f(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "host is invalid. "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->i(Ljava/lang/String;)V

    sget-object p1, Lcom/alibaba/sdk/android/httpdns/j/b;->a:Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;

    return-object p1

    :cond_1
    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/j/a;->h(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "host is ip. "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->i(Ljava/lang/String;)V

    sget-object p1, Lcom/alibaba/sdk/android/httpdns/j/b;->a:Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;

    return-object p1

    :cond_2
    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/e/k;

    sget-object v1, Lcom/alibaba/sdk/android/httpdns/RequestIpType;->both:Lcom/alibaba/sdk/android/httpdns/RequestIpType;

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v1, v2, v2}, Lcom/alibaba/sdk/android/httpdns/e/k;->a(Ljava/lang/String;Lcom/alibaba/sdk/android/httpdns/RequestIpType;Ljava/util/Map;Ljava/lang/String;)Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;

    move-result-object p1

    return-object p1
.end method

.method public getByHost(Ljava/lang/String;Lcom/alibaba/sdk/android/httpdns/RequestIpType;)Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;
    .locals 3

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/d/d;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    const-string p1, "service is disabled"

    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->i(Ljava/lang/String;)V

    sget-object p1, Lcom/alibaba/sdk/android/httpdns/j/b;->a:Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;

    return-object p1

    :cond_0
    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/j/a;->f(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "host is invalid. "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->i(Ljava/lang/String;)V

    sget-object p1, Lcom/alibaba/sdk/android/httpdns/j/b;->a:Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;

    return-object p1

    :cond_1
    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/j/a;->h(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "host is ip. "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->i(Ljava/lang/String;)V

    sget-object p1, Lcom/alibaba/sdk/android/httpdns/j/b;->a:Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;

    return-object p1

    :cond_2
    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/d/d;->a()Lcom/alibaba/sdk/android/httpdns/HttpDnsSettings$NetworkDetector;

    move-result-object v0

    invoke-direct {p0, v0, p2}, Lcom/alibaba/sdk/android/httpdns/d/g;->a(Lcom/alibaba/sdk/android/httpdns/HttpDnsSettings$NetworkDetector;Lcom/alibaba/sdk/android/httpdns/RequestIpType;)Lcom/alibaba/sdk/android/httpdns/RequestIpType;

    move-result-object p2

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_4

    invoke-static {}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->e()Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "request in main thread, use async request"

    invoke-static {v0}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->d(Ljava/lang/String;)V

    :cond_3
    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/e/k;

    invoke-virtual {v0, p1, p2, v2, v2}, Lcom/alibaba/sdk/android/httpdns/e/k;->a(Ljava/lang/String;Lcom/alibaba/sdk/android/httpdns/RequestIpType;Ljava/util/Map;Ljava/lang/String;)Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;

    move-result-object p1

    return-object p1

    :cond_4
    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/e/k;

    invoke-virtual {v0, p1, p2, v2, v2}, Lcom/alibaba/sdk/android/httpdns/e/k;->b(Ljava/lang/String;Lcom/alibaba/sdk/android/httpdns/RequestIpType;Ljava/util/Map;Ljava/lang/String;)Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;

    move-result-object p1

    return-object p1
.end method

.method public getIPv6ByHostAsync(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/d/d;->isEnabled()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const-string p1, "service is disabled"

    :goto_0
    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->i(Ljava/lang/String;)V

    return-object v1

    :cond_0
    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/j/a;->f(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "host is invalid. "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    :goto_1
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_1
    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/j/a;->h(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "host is ip. "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    invoke-virtual {p0, p1}, Lcom/alibaba/sdk/android/httpdns/d/g;->getIPv6sByHostAsync(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_4

    array-length v0, p1

    if-nez v0, :cond_3

    goto :goto_2

    :cond_3
    const/4 v0, 0x0

    aget-object p1, p1, v0

    return-object p1

    :cond_4
    :goto_2
    return-object v1
.end method

.method public getIPv6sByHostAsync(Ljava/lang/String;)[Ljava/lang/String;
    .locals 3

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/d/d;->isEnabled()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const-string p1, "service is disabled"

    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->i(Ljava/lang/String;)V

    new-array p1, v1, [Ljava/lang/String;

    return-object p1

    :cond_0
    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/j/a;->f(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "host is invalid. "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->i(Ljava/lang/String;)V

    new-array p1, v1, [Ljava/lang/String;

    return-object p1

    :cond_1
    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/j/a;->h(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "host is ip. "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->i(Ljava/lang/String;)V

    new-array p1, v1, [Ljava/lang/String;

    return-object p1

    :cond_2
    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/e/k;

    sget-object v1, Lcom/alibaba/sdk/android/httpdns/RequestIpType;->v6:Lcom/alibaba/sdk/android/httpdns/RequestIpType;

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v1, v2, v2}, Lcom/alibaba/sdk/android/httpdns/e/k;->a(Ljava/lang/String;Lcom/alibaba/sdk/android/httpdns/RequestIpType;Ljava/util/Map;Ljava/lang/String;)Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;

    move-result-object p1

    invoke-virtual {p1}, Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;->getIpv6s()[Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getIpByHostAsync(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/d/d;->isEnabled()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const-string p1, "service is disabled"

    :goto_0
    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->i(Ljava/lang/String;)V

    return-object v1

    :cond_0
    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/j/a;->f(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "host is invalid. "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    :goto_1
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_1
    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/j/a;->h(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "host is ip. "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    invoke-virtual {p0, p1}, Lcom/alibaba/sdk/android/httpdns/d/g;->getIpsByHostAsync(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_4

    array-length v0, p1

    if-nez v0, :cond_3

    goto :goto_2

    :cond_3
    const/4 v0, 0x0

    aget-object p1, p1, v0

    return-object p1

    :cond_4
    :goto_2
    return-object v1
.end method

.method public getIpsByHostAsync(Ljava/lang/String;Lcom/alibaba/sdk/android/httpdns/RequestIpType;)Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;
    .locals 2

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/d/d;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    const-string p1, "service is disabled"

    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->i(Ljava/lang/String;)V

    sget-object p1, Lcom/alibaba/sdk/android/httpdns/j/b;->a:Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;

    return-object p1

    :cond_0
    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/j/a;->f(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "host is invalid. "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->i(Ljava/lang/String;)V

    sget-object p1, Lcom/alibaba/sdk/android/httpdns/j/b;->a:Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;

    return-object p1

    :cond_1
    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/j/a;->h(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "host is ip. "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->i(Ljava/lang/String;)V

    sget-object p1, Lcom/alibaba/sdk/android/httpdns/j/b;->a:Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;

    return-object p1

    :cond_2
    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/d/d;->a()Lcom/alibaba/sdk/android/httpdns/HttpDnsSettings$NetworkDetector;

    move-result-object v0

    invoke-direct {p0, v0, p2}, Lcom/alibaba/sdk/android/httpdns/d/g;->a(Lcom/alibaba/sdk/android/httpdns/HttpDnsSettings$NetworkDetector;Lcom/alibaba/sdk/android/httpdns/RequestIpType;)Lcom/alibaba/sdk/android/httpdns/RequestIpType;

    move-result-object p2

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/e/k;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, p2, v1, v1}, Lcom/alibaba/sdk/android/httpdns/e/k;->a(Ljava/lang/String;Lcom/alibaba/sdk/android/httpdns/RequestIpType;Ljava/util/Map;Ljava/lang/String;)Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;

    move-result-object p1

    return-object p1
.end method

.method public getIpsByHostAsync(Ljava/lang/String;Lcom/alibaba/sdk/android/httpdns/RequestIpType;Ljava/util/Map;Ljava/lang/String;)Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/alibaba/sdk/android/httpdns/RequestIpType;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;"
        }
    .end annotation

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/d/d;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    const-string p1, "service is disabled"

    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->i(Ljava/lang/String;)V

    sget-object p1, Lcom/alibaba/sdk/android/httpdns/j/b;->a:Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;

    return-object p1

    :cond_0
    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/j/a;->f(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "host is invalid. "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->i(Ljava/lang/String;)V

    sget-object p1, Lcom/alibaba/sdk/android/httpdns/j/b;->a:Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;

    return-object p1

    :cond_1
    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/j/a;->h(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "host is ip. "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->i(Ljava/lang/String;)V

    sget-object p1, Lcom/alibaba/sdk/android/httpdns/j/b;->a:Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;

    return-object p1

    :cond_2
    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/d/d;->a()Lcom/alibaba/sdk/android/httpdns/HttpDnsSettings$NetworkDetector;

    move-result-object v0

    invoke-direct {p0, v0, p2}, Lcom/alibaba/sdk/android/httpdns/d/g;->a(Lcom/alibaba/sdk/android/httpdns/HttpDnsSettings$NetworkDetector;Lcom/alibaba/sdk/android/httpdns/RequestIpType;)Lcom/alibaba/sdk/android/httpdns/RequestIpType;

    move-result-object p2

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/e/k;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/alibaba/sdk/android/httpdns/e/k;->a(Ljava/lang/String;Lcom/alibaba/sdk/android/httpdns/RequestIpType;Ljava/util/Map;Ljava/lang/String;)Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;

    move-result-object p1

    return-object p1
.end method

.method public getIpsByHostAsync(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;)Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;"
        }
    .end annotation

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/d/d;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    const-string p1, "service is disabled"

    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->i(Ljava/lang/String;)V

    sget-object p1, Lcom/alibaba/sdk/android/httpdns/j/b;->a:Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;

    return-object p1

    :cond_0
    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/j/a;->f(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "host is invalid. "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->i(Ljava/lang/String;)V

    sget-object p1, Lcom/alibaba/sdk/android/httpdns/j/b;->a:Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;

    return-object p1

    :cond_1
    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/j/a;->h(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "host is ip. "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->i(Ljava/lang/String;)V

    sget-object p1, Lcom/alibaba/sdk/android/httpdns/j/b;->a:Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;

    return-object p1

    :cond_2
    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/e/k;

    sget-object v1, Lcom/alibaba/sdk/android/httpdns/RequestIpType;->v4:Lcom/alibaba/sdk/android/httpdns/RequestIpType;

    invoke-virtual {v0, p1, v1, p2, p3}, Lcom/alibaba/sdk/android/httpdns/e/k;->a(Ljava/lang/String;Lcom/alibaba/sdk/android/httpdns/RequestIpType;Ljava/util/Map;Ljava/lang/String;)Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;

    move-result-object p1

    return-object p1
.end method

.method public getIpsByHostAsync(Ljava/lang/String;)[Ljava/lang/String;
    .locals 3

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/d/d;->isEnabled()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const-string p1, "service is disabled"

    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->i(Ljava/lang/String;)V

    new-array p1, v1, [Ljava/lang/String;

    return-object p1

    :cond_0
    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/j/a;->f(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "host is invalid. "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->i(Ljava/lang/String;)V

    new-array p1, v1, [Ljava/lang/String;

    return-object p1

    :cond_1
    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/j/a;->h(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "host is ip. "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->i(Ljava/lang/String;)V

    new-array p1, v1, [Ljava/lang/String;

    return-object p1

    :cond_2
    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/e/k;

    sget-object v1, Lcom/alibaba/sdk/android/httpdns/RequestIpType;->v4:Lcom/alibaba/sdk/android/httpdns/RequestIpType;

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v1, v2, v2}, Lcom/alibaba/sdk/android/httpdns/e/k;->a(Ljava/lang/String;Lcom/alibaba/sdk/android/httpdns/RequestIpType;Ljava/util/Map;Ljava/lang/String;)Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;

    move-result-object p1

    invoke-virtual {p1}, Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;->getIps()[Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getSessionId()Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/alibaba/sdk/android/httpdns/i/a;->a()Lcom/alibaba/sdk/android/httpdns/i/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/i/a;->getSessionId()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public setAuthCurrentTime(J)V
    .locals 1

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/d/d;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/d/j;

    invoke-virtual {v0, p1, p2}, Lcom/alibaba/sdk/android/httpdns/d/j;->c(J)V

    return-void
.end method

.method public setCachedIPEnabled(Z)V
    .locals 1

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/d/d;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/alibaba/sdk/android/httpdns/d/g;->setCachedIPEnabled(ZZ)V

    return-void
.end method

.method public setCachedIPEnabled(ZZ)V
    .locals 1

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/d/d;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/e/j;

    invoke-virtual {v0, p1, p2}, Lcom/alibaba/sdk/android/httpdns/e/j;->setCachedIPEnabled(ZZ)V

    return-void
.end method

.method public setDegradationFilter(Lcom/alibaba/sdk/android/httpdns/DegradationFilter;)V
    .locals 1

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/d/d;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/e/b;

    invoke-virtual {v0, p1}, Lcom/alibaba/sdk/android/httpdns/e/b;->a(Lcom/alibaba/sdk/android/httpdns/DegradationFilter;)V

    return-void
.end method

.method public setExpiredIPEnabled(Z)V
    .locals 1

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/d/d;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/e/k;

    invoke-virtual {v0, p1}, Lcom/alibaba/sdk/android/httpdns/e/k;->e(Z)V

    return-void
.end method

.method public setHTTPSRequestEnabled(Z)V
    .locals 1

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/d/d;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {v0, p1}, Lcom/alibaba/sdk/android/httpdns/d/d;->a(Z)Z

    move-result v0

    if-eqz v0, :cond_1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {p1}, Lcom/alibaba/sdk/android/httpdns/d/d;->a()Lcom/alibaba/sdk/android/httpdns/b/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/alibaba/sdk/android/httpdns/b/c;->a()Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/h/a;

    invoke-virtual {p1}, Lcom/alibaba/sdk/android/httpdns/h/a;->h()V

    :cond_1
    return-void
.end method

.method public setIPProbeList(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/alibaba/sdk/android/httpdns/probe/IPProbeItem;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/d/d;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/probe/b;

    invoke-virtual {v0, p1}, Lcom/alibaba/sdk/android/httpdns/probe/b;->d(Ljava/util/List;)V

    return-void
.end method

.method public setLogEnabled(Z)V
    .locals 1

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/d/d;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->enable(Z)V

    return-void
.end method

.method public setLogger(Lcom/alibaba/sdk/android/httpdns/ILogger;)V
    .locals 0

    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->setLogger(Lcom/alibaba/sdk/android/httpdns/ILogger;)V

    return-void
.end method

.method public setPreResolveAfterNetworkChanged(Z)V
    .locals 1

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/d/d;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iput-boolean p1, p0, Lcom/alibaba/sdk/android/httpdns/d/g;->e:Z

    return-void
.end method

.method public setPreResolveHosts(Ljava/util/ArrayList;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/d/d;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    const-string p1, "service is disabled"

    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->i(Ljava/lang/String;)V

    return-void

    :cond_0
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    sget-object v0, Lcom/alibaba/sdk/android/httpdns/RequestIpType;->v4:Lcom/alibaba/sdk/android/httpdns/RequestIpType;

    invoke-virtual {p0, p1, v0}, Lcom/alibaba/sdk/android/httpdns/d/g;->setPreResolveHosts(Ljava/util/ArrayList;Lcom/alibaba/sdk/android/httpdns/RequestIpType;)V

    return-void

    :cond_2
    :goto_0
    const-string p1, "setPreResolveHosts empty list"

    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->i(Ljava/lang/String;)V

    return-void
.end method

.method public setPreResolveHosts(Ljava/util/ArrayList;Lcom/alibaba/sdk/android/httpdns/RequestIpType;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;",
            "Lcom/alibaba/sdk/android/httpdns/RequestIpType;",
            ")V"
        }
    .end annotation

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/d/d;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    const-string p1, "service is disabled"

    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->i(Ljava/lang/String;)V

    return-void

    :cond_0
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/d/d;->a()Lcom/alibaba/sdk/android/httpdns/HttpDnsSettings$NetworkDetector;

    move-result-object v0

    invoke-direct {p0, v0, p2}, Lcom/alibaba/sdk/android/httpdns/d/g;->a(Lcom/alibaba/sdk/android/httpdns/HttpDnsSettings$NetworkDetector;Lcom/alibaba/sdk/android/httpdns/RequestIpType;)Lcom/alibaba/sdk/android/httpdns/RequestIpType;

    move-result-object p2

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/e/o;

    invoke-virtual {v0, p1, p2}, Lcom/alibaba/sdk/android/httpdns/e/o;->a(Ljava/util/ArrayList;Lcom/alibaba/sdk/android/httpdns/RequestIpType;)V

    return-void

    :cond_2
    :goto_0
    const-string p1, "setPreResolveHosts empty list"

    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->i(Ljava/lang/String;)V

    return-void
.end method

.method public setRegion(Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/d/d;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    const-string p1, "service is disabled"

    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->i(Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/j/a;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/d/d;->getRegion()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/alibaba/sdk/android/httpdns/j/a;->a(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/d/d;->b()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/d/d;->c()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-static {}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->e()Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "region "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " is same, do not update serverIps"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->d(Ljava/lang/String;)V

    :cond_1
    return-void

    :cond_2
    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {v0, p1}, Lcom/alibaba/sdk/android/httpdns/d/d;->a(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/e/j;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/e/j;->f()V

    :cond_3
    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/h/a;

    invoke-virtual {v0, p1}, Lcom/alibaba/sdk/android/httpdns/h/a;->k(Ljava/lang/String;)V

    return-void
.end method

.method public setSdnsGlobalParams(Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/d/d;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/e/g;

    invoke-virtual {v0, p1}, Lcom/alibaba/sdk/android/httpdns/e/g;->setSdnsGlobalParams(Ljava/util/Map;)V

    return-void
.end method

.method public setTimeoutInterval(I)V
    .locals 1

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/d/d;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/g;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {v0, p1}, Lcom/alibaba/sdk/android/httpdns/d/d;->setTimeout(I)V

    return-void
.end method
