.class public Lcom/qiniu/droid/shortvideo/o/a;
.super Ljava/lang/Object;
.source "OffScreenRenderer.java"

# interfaces
.implements Ljava/lang/Runnable;
.implements Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/qiniu/droid/shortvideo/o/a$c;,
        Lcom/qiniu/droid/shortvideo/o/a$a;,
        Lcom/qiniu/droid/shortvideo/o/a$b;
    }
.end annotation


# instance fields
.field private A:Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

.field private B:I

.field private C:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private D:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private E:D

.field private F:J

.field private G:J

.field private H:I

.field private I:I

.field private J:I

.field private K:I

.field private a:I

.field private b:I

.field private c:I

.field private d:I

.field private e:I

.field private f:I

.field private g:I

.field private h:I

.field private i:Ljava/lang/Object;

.field private j:I

.field private k:Landroid/graphics/SurfaceTexture;

.field private l:Landroid/view/Surface;

.field private m:Landroid/view/Surface;

.field private n:Lcom/qiniu/droid/shortvideo/n/g;

.field private o:Lcom/qiniu/droid/shortvideo/p/a;

.field private p:Lcom/qiniu/droid/shortvideo/p/g;

.field private q:Lcom/qiniu/droid/shortvideo/o/a$c;

.field private r:Lcom/qiniu/droid/shortvideo/o/a$b;

.field private s:Lcom/qiniu/droid/shortvideo/o/a$a;

