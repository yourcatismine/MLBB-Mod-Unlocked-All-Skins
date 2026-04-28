.class public Lcom/qiniu/droid/shortvideo/j/e;
.super Ljava/lang/Object;
.source "ImageTrack.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/qiniu/droid/shortvideo/j/e$c;
    }
.end annotation


# instance fields
.field private a:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;",
            ">;"
        }
    .end annotation
.end field

.field private b:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/util/Pair<",
            "Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;",
            "Landroid/util/Pair<",
            "Ljava/lang/Long;",
            "Ljava/lang/Long;",
            ">;>;>;"
        }
    .end annotation
.end field

.field private c:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;",
            "Lcom/qiniu/droid/shortvideo/j/d;",
            ">;"
        }
    .end annotation
.end field

.field private d:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/qiniu/droid/shortvideo/j/e$c;",
            ">;"
        }
    .end annotation
.end field

.field private e:Lcom/qiniu/droid/shortvideo/j/a;

.field private f:Lcom/qiniu/droid/shortvideo/i/e;

.field private g:Lcom/qiniu/droid/shortvideo/j/e$c;

.field private h:J

.field private i:I

.field private j:I

.field private k:I


# direct methods
.method public constructor <init>()V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/j/e;->a:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/j/e;->b:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/j/e;->c:Ljava/util/Map;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/j/e;->d:Ljava/util/ArrayList;

    new-instance v0, Lcom/qiniu/droid/shortvideo/j/a;

    invoke-direct {v0}, Lcom/qiniu/droid/shortvideo/j/a;-><init>()V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/j/e;->e:Lcom/qiniu/droid/shortvideo/j/a;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/j/a;->a(Ljava/lang/Object;Z)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/e;->e:Lcom/qiniu/droid/shortvideo/j/a;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/j/a;->a()V

    const/16 v0, 0x1e

    iput v0, p0, Lcom/qiniu/droid/shortvideo/j/e;->i:I

    return-void
.end method

.method private a(IIJLcom/qiniu/droid/shortvideo/j/e$c;)I
    .locals 3

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/e;->g:Lcom/qiniu/droid/shortvideo/j/e$c;

    if-eq v0, p5, :cond_1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/e;->f:Lcom/qiniu/droid/shortvideo/i/e;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/g/a;->e()V

    :cond_0
    iput-object p5, p0, Lcom/qiniu/droid/shortvideo/j/e;->g:Lcom/qiniu/droid/shortvideo/j/e$c;

    invoke-virtual {p5}, Lcom/qiniu/droid/shortvideo/j/e$c;->c()Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;

    move-result-object v0

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/j/f;->a(Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;)Lcom/qiniu/droid/shortvideo/i/e;

    move-result-object v0

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/j/e;->f:Lcom/qiniu/droid/shortvideo/i/e;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/i/e;->b()V

    :cond_1
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/e;->f:Lcom/qiniu/droid/shortvideo/i/e;

    if-nez v0, :cond_2

    sget-object p2, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string p3, "ImageTrack"

    const-string p4, "Unknown Transition"

    invoke-virtual {p2, p3, p4}, Lcom/qiniu/droid/shortvideo/u/e;->e(Ljava/lang/String;Ljava/lang/String;)V

    return p1

    :cond_2
    iget v1, p0, Lcom/qiniu/droid/shortvideo/j/e;->j:I

    iget v2, p0, Lcom/qiniu/droid/shortvideo/j/e;->k:I

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/g/a;->a(II)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/e;->f:Lcom/qiniu/droid/shortvideo/i/e;

    iget v1, p0, Lcom/qiniu/droid/shortvideo/j/e;->j:I

    iget v2, p0, Lcom/qiniu/droid/shortvideo/j/e;->k:I

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/g/a;->b(II)V

    invoke-virtual {p5}, Lcom/qiniu/droid/shortvideo/j/e$c;->a()J

    move-result-wide v0

    sub-long/2addr p3, v0

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/e;->f:Lcom/qiniu/droid/shortvideo/i/e;

    long-to-float p3, p3

    invoke-virtual {p5}, Lcom/qiniu/droid/shortvideo/j/e$c;->b()J

    move-result-wide v1

    invoke-virtual {p5}, Lcom/qiniu/droid/shortvideo/j/e$c;->a()J

    move-result-wide p4

    sub-long/2addr v1, p4

    long-to-float p4, v1

    div-float/2addr p3, p4

    const/high16 p4, 0x3f800000    # 1.0f

    invoke-static {p3, p4}, Ljava/lang/Math;->min(FF)F

    move-result p3

    invoke-virtual {v0, p3}, Lcom/qiniu/droid/shortvideo/i/e;->a(F)V

    if-lez p2, :cond_3

    iget-object p3, p0, Lcom/qiniu/droid/shortvideo/j/e;->f:Lcom/qiniu/droid/shortvideo/i/e;

    invoke-virtual {p3, p2}, Lcom/qiniu/droid/shortvideo/i/e;->b(I)V

    :cond_3
    iget-object p2, p0, Lcom/qiniu/droid/shortvideo/j/e;->f:Lcom/qiniu/droid/shortvideo/i/e;

    const/4 p3, 0x1

    invoke-virtual {p2, p1, p3}, Lcom/qiniu/droid/shortvideo/g/a;->b(IZ)I

    move-result p1

    return p1
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/j/e;IIJLcom/qiniu/droid/shortvideo/j/e$c;)I
    .locals 0

    invoke-direct/range {p0 .. p5}, Lcom/qiniu/droid/shortvideo/j/e;->a(IIJLcom/qiniu/droid/shortvideo/j/e$c;)I

    move-result p0

    return p0
