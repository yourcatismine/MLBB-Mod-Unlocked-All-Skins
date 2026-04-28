.class public Lcom/alibaba/sdk/android/httpdns/e/k;
.super Ljava/lang/Object;


# instance fields
.field private a:Lcom/alibaba/sdk/android/httpdns/d/b;

.field private a:Lcom/alibaba/sdk/android/httpdns/d/c;

.field private a:Lcom/alibaba/sdk/android/httpdns/d/d;

.field private a:Lcom/alibaba/sdk/android/httpdns/e/b;

.field private a:Lcom/alibaba/sdk/android/httpdns/e/g;

.field private a:Lcom/alibaba/sdk/android/httpdns/e/j;

.field private a:Lcom/alibaba/sdk/android/httpdns/probe/b;

.field private enableExpiredIp:Z


# direct methods
.method public constructor <init>(Lcom/alibaba/sdk/android/httpdns/d/d;Lcom/alibaba/sdk/android/httpdns/probe/b;Lcom/alibaba/sdk/android/httpdns/e/g;Lcom/alibaba/sdk/android/httpdns/e/j;Lcom/alibaba/sdk/android/httpdns/e/b;Lcom/alibaba/sdk/android/httpdns/d/c;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/alibaba/sdk/android/httpdns/e/k;->enableExpiredIp:Z

    iput-object p1, p0, Lcom/alibaba/sdk/android/httpdns/e/k;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    iput-object p2, p0, Lcom/alibaba/sdk/android/httpdns/e/k;->a:Lcom/alibaba/sdk/android/httpdns/probe/b;

    iput-object p3, p0, Lcom/alibaba/sdk/android/httpdns/e/k;->a:Lcom/alibaba/sdk/android/httpdns/e/g;

    iput-object p4, p0, Lcom/alibaba/sdk/android/httpdns/e/k;->a:Lcom/alibaba/sdk/android/httpdns/e/j;

    iput-object p5, p0, Lcom/alibaba/sdk/android/httpdns/e/k;->a:Lcom/alibaba/sdk/android/httpdns/e/b;

    iput-object p6, p0, Lcom/alibaba/sdk/android/httpdns/e/k;->a:Lcom/alibaba/sdk/android/httpdns/d/c;

    new-instance p1, Lcom/alibaba/sdk/android/httpdns/d/b;

    invoke-direct {p1}, Lcom/alibaba/sdk/android/httpdns/d/b;-><init>()V

    iput-object p1, p0, Lcom/alibaba/sdk/android/httpdns/e/k;->a:Lcom/alibaba/sdk/android/httpdns/d/b;

    return-void
.end method

.method static synthetic a(Lcom/alibaba/sdk/android/httpdns/e/k;)Lcom/alibaba/sdk/android/httpdns/d/b;
    .locals 0

    iget-object p0, p0, Lcom/alibaba/sdk/android/httpdns/e/k;->a:Lcom/alibaba/sdk/android/httpdns/d/b;

    return-object p0
.end method

.method static synthetic a(Lcom/alibaba/sdk/android/httpdns/e/k;)Lcom/alibaba/sdk/android/httpdns/d/c;
    .locals 0

    iget-object p0, p0, Lcom/alibaba/sdk/android/httpdns/e/k;->a:Lcom/alibaba/sdk/android/httpdns/d/c;

    return-object p0
.end method

.method static synthetic a(Lcom/alibaba/sdk/android/httpdns/e/k;)Lcom/alibaba/sdk/android/httpdns/e/j;
    .locals 0

    iget-object p0, p0, Lcom/alibaba/sdk/android/httpdns/e/k;->a:Lcom/alibaba/sdk/android/httpdns/e/j;

    return-object p0
.end method

.method static synthetic a(Lcom/alibaba/sdk/android/httpdns/e/k;)Lcom/alibaba/sdk/android/httpdns/probe/b;
    .locals 0

    iget-object p0, p0, Lcom/alibaba/sdk/android/httpdns/e/k;->a:Lcom/alibaba/sdk/android/httpdns/probe/b;

    return-object p0
.end method

.method private a(Ljava/lang/String;Lcom/alibaba/sdk/android/httpdns/RequestIpType;Ljava/util/Map;Ljava/lang/String;)V
    .locals 13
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
            ")V"
        }
    .end annotation

    move-object v6, p0

    iget-object v0, v6, Lcom/alibaba/sdk/android/httpdns/e/k;->a:Lcom/alibaba/sdk/android/httpdns/d/c;

    move-object v8, p1

    move-object v9, p2

    move-object/from16 v11, p4

    invoke-virtual {v0, p1, p2, v11}, Lcom/alibaba/sdk/android/httpdns/d/c;->a(Ljava/lang/String;Lcom/alibaba/sdk/android/httpdns/RequestIpType;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, v6, Lcom/alibaba/sdk/android/httpdns/e/k;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/d/d;->getRegion()Ljava/lang/String;

    move-result-object v4

    iget-object v7, v6, Lcom/alibaba/sdk/android/httpdns/e/k;->a:Lcom/alibaba/sdk/android/httpdns/e/g;

    new-instance v12, Lcom/alibaba/sdk/android/httpdns/e/k$1;

    move-object v0, v12

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object/from16 v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/alibaba/sdk/android/httpdns/e/k$1;-><init>(Lcom/alibaba/sdk/android/httpdns/e/k;Ljava/lang/String;Lcom/alibaba/sdk/android/httpdns/RequestIpType;Ljava/lang/String;Ljava/lang/String;)V

    move-object v8, p1

    move-object v9, p2

    move-object/from16 v10, p3

    move-object/from16 v11, p4

    invoke-virtual/range {v7 .. v12}, Lcom/alibaba/sdk/android/httpdns/e/g;->a(Ljava/lang/String;Lcom/alibaba/sdk/android/httpdns/RequestIpType;Ljava/util/Map;Ljava/lang/String;Lcom/alibaba/sdk/android/httpdns/g/i;)V

    :cond_0
    return-void
.end method

.method private a(Ljava/lang/String;Lcom/alibaba/sdk/android/httpdns/RequestIpType;Ljava/util/Map;Ljava/lang/String;Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;)V
    .locals 16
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
            "Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;",
            ")V"
        }
    .end annotation

    move-object/from16 v7, p0

    move-object/from16 v15, p1

    move-object/from16 v14, p2

    move-object/from16 v12, p4

    iget-object v0, v7, Lcom/alibaba/sdk/android/httpdns/e/k;->a:Lcom/alibaba/sdk/android/httpdns/d/b;

    invoke-virtual {v0, v15, v14, v12}, Lcom/alibaba/sdk/android/httpdns/d/b;->a(Ljava/lang/String;Lcom/alibaba/sdk/android/httpdns/RequestIpType;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, v7, Lcom/alibaba/sdk/android/httpdns/e/k;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/d/d;->getRegion()Ljava/lang/String;

    move-result-object v5

    iget-object v0, v7, Lcom/alibaba/sdk/android/httpdns/e/k;->a:Lcom/alibaba/sdk/android/httpdns/e/g;

    new-instance v8, Lcom/alibaba/sdk/android/httpdns/e/k$2;

    move-object v1, v8

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move-object/from16 v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/alibaba/sdk/android/httpdns/e/k$2;-><init>(Lcom/alibaba/sdk/android/httpdns/e/k;Ljava/lang/String;Lcom/alibaba/sdk/android/httpdns/RequestIpType;Ljava/lang/String;Ljava/lang/String;)V

    move-object v1, v0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object v6, v8

    invoke-virtual/range {v1 .. v6}, Lcom/alibaba/sdk/android/httpdns/e/g;->a(Ljava/lang/String;Lcom/alibaba/sdk/android/httpdns/RequestIpType;Ljava/util/Map;Ljava/lang/String;Lcom/alibaba/sdk/android/httpdns/g/i;)V

    :cond_0
    if-eqz p5, :cond_1

    iget-boolean v0, v7, Lcom/alibaba/sdk/android/httpdns/e/k;->enableExpiredIp:Z

    if-nez v0, :cond_3

    :cond_1
    invoke-static {}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->e()Z

    move-result v0

    if-eqz v0, :cond_2

    const-string/jumbo v0, "wait for request finish"

    invoke-static {v0}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->d(Ljava/lang/String;)V

    :cond_2
    :try_start_0
    iget-object v8, v7, Lcom/alibaba/sdk/android/httpdns/e/k;->a:Lcom/alibaba/sdk/android/httpdns/d/b;

    const-wide/16 v0, 0xf

    sget-object v2, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1

    move-object/from16 v9, p1

    move-object/from16 v10, p2

    move-object/from16 v11, p4

    move-object v3, v12

    move-wide v12, v0

    move-object v1, v14

    move-object v14, v2

    :try_start_1
    invoke-virtual/range {v8 .. v14}, Lcom/alibaba/sdk/android/httpdns/d/b;->a(Ljava/lang/String;Lcom/alibaba/sdk/android/httpdns/RequestIpType;Ljava/lang/String;JLjava/util/concurrent/TimeUnit;)Z
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    goto :goto_0

    :catch_1
    move-exception v0

    move-object v3, v12

    move-object v1, v14

    :goto_0
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    :goto_1
    iget-object v0, v7, Lcom/alibaba/sdk/android/httpdns/e/k;->a:Lcom/alibaba/sdk/android/httpdns/d/b;

    invoke-virtual {v0, v15, v1, v3}, Lcom/alibaba/sdk/android/httpdns/d/b;->a(Ljava/lang/String;Lcom/alibaba/sdk/android/httpdns/RequestIpType;Ljava/lang/String;)V

    :cond_3
    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;Lcom/alibaba/sdk/android/httpdns/RequestIpType;Ljava/util/Map;Ljava/lang/String;)Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;
    .locals 7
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

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/e/k;->a:Lcom/alibaba/sdk/android/httpdns/e/b;

    invoke-virtual {v0, p1}, Lcom/alibaba/sdk/android/httpdns/e/b;->b(Ljava/lang/String;)Z

    move-result v0

    const-string v1, "request host "

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->e()Z

    move-result p2

    if-eqz p2, :cond_0

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", which is filtered"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->d(Ljava/lang/String;)V

    :cond_0
    sget-object p1, Lcom/alibaba/sdk/android/httpdns/j/b;->a:Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;

    return-object p1

    :cond_1
    invoke-static {}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->e()Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " with type "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " extras : "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p3}, Lcom/alibaba/sdk/android/httpdns/j/a;->b(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " cacheKey "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->d(Ljava/lang/String;)V

    :cond_2
    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/e/k;->a:Lcom/alibaba/sdk/android/httpdns/e/j;

    invoke-virtual {v0, p1, p2, p4}, Lcom/alibaba/sdk/android/httpdns/e/j;->a(Ljava/lang/String;Lcom/alibaba/sdk/android/httpdns/RequestIpType;Ljava/lang/String;)Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;

    move-result-object v0

    invoke-static {}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->e()Z

    move-result v2

    if-eqz v2, :cond_3

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "host "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " result is "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Lcom/alibaba/sdk/android/httpdns/j/a;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->d(Ljava/lang/String;)V

    :cond_3
    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;->isExpired()Z

    move-result v2

    if-nez v2, :cond_4

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;->isFromDB()Z

    move-result v2

    if-eqz v2, :cond_c

    :cond_4
    sget-object v2, Lcom/alibaba/sdk/android/httpdns/RequestIpType;->both:Lcom/alibaba/sdk/android/httpdns/RequestIpType;

    if-ne p2, v2, :cond_b

    iget-object v2, p0, Lcom/alibaba/sdk/android/httpdns/e/k;->a:Lcom/alibaba/sdk/android/httpdns/e/j;

    sget-object v3, Lcom/alibaba/sdk/android/httpdns/RequestIpType;->v4:Lcom/alibaba/sdk/android/httpdns/RequestIpType;

    invoke-virtual {v2, p1, v3, p4}, Lcom/alibaba/sdk/android/httpdns/e/j;->a(Ljava/lang/String;Lcom/alibaba/sdk/android/httpdns/RequestIpType;Ljava/lang/String;)Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;

    move-result-object v2

    iget-object v3, p0, Lcom/alibaba/sdk/android/httpdns/e/k;->a:Lcom/alibaba/sdk/android/httpdns/e/j;

    sget-object v4, Lcom/alibaba/sdk/android/httpdns/RequestIpType;->v6:Lcom/alibaba/sdk/android/httpdns/RequestIpType;

    invoke-virtual {v3, p1, v4, p4}, Lcom/alibaba/sdk/android/httpdns/e/j;->a(Ljava/lang/String;Lcom/alibaba/sdk/android/httpdns/RequestIpType;Ljava/lang/String;)Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v2, :cond_6

    invoke-virtual {v2}, Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;->isExpired()Z

    move-result v6

    if-nez v6, :cond_6

    invoke-virtual {v2}, Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;->isFromDB()Z

    move-result v2

    if-eqz v2, :cond_5

    goto :goto_0

    :cond_5
    const/4 v2, 0x0

    goto :goto_1

    :cond_6
    :goto_0
    const/4 v2, 0x1

    :goto_1
    if-eqz v3, :cond_7

    invoke-virtual {v3}, Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;->isExpired()Z

    move-result v6

    if-nez v6, :cond_7

    invoke-virtual {v3}, Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;->isFromDB()Z

    move-result v3

    if-eqz v3, :cond_8

    :cond_7
    const/4 v4, 0x1

    :cond_8
    if-eqz v2, :cond_9

    if-eqz v4, :cond_9

    goto :goto_3

    :cond_9
    if-eqz v2, :cond_a

    sget-object v2, Lcom/alibaba/sdk/android/httpdns/RequestIpType;->v4:Lcom/alibaba/sdk/android/httpdns/RequestIpType;

    :goto_2
    invoke-direct {p0, p1, v2, p3, p4}, Lcom/alibaba/sdk/android/httpdns/e/k;->a(Ljava/lang/String;Lcom/alibaba/sdk/android/httpdns/RequestIpType;Ljava/util/Map;Ljava/lang/String;)V

    goto :goto_4

    :cond_a
    if-eqz v4, :cond_c

    sget-object v2, Lcom/alibaba/sdk/android/httpdns/RequestIpType;->v6:Lcom/alibaba/sdk/android/httpdns/RequestIpType;

    goto :goto_2

    :cond_b
    :goto_3
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/alibaba/sdk/android/httpdns/e/k;->a(Ljava/lang/String;Lcom/alibaba/sdk/android/httpdns/RequestIpType;Ljava/util/Map;Ljava/lang/String;)V

    :cond_c
    :goto_4
    if-eqz v0, :cond_f

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;->isExpired()Z

    move-result p3

    if-eqz p3, :cond_d

    iget-boolean p3, p0, Lcom/alibaba/sdk/android/httpdns/e/k;->enableExpiredIp:Z

    if-nez p3, :cond_d

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;->isFromDB()Z

    move-result p3

    if-eqz p3, :cond_f

    :cond_d
    invoke-static {}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->e()Z

    move-result p3

    if-eqz p3, :cond_e

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " for "

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " and return "

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " immediately"

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->i(Ljava/lang/String;)V

    :cond_e
    return-object v0

    :cond_f
    invoke-static {}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->e()Z

    move-result p2

    if-eqz p2, :cond_10

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " and return empty immediately"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->i(Ljava/lang/String;)V

    :cond_10
    sget-object p1, Lcom/alibaba/sdk/android/httpdns/j/b;->a:Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;

    return-object p1
.end method

.method public b(Ljava/lang/String;Lcom/alibaba/sdk/android/httpdns/RequestIpType;Ljava/util/Map;Ljava/lang/String;)Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;
    .locals 9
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

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/e/k;->a:Lcom/alibaba/sdk/android/httpdns/e/b;

    invoke-virtual {v0, p1}, Lcom/alibaba/sdk/android/httpdns/e/b;->b(Ljava/lang/String;)Z

    move-result v0

    const-string v1, "request host "

    if-eqz v0, :cond_0

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", which is filtered"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->d(Ljava/lang/String;)V

    sget-object p1, Lcom/alibaba/sdk/android/httpdns/j/b;->a:Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;

    return-object p1

    :cond_0
    invoke-static {}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->e()Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " sync with type "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " extras : "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p3}, Lcom/alibaba/sdk/android/httpdns/j/a;->b(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " cacheKey "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->d(Ljava/lang/String;)V

    :cond_1
    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/e/k;->a:Lcom/alibaba/sdk/android/httpdns/e/j;

    invoke-virtual {v0, p1, p2, p4}, Lcom/alibaba/sdk/android/httpdns/e/j;->a(Ljava/lang/String;Lcom/alibaba/sdk/android/httpdns/RequestIpType;Ljava/lang/String;)Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;

    move-result-object v7

    invoke-static {}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->e()Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "host "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " result is "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v7}, Lcom/alibaba/sdk/android/httpdns/j/a;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->d(Ljava/lang/String;)V

    :cond_2
    const-string v0, " and return "

    const-string v8, " for "

    if-eqz v7, :cond_5

    invoke-virtual {v7}, Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;->isExpired()Z

    move-result v2

    if-nez v2, :cond_5

    invoke-virtual {v7}, Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;->isFromDB()Z

    move-result v2

    if-eqz v2, :cond_3

    goto :goto_0

    :cond_3
    invoke-static {}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->e()Z

    move-result p3

    if-eqz p3, :cond_4

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " immediately"

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->i(Ljava/lang/String;)V

    :cond_4
    return-object v7

    :cond_5
    :goto_0
    sget-object v2, Lcom/alibaba/sdk/android/httpdns/RequestIpType;->both:Lcom/alibaba/sdk/android/httpdns/RequestIpType;

    if-ne p2, v2, :cond_c

    iget-object v2, p0, Lcom/alibaba/sdk/android/httpdns/e/k;->a:Lcom/alibaba/sdk/android/httpdns/e/j;

    sget-object v3, Lcom/alibaba/sdk/android/httpdns/RequestIpType;->v4:Lcom/alibaba/sdk/android/httpdns/RequestIpType;

    invoke-virtual {v2, p1, v3, p4}, Lcom/alibaba/sdk/android/httpdns/e/j;->a(Ljava/lang/String;Lcom/alibaba/sdk/android/httpdns/RequestIpType;Ljava/lang/String;)Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;

    move-result-object v2

    iget-object v3, p0, Lcom/alibaba/sdk/android/httpdns/e/k;->a:Lcom/alibaba/sdk/android/httpdns/e/j;

    sget-object v4, Lcom/alibaba/sdk/android/httpdns/RequestIpType;->v6:Lcom/alibaba/sdk/android/httpdns/RequestIpType;

    invoke-virtual {v3, p1, v4, p4}, Lcom/alibaba/sdk/android/httpdns/e/j;->a(Ljava/lang/String;Lcom/alibaba/sdk/android/httpdns/RequestIpType;Ljava/lang/String;)Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v2, :cond_7

    invoke-virtual {v2}, Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;->isExpired()Z

    move-result v6

    if-nez v6, :cond_7

    invoke-virtual {v2}, Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;->isFromDB()Z

    move-result v2

    if-eqz v2, :cond_6

    goto :goto_1

    :cond_6
    const/4 v2, 0x0

    goto :goto_2

    :cond_7
    :goto_1
    const/4 v2, 0x1

    :goto_2
    if-eqz v3, :cond_8

    invoke-virtual {v3}, Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;->isExpired()Z

    move-result v6

    if-nez v6, :cond_8

    invoke-virtual {v3}, Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;->isFromDB()Z

    move-result v3

    if-eqz v3, :cond_9

    :cond_8
    const/4 v4, 0x1

    :cond_9
    if-eqz v2, :cond_a

    if-eqz v4, :cond_a

    goto :goto_4

    :cond_a
    if-eqz v2, :cond_b

    sget-object v4, Lcom/alibaba/sdk/android/httpdns/RequestIpType;->v4:Lcom/alibaba/sdk/android/httpdns/RequestIpType;

    :goto_3
    move-object v2, p0

    move-object v3, p1

    goto :goto_5

    :cond_b
    if-eqz v4, :cond_d

    sget-object v4, Lcom/alibaba/sdk/android/httpdns/RequestIpType;->v6:Lcom/alibaba/sdk/android/httpdns/RequestIpType;

    goto :goto_3

    :cond_c
    :goto_4
    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    :goto_5
    move-object v5, p3

    move-object v6, p4

    invoke-direct/range {v2 .. v7}, Lcom/alibaba/sdk/android/httpdns/e/k;->a(Ljava/lang/String;Lcom/alibaba/sdk/android/httpdns/RequestIpType;Ljava/util/Map;Ljava/lang/String;Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;)V

    :cond_d
    iget-object p3, p0, Lcom/alibaba/sdk/android/httpdns/e/k;->a:Lcom/alibaba/sdk/android/httpdns/e/j;

    invoke-virtual {p3, p1, p2, p4}, Lcom/alibaba/sdk/android/httpdns/e/j;->a(Ljava/lang/String;Lcom/alibaba/sdk/android/httpdns/RequestIpType;Ljava/lang/String;)Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;

    move-result-object p3

    if-eqz p3, :cond_10

    invoke-virtual {p3}, Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;->isExpired()Z

    move-result p4

    if-eqz p4, :cond_e

    iget-boolean p4, p0, Lcom/alibaba/sdk/android/httpdns/e/k;->enableExpiredIp:Z

    if-nez p4, :cond_e

    invoke-virtual {p3}, Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;->isFromDB()Z

    move-result p4

    if-eqz p4, :cond_10

    :cond_e
    invoke-static {}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->e()Z

    move-result p4

    if-eqz p4, :cond_f

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " after request"

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->i(Ljava/lang/String;)V

    :cond_f
    return-object p3

    :cond_10
    invoke-static {}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->e()Z

    move-result p2

    if-eqz p2, :cond_11

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " and return empty after request"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->i(Ljava/lang/String;)V

    :cond_11
    sget-object p1, Lcom/alibaba/sdk/android/httpdns/j/b;->a:Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;

    return-object p1
.end method

.method public e(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/alibaba/sdk/android/httpdns/e/k;->enableExpiredIp:Z

    return-void
.end method
