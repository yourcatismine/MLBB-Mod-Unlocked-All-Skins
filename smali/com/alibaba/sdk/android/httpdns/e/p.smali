.class public Lcom/alibaba/sdk/android/httpdns/e/p;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/alibaba/sdk/android/httpdns/g/g$a;


# instance fields
.field private a:Lcom/alibaba/sdk/android/httpdns/d/d;

.field private a:Lcom/alibaba/sdk/android/httpdns/e/s;

.field private a:Lcom/alibaba/sdk/android/httpdns/h/a;

.field private c:J


# direct methods
.method public constructor <init>(Lcom/alibaba/sdk/android/httpdns/d/d;Lcom/alibaba/sdk/android/httpdns/h/a;Lcom/alibaba/sdk/android/httpdns/e/s;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/alibaba/sdk/android/httpdns/e/p;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    iput-object p2, p0, Lcom/alibaba/sdk/android/httpdns/e/p;->a:Lcom/alibaba/sdk/android/httpdns/h/a;

    iput-object p3, p0, Lcom/alibaba/sdk/android/httpdns/e/p;->a:Lcom/alibaba/sdk/android/httpdns/e/s;

    return-void
.end method

.method private a(Ljava/lang/Throwable;)Z
    .locals 1

    instance-of v0, p1, Lcom/alibaba/sdk/android/httpdns/g/b;

    if-eqz v0, :cond_0

    check-cast p1, Lcom/alibaba/sdk/android/httpdns/g/b;

    invoke-virtual {p1}, Lcom/alibaba/sdk/android/httpdns/g/b;->f()Z

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x1

    return p1
.end method


# virtual methods
.method public a(Lcom/alibaba/sdk/android/httpdns/g/d;)V
    .locals 2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/alibaba/sdk/android/httpdns/e/p;->c:J

    return-void
.end method

.method public a(Lcom/alibaba/sdk/android/httpdns/g/d;Ljava/lang/Object;)V
    .locals 1

    invoke-virtual {p1}, Lcom/alibaba/sdk/android/httpdns/g/d;->b()Lcom/alibaba/sdk/android/httpdns/RequestIpType;

    move-result-object p2

    sget-object v0, Lcom/alibaba/sdk/android/httpdns/RequestIpType;->v6:Lcom/alibaba/sdk/android/httpdns/RequestIpType;

    if-ne p2, v0, :cond_0

    iget-object p2, p0, Lcom/alibaba/sdk/android/httpdns/e/p;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {p2}, Lcom/alibaba/sdk/android/httpdns/d/d;->a()Lcom/alibaba/sdk/android/httpdns/b/c;

    move-result-object p2

    invoke-virtual {p1}, Lcom/alibaba/sdk/android/httpdns/g/d;->h()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/alibaba/sdk/android/httpdns/g/d;->getPort()I

    move-result p1

    invoke-virtual {p2, v0, p1}, Lcom/alibaba/sdk/android/httpdns/b/c;->e(Ljava/lang/String;I)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/alibaba/sdk/android/httpdns/e/p;->a:Lcom/alibaba/sdk/android/httpdns/e/s;

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_0
    iget-object p2, p0, Lcom/alibaba/sdk/android/httpdns/e/p;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {p2}, Lcom/alibaba/sdk/android/httpdns/d/d;->a()Lcom/alibaba/sdk/android/httpdns/b/c;

    move-result-object p2

    invoke-virtual {p1}, Lcom/alibaba/sdk/android/httpdns/g/d;->h()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/alibaba/sdk/android/httpdns/g/d;->getPort()I

    move-result p1

    invoke-virtual {p2, v0, p1}, Lcom/alibaba/sdk/android/httpdns/b/c;->d(Ljava/lang/String;I)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/alibaba/sdk/android/httpdns/e/p;->a:Lcom/alibaba/sdk/android/httpdns/e/s;

    if-eqz p1, :cond_1

    :goto_0
    invoke-interface {p1}, Lcom/alibaba/sdk/android/httpdns/e/s;->d()V

    :cond_1
    return-void
.end method

.method public a(Lcom/alibaba/sdk/android/httpdns/g/d;Ljava/lang/Throwable;)V
    .locals 4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/alibaba/sdk/android/httpdns/e/p;->c:J

    sub-long/2addr v0, v2

    invoke-direct {p0, p2}, Lcom/alibaba/sdk/android/httpdns/e/p;->a(Ljava/lang/Throwable;)Z

    move-result p2

    if-nez p2, :cond_0

    invoke-virtual {p1}, Lcom/alibaba/sdk/android/httpdns/g/d;->getTimeout()I

    move-result p2

    int-to-long v2, p2

    cmp-long p2, v0, v2

    if-lez p2, :cond_3

    :cond_0
    invoke-virtual {p1}, Lcom/alibaba/sdk/android/httpdns/g/d;->b()Lcom/alibaba/sdk/android/httpdns/RequestIpType;

    move-result-object p2

    sget-object v0, Lcom/alibaba/sdk/android/httpdns/RequestIpType;->v6:Lcom/alibaba/sdk/android/httpdns/RequestIpType;

    if-ne p2, v0, :cond_1

    iget-object p2, p0, Lcom/alibaba/sdk/android/httpdns/e/p;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {p2}, Lcom/alibaba/sdk/android/httpdns/d/d;->a()Lcom/alibaba/sdk/android/httpdns/b/c;

    move-result-object p2

    invoke-virtual {p1}, Lcom/alibaba/sdk/android/httpdns/g/d;->h()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/alibaba/sdk/android/httpdns/g/d;->getPort()I

    move-result v1

    invoke-virtual {p2, v0, v1}, Lcom/alibaba/sdk/android/httpdns/b/c;->c(Ljava/lang/String;I)Z

    move-result p2

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/e/p;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/d/d;->a()Lcom/alibaba/sdk/android/httpdns/b/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/b/c;->c()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/alibaba/sdk/android/httpdns/g/d;->j(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/e/p;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/d/d;->a()Lcom/alibaba/sdk/android/httpdns/b/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/b/c;->b()I

    move-result v0

    goto :goto_0

    :cond_1
    iget-object p2, p0, Lcom/alibaba/sdk/android/httpdns/e/p;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {p2}, Lcom/alibaba/sdk/android/httpdns/d/d;->a()Lcom/alibaba/sdk/android/httpdns/b/c;

    move-result-object p2

    invoke-virtual {p1}, Lcom/alibaba/sdk/android/httpdns/g/d;->h()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/alibaba/sdk/android/httpdns/g/d;->getPort()I

    move-result v1

    invoke-virtual {p2, v0, v1}, Lcom/alibaba/sdk/android/httpdns/b/c;->a(Ljava/lang/String;I)Z

    move-result p2

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/e/p;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/d/d;->a()Lcom/alibaba/sdk/android/httpdns/b/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/b/c;->b()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/alibaba/sdk/android/httpdns/g/d;->j(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/e/p;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/d/d;->a()Lcom/alibaba/sdk/android/httpdns/b/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/b/c;->getPort()I

    move-result v0

    :goto_0
    invoke-virtual {p1, v0}, Lcom/alibaba/sdk/android/httpdns/g/d;->setPort(I)V

    if-eqz p2, :cond_2

    iget-object p1, p0, Lcom/alibaba/sdk/android/httpdns/e/p;->a:Lcom/alibaba/sdk/android/httpdns/h/a;

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Lcom/alibaba/sdk/android/httpdns/h/a;->h()V

    :cond_2
    iget-object p1, p0, Lcom/alibaba/sdk/android/httpdns/e/p;->a:Lcom/alibaba/sdk/android/httpdns/e/s;

    if-eqz p1, :cond_3

    invoke-interface {p1}, Lcom/alibaba/sdk/android/httpdns/e/s;->c()V

    :cond_3
    return-void
.end method
