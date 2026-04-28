.class public Lcom/bytedance/apm/perf/traffic/b;
.super Ljava/lang/Object;
.source "BizTrafficStats.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/apm/perf/traffic/b$a;,
        Lcom/bytedance/apm/perf/traffic/b$b;
    }
.end annotation


# static fields
.field private static final a:Ljava/lang/String; = "BizTrafficStats"

.field private static final b:I = 0x1e

.field private static final c:J = 0x19000L

.field private static final q:Ljava/lang/String; = "image"


# instance fields
.field private d:Z

.field private e:Z

.field private f:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/bytedance/apm/perf/traffic/b$a;",
            ">;"
        }
    .end annotation
.end field

.field private g:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/bytedance/apm/perf/traffic/b$a;",
            ">;"
        }
    .end annotation
.end field

.field private h:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/bytedance/apm/perf/traffic/b$a;",
            ">;"
        }
    .end annotation
.end field

.field private i:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/bytedance/apm/perf/traffic/b$a;",
            ">;"
        }
    .end annotation
.end field

.field private j:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/bytedance/apm/perf/traffic/b$a;",
            ">;"
        }
    .end annotation
.end field

.field private k:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/bytedance/apm/perf/traffic/b$a;",
            ">;"
        }
    .end annotation
.end field

.field private l:Lcom/bytedance/apm/util/ak;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/bytedance/apm/util/ak<",
            "Lcom/bytedance/apm/perf/traffic/i;",
            ">;"
        }
    .end annotation
.end field

.field private volatile m:J

.field private n:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/bytedance/apm/perf/traffic/b$a;",
            ">;>;"
        }
    .end annotation
.end field

.field private o:D

.field private p:D


# direct methods
.method private constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/bytedance/apm/perf/traffic/b;->m:J

    const-wide/high16 v0, 0x40f9000000000000L    # 102400.0

    iput-wide v0, p0, Lcom/bytedance/apm/perf/traffic/b;->o:D

    iput-wide v0, p0, Lcom/bytedance/apm/perf/traffic/b;->p:D

    return-void
.end method