.end method

.method private a([Lcom/qiniu/droid/shortvideo/j/d;Lcom/qiniu/droid/shortvideo/j/e$c;J)I
    .locals 10

    const/4 v0, 0x1

    new-array v0, v0, [I

    iget-object v8, p0, Lcom/qiniu/droid/shortvideo/j/e;->e:Lcom/qiniu/droid/shortvideo/j/a;

    new-instance v9, Lcom/qiniu/droid/shortvideo/j/e$b;

    move-object v1, v9

    move-object v2, p0

    move-object v3, p2

    move-object v4, v0

    move-object v5, p1

    move-wide v6, p3

    invoke-direct/range {v1 .. v7}, Lcom/qiniu/droid/shortvideo/j/e$b;-><init>(Lcom/qiniu/droid/shortvideo/j/e;Lcom/qiniu/droid/shortvideo/j/e$c;[I[Lcom/qiniu/droid/shortvideo/j/d;J)V

    invoke-virtual {v8, v9}, Lcom/qiniu/droid/shortvideo/j/a;->a(Ljava/lang/Runnable;)V

    const/4 p1, 0x0

    aget p1, v0, p1

    return p1
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/j/e;)Lcom/qiniu/droid/shortvideo/i/e;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/j/e;->f:Lcom/qiniu/droid/shortvideo/i/e;

    return-object p0
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/j/e;Lcom/qiniu/droid/shortvideo/i/e;)Lcom/qiniu/droid/shortvideo/i/e;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/j/e;->f:Lcom/qiniu/droid/shortvideo/i/e;

    return-object p1
.end method

.method private b(J)Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;
    .locals 5

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/e;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/util/Pair;

    iget-object v2, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v2, Landroid/util/Pair;

    iget-object v2, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    cmp-long v4, v2, p1

    if-gtz v4, :cond_0

    iget-object v2, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v2, Landroid/util/Pair;

    iget-object v2, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    cmp-long v4, v2, p1

    if-ltz v4, :cond_0

    iget-object p1, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p1, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;

    return-object p1

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method private c(J)Lcom/qiniu/droid/shortvideo/j/e$c;
    .locals 5

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/e;->d:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/qiniu/droid/shortvideo/j/e$c;

    invoke-virtual {v1}, Lcom/qiniu/droid/shortvideo/j/e$c;->a()J

    move-result-wide v2

    cmp-long v4, v2, p1

    if-gtz v4, :cond_0

    invoke-virtual {v1}, Lcom/qiniu/droid/shortvideo/j/e$c;->b()J

    move-result-wide v2

    cmp-long v4, v2, p1

    if-ltz v4, :cond_0

    return-object v1

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method private e()V
    .locals 18

    move-object/from16 v0, p0

    const-wide/16 v1, 0x0

    iput-wide v1, v0, Lcom/qiniu/droid/shortvideo/j/e;->h:J

    iget-object v3, v0, Lcom/qiniu/droid/shortvideo/j/e;->d:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->clear()V

    const/4 v3, 0x0

    :goto_0
    iget-object v4, v0, Lcom/qiniu/droid/shortvideo/j/e;->a:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v3, v4, :cond_4

    iget-object v4, v0, Lcom/qiniu/droid/shortvideo/j/e;->a:Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;

    iget-object v5, v0, Lcom/qiniu/droid/shortvideo/j/e;->a:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    if-eq v3, v5, :cond_3

    invoke-virtual {v4}, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;->getTransitionTimeMs()J

    move-result-wide v5

    cmp-long v7, v5, v1

    if-nez v7, :cond_0

    goto/16 :goto_1

    :cond_0
    iget-object v5, v0, Lcom/qiniu/droid/shortvideo/j/e;->a:Ljava/util/ArrayList;

    add-int/lit8 v6, v3, 0x1

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;

    invoke-virtual {v4}, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;->getDurationMs()J

    move-result-wide v6

    invoke-virtual {v5}, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;->getDurationMs()J

    move-result-wide v8

    add-long/2addr v6, v8

    const-wide/16 v8, 0x2

    div-long/2addr v6, v8

    invoke-virtual {v4}, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;->getTransitionTimeMs()J

    move-result-wide v10

    cmp-long v5, v10, v6

    if-lez v5, :cond_1

    invoke-virtual {v4, v6, v7}, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;->setTransitionTimeMs(J)Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;

    :cond_1
    iget-object v5, v0, Lcom/qiniu/droid/shortvideo/j/e;->b:Ljava/util/ArrayList;

    new-instance v6, Landroid/util/Pair;

    new-instance v7, Landroid/util/Pair;

    iget-wide v10, v0, Lcom/qiniu/droid/shortvideo/j/e;->h:J

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    iget-wide v11, v0, Lcom/qiniu/droid/shortvideo/j/e;->h:J

    invoke-virtual {v4}, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;->getDurationMs()J

    move-result-wide v13

    add-long/2addr v11, v13

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    invoke-direct {v7, v10, v11}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-direct {v6, v4, v7}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v4}, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;->getDurationMs()J

    move-result-wide v5

    invoke-virtual {v4}, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;->getTransitionTimeMs()J

    move-result-wide v10

    invoke-virtual {v4}, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;->getTransitionType()Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;

    move-result-object v13

    iget-object v4, v13, Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;->mode:Lcom/qiniu/pili/droid/shortvideo/PLTransitionType$a;

    sget-object v7, Lcom/qiniu/pili/droid/shortvideo/PLTransitionType$a;->a:Lcom/qiniu/pili/droid/shortvideo/PLTransitionType$a;

    if-ne v4, v7, :cond_2

    iget-wide v7, v0, Lcom/qiniu/droid/shortvideo/j/e;->h:J

    sub-long/2addr v5, v10

    add-long v14, v7, v5

    iput-wide v14, v0, Lcom/qiniu/droid/shortvideo/j/e;->h:J

    iget-object v4, v0, Lcom/qiniu/droid/shortvideo/j/e;->d:Ljava/util/ArrayList;

    new-instance v5, Lcom/qiniu/droid/shortvideo/j/e$c;

    add-long v16, v14, v10

    move-object v12, v5

    invoke-direct/range {v12 .. v17}, Lcom/qiniu/droid/shortvideo/j/e$c;-><init>(Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;JJ)V

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_2
    iget-wide v14, v0, Lcom/qiniu/droid/shortvideo/j/e;->h:J

    add-long/2addr v14, v5

    iput-wide v14, v0, Lcom/qiniu/droid/shortvideo/j/e;->h:J

    iget-object v4, v0, Lcom/qiniu/droid/shortvideo/j/e;->d:Ljava/util/ArrayList;

    new-instance v5, Lcom/qiniu/droid/shortvideo/j/e$c;

    div-long/2addr v10, v8

    sub-long v6, v14, v10

    add-long v16, v14, v10

    move-object v12, v5

    move-wide v14, v6

    invoke-direct/range {v12 .. v17}, Lcom/qiniu/droid/shortvideo/j/e$c;-><init>(Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;JJ)V

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_3
    :goto_1
    iget-object v5, v0, Lcom/qiniu/droid/shortvideo/j/e;->b:Ljava/util/ArrayList;

    new-instance v6, Landroid/util/Pair;

    new-instance v7, Landroid/util/Pair;

    iget-wide v8, v0, Lcom/qiniu/droid/shortvideo/j/e;->h:J

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    iget-wide v9, v0, Lcom/qiniu/droid/shortvideo/j/e;->h:J

    invoke-virtual {v4}, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;->getDurationMs()J

    move-result-wide v11

    add-long/2addr v9, v11

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-direct {v7, v8, v9}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-direct {v6, v4, v7}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-wide v5, v0, Lcom/qiniu/droid/shortvideo/j/e;->h:J

    invoke-virtual {v4}, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;->getDurationMs()J

    move-result-wide v7

    add-long/2addr v5, v7

    iput-wide v5, v0, Lcom/qiniu/droid/shortvideo/j/e;->h:J

    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    :cond_4
    return-void
.end method


# virtual methods
.method public a(J)I
    .locals 11

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/e;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    monitor-exit p0

    return v1

    :cond_0
    iget v0, p0, Lcom/qiniu/droid/shortvideo/j/e;->i:I

    int-to-long v2, v0

    div-long/2addr p1, v2

    int-to-long v2, v0

    mul-long p1, p1, v2

    invoke-direct {p0, p1, p2}, Lcom/qiniu/droid/shortvideo/j/e;->b(J)Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;

    move-result-object v0

    if-nez v0, :cond_1

    monitor-exit p0

    return v1

    :cond_1
    invoke-direct {p0, p1, p2}, Lcom/qiniu/droid/shortvideo/j/e;->c(J)Lcom/qiniu/droid/shortvideo/j/e$c;

    move-result-object v2

    if-nez v2, :cond_2

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/j/e;->c:Ljava/util/Map;

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/qiniu/droid/shortvideo/j/d;

    invoke-virtual {p1}, Lcom/qiniu/droid/shortvideo/j/d;->a()I

    move-result p1

    monitor-exit p0

    return p1

    :cond_2
    iget-object v3, p0, Lcom/qiniu/droid/shortvideo/j/e;->a:Ljava/util/ArrayList;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v3

    invoke-virtual {v2}, Lcom/qiniu/droid/shortvideo/j/e$c;->c()Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;

    move-result-object v4

    iget-object v4, v4, Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;->mode:Lcom/qiniu/pili/droid/shortvideo/PLTransitionType$a;

    sget-object v5, Lcom/qiniu/pili/droid/shortvideo/PLTransitionType$a;->b:Lcom/qiniu/pili/droid/shortvideo/PLTransitionType$a;

    const/4 v6, 0x1

    if-ne v4, v5, :cond_4

    iget-object v3, p0, Lcom/qiniu/droid/shortvideo/j/e;->b:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v4

    sub-int/2addr v4, v6

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/util/Pair;

    iget-object v3, v3, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v3, Landroid/util/Pair;

    iget-object v4, v3, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Long;

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    iget-object v7, v3, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v7, Ljava/lang/Long;

    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    iget-object v3, v3, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v9

    sub-long/2addr v7, v9

    add-long/2addr v4, v7

    cmp-long v3, v4, p1

    if-gez v3, :cond_3

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/j/e;->c:Ljava/util/Map;

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/qiniu/droid/shortvideo/j/d;

    invoke-virtual {p1}, Lcom/qiniu/droid/shortvideo/j/d;->a()I

    move-result p1

    monitor-exit p0

    return p1

    :cond_3
    new-array v3, v6, [Lcom/qiniu/droid/shortvideo/j/d;

    iget-object v4, p0, Lcom/qiniu/droid/shortvideo/j/e;->c:Ljava/util/Map;

    invoke-interface {v4, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/qiniu/droid/shortvideo/j/d;

    aput-object v0, v3, v1

    invoke-direct {p0, v3, v2, p1, p2}, Lcom/qiniu/droid/shortvideo/j/e;->a([Lcom/qiniu/droid/shortvideo/j/d;Lcom/qiniu/droid/shortvideo/j/e$c;J)I

    move-result p1

    monitor-exit p0

    return p1

    :cond_4
    iget-object v4, p0, Lcom/qiniu/droid/shortvideo/j/e;->a:Ljava/util/ArrayList;

    add-int/2addr v3, v6

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;

    const/4 v4, 0x2

    new-array v4, v4, [Lcom/qiniu/droid/shortvideo/j/d;

    iget-object v5, p0, Lcom/qiniu/droid/shortvideo/j/e;->c:Ljava/util/Map;

    invoke-interface {v5, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/qiniu/droid/shortvideo/j/d;

    aput-object v0, v4, v1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/e;->c:Ljava/util/Map;

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/qiniu/droid/shortvideo/j/d;

    aput-object v0, v4, v6

    invoke-direct {p0, v4, v2, p1, p2}, Lcom/qiniu/droid/shortvideo/j/e;->a([Lcom/qiniu/droid/shortvideo/j/d;Lcom/qiniu/droid/shortvideo/j/e$c;J)I

    move-result p1

    monitor-exit p0

    return p1

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public a()J
    .locals 2

    iget-wide v0, p0, Lcom/qiniu/droid/shortvideo/j/e;->h:J

    return-wide v0
.end method

.method public a(II)V
    .locals 2

    monitor-enter p0

    :try_start_0
    iput p1, p0, Lcom/qiniu/droid/shortvideo/j/e;->j:I

    iput p2, p0, Lcom/qiniu/droid/shortvideo/j/e;->k:I

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/j/e;->c:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/qiniu/droid/shortvideo/j/d;

    iget v0, p0, Lcom/qiniu/droid/shortvideo/j/e;->j:I

    iget v1, p0, Lcom/qiniu/droid/shortvideo/j/e;->k:I

    invoke-virtual {p2, v0, v1}, Lcom/qiniu/droid/shortvideo/j/d;->a(II)V

    goto :goto_0

    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :goto_1
    throw p1

    :goto_2
    goto :goto_1
.end method

.method public a(Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;)V
    .locals 3

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/e;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v0, Lcom/qiniu/droid/shortvideo/j/d;

    invoke-direct {v0}, Lcom/qiniu/droid/shortvideo/j/d;-><init>()V

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/j/e;->e:Lcom/qiniu/droid/shortvideo/j/a;

    invoke-virtual {v1}, Lcom/qiniu/droid/shortvideo/j/a;->b()Lcom/qiniu/droid/shortvideo/n/d;

    move-result-object v1

    invoke-virtual {v1}, Lcom/qiniu/droid/shortvideo/n/d;->a()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;->getFilePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/j/d;->a(Ljava/lang/Object;Ljava/lang/String;)V

    iget v1, p0, Lcom/qiniu/droid/shortvideo/j/e;->j:I

    iget v2, p0, Lcom/qiniu/droid/shortvideo/j/e;->k:I

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/j/d;->a(II)V

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/j/e;->c:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/j/e;->e()V

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public b()I
    .locals 1

    iget v0, p0, Lcom/qiniu/droid/shortvideo/j/e;->i:I

    return v0
.end method

.method public b(Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;)V
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/e;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/e;->c:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/qiniu/droid/shortvideo/j/d;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/qiniu/droid/shortvideo/j/d;->b()V

    :cond_0
    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/j/e;->e()V

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public c()Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/e;->e:Lcom/qiniu/droid/shortvideo/j/a;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/j/a;->b()Lcom/qiniu/droid/shortvideo/n/d;

    move-result-object v0

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/n/d;->a()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public d()V
    .locals 2

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/e;->c:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/qiniu/droid/shortvideo/j/d;

    invoke-virtual {v1}, Lcom/qiniu/droid/shortvideo/j/d;->b()V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/e;->c:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/e;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/e;->d:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/e;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/e;->e:Lcom/qiniu/droid/shortvideo/j/a;

    new-instance v1, Lcom/qiniu/droid/shortvideo/j/e$a;

    invoke-direct {v1, p0}, Lcom/qiniu/droid/shortvideo/j/e$a;-><init>(Lcom/qiniu/droid/shortvideo/j/e;)V

    invoke-virtual {v0, v1}, Lcom/qiniu/droid/shortvideo/j/a;->a(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/e;->e:Lcom/qiniu/droid/shortvideo/j/a;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/j/a;->d()V

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :goto_1
    throw v0

    :goto_2
    goto :goto_1
.end method
