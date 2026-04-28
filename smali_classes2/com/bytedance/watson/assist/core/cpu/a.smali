.class public Lcom/bytedance/watson/assist/core/cpu/a;
.super Lcom/bytedance/watson/assist/core/b;
.source "CpuInfoManager.java"


# static fields
.field private static final c:I = 0x5


# instance fields
.field private d:Z

.field private e:Lcom/bytedance/watson/assist/file/e;

.field private f:Lcom/bytedance/watson/assist/core/cpu/d;

.field private g:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Lcom/bytedance/watson/assist/file/e;",
            ">;"
        }
    .end annotation
.end field

.field private h:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Lcom/bytedance/watson/assist/core/cpu/d;",
            ">;"
        }
    .end annotation
.end field

.field private i:Lcom/bytedance/watson/assist/file/f;

.field private j:Lcom/bytedance/watson/assist/core/cpu/b;

.field private k:Lcom/bytedance/watson/assist/file/c;

.field private l:Lcom/bytedance/watson/assist/core/cpu/c;

.field private m:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Lcom/bytedance/watson/assist/file/d;",
            ">;"
        }
    .end annotation
.end field

.field private n:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Lcom/bytedance/watson/assist/core/cpu/e;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/bytedance/watson/assist/api/c;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/bytedance/watson/assist/core/b;-><init>(Landroid/content/Context;Lcom/bytedance/watson/assist/api/c;)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/bytedance/watson/assist/core/cpu/a;->d:Z

    new-instance p1, Lcom/bytedance/watson/assist/file/e;

    invoke-direct {p1}, Lcom/bytedance/watson/assist/file/e;-><init>()V

    iput-object p1, p0, Lcom/bytedance/watson/assist/core/cpu/a;->e:Lcom/bytedance/watson/assist/file/e;

    new-instance p1, Lcom/bytedance/watson/assist/core/cpu/d;

    invoke-direct {p1}, Lcom/bytedance/watson/assist/core/cpu/d;-><init>()V

    iput-object p1, p0, Lcom/bytedance/watson/assist/core/cpu/a;->f:Lcom/bytedance/watson/assist/core/cpu/d;

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/bytedance/watson/assist/core/cpu/a;->g:Ljava/util/Map;

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/bytedance/watson/assist/core/cpu/a;->h:Ljava/util/Map;

    new-instance p1, Lcom/bytedance/watson/assist/file/f;

    invoke-direct {p1}, Lcom/bytedance/watson/assist/file/f;-><init>()V

    iput-object p1, p0, Lcom/bytedance/watson/assist/core/cpu/a;->i:Lcom/bytedance/watson/assist/file/f;

    new-instance p1, Lcom/bytedance/watson/assist/core/cpu/b;

    invoke-direct {p1}, Lcom/bytedance/watson/assist/core/cpu/b;-><init>()V

    iput-object p1, p0, Lcom/bytedance/watson/assist/core/cpu/a;->j:Lcom/bytedance/watson/assist/core/cpu/b;

    new-instance p1, Lcom/bytedance/watson/assist/file/c;

    invoke-direct {p1}, Lcom/bytedance/watson/assist/file/c;-><init>()V

    iput-object p1, p0, Lcom/bytedance/watson/assist/core/cpu/a;->k:Lcom/bytedance/watson/assist/file/c;

    new-instance p1, Lcom/bytedance/watson/assist/core/cpu/c;

    invoke-direct {p1}, Lcom/bytedance/watson/assist/core/cpu/c;-><init>()V

    iput-object p1, p0, Lcom/bytedance/watson/assist/core/cpu/a;->l:Lcom/bytedance/watson/assist/core/cpu/c;

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/bytedance/watson/assist/core/cpu/a;->m:Ljava/util/Map;

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/bytedance/watson/assist/core/cpu/a;->n:Ljava/util/Map;

    return-void
.end method