.method synthetic constructor <init>(Lcom/bytedance/apm/perf/traffic/b$1;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/apm/perf/traffic/b;-><init>()V

    return-void
.end method

.method private a()V
    .locals 2

    invoke-static {}, Lcom/bytedance/apm/data/pipeline/d;->getInstance()Lcom/bytedance/apm/data/pipeline/d;

    move-result-object v0

    new-instance v1, Lcom/bytedance/apm/perf/traffic/b$1;

    invoke-direct {v1, p0}, Lcom/bytedance/apm/perf/traffic/b$1;-><init>(Lcom/bytedance/apm/perf/traffic/b;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/data/pipeline/d;->setNetSlaListener(Lcom/bytedance/apm/data/pipeline/c;)V

    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm/perf/traffic/b;Ljava/lang/String;JLjava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/bytedance/apm/perf/traffic/b;->a(Ljava/lang/String;JLjava/lang/String;)V

    return-void
.end method

.method private a(Ljava/lang/String;JLjava/lang/String;)V
    .locals 4

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/bytedance/apm/c;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/apm/util/s;->isWifi(Landroid/content/Context;)Z

    move-result v0

    const-class v1, Lcom/bytedance/apm6/service/lifecycle/a;

    invoke-static {v1}, Lcom/bytedance/apm6/service/d;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/apm6/service/lifecycle/a;

    if-eqz v1, :cond_1

    invoke-interface {v1}, Lcom/bytedance/apm6/service/lifecycle/a;->isForeground()Z

    move-result v1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Lcom/bytedance/apm/perf/traffic/b;->f:Ljava/util/Map;

    if-nez v2, :cond_2

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Lcom/bytedance/apm/perf/traffic/b;->f:Ljava/util/Map;

    :cond_2
    iget-object v2, p0, Lcom/bytedance/apm/perf/traffic/b;->g:Ljava/util/Map;

    if-nez v2, :cond_3

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Lcom/bytedance/apm/perf/traffic/b;->g:Ljava/util/Map;

    :cond_3
    iget-object v2, p0, Lcom/bytedance/apm/perf/traffic/b;->h:Ljava/util/Map;

    if-nez v2, :cond_4

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Lcom/bytedance/apm/perf/traffic/b;->h:Ljava/util/Map;

    :cond_4
    iget-object v2, p0, Lcom/bytedance/apm/perf/traffic/b;->i:Ljava/util/Map;

    if-nez v2, :cond_5

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Lcom/bytedance/apm/perf/traffic/b;->i:Ljava/util/Map;

    :cond_5
    iget-object v2, p0, Lcom/bytedance/apm/perf/traffic/b;->j:Ljava/util/Map;

    if-nez v2, :cond_6

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Lcom/bytedance/apm/perf/traffic/b;->j:Ljava/util/Map;

    :cond_6
    iget-object v2, p0, Lcom/bytedance/apm/perf/traffic/b;->f:Ljava/util/Map;

    invoke-interface {v2, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7

    iget-object v2, p0, Lcom/bytedance/apm/perf/traffic/b;->f:Ljava/util/Map;

    invoke-interface {v2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bytedance/apm/perf/traffic/b$a;

    invoke-virtual {v2, p4, p2, p3}, Lcom/bytedance/apm/perf/traffic/b$a;->appendBytesBySourceId(Ljava/lang/String;J)V

    goto :goto_1

    :cond_7
    new-instance v2, Lcom/bytedance/apm/perf/traffic/b$a;

    invoke-direct {v2, p0, p1}, Lcom/bytedance/apm/perf/traffic/b$a;-><init>(Lcom/bytedance/apm/perf/traffic/b;Ljava/lang/String;)V

    invoke-virtual {v2, p4, p2, p3}, Lcom/bytedance/apm/perf/traffic/b$a;->appendBytesBySourceId(Ljava/lang/String;J)V

    iget-object v3, p0, Lcom/bytedance/apm/perf/traffic/b;->f:Ljava/util/Map;

    invoke-interface {v3, p1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_1
    if-eqz v0, :cond_9

    if-nez v1, :cond_9

    iget-object v2, p0, Lcom/bytedance/apm/perf/traffic/b;->g:Ljava/util/Map;

    invoke-interface {v2, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    iget-object v2, p0, Lcom/bytedance/apm/perf/traffic/b;->g:Ljava/util/Map;

    invoke-interface {v2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bytedance/apm/perf/traffic/b$a;

    invoke-virtual {v2, p4, p2, p3}, Lcom/bytedance/apm/perf/traffic/b$a;->appendBytesBySourceId(Ljava/lang/String;J)V

    goto :goto_2

    :cond_8
    new-instance v2, Lcom/bytedance/apm/perf/traffic/b$a;

    invoke-direct {v2, p0, p1}, Lcom/bytedance/apm/perf/traffic/b$a;-><init>(Lcom/bytedance/apm/perf/traffic/b;Ljava/lang/String;)V

    invoke-virtual {v2, p4, p2, p3}, Lcom/bytedance/apm/perf/traffic/b$a;->appendBytesBySourceId(Ljava/lang/String;J)V

    iget-object v3, p0, Lcom/bytedance/apm/perf/traffic/b;->g:Ljava/util/Map;

    invoke-interface {v3, p1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_9
    :goto_2
    if-eqz v0, :cond_b

    if-eqz v1, :cond_b

    iget-object v2, p0, Lcom/bytedance/apm/perf/traffic/b;->h:Ljava/util/Map;

    invoke-interface {v2, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a

    iget-object v2, p0, Lcom/bytedance/apm/perf/traffic/b;->h:Ljava/util/Map;

    invoke-interface {v2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bytedance/apm/perf/traffic/b$a;

    invoke-virtual {v2, p4, p2, p3}, Lcom/bytedance/apm/perf/traffic/b$a;->appendBytesBySourceId(Ljava/lang/String;J)V

    goto :goto_3

    :cond_a
    new-instance v2, Lcom/bytedance/apm/perf/traffic/b$a;

    invoke-direct {v2, p0, p1}, Lcom/bytedance/apm/perf/traffic/b$a;-><init>(Lcom/bytedance/apm/perf/traffic/b;Ljava/lang/String;)V

    invoke-virtual {v2, p4, p2, p3}, Lcom/bytedance/apm/perf/traffic/b$a;->appendBytesBySourceId(Ljava/lang/String;J)V

    iget-object v3, p0, Lcom/bytedance/apm/perf/traffic/b;->h:Ljava/util/Map;

    invoke-interface {v3, p1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_b
    :goto_3
    if-nez v0, :cond_d

    if-nez v1, :cond_d

    iget-object v2, p0, Lcom/bytedance/apm/perf/traffic/b;->i:Ljava/util/Map;

    invoke-interface {v2, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_c

    iget-object v2, p0, Lcom/bytedance/apm/perf/traffic/b;->i:Ljava/util/Map;

    invoke-interface {v2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bytedance/apm/perf/traffic/b$a;

    invoke-virtual {v2, p4, p2, p3}, Lcom/bytedance/apm/perf/traffic/b$a;->appendBytesBySourceId(Ljava/lang/String;J)V

    goto :goto_4

    :cond_c
    new-instance v2, Lcom/bytedance/apm/perf/traffic/b$a;

    invoke-direct {v2, p0, p1}, Lcom/bytedance/apm/perf/traffic/b$a;-><init>(Lcom/bytedance/apm/perf/traffic/b;Ljava/lang/String;)V

    invoke-virtual {v2, p4, p2, p3}, Lcom/bytedance/apm/perf/traffic/b$a;->appendBytesBySourceId(Ljava/lang/String;J)V

    iget-object v3, p0, Lcom/bytedance/apm/perf/traffic/b;->i:Ljava/util/Map;

    invoke-interface {v3, p1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_d
    :goto_4
    if-nez v0, :cond_f

    if-eqz v1, :cond_f

    iget-object v0, p0, Lcom/bytedance/apm/perf/traffic/b;->j:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/bytedance/apm/perf/traffic/b;->j:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/apm/perf/traffic/b$a;

    invoke-virtual {v0, p4, p2, p3}, Lcom/bytedance/apm/perf/traffic/b$a;->appendBytesBySourceId(Ljava/lang/String;J)V

    goto :goto_5

    :cond_e
    new-instance v0, Lcom/bytedance/apm/perf/traffic/b$a;

    invoke-direct {v0, p0, p1}, Lcom/bytedance/apm/perf/traffic/b$a;-><init>(Lcom/bytedance/apm/perf/traffic/b;Ljava/lang/String;)V

    invoke-virtual {v0, p4, p2, p3}, Lcom/bytedance/apm/perf/traffic/b$a;->appendBytesBySourceId(Ljava/lang/String;J)V

    iget-object v1, p0, Lcom/bytedance/apm/perf/traffic/b;->j:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_f
    :goto_5
    iget-object v0, p0, Lcom/bytedance/apm/perf/traffic/b;->k:Ljava/util/Map;

    if-nez v0, :cond_10

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/perf/traffic/b;->k:Ljava/util/Map;

    :cond_10
    iget-object v0, p0, Lcom/bytedance/apm/perf/traffic/b;->k:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/bytedance/apm/perf/traffic/b;->k:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/apm/perf/traffic/b$a;

    invoke-virtual {v0, p4, p2, p3}, Lcom/bytedance/apm/perf/traffic/b$a;->appendBytesBySourceId(Ljava/lang/String;J)V

    goto :goto_6

    :cond_11
    new-instance v0, Lcom/bytedance/apm/perf/traffic/b$a;

    invoke-direct {v0, p0, p1}, Lcom/bytedance/apm/perf/traffic/b$a;-><init>(Lcom/bytedance/apm/perf/traffic/b;Ljava/lang/String;)V

    invoke-virtual {v0, p4, p2, p3}, Lcom/bytedance/apm/perf/traffic/b$a;->appendBytesBySourceId(Ljava/lang/String;J)V

    iget-object v1, p0, Lcom/bytedance/apm/perf/traffic/b;->k:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_6
    iget-object v0, p0, Lcom/bytedance/apm/perf/traffic/b;->n:Ljava/util/Map;

    if-eqz v0, :cond_13

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_13

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_12

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/apm/perf/traffic/b$a;

    invoke-virtual {v1, p4, p2, p3}, Lcom/bytedance/apm/perf/traffic/b$a;->appendBytesBySourceId(Ljava/lang/String;J)V

    goto :goto_7

    :cond_12
    new-instance v2, Lcom/bytedance/apm/perf/traffic/b$a;

    invoke-direct {v2, p0, p1}, Lcom/bytedance/apm/perf/traffic/b$a;-><init>(Lcom/bytedance/apm/perf/traffic/b;Ljava/lang/String;)V

    invoke-virtual {v2, p4, p2, p3}, Lcom/bytedance/apm/perf/traffic/b$a;->appendBytesBySourceId(Ljava/lang/String;J)V

    invoke-interface {v1, p1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_7

    :cond_13
    return-void
.end method

.method private a(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm/perf/traffic/b;->d:Z

    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm/perf/traffic/b;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/bytedance/apm/perf/traffic/b;->d:Z

    return p0
.end method

.method private b()V
    .locals 2

    invoke-static {}, Lcom/bytedance/apm/data/pipeline/a;->getInstance()Lcom/bytedance/apm/data/pipeline/a;

    move-result-object v0

    new-instance v1, Lcom/bytedance/apm/perf/traffic/b$2;

    invoke-direct {v1, p0}, Lcom/bytedance/apm/perf/traffic/b$2;-><init>(Lcom/bytedance/apm/perf/traffic/b;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/data/pipeline/a;->setCommonDataListener(Lcom/bytedance/apm/data/pipeline/b;)V

    return-void
.end method

.method private b(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm/perf/traffic/b;->e:Z

    invoke-static {p1}, Lcom/bytedance/apm/logging/a;->setEnable(Z)V

    return-void
.end method

.method public static getInstance()Lcom/bytedance/apm/perf/traffic/b;
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/perf/traffic/b$b;->a()Lcom/bytedance/apm/perf/traffic/b;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public clear()V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm/perf/traffic/b;->f:Ljava/util/Map;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/perf/traffic/b;->g:Ljava/util/Map;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    :cond_1
    iget-object v0, p0, Lcom/bytedance/apm/perf/traffic/b;->h:Ljava/util/Map;

    if-eqz v0, :cond_2

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    :cond_2
    iget-object v0, p0, Lcom/bytedance/apm/perf/traffic/b;->i:Ljava/util/Map;

    if-eqz v0, :cond_3

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    :cond_3
    iget-object v0, p0, Lcom/bytedance/apm/perf/traffic/b;->j:Ljava/util/Map;

    if-eqz v0, :cond_4

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    :cond_4
    iget-object v0, p0, Lcom/bytedance/apm/perf/traffic/b;->l:Lcom/bytedance/apm/util/ak;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Lcom/bytedance/apm/util/ak;->clear()V

    :cond_5
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/bytedance/apm/perf/traffic/b;->m:J

    return-void
.end method

.method public clearCustomMetricStats(Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/perf/traffic/b;->n:Ljava/util/Map;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public getBizIntervalTotalBytes()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/perf/traffic/b;->m:J

    return-wide v0
.end method

.method public getBizMobileBackTraffic()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/bytedance/apm/perf/traffic/b$a;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/apm/perf/traffic/b;->i:Ljava/util/Map;

    return-object v0
.end method

.method public getBizMobileFrontTraffic()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/bytedance/apm/perf/traffic/b$a;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/apm/perf/traffic/b;->j:Ljava/util/Map;

    return-object v0
.end method

.method public getBizTraffic()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/bytedance/apm/perf/traffic/b$a;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/apm/perf/traffic/b;->f:Ljava/util/Map;

    return-object v0
.end method

.method public getBizWifiBackTraffic()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/bytedance/apm/perf/traffic/b$a;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/apm/perf/traffic/b;->g:Ljava/util/Map;

    return-object v0
.end method

.method public getBizWifiFrontTraffic()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/bytedance/apm/perf/traffic/b$a;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/apm/perf/traffic/b;->h:Ljava/util/Map;

    return-object v0
.end method

.method public getCustomMetricBizStats(Ljava/lang/String;)Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/bytedance/apm/perf/traffic/b$a;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/apm/perf/traffic/b;->n:Ljava/util/Map;

    if-eqz v0, :cond_1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/perf/traffic/b;->n:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    return-object p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getTopPathTraffic()Lcom/bytedance/apm/util/ak;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/bytedance/apm/util/ak<",
            "Lcom/bytedance/apm/perf/traffic/i;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/apm/perf/traffic/b;->l:Lcom/bytedance/apm/util/ak;

    return-object v0
.end method

.method public getTotalBizTraffic()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/bytedance/apm/perf/traffic/b$a;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/apm/perf/traffic/b;->k:Ljava/util/Map;

    return-object v0
.end method

.method public httpApiTrafficStats(Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 9

    const-string v0, "request_log"

    iget-boolean v1, p0, Lcom/bytedance/apm/perf/traffic/b;->d:Z

    if-nez v1, :cond_0

    return-void

    :cond_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_8

    if-eqz p2, :cond_8

    invoke-virtual {p2}, Lorg/json/JSONObject;->length()I

    move-result v1

    if-nez v1, :cond_1

    goto/16 :goto_1

    :cond_1
    :try_start_0
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2

    return-void

    :cond_2
    const-string v2, "net_consume_type"

    const-string v3, "ttnet"

    invoke-virtual {p2, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    if-nez v3, :cond_3

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    :cond_3
    const-string p2, "response"

    invoke-virtual {v3, p2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    if-eqz p2, :cond_4

    const-string v0, "received_bytes"

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v3

    const-string v0, "sent_bytes"

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v5

    add-long/2addr v3, v5

    goto :goto_0

    :cond_4
    const-wide/16 v3, 0x0

    :goto_0
    iget-wide v5, p0, Lcom/bytedance/apm/perf/traffic/b;->m:J

    add-long/2addr v5, v3

    iput-wide v5, p0, Lcom/bytedance/apm/perf/traffic/b;->m:J

    long-to-double v5, v3

    iget-wide v7, p0, Lcom/bytedance/apm/perf/traffic/b;->o:D

    cmpl-double p2, v5, v7

    if-lez p2, :cond_6

    iget-object p2, p0, Lcom/bytedance/apm/perf/traffic/b;->l:Lcom/bytedance/apm/util/ak;

    if-nez p2, :cond_5

    new-instance p2, Lcom/bytedance/apm/util/ak;

    const/16 v0, 0x1e

    invoke-direct {p2, v0}, Lcom/bytedance/apm/util/ak;-><init>(I)V

    iput-object p2, p0, Lcom/bytedance/apm/perf/traffic/b;->l:Lcom/bytedance/apm/util/ak;

    :cond_5
    iget-object p2, p0, Lcom/bytedance/apm/perf/traffic/b;->l:Lcom/bytedance/apm/util/ak;

    new-instance v0, Lcom/bytedance/apm/perf/traffic/i;

    invoke-direct {v0, v1, v3, v4, v2}, Lcom/bytedance/apm/perf/traffic/i;-><init>(Ljava/lang/String;JLjava/lang/String;)V

    invoke-virtual {p2, v0}, Lcom/bytedance/apm/util/ak;->add(Ljava/lang/Comparable;)V

    :cond_6
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2
    :try_end_0
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p2, :cond_7

    :try_start_1
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    invoke-virtual {p2}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object p2

    invoke-virtual {p2}, Landroid/net/Uri$Builder;->clearQuery()Landroid/net/Uri$Builder;

    move-result-object p2

    invoke-virtual {p2}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object p2

    invoke-virtual {p2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/net/MalformedURLException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catch_0
    :cond_7
    :try_start_2
    invoke-direct {p0, v2, v3, v4, p1}, Lcom/bytedance/apm/perf/traffic/b;->a(Ljava/lang/String;JLjava/lang/String;)V

    invoke-static {}, Lcom/bytedance/apm/perf/traffic/d;->getInstance()Lcom/bytedance/apm/perf/traffic/d;

    move-result-object p1

    invoke-virtual {p1, v3, v4, v1, v2}, Lcom/bytedance/apm/perf/traffic/d;->add(JLjava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/net/MalformedURLException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catch_1
    :catchall_0
    :cond_8
    :goto_1
    return-void
.end method

.method public httpImageApiTrafficStats(Lorg/json/JSONObject;)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    return-void
.end method

.method public initCustomMetricBizTrafficStats(Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm/perf/traffic/b;->n:Ljava/util/Map;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/perf/traffic/b;->n:Ljava/util/Map;

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/perf/traffic/b;->n:Ljava/util/Map;

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public setAlogRecordThreshold(D)V
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/perf/traffic/b;->p:D

    return-void
.end method

.method public setSingleRequestTrafficThresholdBytes(D)V
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/perf/traffic/b;->o:D

    return-void
.end method

.method public start()V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/bytedance/apm/perf/traffic/b;->a(Z)V

    invoke-direct {p0, v0}, Lcom/bytedance/apm/perf/traffic/b;->b(Z)V

    invoke-direct {p0}, Lcom/bytedance/apm/perf/traffic/b;->a()V

    invoke-direct {p0}, Lcom/bytedance/apm/perf/traffic/b;->b()V

    return-void
.end method

.method public trafficStats(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    .locals 17

    move-object/from16 v6, p0

    move-wide/from16 v7, p1

    iget-boolean v0, v6, Lcom/bytedance/apm/perf/traffic/b;->d:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v9

    new-instance v10, Lcom/bytedance/apm/perf/traffic/b$3;

    move-object v0, v10

    move-object/from16 v1, p0

    move-object/from16 v2, p4

    move-wide/from16 v3, p1

    move-object/from16 v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/bytedance/apm/perf/traffic/b$3;-><init>(Lcom/bytedance/apm/perf/traffic/b;Ljava/lang/String;JLjava/lang/String;)V

    invoke-virtual {v9, v10}, Lcom/bytedance/apm/thread/b;->post(Ljava/lang/Runnable;)V

    iget-boolean v0, v6, Lcom/bytedance/apm/perf/traffic/b;->e:Z

    const-string v3, "BizTrafficStats"

    const/4 v4, 0x3

    const/4 v5, 0x2

    const/4 v9, 0x1

    const/4 v10, 0x0

    const/4 v11, 0x6

    const-string v12, "trafficBytes: %d, sourceId: %s, business: %s, scene: %s, extraStatus: %s, extraLog: %s"

    const-string v13, ""

    if-eqz v0, :cond_4

    long-to-double v14, v7

    iget-wide v1, v6, Lcom/bytedance/apm/perf/traffic/b;->p:D

    cmpl-double v16, v14, v1

    if-lez v16, :cond_4

    new-array v1, v11, [Ljava/lang/Object;

    invoke-static/range {p1 .. p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    aput-object v2, v1, v10

    aput-object p3, v1, v9

    aput-object p4, v1, v5

    if-nez p5, :cond_1

    move-object v2, v13

    goto :goto_0

    :cond_1
    move-object/from16 v2, p5

    :goto_0
    aput-object v2, v1, v4

    if-nez p6, :cond_2

    move-object v2, v13

    goto :goto_1

    :cond_2
    invoke-virtual/range {p6 .. p6}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_1
    const/4 v14, 0x4

    aput-object v2, v1, v14

    if-nez p7, :cond_3

    move-object v2, v13

    goto :goto_2

    :cond_3
    invoke-virtual/range {p7 .. p7}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_2
    const/4 v0, 0x5

    aput-object v2, v1, v0

    invoke-static {v12, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Lcom/bytedance/apm/logging/a;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result v1

    if-eqz v1, :cond_8

    new-array v1, v11, [Ljava/lang/Object;

    invoke-static/range {p1 .. p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    aput-object v2, v1, v10

    aput-object p3, v1, v9

    aput-object p4, v1, v5

    if-nez p5, :cond_5

    move-object v2, v13

    goto :goto_3

    :cond_5
    move-object/from16 v2, p5

    :goto_3
    aput-object v2, v1, v4

    if-nez p6, :cond_6

    move-object v2, v13

    goto :goto_4

    :cond_6
    invoke-virtual/range {p6 .. p6}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_4
    const/4 v4, 0x4

    aput-object v2, v1, v4

    if-nez p7, :cond_7

    goto :goto_5

    :cond_7
    invoke-virtual/range {p7 .. p7}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v13

    :goto_5
    const/4 v0, 0x5

    aput-object v13, v1, v0

    invoke-static {v12, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_8
    iget-wide v0, v6, Lcom/bytedance/apm/perf/traffic/b;->m:J

    add-long/2addr v0, v7

    iput-wide v0, v6, Lcom/bytedance/apm/perf/traffic/b;->m:J

    return-void
.end method
