.class public Lcom/alibaba/sdk/android/httpdns/e/q;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/alibaba/sdk/android/httpdns/e/e;


# instance fields
.field private a:Lcom/alibaba/sdk/android/httpdns/e/s;

.field private a:Lcom/alibaba/sdk/android/httpdns/h/a;

.field private d:J

.field private e:I


# direct methods
.method public constructor <init>(Lcom/alibaba/sdk/android/httpdns/h/a;Lcom/alibaba/sdk/android/httpdns/e/s;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x7530

    iput v0, p0, Lcom/alibaba/sdk/android/httpdns/e/q;->e:I

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/alibaba/sdk/android/httpdns/e/q;->d:J

    iput-object p1, p0, Lcom/alibaba/sdk/android/httpdns/e/q;->a:Lcom/alibaba/sdk/android/httpdns/h/a;

    iput-object p2, p0, Lcom/alibaba/sdk/android/httpdns/e/q;->a:Lcom/alibaba/sdk/android/httpdns/e/s;

    return-void
.end method


# virtual methods
.method public a(Lcom/alibaba/sdk/android/httpdns/d/d;Lcom/alibaba/sdk/android/httpdns/g/d;Lcom/alibaba/sdk/android/httpdns/g/i;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/alibaba/sdk/android/httpdns/d/d;",
            "Lcom/alibaba/sdk/android/httpdns/g/d;",
            "Lcom/alibaba/sdk/android/httpdns/g/i<",
            "Lcom/alibaba/sdk/android/httpdns/e/h;",
            ">;)V"
        }
    .end annotation

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/alibaba/sdk/android/httpdns/e/q;->d:J

    sub-long v2, v0, v2

    iget v4, p0, Lcom/alibaba/sdk/android/httpdns/e/q;->e:I

    int-to-long v4, v4

    cmp-long v6, v2, v4

    if-gez v6, :cond_0

    sget-object p1, Lcom/alibaba/sdk/android/httpdns/j/b;->a:Lcom/alibaba/sdk/android/httpdns/e/r;

    invoke-interface {p3, p1}, Lcom/alibaba/sdk/android/httpdns/g/i;->b(Ljava/lang/Throwable;)V

    return-void

    :cond_0
    iput-wide v0, p0, Lcom/alibaba/sdk/android/httpdns/e/q;->d:J

    new-instance v0, Lcom/alibaba/sdk/android/httpdns/g/c;

    new-instance v1, Lcom/alibaba/sdk/android/httpdns/e/i;

    invoke-direct {v1}, Lcom/alibaba/sdk/android/httpdns/e/i;-><init>()V

    invoke-direct {v0, p2, v1}, Lcom/alibaba/sdk/android/httpdns/g/c;-><init>(Lcom/alibaba/sdk/android/httpdns/g/d;Lcom/alibaba/sdk/android/httpdns/g/j;)V

    new-instance p2, Lcom/alibaba/sdk/android/httpdns/g/g;

    new-instance v1, Lcom/alibaba/sdk/android/httpdns/g/e;

    invoke-virtual {p1}, Lcom/alibaba/sdk/android/httpdns/d/d;->getAccountId()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/alibaba/sdk/android/httpdns/f/b;->a(Ljava/lang/String;)Lcom/alibaba/sdk/android/httpdns/f/b;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/alibaba/sdk/android/httpdns/g/e;-><init>(Lcom/alibaba/sdk/android/httpdns/f/b;)V

    invoke-direct {p2, v0, v1}, Lcom/alibaba/sdk/android/httpdns/g/g;-><init>(Lcom/alibaba/sdk/android/httpdns/g/c;Lcom/alibaba/sdk/android/httpdns/g/g$a;)V

    new-instance v0, Lcom/alibaba/sdk/android/httpdns/g/g;

    new-instance v1, Lcom/alibaba/sdk/android/httpdns/e/p;

    iget-object v2, p0, Lcom/alibaba/sdk/android/httpdns/e/q;->a:Lcom/alibaba/sdk/android/httpdns/h/a;

    iget-object v3, p0, Lcom/alibaba/sdk/android/httpdns/e/q;->a:Lcom/alibaba/sdk/android/httpdns/e/s;

    invoke-direct {v1, p1, v2, v3}, Lcom/alibaba/sdk/android/httpdns/e/p;-><init>(Lcom/alibaba/sdk/android/httpdns/d/d;Lcom/alibaba/sdk/android/httpdns/h/a;Lcom/alibaba/sdk/android/httpdns/e/s;)V

    invoke-direct {v0, p2, v1}, Lcom/alibaba/sdk/android/httpdns/g/g;-><init>(Lcom/alibaba/sdk/android/httpdns/g/c;Lcom/alibaba/sdk/android/httpdns/g/g$a;)V

    :try_start_0
    invoke-virtual {p1}, Lcom/alibaba/sdk/android/httpdns/d/d;->a()Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    new-instance p2, Lcom/alibaba/sdk/android/httpdns/g/f;

    invoke-direct {p2, v0, p3}, Lcom/alibaba/sdk/android/httpdns/g/f;-><init>(Lcom/alibaba/sdk/android/httpdns/g/c;Lcom/alibaba/sdk/android/httpdns/g/i;)V

    invoke-interface {p1, p2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    invoke-interface {p3, p1}, Lcom/alibaba/sdk/android/httpdns/g/i;->b(Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method public reset()V
    .locals 2

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/alibaba/sdk/android/httpdns/e/q;->d:J

    return-void
.end method