.method private a(Ljava/util/List;)Lcom/bytedance/watson/assist/api/c$b;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;>;)",
            "Lcom/bytedance/watson/assist/api/c$b;"
        }
    .end annotation

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/bytedance/watson/assist/core/cpu/a;->a(I)Z

    move-result v0

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {p0, v1}, Lcom/bytedance/watson/assist/core/cpu/a;->b(I)Z

    move-result v1

    new-instance v2, Lcom/bytedance/watson/assist/api/c$b;

    invoke-direct {v2}, Lcom/bytedance/watson/assist/api/c$b;-><init>()V

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v3, 0x0

    const/4 v4, 0x0

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    if-eqz v5, :cond_0

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v6

    const/4 v7, 0x5

    if-ge v6, v7, :cond_1

    goto :goto_0

    :cond_1
    const/4 v6, 0x4

    const/4 v7, 0x3

    const/4 v8, 0x2

    const/4 v9, 0x1

    if-nez v4, :cond_2

    invoke-interface {v5, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    int-to-float v10, v10

    iput v10, v2, Lcom/bytedance/watson/assist/api/c$b;->smallCoreLow:F

    invoke-interface {v5, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    int-to-float v10, v10

    iput v10, v2, Lcom/bytedance/watson/assist/api/c$b;->smallCoreMidLow:F

    invoke-interface {v5, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    int-to-float v10, v10

    iput v10, v2, Lcom/bytedance/watson/assist/api/c$b;->smallCoreMidHigh:F

    invoke-interface {v5, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    int-to-float v10, v10

    iput v10, v2, Lcom/bytedance/watson/assist/api/c$b;->smallCoreHigh:F

    invoke-interface {v5, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    int-to-float v10, v10

    iput v10, v2, Lcom/bytedance/watson/assist/api/c$b;->smallCoreLow:F

    iput v10, v2, Lcom/bytedance/watson/assist/api/c$b;->smallCoreSum:F

    :cond_2
    if-ne v4, v9, :cond_3

    if-eqz v1, :cond_3

    invoke-interface {v5, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    int-to-float v10, v10

    iput v10, v2, Lcom/bytedance/watson/assist/api/c$b;->middleCoreLow:F

    invoke-interface {v5, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    int-to-float v10, v10

    iput v10, v2, Lcom/bytedance/watson/assist/api/c$b;->middleCoreMidLow:F

    invoke-interface {v5, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    int-to-float v10, v10

    iput v10, v2, Lcom/bytedance/watson/assist/api/c$b;->middleCoreMidHigh:F

    invoke-interface {v5, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    int-to-float v10, v10

    iput v10, v2, Lcom/bytedance/watson/assist/api/c$b;->middleCoreHigh:F

    invoke-interface {v5, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    int-to-float v10, v10

    iput v10, v2, Lcom/bytedance/watson/assist/api/c$b;->middleCoreSum:F

    :cond_3
    if-ne v4, v9, :cond_4

    if-eqz v0, :cond_4

    const/4 v10, 0x0

    iput v10, v2, Lcom/bytedance/watson/assist/api/c$b;->middleCoreLow:F

    iput v10, v2, Lcom/bytedance/watson/assist/api/c$b;->middleCoreMidLow:F

    iput v10, v2, Lcom/bytedance/watson/assist/api/c$b;->middleCoreMidHigh:F

    iput v10, v2, Lcom/bytedance/watson/assist/api/c$b;->middleCoreHigh:F

    iput v10, v2, Lcom/bytedance/watson/assist/api/c$b;->middleCoreSum:F

    invoke-interface {v5, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    int-to-float v10, v10

    iput v10, v2, Lcom/bytedance/watson/assist/api/c$b;->bigCoreLow:F

    invoke-interface {v5, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    int-to-float v10, v10

    iput v10, v2, Lcom/bytedance/watson/assist/api/c$b;->bigCoreMidLow:F

    invoke-interface {v5, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    int-to-float v10, v10

    iput v10, v2, Lcom/bytedance/watson/assist/api/c$b;->bigCoreMidHigh:F

    invoke-interface {v5, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    int-to-float v10, v10

    iput v10, v2, Lcom/bytedance/watson/assist/api/c$b;->bigCoreHigh:F

    invoke-interface {v5, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    int-to-float v10, v10

    iput v10, v2, Lcom/bytedance/watson/assist/api/c$b;->bigCoreSum:F

    :cond_4
    if-ne v4, v8, :cond_5

    if-eqz v1, :cond_5

    invoke-interface {v5, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    int-to-float v10, v10

    iput v10, v2, Lcom/bytedance/watson/assist/api/c$b;->bigCoreLow:F

    invoke-interface {v5, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    int-to-float v9, v9

    iput v9, v2, Lcom/bytedance/watson/assist/api/c$b;->bigCoreMidLow:F

    invoke-interface {v5, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    int-to-float v8, v8

    iput v8, v2, Lcom/bytedance/watson/assist/api/c$b;->bigCoreMidHigh:F

    invoke-interface {v5, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    int-to-float v7, v7

    iput v7, v2, Lcom/bytedance/watson/assist/api/c$b;->bigCoreHigh:F

    invoke-interface {v5, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    int-to-float v5, v5

    iput v5, v2, Lcom/bytedance/watson/assist/api/c$b;->bigCoreSum:F

    :cond_5
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_0

    :cond_6
    return-object v2
.end method

.method private a(Ljava/util/List;J)Ljava/util/List;
    .locals 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/Long;",
            "Ljava/lang/Long;",
            ">;>;J)",
            "Ljava/util/List<",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation

    move-wide/from16 v0, p2

    if-eqz p1, :cond_7

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gtz v4, :cond_0

    goto/16 :goto_3

    :cond_0
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_6

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/LinkedHashMap;

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v6}, Ljava/util/LinkedHashMap;->size()I

    move-result v8

    div-int/lit8 v8, v8, 0x4

    invoke-virtual {v6}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    const/4 v9, 0x0

    move-wide v11, v2

    move-wide v13, v11

    const/4 v10, 0x0

    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    const-wide/high16 v16, 0x4059000000000000L    # 100.0

    if-eqz v15, :cond_5

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/util/Map$Entry;

    invoke-interface {v15}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v18

    check-cast v18, Ljava/lang/Long;

    invoke-interface {v15}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/Long;

    if-eqz v18, :cond_4

    if-nez v15, :cond_1

    goto :goto_2

    :cond_1
    invoke-virtual {v15}, Ljava/lang/Long;->longValue()J

    move-result-wide v18

    add-long v13, v13, v18

    const/4 v2, 0x3

    if-ge v9, v2, :cond_3

    if-ge v10, v8, :cond_2

    invoke-virtual {v15}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    add-long/2addr v11, v2

    add-int/lit8 v10, v10, 0x1

    goto :goto_2

    :cond_2
    long-to-double v2, v11

    long-to-double v10, v0

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {v10, v11}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v2, v10

    mul-double v2, v2, v16

    double-to-int v2, v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v7, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-virtual {v15}, Ljava/lang/Long;->longValue()J

    move-result-wide v11

    add-int/lit8 v9, v9, 0x1

    const/4 v10, 0x1

    goto :goto_2

    :cond_3
    if-ne v9, v2, :cond_4

    invoke-virtual {v15}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    add-long/2addr v11, v2

    :cond_4
    :goto_2
    const-wide/16 v2, 0x0

    goto :goto_1

    :cond_5
    long-to-double v2, v11

    long-to-double v8, v0

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {v8, v9}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v2, v8

    mul-double v2, v2, v16

    double-to-int v2, v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v7, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    long-to-double v2, v13

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {v8, v9}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v2, v8

    mul-double v2, v2, v16

    double-to-int v2, v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v7, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-interface {v4, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-wide/16 v2, 0x0

    goto/16 :goto_0

    :cond_6
    return-object v4

    :cond_7
    :goto_3
    const/4 v0, 0x0

    return-object v0
.end method

.method private a()V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/watson/assist/core/cpu/a;->f:Lcom/bytedance/watson/assist/core/cpu/d;

    invoke-virtual {v0}, Lcom/bytedance/watson/assist/core/cpu/d;->reset()V

    iget-object v0, p0, Lcom/bytedance/watson/assist/core/cpu/a;->g:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    iget-object v0, p0, Lcom/bytedance/watson/assist/core/cpu/a;->h:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    iget-object v0, p0, Lcom/bytedance/watson/assist/core/cpu/a;->j:Lcom/bytedance/watson/assist/core/cpu/b;

    invoke-virtual {v0}, Lcom/bytedance/watson/assist/core/cpu/b;->reset()V

    iget-object v0, p0, Lcom/bytedance/watson/assist/core/cpu/a;->l:Lcom/bytedance/watson/assist/core/cpu/c;

    invoke-virtual {v0}, Lcom/bytedance/watson/assist/core/cpu/c;->reset()V

    iget-object v0, p0, Lcom/bytedance/watson/assist/core/cpu/a;->m:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    iget-object v0, p0, Lcom/bytedance/watson/assist/core/cpu/a;->n:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    return-void
.end method

.method private a(I)Z
    .locals 1

    const/4 v0, 0x2

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private b(I)Z
    .locals 1

    const/4 v0, 0x3

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method


# virtual methods
.method public end()V
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/watson/assist/core/cpu/a;->d:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/watson/assist/core/cpu/a;->d:Z

    invoke-direct {p0}, Lcom/bytedance/watson/assist/core/cpu/a;->a()V

    :cond_0
    return-void
.end method

.method public getProcCpuTimeDetail()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/Long;",
            "Ljava/lang/Long;",
            ">;>;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/watson/assist/core/cpu/a;->f:Lcom/bytedance/watson/assist/core/cpu/d;

    invoke-virtual {v0}, Lcom/bytedance/watson/assist/core/cpu/d;->getFreqMergeTimeMapList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getProcCpuUsage()D
    .locals 2

    iget-object v0, p0, Lcom/bytedance/watson/assist/core/cpu/a;->b:Lcom/bytedance/watson/assist/api/c;

    invoke-interface {v0}, Lcom/bytedance/watson/assist/api/c;->getConfig()Lcom/bytedance/watson/assist/api/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/watson/assist/api/a;->isEnableCpuUsageStat()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/watson/assist/core/cpu/a;->l:Lcom/bytedance/watson/assist/core/cpu/c;

    invoke-virtual {v0}, Lcom/bytedance/watson/assist/core/cpu/c;->getCpuUsage()D

    move-result-wide v0

    return-wide v0

    :cond_0
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public getProcessCpuTimeFreqPercent()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/watson/assist/core/cpu/a;->f:Lcom/bytedance/watson/assist/core/cpu/d;

    invoke-virtual {v0}, Lcom/bytedance/watson/assist/core/cpu/d;->getFreqMergeTimeMapList()Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/watson/assist/core/cpu/a;->f:Lcom/bytedance/watson/assist/core/cpu/d;

    invoke-virtual {v1}, Lcom/bytedance/watson/assist/core/cpu/d;->getTotalMergeDeltaCpuTime()J

    move-result-wide v1

    invoke-direct {p0, v0, v1, v2}, Lcom/bytedance/watson/assist/core/cpu/a;->a(Ljava/util/List;J)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getProcessCpuTimePercent()Lcom/bytedance/watson/assist/api/c$b;
    .locals 1

    invoke-virtual {p0}, Lcom/bytedance/watson/assist/core/cpu/a;->getProcessCpuTimeFreqPercent()Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/bytedance/watson/assist/core/cpu/a;->a(Ljava/util/List;)Lcom/bytedance/watson/assist/api/c$b;

    move-result-object v0

    return-object v0
.end method

.method public getThreadCpuTimeDetail(I)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/Long;",
            "Ljava/lang/Long;",
            ">;>;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/watson/assist/core/cpu/a;->h:Ljava/util/Map;

    int-to-long v1, p1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/bytedance/watson/assist/core/cpu/d;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/bytedance/watson/assist/core/cpu/d;->getFreqDeltaTimeMapList()Ljava/util/List;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getThreadCpuTimeFreqPercent(I)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/watson/assist/core/cpu/a;->h:Ljava/util/Map;

    int-to-long v1, p1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/bytedance/watson/assist/core/cpu/d;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/bytedance/watson/assist/core/cpu/d;->getFreqDeltaTimeMapList()Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1}, Lcom/bytedance/watson/assist/core/cpu/d;->getTotalDeltaCpuTime()J

    move-result-wide v1

    invoke-direct {p0, v0, v1, v2}, Lcom/bytedance/watson/assist/core/cpu/a;->a(Ljava/util/List;J)Ljava/util/List;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getThreadCpuUsage(I)D
    .locals 3

    iget-object v0, p0, Lcom/bytedance/watson/assist/core/cpu/a;->b:Lcom/bytedance/watson/assist/api/c;

    invoke-interface {v0}, Lcom/bytedance/watson/assist/api/c;->getConfig()Lcom/bytedance/watson/assist/api/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/watson/assist/api/a;->isEnableCpuUsageStat()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/watson/assist/core/cpu/a;->n:Ljava/util/Map;

    int-to-long v1, p1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/bytedance/watson/assist/core/cpu/e;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/bytedance/watson/assist/core/cpu/e;->getCpuUsage()D

    move-result-wide v0

    return-wide v0

    :cond_0
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public refresh()V
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/watson/assist/core/cpu/a;->d:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/watson/assist/core/cpu/a;->b:Lcom/bytedance/watson/assist/api/c;

    invoke-interface {v0}, Lcom/bytedance/watson/assist/api/c;->getConfig()Lcom/bytedance/watson/assist/api/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/watson/assist/api/a;->isEnableCpuUsageStat()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/bytedance/watson/assist/core/cpu/a;->refreshCpuUsageStat()V

    :cond_0
    invoke-virtual {p0}, Lcom/bytedance/watson/assist/core/cpu/a;->refreshCpuFreqStat()V

    :cond_1
    return-void
.end method

.method public refreshCpuFreqStat()V
    .locals 8

    iget-object v0, p0, Lcom/bytedance/watson/assist/core/cpu/a;->b:Lcom/bytedance/watson/assist/api/c;

    invoke-interface {v0}, Lcom/bytedance/watson/assist/api/c;->getConfig()Lcom/bytedance/watson/assist/api/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/watson/assist/api/a;->isEnableProcessTimeFreqPercent()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/watson/assist/core/cpu/a;->e:Lcom/bytedance/watson/assist/file/e;

    invoke-virtual {v0}, Lcom/bytedance/watson/assist/file/e;->refresh()Lcom/bytedance/watson/assist/file/b;

    move-result-object v0

    check-cast v0, Lcom/bytedance/watson/assist/core/cpu/d;

    iget-object v1, p0, Lcom/bytedance/watson/assist/core/cpu/a;->f:Lcom/bytedance/watson/assist/core/cpu/d;

    invoke-virtual {v0, v1}, Lcom/bytedance/watson/assist/core/cpu/d;->calculateDelta(Lcom/bytedance/watson/assist/file/b;)V

    iput-object v0, p0, Lcom/bytedance/watson/assist/core/cpu/a;->f:Lcom/bytedance/watson/assist/core/cpu/d;

    :cond_0
    invoke-static {}, Lcom/bytedance/watson/assist/utils/d;->threadListFromProcFs()Ljava/util/ArrayList;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    iget-object v4, p0, Lcom/bytedance/watson/assist/core/cpu/a;->g:Ljava/util/Map;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/bytedance/watson/assist/file/e;

    if-nez v4, :cond_1

    new-instance v4, Lcom/bytedance/watson/assist/file/e;

    long-to-int v5, v2

    invoke-direct {v4, v5}, Lcom/bytedance/watson/assist/file/e;-><init>(I)V

    iget-object v5, p0, Lcom/bytedance/watson/assist/core/cpu/a;->g:Ljava/util/Map;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v5, v6, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    invoke-virtual {v4}, Lcom/bytedance/watson/assist/file/e;->refresh()Lcom/bytedance/watson/assist/file/b;

    move-result-object v4

    check-cast v4, Lcom/bytedance/watson/assist/core/cpu/d;

    move-object v5, v4

    check-cast v5, Lcom/bytedance/watson/assist/core/cpu/d;

    if-nez v4, :cond_2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "remove tid : "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/bytedance/watson/assist/utils/b;->d(Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    iget-object v5, p0, Lcom/bytedance/watson/assist/core/cpu/a;->h:Ljava/util/Map;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/bytedance/watson/assist/core/cpu/d;

    invoke-virtual {v4, v5}, Lcom/bytedance/watson/assist/core/cpu/d;->calculateDelta(Lcom/bytedance/watson/assist/file/b;)V

    iget-object v5, p0, Lcom/bytedance/watson/assist/core/cpu/a;->h:Ljava/util/Map;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v5, v6, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v5, p0, Lcom/bytedance/watson/assist/core/cpu/a;->b:Lcom/bytedance/watson/assist/api/c;

    invoke-interface {v5}, Lcom/bytedance/watson/assist/api/c;->getConfig()Lcom/bytedance/watson/assist/api/a;

    move-result-object v5

    invoke-virtual {v5}, Lcom/bytedance/watson/assist/api/a;->isEnableProcessTimeFreqPercent()Z

    move-result v5

    if-eqz v5, :cond_3

    iget-object v5, p0, Lcom/bytedance/watson/assist/core/cpu/a;->f:Lcom/bytedance/watson/assist/core/cpu/d;

    invoke-virtual {v5, v4}, Lcom/bytedance/watson/assist/core/cpu/d;->merge(Lcom/bytedance/watson/assist/file/b;)V

    :cond_3
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "current tid "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v7, " stat : "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/bytedance/watson/assist/utils/b;->d(Ljava/lang/String;)V

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, " delta : "

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Lcom/bytedance/watson/assist/core/cpu/d;->getTotalDeltaCpuTime()J

    move-result-wide v2

    invoke-virtual {v5, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/bytedance/watson/assist/utils/b;->d(Ljava/lang/String;)V

    goto/16 :goto_0

    :cond_4
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    iget-object v3, p0, Lcom/bytedance/watson/assist/core/cpu/a;->g:Ljava/util/Map;

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v3, p0, Lcom/bytedance/watson/assist/core/cpu/a;->h:Ljava/util/Map;

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v3, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_5
    return-void
.end method

.method public refreshCpuUsageStat()V
    .locals 11

    iget-object v0, p0, Lcom/bytedance/watson/assist/core/cpu/a;->i:Lcom/bytedance/watson/assist/file/f;

    invoke-virtual {v0}, Lcom/bytedance/watson/assist/file/f;->refresh()Lcom/bytedance/watson/assist/file/b;

    move-result-object v0

    check-cast v0, Lcom/bytedance/watson/assist/core/cpu/b;

    iget-object v1, p0, Lcom/bytedance/watson/assist/core/cpu/a;->j:Lcom/bytedance/watson/assist/core/cpu/b;

    invoke-virtual {v0, v1}, Lcom/bytedance/watson/assist/core/cpu/b;->calculateDelta(Lcom/bytedance/watson/assist/file/b;)V

    invoke-virtual {v0}, Lcom/bytedance/watson/assist/core/cpu/b;->getDeltaCpuTime()J

    move-result-wide v1

    iget-object v3, p0, Lcom/bytedance/watson/assist/core/cpu/a;->k:Lcom/bytedance/watson/assist/file/c;

    invoke-virtual {v3}, Lcom/bytedance/watson/assist/file/c;->refresh()Lcom/bytedance/watson/assist/file/b;

    move-result-object v3

    check-cast v3, Lcom/bytedance/watson/assist/core/cpu/c;

    iget-object v4, p0, Lcom/bytedance/watson/assist/core/cpu/a;->l:Lcom/bytedance/watson/assist/core/cpu/c;

    invoke-virtual {v3, v4}, Lcom/bytedance/watson/assist/core/cpu/c;->calculateDelta(Lcom/bytedance/watson/assist/file/b;)V

    invoke-virtual {v3, v1, v2}, Lcom/bytedance/watson/assist/core/cpu/c;->setCpuUsage(J)V

    invoke-static {}, Lcom/bytedance/watson/assist/utils/d;->threadListFromProcFs()Ljava/util/ArrayList;

    move-result-object v4

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Long;

    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    iget-object v8, p0, Lcom/bytedance/watson/assist/core/cpu/a;->m:Ljava/util/Map;

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-interface {v8, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/bytedance/watson/assist/file/d;

    if-nez v8, :cond_0

    new-instance v8, Lcom/bytedance/watson/assist/file/d;

    invoke-direct {v8, v6, v7}, Lcom/bytedance/watson/assist/file/d;-><init>(J)V

    iget-object v9, p0, Lcom/bytedance/watson/assist/core/cpu/a;->m:Ljava/util/Map;

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    invoke-interface {v9, v10, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    invoke-virtual {v8}, Lcom/bytedance/watson/assist/file/d;->refresh()Lcom/bytedance/watson/assist/file/b;

    move-result-object v8

    check-cast v8, Lcom/bytedance/watson/assist/core/cpu/e;

    move-object v9, v8

    check-cast v9, Lcom/bytedance/watson/assist/core/cpu/e;

    if-nez v8, :cond_1

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    iget-object v9, p0, Lcom/bytedance/watson/assist/core/cpu/a;->n:Ljava/util/Map;

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    invoke-interface {v9, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/bytedance/watson/assist/core/cpu/e;

    invoke-virtual {v8, v9}, Lcom/bytedance/watson/assist/core/cpu/e;->calculateDelta(Lcom/bytedance/watson/assist/file/b;)V

    invoke-virtual {v8, v1, v2}, Lcom/bytedance/watson/assist/core/cpu/e;->setCpuUsage(J)V

    iget-object v9, p0, Lcom/bytedance/watson/assist/core/cpu/a;->n:Ljava/util/Map;

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v9, v6, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "current tid stat : "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/bytedance/watson/assist/utils/b;->d(Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    iget-object v2, p0, Lcom/bytedance/watson/assist/core/cpu/a;->m:Ljava/util/Map;

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v2, v6}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v2, p0, Lcom/bytedance/watson/assist/core/cpu/a;->n:Ljava/util/Map;

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_3
    iput-object v0, p0, Lcom/bytedance/watson/assist/core/cpu/a;->j:Lcom/bytedance/watson/assist/core/cpu/b;

    iput-object v3, p0, Lcom/bytedance/watson/assist/core/cpu/a;->l:Lcom/bytedance/watson/assist/core/cpu/c;

    return-void
.end method

.method public start()V
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/watson/assist/core/cpu/a;->d:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/watson/assist/core/cpu/a;->d:Z

    invoke-virtual {p0}, Lcom/bytedance/watson/assist/core/cpu/a;->refresh()V

    :cond_0
    return-void
.end method
