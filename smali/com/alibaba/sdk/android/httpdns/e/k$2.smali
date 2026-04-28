.class Lcom/alibaba/sdk/android/httpdns/e/k$2;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/alibaba/sdk/android/httpdns/g/i;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/alibaba/sdk/android/httpdns/e/k;->a(Ljava/lang/String;Lcom/alibaba/sdk/android/httpdns/RequestIpType;Ljava/util/Map;Ljava/lang/String;Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/alibaba/sdk/android/httpdns/g/i<",
        "Lcom/alibaba/sdk/android/httpdns/e/h;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:Lcom/alibaba/sdk/android/httpdns/RequestIpType;

.field final synthetic b:Lcom/alibaba/sdk/android/httpdns/e/k;

.field final synthetic f:Ljava/lang/String;

.field final synthetic g:Ljava/lang/String;

.field final synthetic h:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/alibaba/sdk/android/httpdns/e/k;Ljava/lang/String;Lcom/alibaba/sdk/android/httpdns/RequestIpType;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/alibaba/sdk/android/httpdns/e/k$2;->b:Lcom/alibaba/sdk/android/httpdns/e/k;

    iput-object p2, p0, Lcom/alibaba/sdk/android/httpdns/e/k$2;->f:Ljava/lang/String;

    iput-object p3, p0, Lcom/alibaba/sdk/android/httpdns/e/k$2;->a:Lcom/alibaba/sdk/android/httpdns/RequestIpType;

    iput-object p4, p0, Lcom/alibaba/sdk/android/httpdns/e/k$2;->g:Ljava/lang/String;

    iput-object p5, p0, Lcom/alibaba/sdk/android/httpdns/e/k$2;->h:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/alibaba/sdk/android/httpdns/e/h;)V
    .locals 8

    invoke-static {}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->e()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ip request for "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/alibaba/sdk/android/httpdns/e/k$2;->f:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/alibaba/sdk/android/httpdns/e/k$2;->a:Lcom/alibaba/sdk/android/httpdns/RequestIpType;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " return "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/alibaba/sdk/android/httpdns/e/h;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->i(Ljava/lang/String;)V

    :cond_0
    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/e/k$2;->b:Lcom/alibaba/sdk/android/httpdns/e/k;

    invoke-static {v0}, Lcom/alibaba/sdk/android/httpdns/e/k;->a(Lcom/alibaba/sdk/android/httpdns/e/k;)Lcom/alibaba/sdk/android/httpdns/e/j;

    move-result-object v1

    iget-object v2, p0, Lcom/alibaba/sdk/android/httpdns/e/k$2;->g:Ljava/lang/String;

    iget-object v3, p0, Lcom/alibaba/sdk/android/httpdns/e/k$2;->f:Ljava/lang/String;

    iget-object v4, p0, Lcom/alibaba/sdk/android/httpdns/e/k$2;->a:Lcom/alibaba/sdk/android/httpdns/RequestIpType;

    invoke-virtual {p1}, Lcom/alibaba/sdk/android/httpdns/e/h;->f()Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lcom/alibaba/sdk/android/httpdns/e/k$2;->h:Ljava/lang/String;

    move-object v7, p1

    invoke-virtual/range {v1 .. v7}, Lcom/alibaba/sdk/android/httpdns/e/j;->a(Ljava/lang/String;Ljava/lang/String;Lcom/alibaba/sdk/android/httpdns/RequestIpType;Ljava/lang/String;Ljava/lang/String;Lcom/alibaba/sdk/android/httpdns/e/h;)V

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/e/k$2;->a:Lcom/alibaba/sdk/android/httpdns/RequestIpType;

    sget-object v1, Lcom/alibaba/sdk/android/httpdns/RequestIpType;->v4:Lcom/alibaba/sdk/android/httpdns/RequestIpType;

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/e/k$2;->a:Lcom/alibaba/sdk/android/httpdns/RequestIpType;

    sget-object v1, Lcom/alibaba/sdk/android/httpdns/RequestIpType;->both:Lcom/alibaba/sdk/android/httpdns/RequestIpType;

    if-ne v0, v1, :cond_2

    :cond_1
    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/e/k$2;->b:Lcom/alibaba/sdk/android/httpdns/e/k;

    invoke-static {v0}, Lcom/alibaba/sdk/android/httpdns/e/k;->a(Lcom/alibaba/sdk/android/httpdns/e/k;)Lcom/alibaba/sdk/android/httpdns/probe/b;

    move-result-object v0

    iget-object v1, p0, Lcom/alibaba/sdk/android/httpdns/e/k$2;->f:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/alibaba/sdk/android/httpdns/e/h;->getIps()[Ljava/lang/String;

    move-result-object p1

    new-instance v2, Lcom/alibaba/sdk/android/httpdns/e/k$2$1;

    invoke-direct {v2, p0}, Lcom/alibaba/sdk/android/httpdns/e/k$2$1;-><init>(Lcom/alibaba/sdk/android/httpdns/e/k$2;)V

    invoke-virtual {v0, v1, p1, v2}, Lcom/alibaba/sdk/android/httpdns/probe/b;->a(Ljava/lang/String;[Ljava/lang/String;Lcom/alibaba/sdk/android/httpdns/probe/a;)V

    :cond_2
    iget-object p1, p0, Lcom/alibaba/sdk/android/httpdns/e/k$2;->b:Lcom/alibaba/sdk/android/httpdns/e/k;

    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/e/k;->a(Lcom/alibaba/sdk/android/httpdns/e/k;)Lcom/alibaba/sdk/android/httpdns/d/b;

    move-result-object p1

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/e/k$2;->f:Ljava/lang/String;

    iget-object v1, p0, Lcom/alibaba/sdk/android/httpdns/e/k$2;->a:Lcom/alibaba/sdk/android/httpdns/RequestIpType;

    iget-object v2, p0, Lcom/alibaba/sdk/android/httpdns/e/k$2;->h:Ljava/lang/String;

    invoke-virtual {p1, v0, v1, v2}, Lcom/alibaba/sdk/android/httpdns/d/b;->a(Ljava/lang/String;Lcom/alibaba/sdk/android/httpdns/RequestIpType;Ljava/lang/String;)V

    return-void
.end method

.method public bridge synthetic a(Ljava/lang/Object;)V
    .locals 0

    check-cast p1, Lcom/alibaba/sdk/android/httpdns/e/h;

    invoke-virtual {p0, p1}, Lcom/alibaba/sdk/android/httpdns/e/k$2;->a(Lcom/alibaba/sdk/android/httpdns/e/h;)V

    return-void
.end method

.method public b(Ljava/lang/Throwable;)V
    .locals 8

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ip request for "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/alibaba/sdk/android/httpdns/e/k$2;->f:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " fail"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->w(Ljava/lang/String;Ljava/lang/Throwable;)V

    instance-of v0, p1, Lcom/alibaba/sdk/android/httpdns/g/b;

    if-eqz v0, :cond_0

    check-cast p1, Lcom/alibaba/sdk/android/httpdns/g/b;

    invoke-virtual {p1}, Lcom/alibaba/sdk/android/httpdns/g/b;->h()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/alibaba/sdk/android/httpdns/e/k$2;->f:Ljava/lang/String;

    const/16 v0, 0xe10

    invoke-static {p1, v0}, Lcom/alibaba/sdk/android/httpdns/e/h;->a(Ljava/lang/String;I)Lcom/alibaba/sdk/android/httpdns/e/h;

    move-result-object v7

    iget-object p1, p0, Lcom/alibaba/sdk/android/httpdns/e/k$2;->b:Lcom/alibaba/sdk/android/httpdns/e/k;

    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/e/k;->a(Lcom/alibaba/sdk/android/httpdns/e/k;)Lcom/alibaba/sdk/android/httpdns/e/j;

    move-result-object v1

    iget-object v2, p0, Lcom/alibaba/sdk/android/httpdns/e/k$2;->g:Ljava/lang/String;

    iget-object v3, p0, Lcom/alibaba/sdk/android/httpdns/e/k$2;->f:Ljava/lang/String;

    iget-object v4, p0, Lcom/alibaba/sdk/android/httpdns/e/k$2;->a:Lcom/alibaba/sdk/android/httpdns/RequestIpType;

    invoke-virtual {v7}, Lcom/alibaba/sdk/android/httpdns/e/h;->f()Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lcom/alibaba/sdk/android/httpdns/e/k$2;->h:Ljava/lang/String;

    invoke-virtual/range {v1 .. v7}, Lcom/alibaba/sdk/android/httpdns/e/j;->a(Ljava/lang/String;Ljava/lang/String;Lcom/alibaba/sdk/android/httpdns/RequestIpType;Ljava/lang/String;Ljava/lang/String;Lcom/alibaba/sdk/android/httpdns/e/h;)V

    :cond_0
    iget-object p1, p0, Lcom/alibaba/sdk/android/httpdns/e/k$2;->b:Lcom/alibaba/sdk/android/httpdns/e/k;

    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/e/k;->a(Lcom/alibaba/sdk/android/httpdns/e/k;)Lcom/alibaba/sdk/android/httpdns/d/b;

    move-result-object p1

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/e/k$2;->f:Ljava/lang/String;

    iget-object v1, p0, Lcom/alibaba/sdk/android/httpdns/e/k$2;->a:Lcom/alibaba/sdk/android/httpdns/RequestIpType;

    iget-object v2, p0, Lcom/alibaba/sdk/android/httpdns/e/k$2;->h:Ljava/lang/String;

    invoke-virtual {p1, v0, v1, v2}, Lcom/alibaba/sdk/android/httpdns/d/b;->a(Ljava/lang/String;Lcom/alibaba/sdk/android/httpdns/RequestIpType;Ljava/lang/String;)V

    return-void
.end method
