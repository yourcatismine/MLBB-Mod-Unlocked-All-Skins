.class public Lcom/qiniu/droid/shortvideo/s/d;
.super Ljava/lang/Object;
.source "VideoFilterManager.java"


# instance fields
.field private a:Landroid/content/Context;

.field private b:Z

.field private c:Z

.field private d:I

.field private e:I

.field private f:Ljava/lang/String;

.field private g:Ljava/lang/String;

.field private h:Ljava/lang/String;

.field private i:Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;

.field private j:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;",
            "Lcom/qiniu/droid/shortvideo/p/b;",
            ">;"
        }
    .end annotation
.end field

.field private k:Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;

.field private l:Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;

.field private m:Lcom/qiniu/droid/shortvideo/l/a;

.field private n:Lcom/qiniu/droid/shortvideo/p/c;

.field private o:Lcom/qiniu/droid/shortvideo/p/d;

.field private p:Lcom/qiniu/droid/shortvideo/p/d;

.field private q:Lcom/qiniu/droid/shortvideo/p/d;

.field private volatile r:Z

.field private s:Z

.field private t:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qiniu/droid/shortvideo/s/d;->b:Z

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/qiniu/droid/shortvideo/s/d;->c:Z

    iput-boolean v0, p0, Lcom/qiniu/droid/shortvideo/s/d;->s:Z

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/d;->t:Ljava/util/concurrent/ConcurrentHashMap;

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/s/d;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->b(Landroid/content/Context;)Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object p1

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->filter_init:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-virtual {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;)V

    return-void
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/s/d;Lcom/qiniu/droid/shortvideo/l/a;)Lcom/qiniu/droid/shortvideo/l/a;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/s/d;->m:Lcom/qiniu/droid/shortvideo/l/a;

    return-object p1
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/s/d;Lcom/qiniu/droid/shortvideo/p/c;)Lcom/qiniu/droid/shortvideo/p/c;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/s/d;->n:Lcom/qiniu/droid/shortvideo/p/c;

    return-object p1
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/s/d;Lcom/qiniu/droid/shortvideo/p/d;)Lcom/qiniu/droid/shortvideo/p/d;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/s/d;->o:Lcom/qiniu/droid/shortvideo/p/d;

    return-object p1
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/s/d;Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;)Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/s/d;->i:Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;

    return-object p1
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/s/d;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/s/d;->f:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/s/d;Ljava/util/concurrent/ConcurrentHashMap;)Ljava/util/concurrent/ConcurrentHashMap;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/s/d;->j:Ljava/util/concurrent/ConcurrentHashMap;

    return-object p1
.end method

.method private a(Lcom/qiniu/droid/shortvideo/p/d;Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;ZII)V
    .locals 2

    invoke-virtual {p1, p3}, Lcom/qiniu/droid/shortvideo/p/d;->a(Z)V

    invoke-virtual {p2}, Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;->getAlpha()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x437f0000    # 255.0f

    div-float/2addr v0, v1

    invoke-virtual {p1, v0}, Lcom/qiniu/droid/shortvideo/p/d;->b(F)V

    invoke-virtual {p2}, Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;->getX()F

    move-result v0

    invoke-virtual {p2}, Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;->getY()F

    move-result v1

    invoke-virtual {p1, v0, v1}, Lcom/qiniu/droid/shortvideo/p/d;->b(FF)V

    invoke-virtual {p2}, Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;->getWidth()F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    invoke-virtual {p2}, Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;->getHeight()F

    move-result v0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    invoke-virtual {p2}, Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;->getWidth()F

    move-result v0

    invoke-virtual {p2}, Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;->getHeight()F

    move-result p2

    invoke-virtual {p1, v0, p2}, Lcom/qiniu/droid/shortvideo/p/d;->c(FF)V

    :cond_0
    if-eqz p3, :cond_1

    invoke-virtual {p1, p4, p5}, Lcom/qiniu/droid/shortvideo/p/g;->a(II)Z

    :cond_1
    invoke-virtual {p1}, Lcom/qiniu/droid/shortvideo/p/d;->s()V

    return-void
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/s/d;)V
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/s/d;->k()V

    return-void
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/s/d;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/qiniu/droid/shortvideo/s/d;->c:Z

    return p1