.field private t:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private u:[F

.field private volatile v:Z

.field private w:I

.field private volatile x:Z

.field private y:I

.field private z:I


# direct methods
.method public constructor <init>(Landroid/view/Surface;IIIIILjava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/Surface;",
            "IIIII",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/o/a;->t:Ljava/util/List;

    const/16 v0, 0x10

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/o/a;->u:[F

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qiniu/droid/shortvideo/o/a;->v:Z

    const-wide/high16 v1, 0x3ff0000000000000L    # 1.0

    iput-wide v1, p0, Lcom/qiniu/droid/shortvideo/o/a;->E:D

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/o/a;->m:Landroid/view/Surface;

    iput p2, p0, Lcom/qiniu/droid/shortvideo/o/a;->a:I

    iput p3, p0, Lcom/qiniu/droid/shortvideo/o/a;->b:I

    iput p4, p0, Lcom/qiniu/droid/shortvideo/o/a;->c:I

    iput p5, p0, Lcom/qiniu/droid/shortvideo/o/a;->g:I

    iput p6, p0, Lcom/qiniu/droid/shortvideo/o/a;->h:I

    iput-object p7, p0, Lcom/qiniu/droid/shortvideo/o/a;->t:Ljava/util/List;

    if-eqz p7, :cond_0

    invoke-interface {p7}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/o/a;->t:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/qiniu/droid/shortvideo/o/a;->F:J

    :cond_0
    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance p7, Ljava/lang/StringBuilder;

    const-string/jumbo v0, "src size: "

    invoke-direct {p7, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p7, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string/jumbo p2, "x"

    invoke-virtual {p7, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p7, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, " rotation: "

    invoke-virtual {p7, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p7, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, " dst size: "

    invoke-virtual {p7, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p7, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p7, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p7, p6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "OffScreenRenderer"

    invoke-virtual {p1, p3, p2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private a(JII)V
    .locals 2

    const/4 v0, 0x0

    const/16 v1, 0x1908

    invoke-static {v0, p3, p4, v1}, Lcom/qiniu/droid/shortvideo/u/d;->a(Ljava/nio/ByteBuffer;III)I

    move-result p3

    iget-object p4, p0, Lcom/qiniu/droid/shortvideo/o/a;->o:Lcom/qiniu/droid/shortvideo/p/a;

    iget v0, p0, Lcom/qiniu/droid/shortvideo/o/a;->j:I

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/o/a;->u:[F

    invoke-virtual {p4, v0, v1, p3}, Lcom/qiniu/droid/shortvideo/p/k;->b(I[FI)I

    move-result p3

    iget-object p4, p0, Lcom/qiniu/droid/shortvideo/o/a;->C:Ljava/util/List;

    invoke-interface {p4}, Ljava/util/List;->size()I

    move-result p4

    iget v0, p0, Lcom/qiniu/droid/shortvideo/o/a;->B:I

    if-ge p4, v0, :cond_0

    iget-object p4, p0, Lcom/qiniu/droid/shortvideo/o/a;->C:Ljava/util/List;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-interface {p4, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object p3, p0, Lcom/qiniu/droid/shortvideo/o/a;->D:Ljava/util/List;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {p3, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/o/a;->C:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    iget p2, p0, Lcom/qiniu/droid/shortvideo/o/a;->B:I

    if-ge p1, p2, :cond_1

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/o/a;->t:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-nez p1, :cond_2

    :cond_1
    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/o/a;->d()V

    :cond_2
    return-void
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/o/a;)V
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/o/a;->f()V

    return-void
.end method

.method static synthetic b(Lcom/qiniu/droid/shortvideo/o/a;)V
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/o/a;->i()V

    return-void
.end method

.method static synthetic c(Lcom/qiniu/droid/shortvideo/o/a;)V
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/o/a;->g()V

    return-void
.end method

.method private d()V
    .locals 7

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/o/a;->C:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->reverse(Ljava/util/List;)V

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/o/a;->C:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/o/a;->C:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    iget-object v3, p0, Lcom/qiniu/droid/shortvideo/o/a;->D:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    sget-object v5, Lcom/qiniu/droid/shortvideo/u/d;->b:Ljava/lang/Object;

    monitor-enter v5

    const/16 v6, 0x4000

    :try_start_0
    invoke-static {v6}, Landroid/opengl/GLES20;->glClear(I)V

    iget-object v6, p0, Lcom/qiniu/droid/shortvideo/o/a;->p:Lcom/qiniu/droid/shortvideo/p/g;

    invoke-virtual {v6, v2}, Lcom/qiniu/droid/shortvideo/p/g;->a(I)V

    monitor-exit v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v5, p0, Lcom/qiniu/droid/shortvideo/o/a;->n:Lcom/qiniu/droid/shortvideo/n/g;

    invoke-virtual {v5, v3, v4}, Lcom/qiniu/droid/shortvideo/n/e;->a(J)V

    iget-object v3, p0, Lcom/qiniu/droid/shortvideo/o/a;->n:Lcom/qiniu/droid/shortvideo/n/g;

    invoke-virtual {v3}, Lcom/qiniu/droid/shortvideo/n/e;->c()Z

    if-eqz v2, :cond_0

    const/4 v3, 0x1

    new-array v4, v3, [I

    aput v2, v4, v0

    invoke-static {v3, v4, v0}, Landroid/opengl/GLES20;->glDeleteTextures(I[II)V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    :cond_1
    iput v0, p0, Lcom/qiniu/droid/shortvideo/o/a;->B:I

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/o/a;->C:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/o/a;->D:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void
.end method

.method static synthetic d(Lcom/qiniu/droid/shortvideo/o/a;)V
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/o/a;->h()V

    return-void
.end method

.method private e()V
    .locals 3

    invoke-static {}, Lcom/qiniu/droid/shortvideo/u/d;->b()I

    move-result v0

    iput v0, p0, Lcom/qiniu/droid/shortvideo/o/a;->j:I

    new-instance v0, Landroid/graphics/SurfaceTexture;

    iget v1, p0, Lcom/qiniu/droid/shortvideo/o/a;->j:I

    invoke-direct {v0, v1}, Landroid/graphics/SurfaceTexture;-><init>(I)V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/o/a;->k:Landroid/graphics/SurfaceTexture;

    invoke-virtual {v0, p0}, Landroid/graphics/SurfaceTexture;->setOnFrameAvailableListener(Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;)V

    new-instance v0, Landroid/view/Surface;

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/o/a;->k:Landroid/graphics/SurfaceTexture;

    invoke-direct {v0, v1}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/o/a;->l:Landroid/view/Surface;

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/o/a;->r:Lcom/qiniu/droid/shortvideo/o/a$b;

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/qiniu/droid/shortvideo/n/d;->c()Ljava/lang/Object;

    move-result-object v1

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/o/a;->l:Landroid/view/Surface;

    invoke-interface {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/o/a$b;->a(Ljava/lang/Object;Landroid/view/Surface;)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/o/a;->r:Lcom/qiniu/droid/shortvideo/o/a$b;

    iget v1, p0, Lcom/qiniu/droid/shortvideo/o/a;->g:I

    iget v2, p0, Lcom/qiniu/droid/shortvideo/o/a;->h:I

    invoke-interface {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/o/a$b;->onSurfaceChanged(II)V

    :cond_0
    return-void
.end method

.method private f()V
    .locals 13

    :try_start_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/o/a;->k:Landroid/graphics/SurfaceTexture;

    invoke-virtual {v0}, Landroid/graphics/SurfaceTexture;->updateTexImage()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/o/a;->k:Landroid/graphics/SurfaceTexture;

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/o/a;->u:[F

    invoke-virtual {v0, v1}, Landroid/graphics/SurfaceTexture;->getTransformMatrix([F)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/o/a;->t:Ljava/util/List;

    if-eqz v0, :cond_c

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_4

    :cond_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/o/a;->t:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/qiniu/droid/shortvideo/o/a;->F:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x3e8

    mul-long v2, v2, v4

    long-to-double v2, v2

    iget-wide v4, p0, Lcom/qiniu/droid/shortvideo/o/a;->E:D

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v2, v4

    double-to-long v2, v2

    iget v0, p0, Lcom/qiniu/droid/shortvideo/o/a;->c:I

    iget v4, p0, Lcom/qiniu/droid/shortvideo/o/a;->z:I

    add-int v5, v0, v4

    rem-int/lit16 v5, v5, 0xb4

    const/16 v6, 0x5a

    if-ne v5, v6, :cond_1

    iget v5, p0, Lcom/qiniu/droid/shortvideo/o/a;->b:I

    goto :goto_0

    :cond_1
    iget v5, p0, Lcom/qiniu/droid/shortvideo/o/a;->a:I

    :goto_0
    move v11, v5

    add-int/2addr v0, v4

    rem-int/lit16 v0, v0, 0xb4

    if-ne v0, v6, :cond_2

    iget v0, p0, Lcom/qiniu/droid/shortvideo/o/a;->a:I

    goto :goto_1

    :cond_2
    iget v0, p0, Lcom/qiniu/droid/shortvideo/o/a;->b:I

    :goto_1
    iget-boolean v4, p0, Lcom/qiniu/droid/shortvideo/o/a;->x:Z

    if-eqz v4, :cond_4

    iget-object v4, p0, Lcom/qiniu/droid/shortvideo/o/a;->r:Lcom/qiniu/droid/shortvideo/o/a$b;

    if-eqz v4, :cond_3

    iget v5, p0, Lcom/qiniu/droid/shortvideo/o/a;->j:I

    iget v6, p0, Lcom/qiniu/droid/shortvideo/o/a;->a:I

    iget v7, p0, Lcom/qiniu/droid/shortvideo/o/a;->b:I

    iget-object v10, p0, Lcom/qiniu/droid/shortvideo/o/a;->u:[F

    move-wide v8, v2

    invoke-interface/range {v4 .. v10}, Lcom/qiniu/droid/shortvideo/o/a$b;->onDrawFrame(IIIJ[F)I

    move-result v4

    goto :goto_2

    :cond_3
    const/4 v4, 0x0

    goto :goto_2

    :cond_4
    iget-object v4, p0, Lcom/qiniu/droid/shortvideo/o/a;->o:Lcom/qiniu/droid/shortvideo/p/a;

    if-nez v4, :cond_5

    new-instance v4, Lcom/qiniu/droid/shortvideo/p/a;

    invoke-direct {v4}, Lcom/qiniu/droid/shortvideo/p/a;-><init>()V

    iput-object v4, p0, Lcom/qiniu/droid/shortvideo/o/a;->o:Lcom/qiniu/droid/shortvideo/p/a;

    invoke-virtual {v4}, Lcom/qiniu/droid/shortvideo/p/k;->p()Z

    iget-object v4, p0, Lcom/qiniu/droid/shortvideo/o/a;->o:Lcom/qiniu/droid/shortvideo/p/a;

    invoke-virtual {v4, v11, v0}, Lcom/qiniu/droid/shortvideo/p/k;->a(II)Z

    :cond_5
    iget-object v4, p0, Lcom/qiniu/droid/shortvideo/o/a;->o:Lcom/qiniu/droid/shortvideo/p/a;

    iget v5, p0, Lcom/qiniu/droid/shortvideo/o/a;->j:I

    iget-object v6, p0, Lcom/qiniu/droid/shortvideo/o/a;->u:[F

    iget v7, p0, Lcom/qiniu/droid/shortvideo/o/a;->z:I

    invoke-virtual {v4, v5, v6, v7}, Lcom/qiniu/droid/shortvideo/p/k;->c(I[FI)I

    move-result v5

    iget-object v4, p0, Lcom/qiniu/droid/shortvideo/o/a;->r:Lcom/qiniu/droid/shortvideo/o/a$b;

    if-eqz v4, :cond_6

    sget-object v10, Lcom/qiniu/droid/shortvideo/u/d;->g:[F

    move v6, v11

    move v7, v0

    move-wide v8, v2

    invoke-interface/range {v4 .. v10}, Lcom/qiniu/droid/shortvideo/o/a$b;->onDrawFrame(IIIJ[F)I

    move-result v4

    goto :goto_2

    :cond_6
    move v4, v5

    :goto_2
    iget v5, p0, Lcom/qiniu/droid/shortvideo/o/a;->d:I

    if-eqz v5, :cond_7

    move v11, v5

    :cond_7
    iget v5, p0, Lcom/qiniu/droid/shortvideo/o/a;->e:I

    if-eqz v5, :cond_8

    move v0, v5

    :cond_8
    iget-object v5, p0, Lcom/qiniu/droid/shortvideo/o/a;->p:Lcom/qiniu/droid/shortvideo/p/g;

    if-nez v5, :cond_a

    sget-object v5, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "init mTextureRatioDrawer afterCallbackWidth: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " afterCallbackHeight: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "OffScreenRenderer"

    invoke-virtual {v5, v7, v6}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v5, Lcom/qiniu/droid/shortvideo/p/g;

    invoke-direct {v5}, Lcom/qiniu/droid/shortvideo/p/g;-><init>()V

    iput-object v5, p0, Lcom/qiniu/droid/shortvideo/o/a;->p:Lcom/qiniu/droid/shortvideo/p/g;

    iget v6, p0, Lcom/qiniu/droid/shortvideo/o/a;->g:I

    iget v7, p0, Lcom/qiniu/droid/shortvideo/o/a;->h:I

    invoke-virtual {v5, v6, v7}, Lcom/qiniu/droid/shortvideo/p/g;->a(II)Z

    iget-object v5, p0, Lcom/qiniu/droid/shortvideo/o/a;->p:Lcom/qiniu/droid/shortvideo/p/g;

    iget v6, p0, Lcom/qiniu/droid/shortvideo/o/a;->y:I

    int-to-float v6, v6

    invoke-virtual {v5, v6}, Lcom/qiniu/droid/shortvideo/p/g;->a(F)V

    iget v5, p0, Lcom/qiniu/droid/shortvideo/o/a;->J:I

    if-lez v5, :cond_9

    iget v6, p0, Lcom/qiniu/droid/shortvideo/o/a;->K:I

    if-lez v6, :cond_9

    iget v7, p0, Lcom/qiniu/droid/shortvideo/o/a;->H:I

    int-to-float v7, v7

    const/high16 v8, 0x3f800000    # 1.0f

    mul-float v7, v7, v8

    int-to-float v9, v11

    div-float/2addr v7, v9

    iget v10, p0, Lcom/qiniu/droid/shortvideo/o/a;->I:I

    int-to-float v10, v10

    int-to-float v12, v0

    div-float/2addr v10, v12

    sub-float v10, v8, v10

    int-to-float v5, v5

    mul-float v5, v5, v8

    div-float/2addr v5, v9

    add-float/2addr v5, v7

    int-to-float v6, v6

    mul-float v6, v6, v8

    div-float/2addr v6, v12

    sub-float v6, v10, v6

    sget-object v8, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v9, Ljava/lang/StringBuilder;

    const-string/jumbo v12, "texture clip area left: "

    invoke-direct {v9, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v12, " top: "

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v12, " right: "

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v12, " bottom: "

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const-string v12, "OffScreenRenderer"

    invoke-virtual {v8, v12, v9}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v8, p0, Lcom/qiniu/droid/shortvideo/o/a;->p:Lcom/qiniu/droid/shortvideo/p/g;

    const/16 v9, 0x8

    new-array v9, v9, [F

    aput v7, v9, v1

    const/4 v1, 0x1

    aput v6, v9, v1

    const/4 v1, 0x2

    aput v7, v9, v1

    const/4 v1, 0x3

    aput v10, v9, v1

    const/4 v1, 0x4

    aput v5, v9, v1

    const/4 v1, 0x5

    aput v6, v9, v1

    const/4 v1, 0x6

    aput v5, v9, v1

    const/4 v1, 0x7

    aput v10, v9, v1

    invoke-virtual {v8, v9}, Lcom/qiniu/droid/shortvideo/p/g;->a([F)V

    :cond_9
    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/o/a;->p:Lcom/qiniu/droid/shortvideo/p/g;

    iget-object v5, p0, Lcom/qiniu/droid/shortvideo/o/a;->A:Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

    invoke-virtual {v1, v11, v0, v5}, Lcom/qiniu/droid/shortvideo/p/g;->a(IILcom/qiniu/pili/droid/shortvideo/PLDisplayMode;)Z

    :cond_a
    iget v1, p0, Lcom/qiniu/droid/shortvideo/o/a;->B:I

    if-lez v1, :cond_b

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/o/a;->o:Lcom/qiniu/droid/shortvideo/p/a;

    if-eqz v1, :cond_b

    invoke-direct {p0, v2, v3, v11, v0}, Lcom/qiniu/droid/shortvideo/o/a;->a(JII)V

    goto :goto_3

    :cond_b
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/d;->b:Ljava/lang/Object;

    monitor-enter v0

    const/16 v1, 0x4000

    :try_start_1
    invoke-static {v1}, Landroid/opengl/GLES20;->glClear(I)V

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/o/a;->p:Lcom/qiniu/droid/shortvideo/p/g;

    invoke-virtual {v1, v4}, Lcom/qiniu/droid/shortvideo/p/g;->a(I)V

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/o/a;->n:Lcom/qiniu/droid/shortvideo/n/g;

    invoke-virtual {v0, v2, v3}, Lcom/qiniu/droid/shortvideo/n/e;->a(J)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/o/a;->n:Lcom/qiniu/droid/shortvideo/n/g;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/n/e;->c()Z

    :goto_3
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "onDrawFrame: "

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "OffScreenRenderer"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_0
    move-exception v1

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1

    :cond_c
    :goto_4
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "OffScreenRenderer"

    const-string/jumbo v2, "something went wrong"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catch_0
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "OffScreenRenderer"

    const-string/jumbo v2, "update surface texture failed !!!"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private g()V
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/o/a;->j()V

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/o/a;->e()V

    return-void
.end method

.method private h()V
    .locals 3

    const-string v0, "OffScreenRenderer"

    :try_start_0
    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/o/a;->k:Landroid/graphics/SurfaceTexture;

    invoke-virtual {v1}, Landroid/graphics/SurfaceTexture;->updateTexImage()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/o/a;->t:Ljava/util/List;

    if-eqz v1, :cond_2

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/o/a;->t:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/o/a;->r:Lcom/qiniu/droid/shortvideo/o/a$b;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Lcom/qiniu/droid/shortvideo/o/a$b;->a()V

    :cond_1
    return-void

    :cond_2
    :goto_0
    sget-object v1, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v2, "something went wrong"

    invoke-virtual {v1, v0, v2}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catch_0
    sget-object v1, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v2, "update surface texture failed !!!"

    invoke-virtual {v1, v0, v2}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private i()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/o/a;->C:Ljava/util/List;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/o/a;->d()V

    :cond_0
    return-void
.end method

.method private j()V
    .locals 5

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/o/a;->l:Landroid/view/Surface;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/Surface;->release()V

    iput-object v1, p0, Lcom/qiniu/droid/shortvideo/o/a;->l:Landroid/view/Surface;

    :cond_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/o/a;->k:Landroid/graphics/SurfaceTexture;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/graphics/SurfaceTexture;->release()V

    iput-object v1, p0, Lcom/qiniu/droid/shortvideo/o/a;->k:Landroid/graphics/SurfaceTexture;

    :cond_1
    iget v0, p0, Lcom/qiniu/droid/shortvideo/o/a;->j:I

    const/4 v2, 0x0

    if-lez v0, :cond_2

    const/4 v3, 0x1

    new-array v4, v3, [I

    aput v0, v4, v2

    invoke-static {v3, v4, v2}, Landroid/opengl/GLES20;->glDeleteTextures(I[II)V

    iput v2, p0, Lcom/qiniu/droid/shortvideo/o/a;->j:I

    :cond_2
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/o/a;->o:Lcom/qiniu/droid/shortvideo/p/a;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/p/k;->o()V

    iput-object v1, p0, Lcom/qiniu/droid/shortvideo/o/a;->o:Lcom/qiniu/droid/shortvideo/p/a;

    :cond_3
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/o/a;->p:Lcom/qiniu/droid/shortvideo/p/g;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/p/g;->o()V

    iput-object v1, p0, Lcom/qiniu/droid/shortvideo/o/a;->p:Lcom/qiniu/droid/shortvideo/p/g;

    :cond_4
    iput v2, p0, Lcom/qiniu/droid/shortvideo/o/a;->w:I

    return-void
.end method


# virtual methods
.method public declared-synchronized a()V
    .locals 3

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/qiniu/droid/shortvideo/o/a;->v:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "OffScreenRenderer"

    const-string v2, "already started !!!"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :cond_0
    :try_start_1
    new-instance v0, Ljava/lang/Thread;

    const-string v1, "OffScreenRenderer"

    invoke-direct {v0, p0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    :goto_0
    iget-boolean v0, p0, Lcom/qiniu/droid/shortvideo/o/a;->v:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v0, :cond_1

    :try_start_2
    invoke-virtual {p0}, Ljava/lang/Object;->wait()V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v0

    :try_start_3
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_0

    :cond_1
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "OffScreenRenderer"

    const-string/jumbo v2, "start success !"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    goto :goto_2

    :goto_1
    throw v0

    :goto_2
    goto :goto_1
.end method

.method public a(D)V
    .locals 0

    iput-wide p1, p0, Lcom/qiniu/droid/shortvideo/o/a;->E:D

    return-void
.end method

.method public a(I)V
    .locals 3

    iput p1, p0, Lcom/qiniu/droid/shortvideo/o/a;->y:I

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "setDrawRotation: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "OffScreenRenderer"

    invoke-virtual {v0, v1, p1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public a(II)V
    .locals 3

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/o/a;->p:Lcom/qiniu/droid/shortvideo/p/g;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/p/g;->o()V

    :cond_0
    new-instance v0, Lcom/qiniu/droid/shortvideo/p/g;

    invoke-direct {v0}, Lcom/qiniu/droid/shortvideo/p/g;-><init>()V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/o/a;->p:Lcom/qiniu/droid/shortvideo/p/g;

    iget v1, p0, Lcom/qiniu/droid/shortvideo/o/a;->g:I

    iget v2, p0, Lcom/qiniu/droid/shortvideo/o/a;->h:I

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/p/g;->a(II)Z

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/o/a;->p:Lcom/qiniu/droid/shortvideo/p/g;

    iget v1, p0, Lcom/qiniu/droid/shortvideo/o/a;->y:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Lcom/qiniu/droid/shortvideo/p/g;->a(F)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/o/a;->p:Lcom/qiniu/droid/shortvideo/p/g;

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/o/a;->A:Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

    invoke-virtual {v0, p1, p2, v1}, Lcom/qiniu/droid/shortvideo/p/g;->a(IILcom/qiniu/pili/droid/shortvideo/PLDisplayMode;)Z

    return-void
.end method

.method public a(IIII)V
    .locals 3

    iput p1, p0, Lcom/qiniu/droid/shortvideo/o/a;->H:I

    iput p2, p0, Lcom/qiniu/droid/shortvideo/o/a;->I:I

    iput p3, p0, Lcom/qiniu/droid/shortvideo/o/a;->J:I

    iput p4, p0, Lcom/qiniu/droid/shortvideo/o/a;->K:I

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "setClipArea x: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " y: "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " width: "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " height: "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "OffScreenRenderer"

    invoke-virtual {v0, p2, p1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public a(IIILjava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(III",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;)V"
        }
    .end annotation

    iput p1, p0, Lcom/qiniu/droid/shortvideo/o/a;->a:I

    iput p2, p0, Lcom/qiniu/droid/shortvideo/o/a;->b:I

    iput p3, p0, Lcom/qiniu/droid/shortvideo/o/a;->c:I

    iput-object p4, p0, Lcom/qiniu/droid/shortvideo/o/a;->t:Ljava/util/List;

    const-wide/16 p1, 0x0

    iput-wide p1, p0, Lcom/qiniu/droid/shortvideo/o/a;->G:J

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/o/a;->q:Lcom/qiniu/droid/shortvideo/o/a$c;

    if-eqz p1, :cond_0

    const/4 p2, 0x2

    invoke-virtual {p1, p2}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    :cond_0
    return-void
.end method

.method public a(IILcom/qiniu/droid/shortvideo/o/a$b;)V
    .locals 0

    iput p1, p0, Lcom/qiniu/droid/shortvideo/o/a;->d:I

    iput p2, p0, Lcom/qiniu/droid/shortvideo/o/a;->e:I

    iput-object p3, p0, Lcom/qiniu/droid/shortvideo/o/a;->r:Lcom/qiniu/droid/shortvideo/o/a$b;

    return-void
.end method

.method public a(J)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/o/a;->n:Lcom/qiniu/droid/shortvideo/n/g;

    invoke-virtual {v0, p1, p2}, Lcom/qiniu/droid/shortvideo/n/e;->a(J)V

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/o/a;->n:Lcom/qiniu/droid/shortvideo/n/g;

    invoke-virtual {p1}, Lcom/qiniu/droid/shortvideo/n/e;->c()Z

    return-void
.end method

.method public a(Lcom/qiniu/droid/shortvideo/o/a$a;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/o/a;->s:Lcom/qiniu/droid/shortvideo/o/a$a;

    return-void
.end method

.method public a(Lcom/qiniu/droid/shortvideo/o/a$b;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/o/a;->r:Lcom/qiniu/droid/shortvideo/o/a$b;

    return-void
.end method

.method public a(Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/o/a;->A:Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

    return-void
.end method

.method public a(Ljava/lang/Object;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/o/a;->i:Ljava/lang/Object;

    return-void
.end method

.method public a(Ljava/lang/Runnable;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/o/a;->q:Lcom/qiniu/droid/shortvideo/o/a$c;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public a(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/qiniu/droid/shortvideo/o/a;->x:Z

    return-void
.end method

.method public declared-synchronized b()V
    .locals 3

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/qiniu/droid/shortvideo/o/a;->v:Z

    if-nez v0, :cond_0

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "OffScreenRenderer"

    const-string v2, "not started yet !!!"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/o/a;->q:Lcom/qiniu/droid/shortvideo/o/a$c;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Looper;->quit()V

    :cond_1
    :goto_0
    iget-boolean v0, p0, Lcom/qiniu/droid/shortvideo/o/a;->v:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v0, :cond_2

    :try_start_2
    invoke-virtual {p0}, Ljava/lang/Object;->wait()V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v0

    :try_start_3
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_0

    :cond_2
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "OffScreenRenderer"

    const-string/jumbo v2, "stop success !"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    goto :goto_2

    :goto_1
    throw v0

    :goto_2
    goto :goto_1
.end method

.method public b(I)V
    .locals 0

    iput p1, p0, Lcom/qiniu/droid/shortvideo/o/a;->f:I

    return-void
.end method

.method public c()V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "OffScreenRenderer"

    const-string/jumbo v2, "stop reverse !"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/o/a;->q:Lcom/qiniu/droid/shortvideo/o/a$c;

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    :cond_0
    return-void
.end method

.method public c(I)V
    .locals 0

    iput p1, p0, Lcom/qiniu/droid/shortvideo/o/a;->B:I

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/o/a;->C:Ljava/util/List;

    if-nez p1, :cond_0

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/o/a;->C:Ljava/util/List;

    goto :goto_0

    :cond_0
    invoke-interface {p1}, Ljava/util/List;->clear()V

    :goto_0
    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/o/a;->D:Ljava/util/List;

    if-nez p1, :cond_1

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/o/a;->D:Ljava/util/List;

    goto :goto_1

    :cond_1
    invoke-interface {p1}, Ljava/util/List;->clear()V

    :goto_1
    return-void
.end method

.method public d(I)V
    .locals 0

    iput p1, p0, Lcom/qiniu/droid/shortvideo/o/a;->z:I

    return-void
.end method

.method public onFrameAvailable(Landroid/graphics/SurfaceTexture;)V
    .locals 12

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->m:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "received frame count: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/qiniu/droid/shortvideo/o/a;->w:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/qiniu/droid/shortvideo/o/a;->w:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "OffScreenRenderer"

    invoke-virtual {p1, v1, v0}, Lcom/qiniu/droid/shortvideo/u/e;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/o/a;->q:Lcom/qiniu/droid/shortvideo/o/a$c;

    if-eqz p1, :cond_2

    iget v0, p0, Lcom/qiniu/droid/shortvideo/o/a;->f:I

    const/4 v1, 0x0

    if-lez v0, :cond_1

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/o/a;->t:Ljava/util/List;

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/qiniu/droid/shortvideo/o/a;->G:J

    sub-long v6, v2, v4

    iget p1, p0, Lcom/qiniu/droid/shortvideo/o/a;->f:I

    const v0, 0xf4240

    div-int/2addr v0, p1

    int-to-long v8, v0

    const-wide/16 v10, 0x0

    cmp-long p1, v4, v10

    if-eqz p1, :cond_0

    cmp-long p1, v6, v8

    if-gez p1, :cond_0

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/o/a;->q:Lcom/qiniu/droid/shortvideo/o/a$c;

    const/4 v0, 0x3

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    goto :goto_0

    :cond_0
    iput-wide v2, p0, Lcom/qiniu/droid/shortvideo/o/a;->G:J

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/o/a;->q:Lcom/qiniu/droid/shortvideo/o/a$c;

    invoke-virtual {p1, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    goto :goto_0

    :cond_1
    invoke-virtual {p1, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    :cond_2
    :goto_0
    return-void
.end method

.method public run()V
    .locals 5

    new-instance v0, Lcom/qiniu/droid/shortvideo/n/d;

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/o/a;->i:Ljava/lang/Object;

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/n/d;-><init>(Ljava/lang/Object;I)V

    new-instance v1, Lcom/qiniu/droid/shortvideo/n/g;

    iget-object v3, p0, Lcom/qiniu/droid/shortvideo/o/a;->m:Landroid/view/Surface;

    const/4 v4, 0x0

    invoke-direct {v1, v0, v3, v4}, Lcom/qiniu/droid/shortvideo/n/g;-><init>(Lcom/qiniu/droid/shortvideo/n/d;Landroid/view/Surface;Z)V

    iput-object v1, p0, Lcom/qiniu/droid/shortvideo/o/a;->n:Lcom/qiniu/droid/shortvideo/n/g;

    invoke-virtual {v1}, Lcom/qiniu/droid/shortvideo/n/e;->a()V

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/o/a;->e()V

    invoke-static {}, Landroid/os/Looper;->prepare()V

    new-instance v1, Lcom/qiniu/droid/shortvideo/o/a$c;

    invoke-direct {v1, p0}, Lcom/qiniu/droid/shortvideo/o/a$c;-><init>(Lcom/qiniu/droid/shortvideo/o/a;)V

    iput-object v1, p0, Lcom/qiniu/droid/shortvideo/o/a;->q:Lcom/qiniu/droid/shortvideo/o/a$c;

    monitor-enter p0

    :try_start_0
    iput-boolean v2, p0, Lcom/qiniu/droid/shortvideo/o/a;->v:Z

    invoke-virtual {p0}, Ljava/lang/Object;->notify()V

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/o/a;->s:Lcom/qiniu/droid/shortvideo/o/a$a;

    if-eqz v1, :cond_0

    invoke-interface {v1}, Lcom/qiniu/droid/shortvideo/o/a$a;->a()V

    :cond_0
    invoke-static {}, Landroid/os/Looper;->loop()V

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/o/a;->r:Lcom/qiniu/droid/shortvideo/o/a$b;

    if-eqz v1, :cond_1

    invoke-interface {v1}, Lcom/qiniu/droid/shortvideo/o/a$b;->onSurfaceDestroy()V

    :cond_1
    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/o/a;->j()V

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/o/a;->n:Lcom/qiniu/droid/shortvideo/n/g;

    invoke-virtual {v1}, Lcom/qiniu/droid/shortvideo/n/g;->d()V

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/n/d;->b()V

    monitor-enter p0

    :try_start_1
    iput-boolean v4, p0, Lcom/qiniu/droid/shortvideo/o/a;->v:Z

    invoke-virtual {p0}, Ljava/lang/Object;->notify()V

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    :catchall_1
    move-exception v0

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v0
.end method
