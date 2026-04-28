.class public Lcom/alibaba/sdk/android/httpdns/e/o;
.super Ljava/lang/Object;


# instance fields
.field private a:Lcom/alibaba/sdk/android/httpdns/d/c;

.field private a:Lcom/alibaba/sdk/android/httpdns/d/d;

.field private a:Lcom/alibaba/sdk/android/httpdns/e/b;

.field private a:Lcom/alibaba/sdk/android/httpdns/e/g;

.field private a:Lcom/alibaba/sdk/android/httpdns/e/j;

.field private a:Lcom/alibaba/sdk/android/httpdns/probe/b;


# direct methods
.method public constructor <init>(Lcom/alibaba/sdk/android/httpdns/d/d;Lcom/alibaba/sdk/android/httpdns/e/j;Lcom/alibaba/sdk/android/httpdns/e/g;Lcom/alibaba/sdk/android/httpdns/probe/b;Lcom/alibaba/sdk/android/httpdns/e/b;Lcom/alibaba/sdk/android/httpdns/d/c;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/alibaba/sdk/android/httpdns/e/o;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    iput-object p2, p0, Lcom/alibaba/sdk/android/httpdns/e/o;->a:Lcom/alibaba/sdk/android/httpdns/e/j;

    iput-object p3, p0, Lcom/alibaba/sdk/android/httpdns/e/o;->a:Lcom/alibaba/sdk/android/httpdns/e/g;

    iput-object p4, p0, Lcom/alibaba/sdk/android/httpdns/e/o;->a:Lcom/alibaba/sdk/android/httpdns/probe/b;

    iput-object p5, p0, Lcom/alibaba/sdk/android/httpdns/e/o;->a:Lcom/alibaba/sdk/android/httpdns/e/b;

    iput-object p6, p0, Lcom/alibaba/sdk/android/httpdns/e/o;->a:Lcom/alibaba/sdk/android/httpdns/d/c;

    return-void
.end method

.method static synthetic a(Lcom/alibaba/sdk/android/httpdns/e/o;)Lcom/alibaba/sdk/android/httpdns/d/c;
    .locals 0

    iget-object p0, p0, Lcom/alibaba/sdk/android/httpdns/e/o;->a:Lcom/alibaba/sdk/android/httpdns/d/c;

    return-object p0
.end method

.method static synthetic a(Lcom/alibaba/sdk/android/httpdns/e/o;)Lcom/alibaba/sdk/android/httpdns/e/j;
    .locals 0

    iget-object p0, p0, Lcom/alibaba/sdk/android/httpdns/e/o;->a:Lcom/alibaba/sdk/android/httpdns/e/j;

    return-object p0
.end method

.method static synthetic a(Lcom/alibaba/sdk/android/httpdns/e/o;)Lcom/alibaba/sdk/android/httpdns/probe/b;
    .locals 0

    iget-object p0, p0, Lcom/alibaba/sdk/android/httpdns/e/o;->a:Lcom/alibaba/sdk/android/httpdns/probe/b;

    return-object p0
.end method

.method private b(Ljava/util/ArrayList;Lcom/alibaba/sdk/android/httpdns/RequestIpType;)V
    .locals 8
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

    if-eqz p1, :cond_6

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_3

    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/4 v1, 0x5

    add-int/2addr p1, v1

    add-int/lit8 p1, p1, -0x1

    div-int/2addr p1, v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, p1, :cond_6

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    :cond_1
    :goto_1
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v5, v1, :cond_3

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-lez v5, :cond_3

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    iget-object v6, p0, Lcom/alibaba/sdk/android/httpdns/e/o;->a:Lcom/alibaba/sdk/android/httpdns/d/c;

    invoke-virtual {v6, v5, p2}, Lcom/alibaba/sdk/android/httpdns/d/c;->a(Ljava/lang/String;Lcom/alibaba/sdk/android/httpdns/RequestIpType;)Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_2
    invoke-static {}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->e()Z

    move-result v6

    if-eqz v6, :cond_1

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "resolve ignore host as already interpret "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->d(Ljava/lang/String;)V

    goto :goto_1

    :cond_3
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-gtz v5, :cond_4

    goto :goto_2

    :cond_4
    invoke-static {}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->e()Z

    move-result v5

    if-eqz v5, :cond_5

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "resolve host "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/util/ArrayList;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->i(Ljava/lang/String;)V

    :cond_5
    iget-object v5, p0, Lcom/alibaba/sdk/android/httpdns/e/o;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {v5}, Lcom/alibaba/sdk/android/httpdns/d/d;->getRegion()Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lcom/alibaba/sdk/android/httpdns/e/o;->a:Lcom/alibaba/sdk/android/httpdns/e/g;

    new-instance v7, Lcom/alibaba/sdk/android/httpdns/e/o$1;

    invoke-direct {v7, p0, v4, p2, v5}, Lcom/alibaba/sdk/android/httpdns/e/o$1;-><init>(Lcom/alibaba/sdk/android/httpdns/e/o;Ljava/util/ArrayList;Lcom/alibaba/sdk/android/httpdns/RequestIpType;Ljava/lang/String;)V

    invoke-virtual {v6, v4, p2, v7}, Lcom/alibaba/sdk/android/httpdns/e/g;->a(Ljava/util/ArrayList;Lcom/alibaba/sdk/android/httpdns/RequestIpType;Lcom/alibaba/sdk/android/httpdns/g/i;)V

    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_6
    :goto_3
    return-void
.end method


# virtual methods
.method public a(Ljava/util/ArrayList;Lcom/alibaba/sdk/android/httpdns/RequestIpType;)V
    .locals 8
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

    invoke-static {}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->e()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "resolve host "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/util/ArrayList;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->d(Ljava/lang/String;)V

    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_c

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Lcom/alibaba/sdk/android/httpdns/j/a;->f(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_b

    invoke-static {v3}, Lcom/alibaba/sdk/android/httpdns/j/a;->h(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_b

    iget-object v4, p0, Lcom/alibaba/sdk/android/httpdns/e/o;->a:Lcom/alibaba/sdk/android/httpdns/e/b;

    invoke-virtual {v4, v3}, Lcom/alibaba/sdk/android/httpdns/e/b;->b(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    goto/16 :goto_4

    :cond_2
    sget-object v4, Lcom/alibaba/sdk/android/httpdns/RequestIpType;->v4:Lcom/alibaba/sdk/android/httpdns/RequestIpType;

    const/4 v5, 0x0

    if-ne p2, v4, :cond_4

    iget-object v4, p0, Lcom/alibaba/sdk/android/httpdns/e/o;->a:Lcom/alibaba/sdk/android/httpdns/e/j;

    invoke-virtual {v4, v3, p2, v5}, Lcom/alibaba/sdk/android/httpdns/e/j;->a(Ljava/lang/String;Lcom/alibaba/sdk/android/httpdns/RequestIpType;Ljava/lang/String;)Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;

    move-result-object v4

    if-eqz v4, :cond_3

    invoke-virtual {v4}, Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;->isExpired()Z

    move-result v5

    if-nez v5, :cond_3

    invoke-virtual {v4}, Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;->isFromDB()Z

    move-result v4

    if-eqz v4, :cond_1

    :cond_3
    :goto_1
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_4
    sget-object v4, Lcom/alibaba/sdk/android/httpdns/RequestIpType;->v6:Lcom/alibaba/sdk/android/httpdns/RequestIpType;

    if-ne p2, v4, :cond_6

    iget-object v4, p0, Lcom/alibaba/sdk/android/httpdns/e/o;->a:Lcom/alibaba/sdk/android/httpdns/e/j;

    invoke-virtual {v4, v3, p2, v5}, Lcom/alibaba/sdk/android/httpdns/e/j;->a(Ljava/lang/String;Lcom/alibaba/sdk/android/httpdns/RequestIpType;Ljava/lang/String;)Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;

    move-result-object v4

    if-eqz v4, :cond_5

    invoke-virtual {v4}, Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;->isExpired()Z

    move-result v5

    if-nez v5, :cond_5

    invoke-virtual {v4}, Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;->isFromDB()Z

    move-result v4

    if-eqz v4, :cond_1

    :cond_5
    :goto_2
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_6
    iget-object v4, p0, Lcom/alibaba/sdk/android/httpdns/e/o;->a:Lcom/alibaba/sdk/android/httpdns/e/j;

    sget-object v6, Lcom/alibaba/sdk/android/httpdns/RequestIpType;->v4:Lcom/alibaba/sdk/android/httpdns/RequestIpType;

    invoke-virtual {v4, v3, v6, v5}, Lcom/alibaba/sdk/android/httpdns/e/j;->a(Ljava/lang/String;Lcom/alibaba/sdk/android/httpdns/RequestIpType;Ljava/lang/String;)Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;

    move-result-object v4

    iget-object v6, p0, Lcom/alibaba/sdk/android/httpdns/e/o;->a:Lcom/alibaba/sdk/android/httpdns/e/j;

    sget-object v7, Lcom/alibaba/sdk/android/httpdns/RequestIpType;->v6:Lcom/alibaba/sdk/android/httpdns/RequestIpType;

    invoke-virtual {v6, v3, v7, v5}, Lcom/alibaba/sdk/android/httpdns/e/j;->a(Ljava/lang/String;Lcom/alibaba/sdk/android/httpdns/RequestIpType;Ljava/lang/String;)Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;

    move-result-object v5

    if-eqz v4, :cond_7

    invoke-virtual {v4}, Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;->isExpired()Z

    move-result v6

    if-nez v6, :cond_7

    invoke-virtual {v4}, Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;->isFromDB()Z

    move-result v6

    if-eqz v6, :cond_8

    :cond_7
    if-eqz v5, :cond_a

    invoke-virtual {v5}, Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;->isExpired()Z

    move-result v6

    if-nez v6, :cond_a

    invoke-virtual {v5}, Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;->isFromDB()Z

    move-result v6

    if-eqz v6, :cond_8

    goto :goto_3

    :cond_8
    if-eqz v4, :cond_3

    invoke-virtual {v4}, Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;->isExpired()Z

    move-result v6

    if-nez v6, :cond_3

    invoke-virtual {v4}, Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;->isFromDB()Z

    move-result v4

    if-eqz v4, :cond_9

    goto :goto_1

    :cond_9
    if-eqz v5, :cond_5

    invoke-virtual {v5}, Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;->isExpired()Z

    move-result v4

    if-nez v4, :cond_5

    invoke-virtual {v5}, Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;->isFromDB()Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_2

    :cond_a
    :goto_3
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :cond_b
    :goto_4
    invoke-static {}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->e()Z

    move-result v4

    if-eqz v4, :cond_1

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "resolve ignore host as not invalid "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->d(Ljava/lang/String;)V

    goto/16 :goto_0

    :cond_c
    sget-object p1, Lcom/alibaba/sdk/android/httpdns/RequestIpType;->v4:Lcom/alibaba/sdk/android/httpdns/RequestIpType;

    invoke-direct {p0, v0, p1}, Lcom/alibaba/sdk/android/httpdns/e/o;->b(Ljava/util/ArrayList;Lcom/alibaba/sdk/android/httpdns/RequestIpType;)V

    sget-object p1, Lcom/alibaba/sdk/android/httpdns/RequestIpType;->v6:Lcom/alibaba/sdk/android/httpdns/RequestIpType;

    invoke-direct {p0, v1, p1}, Lcom/alibaba/sdk/android/httpdns/e/o;->b(Ljava/util/ArrayList;Lcom/alibaba/sdk/android/httpdns/RequestIpType;)V

    sget-object p1, Lcom/alibaba/sdk/android/httpdns/RequestIpType;->both:Lcom/alibaba/sdk/android/httpdns/RequestIpType;

    invoke-direct {p0, v2, p1}, Lcom/alibaba/sdk/android/httpdns/e/o;->b(Ljava/util/ArrayList;Lcom/alibaba/sdk/android/httpdns/RequestIpType;)V

    return-void
.end method
