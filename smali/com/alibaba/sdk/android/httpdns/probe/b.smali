.class public Lcom/alibaba/sdk/android/httpdns/probe/b;
.super Ljava/lang/Object;


# instance fields
.field private a:Lcom/alibaba/sdk/android/httpdns/d/d;

.field private a:Lcom/alibaba/sdk/android/httpdns/probe/c$a;

.field private a:Ljava/util/concurrent/ConcurrentSkipListSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentSkipListSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private b:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/alibaba/sdk/android/httpdns/probe/IPProbeItem;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/alibaba/sdk/android/httpdns/d/d;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/alibaba/sdk/android/httpdns/probe/b$1;

    invoke-direct {v0, p0}, Lcom/alibaba/sdk/android/httpdns/probe/b$1;-><init>(Lcom/alibaba/sdk/android/httpdns/probe/b;)V

    iput-object v0, p0, Lcom/alibaba/sdk/android/httpdns/probe/b;->a:Lcom/alibaba/sdk/android/httpdns/probe/c$a;

    new-instance v0, Ljava/util/concurrent/ConcurrentSkipListSet;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentSkipListSet;-><init>()V

    iput-object v0, p0, Lcom/alibaba/sdk/android/httpdns/probe/b;->a:Ljava/util/concurrent/ConcurrentSkipListSet;

    iput-object p1, p0, Lcom/alibaba/sdk/android/httpdns/probe/b;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    return-void
.end method

.method private a(Ljava/lang/String;)Lcom/alibaba/sdk/android/httpdns/probe/IPProbeItem;
    .locals 3

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/probe/b;->b:Ljava/util/List;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_1

    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/alibaba/sdk/android/httpdns/probe/b;->b:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/alibaba/sdk/android/httpdns/probe/IPProbeItem;

    invoke-virtual {v1}, Lcom/alibaba/sdk/android/httpdns/probe/IPProbeItem;->getHostName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-object v1

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method static synthetic a(Lcom/alibaba/sdk/android/httpdns/probe/b;)Ljava/util/concurrent/ConcurrentSkipListSet;
    .locals 0

    iget-object p0, p0, Lcom/alibaba/sdk/android/httpdns/probe/b;->a:Ljava/util/concurrent/ConcurrentSkipListSet;

    return-object p0
.end method


# virtual methods
.method public a(Ljava/lang/String;[Ljava/lang/String;Lcom/alibaba/sdk/android/httpdns/probe/a;)V
    .locals 8

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/probe/b;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/d/d;->d()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-direct {p0, p1}, Lcom/alibaba/sdk/android/httpdns/probe/b;->a(Ljava/lang/String;)Lcom/alibaba/sdk/android/httpdns/probe/IPProbeItem;

    move-result-object v5

    if-eqz v5, :cond_2

    if-eqz p2, :cond_2

    array-length v0, p2

    const/4 v1, 0x1

    if-le v0, v1, :cond_2

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/probe/b;->a:Ljava/util/concurrent/ConcurrentSkipListSet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentSkipListSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/probe/b;->a:Ljava/util/concurrent/ConcurrentSkipListSet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentSkipListSet;->add(Ljava/lang/Object;)Z

    :try_start_0
    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/probe/b;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/d/d;->a()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v7, Lcom/alibaba/sdk/android/httpdns/probe/c;

    iget-object v2, p0, Lcom/alibaba/sdk/android/httpdns/probe/b;->a:Lcom/alibaba/sdk/android/httpdns/probe/c$a;

    new-instance v6, Lcom/alibaba/sdk/android/httpdns/probe/b$2;

    invoke-direct {v6, p0, p3}, Lcom/alibaba/sdk/android/httpdns/probe/b$2;-><init>(Lcom/alibaba/sdk/android/httpdns/probe/b;Lcom/alibaba/sdk/android/httpdns/probe/a;)V

    move-object v1, v7

    move-object v3, p1

    move-object v4, p2

    invoke-direct/range {v1 .. v6}, Lcom/alibaba/sdk/android/httpdns/probe/c;-><init>(Lcom/alibaba/sdk/android/httpdns/probe/c$a;Ljava/lang/String;[Ljava/lang/String;Lcom/alibaba/sdk/android/httpdns/probe/IPProbeItem;Lcom/alibaba/sdk/android/httpdns/probe/a;)V

    invoke-interface {v0, v7}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    iget-object p2, p0, Lcom/alibaba/sdk/android/httpdns/probe/b;->a:Ljava/util/concurrent/ConcurrentSkipListSet;

    invoke-virtual {p2, p1}, Ljava/util/concurrent/ConcurrentSkipListSet;->remove(Ljava/lang/Object;)Z

    :cond_2
    :goto_0
    return-void
.end method

.method public d(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/alibaba/sdk/android/httpdns/probe/IPProbeItem;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/alibaba/sdk/android/httpdns/probe/b;->b:Ljava/util/List;

    return-void
.end method
