.class public Lcom/alibaba/sdk/android/httpdns/e/g;
.super Ljava/lang/Object;


# instance fields
.field private a:Lcom/alibaba/sdk/android/httpdns/d/d;

.field private a:Lcom/alibaba/sdk/android/httpdns/d/j;

.field private a:Lcom/alibaba/sdk/android/httpdns/e/a;

.field private a:Lcom/alibaba/sdk/android/httpdns/h/a;

.field private g:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/alibaba/sdk/android/httpdns/d/d;Lcom/alibaba/sdk/android/httpdns/h/a;Lcom/alibaba/sdk/android/httpdns/d/j;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/alibaba/sdk/android/httpdns/e/g;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    iput-object p2, p0, Lcom/alibaba/sdk/android/httpdns/e/g;->a:Lcom/alibaba/sdk/android/httpdns/h/a;

    new-instance p1, Lcom/alibaba/sdk/android/httpdns/e/a;

    invoke-direct {p1, p2}, Lcom/alibaba/sdk/android/httpdns/e/a;-><init>(Lcom/alibaba/sdk/android/httpdns/h/a;)V

    iput-object p1, p0, Lcom/alibaba/sdk/android/httpdns/e/g;->a:Lcom/alibaba/sdk/android/httpdns/e/a;

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/alibaba/sdk/android/httpdns/e/g;->g:Ljava/util/HashMap;

    iput-object p3, p0, Lcom/alibaba/sdk/android/httpdns/e/g;->a:Lcom/alibaba/sdk/android/httpdns/d/j;

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;Lcom/alibaba/sdk/android/httpdns/RequestIpType;Ljava/util/Map;Ljava/lang/String;Lcom/alibaba/sdk/android/httpdns/g/i;)V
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
            "Lcom/alibaba/sdk/android/httpdns/g/i<",
            "Lcom/alibaba/sdk/android/httpdns/e/h;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/e/g;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/d/d;->b()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->e()Z

    move-result p1

    if-eqz p1, :cond_0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "requestInterpretHost region miss match ["

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/alibaba/sdk/android/httpdns/e/g;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {p2}, Lcom/alibaba/sdk/android/httpdns/d/d;->getRegion()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "] ["

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lcom/alibaba/sdk/android/httpdns/e/g;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {p2}, Lcom/alibaba/sdk/android/httpdns/d/d;->a()Lcom/alibaba/sdk/android/httpdns/b/c;

    move-result-object p2

    invoke-virtual {p2}, Lcom/alibaba/sdk/android/httpdns/b/c;->getRegion()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "]"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->w(Ljava/lang/String;)V

    :cond_0
    sget-object p1, Lcom/alibaba/sdk/android/httpdns/j/b;->a:Ljava/lang/Exception;

    invoke-interface {p5, p1}, Lcom/alibaba/sdk/android/httpdns/g/i;->b(Ljava/lang/Throwable;)V

    iget-object p1, p0, Lcom/alibaba/sdk/android/httpdns/e/g;->a:Lcom/alibaba/sdk/android/httpdns/h/a;

    invoke-virtual {p1}, Lcom/alibaba/sdk/android/httpdns/h/a;->h()V

    return-void

    :cond_1
    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/e/g;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    iget-object v5, p0, Lcom/alibaba/sdk/android/httpdns/e/g;->g:Ljava/util/HashMap;

    iget-object v6, p0, Lcom/alibaba/sdk/android/httpdns/e/g;->a:Lcom/alibaba/sdk/android/httpdns/d/j;

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-static/range {v0 .. v6}, Lcom/alibaba/sdk/android/httpdns/e/f;->a(Lcom/alibaba/sdk/android/httpdns/d/d;Ljava/lang/String;Lcom/alibaba/sdk/android/httpdns/RequestIpType;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Lcom/alibaba/sdk/android/httpdns/d/j;)Lcom/alibaba/sdk/android/httpdns/g/d;

    move-result-object p3

    invoke-static {}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->e()Z

    move-result p4

    if-eqz p4, :cond_2

    new-instance p4, Ljava/lang/StringBuilder;

    const-string v0, "start async ip request for "

    invoke-direct {p4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " "

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->d(Ljava/lang/String;)V

    :cond_2
    iget-object p1, p0, Lcom/alibaba/sdk/android/httpdns/e/g;->a:Lcom/alibaba/sdk/android/httpdns/e/a;

    invoke-virtual {p1}, Lcom/alibaba/sdk/android/httpdns/e/a;->a()Lcom/alibaba/sdk/android/httpdns/e/e;

    move-result-object p1

    iget-object p2, p0, Lcom/alibaba/sdk/android/httpdns/e/g;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-interface {p1, p2, p3, p5}, Lcom/alibaba/sdk/android/httpdns/e/e;->a(Lcom/alibaba/sdk/android/httpdns/d/d;Lcom/alibaba/sdk/android/httpdns/g/d;Lcom/alibaba/sdk/android/httpdns/g/i;)V

    return-void
.end method

.method public a(Ljava/util/ArrayList;Lcom/alibaba/sdk/android/httpdns/RequestIpType;Lcom/alibaba/sdk/android/httpdns/g/i;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;",
            "Lcom/alibaba/sdk/android/httpdns/RequestIpType;",
            "Lcom/alibaba/sdk/android/httpdns/g/i<",
            "Lcom/alibaba/sdk/android/httpdns/e/m;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/e/g;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/d/d;->b()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->e()Z

    move-result p1

    if-eqz p1, :cond_0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "requestResolveHost region miss match ["

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/alibaba/sdk/android/httpdns/e/g;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {p2}, Lcom/alibaba/sdk/android/httpdns/d/d;->getRegion()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "] ["

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lcom/alibaba/sdk/android/httpdns/e/g;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {p2}, Lcom/alibaba/sdk/android/httpdns/d/d;->a()Lcom/alibaba/sdk/android/httpdns/b/c;

    move-result-object p2

    invoke-virtual {p2}, Lcom/alibaba/sdk/android/httpdns/b/c;->getRegion()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "]"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->w(Ljava/lang/String;)V

    :cond_0
    sget-object p1, Lcom/alibaba/sdk/android/httpdns/j/b;->a:Ljava/lang/Exception;

    invoke-interface {p3, p1}, Lcom/alibaba/sdk/android/httpdns/g/i;->b(Ljava/lang/Throwable;)V

    iget-object p1, p0, Lcom/alibaba/sdk/android/httpdns/e/g;->a:Lcom/alibaba/sdk/android/httpdns/h/a;

    invoke-virtual {p1}, Lcom/alibaba/sdk/android/httpdns/h/a;->h()V

    return-void

    :cond_1
    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/e/g;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    iget-object v1, p0, Lcom/alibaba/sdk/android/httpdns/e/g;->a:Lcom/alibaba/sdk/android/httpdns/d/j;

    invoke-static {v0, p1, p2, v1}, Lcom/alibaba/sdk/android/httpdns/e/f;->a(Lcom/alibaba/sdk/android/httpdns/d/d;Ljava/util/ArrayList;Lcom/alibaba/sdk/android/httpdns/RequestIpType;Lcom/alibaba/sdk/android/httpdns/d/j;)Lcom/alibaba/sdk/android/httpdns/g/d;

    move-result-object v0

    invoke-static {}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->e()Z

    move-result v1

    if-eqz v1, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "start resolve hosts async for "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/util/ArrayList;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->d(Ljava/lang/String;)V

    :cond_2
    new-instance p1, Lcom/alibaba/sdk/android/httpdns/g/c;

    new-instance p2, Lcom/alibaba/sdk/android/httpdns/e/n;

    invoke-direct {p2}, Lcom/alibaba/sdk/android/httpdns/e/n;-><init>()V

    invoke-direct {p1, v0, p2}, Lcom/alibaba/sdk/android/httpdns/g/c;-><init>(Lcom/alibaba/sdk/android/httpdns/g/d;Lcom/alibaba/sdk/android/httpdns/g/j;)V

    new-instance p2, Lcom/alibaba/sdk/android/httpdns/g/g;

    new-instance v0, Lcom/alibaba/sdk/android/httpdns/g/e;

    iget-object v1, p0, Lcom/alibaba/sdk/android/httpdns/e/g;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {v1}, Lcom/alibaba/sdk/android/httpdns/d/d;->getAccountId()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/alibaba/sdk/android/httpdns/f/b;->a(Ljava/lang/String;)Lcom/alibaba/sdk/android/httpdns/f/b;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/alibaba/sdk/android/httpdns/g/e;-><init>(Lcom/alibaba/sdk/android/httpdns/f/b;)V

    invoke-direct {p2, p1, v0}, Lcom/alibaba/sdk/android/httpdns/g/g;-><init>(Lcom/alibaba/sdk/android/httpdns/g/c;Lcom/alibaba/sdk/android/httpdns/g/g$a;)V

    new-instance p1, Lcom/alibaba/sdk/android/httpdns/g/g;

    new-instance v0, Lcom/alibaba/sdk/android/httpdns/e/p;

    iget-object v1, p0, Lcom/alibaba/sdk/android/httpdns/e/g;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    iget-object v2, p0, Lcom/alibaba/sdk/android/httpdns/e/g;->a:Lcom/alibaba/sdk/android/httpdns/h/a;

    iget-object v3, p0, Lcom/alibaba/sdk/android/httpdns/e/g;->a:Lcom/alibaba/sdk/android/httpdns/e/a;

    invoke-direct {v0, v1, v2, v3}, Lcom/alibaba/sdk/android/httpdns/e/p;-><init>(Lcom/alibaba/sdk/android/httpdns/d/d;Lcom/alibaba/sdk/android/httpdns/h/a;Lcom/alibaba/sdk/android/httpdns/e/s;)V

    invoke-direct {p1, p2, v0}, Lcom/alibaba/sdk/android/httpdns/g/g;-><init>(Lcom/alibaba/sdk/android/httpdns/g/c;Lcom/alibaba/sdk/android/httpdns/g/g$a;)V

    new-instance p2, Lcom/alibaba/sdk/android/httpdns/g/k;

    const/4 v0, 0x1

    invoke-direct {p2, p1, v0}, Lcom/alibaba/sdk/android/httpdns/g/k;-><init>(Lcom/alibaba/sdk/android/httpdns/g/c;I)V

    :try_start_0
    iget-object p1, p0, Lcom/alibaba/sdk/android/httpdns/e/g;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {p1}, Lcom/alibaba/sdk/android/httpdns/d/d;->a()Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    new-instance v0, Lcom/alibaba/sdk/android/httpdns/g/f;

    invoke-direct {v0, p2, p3}, Lcom/alibaba/sdk/android/httpdns/g/f;-><init>(Lcom/alibaba/sdk/android/httpdns/g/c;Lcom/alibaba/sdk/android/httpdns/g/i;)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    invoke-interface {p3, p1}, Lcom/alibaba/sdk/android/httpdns/g/i;->b(Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method public clearSdnsGlobalParams()V
    .locals 1

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/e/g;->g:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    return-void
.end method

.method public e()V
    .locals 1

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/e/g;->a:Lcom/alibaba/sdk/android/httpdns/e/a;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/e/a;->reset()V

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

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/e/g;->g:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/e/g;->g:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    :cond_0
    return-void
.end method