.end method

.method private a(Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;J)Z
    .locals 4

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;->getStartTimeMs()J

    move-result-wide v0

    cmp-long v2, p2, v0

    if-ltz v2, :cond_0

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;->getStartTimeMs()J

    move-result-wide v0

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;->getDurationMs()J

    move-result-wide v2

    add-long/2addr v0, v2

    cmp-long p1, p2, v0

    if-gtz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method static synthetic b(Lcom/qiniu/droid/shortvideo/s/d;)Lcom/qiniu/droid/shortvideo/p/c;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/s/d;->n:Lcom/qiniu/droid/shortvideo/p/c;

    return-object p0
.end method

.method static synthetic b(Lcom/qiniu/droid/shortvideo/s/d;Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;)Lcom/qiniu/droid/shortvideo/p/d;
    .locals 0

    invoke-direct {p0, p1}, Lcom/qiniu/droid/shortvideo/s/d;->d(Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;)Lcom/qiniu/droid/shortvideo/p/d;

    move-result-object p0

    return-object p0
.end method

.method static synthetic b(Lcom/qiniu/droid/shortvideo/s/d;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/s/d;->g:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic c(Lcom/qiniu/droid/shortvideo/s/d;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/s/d;->h:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic c(Lcom/qiniu/droid/shortvideo/s/d;)V
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/s/d;->p()V

    return-void
.end method

.method private d(Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;)Lcom/qiniu/droid/shortvideo/p/d;
    .locals 3

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/d;->a:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;->getResourceId()I

    move-result v1

    invoke-static {v0, v1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v0

    :cond_0
    new-instance v1, Lcom/qiniu/droid/shortvideo/p/d;

    invoke-direct {v1, v0}, Lcom/qiniu/droid/shortvideo/p/d;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;->getAlpha()I

    move-result v0

    int-to-float v0, v0

    const/high16 v2, 0x437f0000    # 255.0f

    div-float/2addr v0, v2

    invoke-virtual {v1, v0}, Lcom/qiniu/droid/shortvideo/p/d;->b(F)V

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;->getX()F

    move-result v0

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;->getY()F

    move-result v2

    invoke-virtual {v1, v0, v2}, Lcom/qiniu/droid/shortvideo/p/d;->b(FF)V

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;->getWidth()F

    move-result v0

    const/4 v2, 0x0

    cmpl-float v0, v0, v2

    if-lez v0, :cond_1

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;->getHeight()F

    move-result v0

    cmpl-float v0, v0, v2

    if-lez v0, :cond_1

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;->getWidth()F

    move-result v0

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;->getHeight()F

    move-result p1

    invoke-virtual {v1, v0, p1}, Lcom/qiniu/droid/shortvideo/p/d;->c(FF)V

    :cond_1
    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/d;->n:Lcom/qiniu/droid/shortvideo/p/c;

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Lcom/qiniu/droid/shortvideo/p/g;->m()I

    move-result p1

    goto :goto_0

    :cond_2
    iget p1, p0, Lcom/qiniu/droid/shortvideo/s/d;->d:I

    :goto_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/d;->n:Lcom/qiniu/droid/shortvideo/p/c;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/p/g;->h()I

    move-result v0

    goto :goto_1

    :cond_3
    iget v0, p0, Lcom/qiniu/droid/shortvideo/s/d;->e:I

    :goto_1
    invoke-virtual {v1, p1, v0}, Lcom/qiniu/droid/shortvideo/p/g;->a(II)Z

    invoke-virtual {v1}, Lcom/qiniu/droid/shortvideo/p/d;->p()Z

    return-object v1
.end method

.method static synthetic d(Lcom/qiniu/droid/shortvideo/s/d;)Ljava/util/concurrent/ConcurrentHashMap;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/s/d;->j:Ljava/util/concurrent/ConcurrentHashMap;

    return-object p0
.end method

.method static synthetic e(Lcom/qiniu/droid/shortvideo/s/d;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/qiniu/droid/shortvideo/s/d;->c:Z

    return p0
.end method

.method static synthetic f(Lcom/qiniu/droid/shortvideo/s/d;)Lcom/qiniu/droid/shortvideo/l/a;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/s/d;->m:Lcom/qiniu/droid/shortvideo/l/a;

    return-object p0
.end method

.method static synthetic g(Lcom/qiniu/droid/shortvideo/s/d;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/s/d;->a:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic h(Lcom/qiniu/droid/shortvideo/s/d;)I
    .locals 0

    iget p0, p0, Lcom/qiniu/droid/shortvideo/s/d;->d:I

    return p0
.end method

.method static synthetic i(Lcom/qiniu/droid/shortvideo/s/d;)I
    .locals 0

    iget p0, p0, Lcom/qiniu/droid/shortvideo/s/d;->e:I

    return p0
.end method

.method static synthetic j(Lcom/qiniu/droid/shortvideo/s/d;)V
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/s/d;->m()V

    return-void
.end method

.method static synthetic k(Lcom/qiniu/droid/shortvideo/s/d;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/s/d;->g:Ljava/lang/String;

    return-object p0
.end method

.method private k()V
    .locals 2

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/d;->m:Lcom/qiniu/droid/shortvideo/l/a;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/l/a;->o()V

    iput-object v1, p0, Lcom/qiniu/droid/shortvideo/s/d;->m:Lcom/qiniu/droid/shortvideo/l/a;

    :cond_0
    iput-object v1, p0, Lcom/qiniu/droid/shortvideo/s/d;->f:Ljava/lang/String;

    return-void
.end method

.method static synthetic l(Lcom/qiniu/droid/shortvideo/s/d;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/s/d;->h:Ljava/lang/String;

    return-object p0
.end method

.method private l()V
    .locals 3

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/d;->j:Ljava/util/concurrent/ConcurrentHashMap;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/d;->j:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/qiniu/droid/shortvideo/p/b;

    invoke-virtual {v1}, Lcom/qiniu/droid/shortvideo/p/b;->o()V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/d;->j:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/d;->j:Ljava/util/concurrent/ConcurrentHashMap;

    return-void
.end method

.method private m()V
    .locals 2

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/d;->n:Lcom/qiniu/droid/shortvideo/p/c;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/p/c;->o()V

    iput-object v1, p0, Lcom/qiniu/droid/shortvideo/s/d;->n:Lcom/qiniu/droid/shortvideo/p/c;

    :cond_0
    iput-object v1, p0, Lcom/qiniu/droid/shortvideo/s/d;->g:Ljava/lang/String;

    iput-object v1, p0, Lcom/qiniu/droid/shortvideo/s/d;->h:Ljava/lang/String;

    return-void
.end method

.method private n()V
    .locals 2

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/d;->q:Lcom/qiniu/droid/shortvideo/p/d;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/p/d;->o()V

    iput-object v1, p0, Lcom/qiniu/droid/shortvideo/s/d;->q:Lcom/qiniu/droid/shortvideo/p/d;

    :cond_0
    iput-object v1, p0, Lcom/qiniu/droid/shortvideo/s/d;->k:Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;

    return-void
.end method

.method private o()V
    .locals 2

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/d;->p:Lcom/qiniu/droid/shortvideo/p/d;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/p/d;->o()V

    iput-object v1, p0, Lcom/qiniu/droid/shortvideo/s/d;->p:Lcom/qiniu/droid/shortvideo/p/d;

    :cond_0
    iput-object v1, p0, Lcom/qiniu/droid/shortvideo/s/d;->l:Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;

    return-void
.end method

.method private p()V
    .locals 2

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/d;->o:Lcom/qiniu/droid/shortvideo/p/d;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/p/d;->o()V

    iput-object v1, p0, Lcom/qiniu/droid/shortvideo/s/d;->o:Lcom/qiniu/droid/shortvideo/p/d;

    :cond_0
    iput-object v1, p0, Lcom/qiniu/droid/shortvideo/s/d;->i:Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;

    return-void
.end method


# virtual methods
.method public a(I)I
    .locals 3

    const-wide/16 v0, 0x0

    const/4 v2, 0x1

    invoke-virtual {p0, p1, v0, v1, v2}, Lcom/qiniu/droid/shortvideo/s/d;->a(IJZ)I

    move-result p1

    return p1
.end method

.method public a(IJZ)I
    .locals 7

    const-wide/16 v5, 0x0

    move-object v0, p0

    move v1, p1

    move-wide v2, p2

    move v4, p4

    invoke-virtual/range {v0 .. v6}, Lcom/qiniu/droid/shortvideo/s/d;->a(IJZJ)I

    move-result p1

    return p1
.end method

.method public a(IJZJ)I
    .locals 6

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/d;->t:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/d;->t:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Runnable;

    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/d;->t:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    :cond_2
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/d;->m:Lcom/qiniu/droid/shortvideo/l/a;

    if-eqz v0, :cond_3

    invoke-virtual {v0, p1}, Lcom/qiniu/droid/shortvideo/p/k;->b(I)I

    move-result p1

    :cond_3
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/d;->j:Ljava/util/concurrent/ConcurrentHashMap;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_7

    if-nez p4, :cond_4

    iget-boolean v0, p0, Lcom/qiniu/droid/shortvideo/s/d;->s:Z

    if-eqz v0, :cond_7

    :cond_4
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/d;->j:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_5
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;

    const-wide/16 v2, 0x3e8

    if-eqz p4, :cond_6

    div-long v4, p2, v2

    goto :goto_2

    :cond_6
    move-wide v4, p5

    :goto_2
    invoke-direct {p0, v1, v4, v5}, Lcom/qiniu/droid/shortvideo/s/d;->a(Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;J)Z

    move-result v4

    if-eqz v4, :cond_5

    iget-object v4, p0, Lcom/qiniu/droid/shortvideo/s/d;->j:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v4, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/qiniu/droid/shortvideo/p/b;

    div-long v2, p2, v2

    invoke-virtual {v1, p1, v2, v3}, Lcom/qiniu/droid/shortvideo/p/b;->a(IJ)I

    move-result p1

    goto :goto_1

    :cond_7
    iget-object p5, p0, Lcom/qiniu/droid/shortvideo/s/d;->n:Lcom/qiniu/droid/shortvideo/p/c;

    if-eqz p5, :cond_a

    if-eqz p4, :cond_8

    invoke-virtual {p5, p1, p2, p3}, Lcom/qiniu/droid/shortvideo/p/c;->b(IJ)I

    move-result p1

    goto :goto_3

    :cond_8
    iget-boolean p5, p0, Lcom/qiniu/droid/shortvideo/s/d;->r:Z

    if-eqz p5, :cond_9

    const-wide/16 p2, -0x1

    :cond_9
    iget-object p5, p0, Lcom/qiniu/droid/shortvideo/s/d;->n:Lcom/qiniu/droid/shortvideo/p/c;

    invoke-virtual {p5, p1, p2, p3}, Lcom/qiniu/droid/shortvideo/p/c;->a(IJ)I

    move-result p1

    :cond_a
    :goto_3
    if-eqz p4, :cond_c

    iget-object p2, p0, Lcom/qiniu/droid/shortvideo/s/d;->p:Lcom/qiniu/droid/shortvideo/p/d;

    if-eqz p2, :cond_b

    invoke-virtual {p2, p1}, Lcom/qiniu/droid/shortvideo/p/d;->b(I)I

    move-result p1

    goto :goto_4

    :cond_b
    iget-object p2, p0, Lcom/qiniu/droid/shortvideo/s/d;->o:Lcom/qiniu/droid/shortvideo/p/d;

    if-eqz p2, :cond_e

    invoke-virtual {p2, p1}, Lcom/qiniu/droid/shortvideo/p/d;->b(I)I

    move-result p1

    goto :goto_4

    :cond_c
    iget-object p2, p0, Lcom/qiniu/droid/shortvideo/s/d;->q:Lcom/qiniu/droid/shortvideo/p/d;

    if-eqz p2, :cond_d

    invoke-virtual {p2, p1}, Lcom/qiniu/droid/shortvideo/p/d;->b(I)I

    move-result p1

    goto :goto_4

    :cond_d
    iget-object p2, p0, Lcom/qiniu/droid/shortvideo/s/d;->o:Lcom/qiniu/droid/shortvideo/p/d;

    if-eqz p2, :cond_e

    invoke-virtual {p2, p1}, Lcom/qiniu/droid/shortvideo/p/d;->b(I)I

    move-result p1

    :cond_e
    :goto_4
    return p1
.end method

.method public a()V
    .locals 1

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/s/d;->k()V

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/s/d;->m()V

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/s/d;->p()V

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/s/d;->n()V

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/s/d;->o()V

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/s/d;->l()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/qiniu/droid/shortvideo/s/d;->d:I

    iput v0, p0, Lcom/qiniu/droid/shortvideo/s/d;->e:I

    iput-boolean v0, p0, Lcom/qiniu/droid/shortvideo/s/d;->b:Z

    return-void
.end method

.method public a(II)V
    .locals 0

    iput p1, p0, Lcom/qiniu/droid/shortvideo/s/d;->d:I

    iput p2, p0, Lcom/qiniu/droid/shortvideo/s/d;->e:I

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/qiniu/droid/shortvideo/s/d;->b:Z

    return-void
.end method

.method public a(Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;)V
    .locals 3

    if-nez p1, :cond_0

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->j:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v0, "VideoFilterManager"

    const-string v1, "addGifWatermark : PLGifWatermarkSetting is null"

    invoke-virtual {p1, v0, v1}, Lcom/qiniu/droid/shortvideo/u/e;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/d;->t:Ljava/util/concurrent/ConcurrentHashMap;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "add_gif_watermark"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;->hashCode()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/qiniu/droid/shortvideo/s/d$d;

    invoke-direct {v2, p0, p1}, Lcom/qiniu/droid/shortvideo/s/d$d;-><init>(Lcom/qiniu/droid/shortvideo/s/d;Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public a(Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;)V
    .locals 2

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/d;->t:Ljava/util/concurrent/ConcurrentHashMap;

    new-instance v1, Lcom/qiniu/droid/shortvideo/s/d$c;

    invoke-direct {v1, p0, p1}, Lcom/qiniu/droid/shortvideo/s/d$c;-><init>(Lcom/qiniu/droid/shortvideo/s/d;Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;)V

    const-string/jumbo p1, "watermark"

    invoke-virtual {v0, p1, v1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;II)V
    .locals 8

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qiniu/droid/shortvideo/s/d;->r:Z

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/d;->t:Ljava/util/concurrent/ConcurrentHashMap;

    new-instance v7, Lcom/qiniu/droid/shortvideo/s/d$b;

    move-object v1, v7

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move v5, p3

    move v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/qiniu/droid/shortvideo/s/d$b;-><init>(Lcom/qiniu/droid/shortvideo/s/d;Ljava/lang/String;Ljava/lang/String;II)V

    const-string p1, "mv"

    invoke-virtual {v0, p1, v7}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/d;->i:Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;

    invoke-virtual {p0, p1}, Lcom/qiniu/droid/shortvideo/s/d;->a(Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;)V

    return-void
.end method

.method public a(Ljava/lang/String;Z)V
    .locals 2

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/d;->t:Ljava/util/concurrent/ConcurrentHashMap;

    new-instance v1, Lcom/qiniu/droid/shortvideo/s/d$a;

    invoke-direct {v1, p0, p1, p2}, Lcom/qiniu/droid/shortvideo/s/d$a;-><init>(Lcom/qiniu/droid/shortvideo/s/d;Ljava/lang/String;Z)V

    const-string p1, "filter"

    invoke-virtual {v0, p1, v1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public a(Ljava/util/Set;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;",
            ">;)V"
        }
    .end annotation

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/d;->t:Ljava/util/concurrent/ConcurrentHashMap;

    new-instance v1, Lcom/qiniu/droid/shortvideo/s/d$g;

    invoke-direct {v1, p0, p1}, Lcom/qiniu/droid/shortvideo/s/d$g;-><init>(Lcom/qiniu/droid/shortvideo/s/d;Ljava/util/Set;)V

    const-string/jumbo p1, "set_watermarks"

    invoke-virtual {v0, p1, v1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public a(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/qiniu/droid/shortvideo/s/d;->s:Z

    return-void
.end method

.method public b(Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;)V
    .locals 3

    if-nez p1, :cond_0

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->j:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v0, "VideoFilterManager"

    const-string v1, "removeGifWatermark : PLGifWatermarkSetting is null"

    invoke-virtual {p1, v0, v1}, Lcom/qiniu/droid/shortvideo/u/e;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/d;->t:Ljava/util/concurrent/ConcurrentHashMap;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "remove_gif_watermark"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;->hashCode()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/qiniu/droid/shortvideo/s/d$e;

    invoke-direct {v2, p0, p1}, Lcom/qiniu/droid/shortvideo/s/d$e;-><init>(Lcom/qiniu/droid/shortvideo/s/d;Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public b(Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;)V
    .locals 11

    if-nez p1, :cond_0

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/s/d;->n()V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/d;->q:Lcom/qiniu/droid/shortvideo/p/d;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/d;->k:Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v0, 0x1

    :goto_1
    if-nez v0, :cond_4

    iget-object v3, p0, Lcom/qiniu/droid/shortvideo/s/d;->k:Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;

    invoke-virtual {v3}, Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v3

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v4

    if-ne v3, v4, :cond_4

    iget-object v3, p0, Lcom/qiniu/droid/shortvideo/s/d;->k:Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;

    invoke-virtual {v3}, Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;->getResourceId()I

    move-result v3

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;->getResourceId()I

    move-result v4

    if-eq v3, v4, :cond_3

    goto :goto_2

    :cond_3
    const/4 v3, 0x0

    goto :goto_3

    :cond_4
    :goto_2
    const/4 v3, 0x1

    :goto_3
    iget-object v4, p0, Lcom/qiniu/droid/shortvideo/s/d;->n:Lcom/qiniu/droid/shortvideo/p/c;

    if-eqz v4, :cond_5

    invoke-virtual {v4}, Lcom/qiniu/droid/shortvideo/p/g;->m()I

    move-result v4

    goto :goto_4

    :cond_5
    iget v4, p0, Lcom/qiniu/droid/shortvideo/s/d;->d:I

    :goto_4
    move v9, v4

    iget-object v4, p0, Lcom/qiniu/droid/shortvideo/s/d;->n:Lcom/qiniu/droid/shortvideo/p/c;

    if-eqz v4, :cond_6

    invoke-virtual {v4}, Lcom/qiniu/droid/shortvideo/p/g;->h()I

    move-result v4

    goto :goto_5

    :cond_6
    iget v4, p0, Lcom/qiniu/droid/shortvideo/s/d;->e:I

    :goto_5
    move v10, v4

    if-nez v0, :cond_7

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/d;->q:Lcom/qiniu/droid/shortvideo/p/d;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/p/g;->m()I

    move-result v0

    if-eq v0, v9, :cond_7

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/d;->q:Lcom/qiniu/droid/shortvideo/p/d;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/p/g;->h()I

    move-result v0

    if-eq v0, v10, :cond_7

    const/4 v8, 0x1

    goto :goto_6

    :cond_7
    const/4 v8, 0x0

    :goto_6
    if-eqz v3, :cond_8

    invoke-direct {p0, p1}, Lcom/qiniu/droid/shortvideo/s/d;->d(Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;)Lcom/qiniu/droid/shortvideo/p/d;

    move-result-object v0

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/d;->q:Lcom/qiniu/droid/shortvideo/p/d;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;->fromSetting(Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;)Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;

    move-result-object p1

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/s/d;->k:Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;

    goto :goto_7

    :cond_8
    iget-object v6, p0, Lcom/qiniu/droid/shortvideo/s/d;->q:Lcom/qiniu/droid/shortvideo/p/d;

    move-object v5, p0

    move-object v7, p1

    invoke-direct/range {v5 .. v10}, Lcom/qiniu/droid/shortvideo/s/d;->a(Lcom/qiniu/droid/shortvideo/p/d;Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;ZII)V

    :goto_7
    return-void
.end method

.method public b(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/qiniu/droid/shortvideo/s/d;->r:Z

    return-void
.end method

.method public b()[Lcom/qiniu/pili/droid/shortvideo/PLBuiltinFilter;
    .locals 6

    :try_start_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/d;->a:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v1, "filters"

    invoke-virtual {v0, v1}, Landroid/content/res/AssetManager;->list(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    array-length v1, v0

    new-array v1, v1, [Lcom/qiniu/pili/droid/shortvideo/PLBuiltinFilter;

    const/4 v2, 0x0

    :goto_0
    array-length v3, v0

    if-ge v2, v3, :cond_0

    new-instance v3, Lcom/qiniu/pili/droid/shortvideo/PLBuiltinFilter;

    invoke-direct {v3}, Lcom/qiniu/pili/droid/shortvideo/PLBuiltinFilter;-><init>()V

    aput-object v3, v1, v2

    aget-object v4, v0, v2

    invoke-virtual {v3, v4}, Lcom/qiniu/pili/droid/shortvideo/PLBuiltinFilter;->setName(Ljava/lang/String;)V

    aget-object v3, v1, v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "filters/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v5, v0, v2

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "/thumb.png"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/qiniu/pili/droid/shortvideo/PLBuiltinFilter;->setAssetFilePath(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v1

    :catch_0
    move-exception v0

    sget-object v1, Lcom/qiniu/droid/shortvideo/u/e;->j:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "get builtin filter list failed:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "VideoFilterManager"

    invoke-virtual {v1, v2, v0}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public c()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/d;->j:Ljava/util/concurrent/ConcurrentHashMap;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method public c(Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;)V
    .locals 3

    if-nez p1, :cond_0

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->j:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v0, "VideoFilterManager"

    const-string/jumbo v1, "updateGifWatermark : PLGifWatermarkSetting is null"

    invoke-virtual {p1, v0, v1}, Lcom/qiniu/droid/shortvideo/u/e;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/d;->t:Ljava/util/concurrent/ConcurrentHashMap;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "update_gif_watermark"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;->hashCode()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/qiniu/droid/shortvideo/s/d$f;

    invoke-direct {v2, p0, p1}, Lcom/qiniu/droid/shortvideo/s/d$f;-><init>(Lcom/qiniu/droid/shortvideo/s/d;Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public c(Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;)V
    .locals 11

    if-nez p1, :cond_0

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/s/d;->o()V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/d;->p:Lcom/qiniu/droid/shortvideo/p/d;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/d;->l:Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v0, 0x1

    :goto_1
    if-nez v0, :cond_4

    iget-object v3, p0, Lcom/qiniu/droid/shortvideo/s/d;->l:Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;

    invoke-virtual {v3}, Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v3

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v4

    if-ne v3, v4, :cond_4

    iget-object v3, p0, Lcom/qiniu/droid/shortvideo/s/d;->l:Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;

    invoke-virtual {v3}, Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;->getResourceId()I

    move-result v3

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;->getResourceId()I

    move-result v4

    if-eq v3, v4, :cond_3

    goto :goto_2

    :cond_3
    const/4 v3, 0x0

    goto :goto_3

    :cond_4
    :goto_2
    const/4 v3, 0x1

    :goto_3
    iget-object v4, p0, Lcom/qiniu/droid/shortvideo/s/d;->n:Lcom/qiniu/droid/shortvideo/p/c;

    if-eqz v4, :cond_5

    invoke-virtual {v4}, Lcom/qiniu/droid/shortvideo/p/g;->m()I

    move-result v4

    goto :goto_4

    :cond_5
    iget v4, p0, Lcom/qiniu/droid/shortvideo/s/d;->d:I

    :goto_4
    move v9, v4

    iget-object v4, p0, Lcom/qiniu/droid/shortvideo/s/d;->n:Lcom/qiniu/droid/shortvideo/p/c;

    if-eqz v4, :cond_6

    invoke-virtual {v4}, Lcom/qiniu/droid/shortvideo/p/g;->h()I

    move-result v4

    goto :goto_5

    :cond_6
    iget v4, p0, Lcom/qiniu/droid/shortvideo/s/d;->e:I

    :goto_5
    move v10, v4

    if-nez v0, :cond_7

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/d;->p:Lcom/qiniu/droid/shortvideo/p/d;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/p/g;->m()I

    move-result v0

    if-eq v0, v9, :cond_7

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/d;->p:Lcom/qiniu/droid/shortvideo/p/d;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/p/g;->h()I

    move-result v0

    if-eq v0, v10, :cond_7

    const/4 v8, 0x1

    goto :goto_6

    :cond_7
    const/4 v8, 0x0

    :goto_6
    if-eqz v3, :cond_8

    invoke-direct {p0, p1}, Lcom/qiniu/droid/shortvideo/s/d;->d(Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;)Lcom/qiniu/droid/shortvideo/p/d;

    move-result-object v0

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/d;->p:Lcom/qiniu/droid/shortvideo/p/d;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;->fromSetting(Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;)Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;

    move-result-object p1

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/s/d;->l:Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;

    goto :goto_7

    :cond_8
    iget-object v6, p0, Lcom/qiniu/droid/shortvideo/s/d;->p:Lcom/qiniu/droid/shortvideo/p/d;

    move-object v5, p0

    move-object v7, p1

    invoke-direct/range {v5 .. v10}, Lcom/qiniu/droid/shortvideo/s/d;->a(Lcom/qiniu/droid/shortvideo/p/d;Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;ZII)V

    :goto_7
    return-void
.end method

.method public d()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/d;->g:Ljava/lang/String;

    return-object v0
.end method

.method public e()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/d;->h:Ljava/lang/String;

    return-object v0
.end method

.method public f()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/d;->f:Ljava/lang/String;

    return-object v0
.end method

.method public g()Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/d;->i:Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;

    return-object v0
.end method

.method public h()Z
    .locals 1

    iget-boolean v0, p0, Lcom/qiniu/droid/shortvideo/s/d;->c:Z

    return v0
.end method

.method public i()Z
    .locals 1

    iget-boolean v0, p0, Lcom/qiniu/droid/shortvideo/s/d;->b:Z

    return v0
.end method

.method public j()Z
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/d;->f:Ljava/lang/String;

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/d;->g:Ljava/lang/String;

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/d;->i:Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/d;->j:Ljava/util/concurrent/ConcurrentHashMap;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method
