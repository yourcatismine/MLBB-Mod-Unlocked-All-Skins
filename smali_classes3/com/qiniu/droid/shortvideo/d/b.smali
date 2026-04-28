.class public Lcom/qiniu/droid/shortvideo/d/b;
.super Ljava/lang/Object;
.source "ImageComposerPreviewer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/qiniu/droid/shortvideo/d/b$b;
    }
.end annotation


# instance fields
.field private a:Landroid/os/HandlerThread;

.field private b:Landroid/os/Handler;

.field private c:Lcom/qiniu/droid/shortvideo/d/b$b;

.field private d:Lcom/qiniu/droid/shortvideo/j/e;

.field private e:Lcom/qiniu/droid/shortvideo/j/c;

.field private f:I

.field private g:I

.field private h:Z

.field private i:Lcom/qiniu/pili/droid/shortvideo/PLPreviewListener;

.field private j:D


# direct methods
.method public constructor <init>()V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lcom/qiniu/droid/shortvideo/d/b$b;->a:Lcom/qiniu/droid/shortvideo/d/b$b;

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/d/b;->c:Lcom/qiniu/droid/shortvideo/d/b$b;

    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "ImageComposerPreviewer"

    const/16 v2, -0xa

    invoke-direct {v0, v1, v2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/d/b;->a:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    new-instance v0, Lcom/qiniu/droid/shortvideo/d/b$a;

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/d/b;->a:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/qiniu/droid/shortvideo/d/b$a;-><init>(Lcom/qiniu/droid/shortvideo/d/b;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/d/b;->b:Landroid/os/Handler;

    return-void
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/d/b;)V
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/d/b;->h()V

    return-void
.end method

.method static synthetic b(Lcom/qiniu/droid/shortvideo/d/b;)V
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/d/b;->f()V

    return-void
.end method

.method static synthetic c(Lcom/qiniu/droid/shortvideo/d/b;)V
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/d/b;->g()V

    return-void
.end method

.method static synthetic d(Lcom/qiniu/droid/shortvideo/d/b;)V
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/d/b;->i()V

    return-void
.end method

.method private f()V
    .locals 10

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/d/b;->c:Lcom/qiniu/droid/shortvideo/d/b$b;

    sget-object v1, Lcom/qiniu/droid/shortvideo/d/b$b;->b:Lcom/qiniu/droid/shortvideo/d/b$b;

    if-eq v0, v1, :cond_0

    return-void

    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/d/b;->d:Lcom/qiniu/droid/shortvideo/j/e;

    iget-wide v3, p0, Lcom/qiniu/droid/shortvideo/d/b;->j:D

    double-to-long v3, v3

    invoke-virtual {v2, v3, v4}, Lcom/qiniu/droid/shortvideo/j/e;->a(J)I

    move-result v2

    const/4 v3, 0x2

    const-wide/16 v4, 0x0

    if-lez v2, :cond_2

    iget-object v6, p0, Lcom/qiniu/droid/shortvideo/d/b;->i:Lcom/qiniu/pili/droid/shortvideo/PLPreviewListener;

    if-eqz v6, :cond_1

    iget-wide v7, p0, Lcom/qiniu/droid/shortvideo/d/b;->j:D

    double-to-float v7, v7

    iget-object v8, p0, Lcom/qiniu/droid/shortvideo/d/b;->d:Lcom/qiniu/droid/shortvideo/j/e;

    invoke-virtual {v8}, Lcom/qiniu/droid/shortvideo/j/e;->a()J

    move-result-wide v8

    long-to-float v8, v8

    div-float/2addr v7, v8

    invoke-interface {v6, v7}, Lcom/qiniu/pili/droid/shortvideo/PLPreviewListener;->onProgress(F)V

    :cond_1
    iget-object v6, p0, Lcom/qiniu/droid/shortvideo/d/b;->e:Lcom/qiniu/droid/shortvideo/j/c;

    iget-wide v7, p0, Lcom/qiniu/droid/shortvideo/d/b;->j:D

    double-to-long v7, v7

    invoke-virtual {v6, v2, v7, v8}, Lcom/qiniu/droid/shortvideo/j/c;->a(IJ)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sub-long/2addr v6, v0

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/d/b;->d:Lcom/qiniu/droid/shortvideo/j/e;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/j/e;->b()I

    move-result v0

    int-to-double v0, v0

    const-wide v8, 0x408f400000000000L    # 1000.0

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    div-double v0, v8, v0

    long-to-double v6, v6

    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    sub-double/2addr v0, v6

    invoke-static {v0, v1, v4, v5}, Ljava/lang/Math;->max(DD)D

    move-result-wide v0

    iget-wide v4, p0, Lcom/qiniu/droid/shortvideo/d/b;->j:D

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/d/b;->d:Lcom/qiniu/droid/shortvideo/j/e;

    invoke-virtual {v2}, Lcom/qiniu/droid/shortvideo/j/e;->b()I

    move-result v2

    int-to-double v6, v2

    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v8, v6

    add-double/2addr v4, v8

    iput-wide v4, p0, Lcom/qiniu/droid/shortvideo/d/b;->j:D

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/d/b;->b:Landroid/os/Handler;

    double-to-long v0, v0

    invoke-virtual {v2, v3, v0, v1}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    goto :goto_0

    :cond_2
    iget-boolean v0, p0, Lcom/qiniu/droid/shortvideo/d/b;->h:Z

    if-eqz v0, :cond_4

    iput-wide v4, p0, Lcom/qiniu/droid/shortvideo/d/b;->j:D

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/d/b;->i:Lcom/qiniu/pili/droid/shortvideo/PLPreviewListener;

    if-eqz v0, :cond_3

    invoke-interface {v0}, Lcom/qiniu/pili/droid/shortvideo/PLPreviewListener;->onCompleted()V

    :cond_3
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/d/b;->b:Landroid/os/Handler;

    invoke-virtual {v0, v3}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    goto :goto_0

    :cond_4
    sget-object v0, Lcom/qiniu/droid/shortvideo/d/b$b;->c:Lcom/qiniu/droid/shortvideo/d/b$b;

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/d/b;->c:Lcom/qiniu/droid/shortvideo/d/b$b;

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/d/b;->i:Lcom/qiniu/pili/droid/shortvideo/PLPreviewListener;

    if-eqz v0, :cond_5

    invoke-interface {v0}, Lcom/qiniu/pili/droid/shortvideo/PLPreviewListener;->onCompleted()V

    :cond_5
    :goto_0
    return-void
.end method

.method private g()V
    .locals 5

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/d/b;->d:Lcom/qiniu/droid/shortvideo/j/e;

    iget-wide v1, p0, Lcom/qiniu/droid/shortvideo/d/b;->j:D

    double-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/j/e;->a(J)I

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/d/b;->i:Lcom/qiniu/pili/droid/shortvideo/PLPreviewListener;

    if-eqz v1, :cond_1

    iget-wide v2, p0, Lcom/qiniu/droid/shortvideo/d/b;->j:D

    double-to-float v2, v2

    iget-object v3, p0, Lcom/qiniu/droid/shortvideo/d/b;->d:Lcom/qiniu/droid/shortvideo/j/e;

    invoke-virtual {v3}, Lcom/qiniu/droid/shortvideo/j/e;->a()J

    move-result-wide v3

    long-to-float v3, v3

    div-float/2addr v2, v3

    invoke-interface {v1, v2}, Lcom/qiniu/pili/droid/shortvideo/PLPreviewListener;->onProgress(F)V

    :cond_1
    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/d/b;->e:Lcom/qiniu/droid/shortvideo/j/c;

    iget-wide v2, p0, Lcom/qiniu/droid/shortvideo/d/b;->j:D

    double-to-long v2, v2

    invoke-virtual {v1, v0, v2, v3}, Lcom/qiniu/droid/shortvideo/j/c;->a(IJ)V

    return-void
.end method

.method private h()V
    .locals 3

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/d/b;->c:Lcom/qiniu/droid/shortvideo/d/b$b;

    sget-object v1, Lcom/qiniu/droid/shortvideo/d/b$b;->a:Lcom/qiniu/droid/shortvideo/d/b$b;

    if-eq v0, v1, :cond_0

    sget-object v1, Lcom/qiniu/droid/shortvideo/d/b$b;->c:Lcom/qiniu/droid/shortvideo/d/b$b;

    if-eq v0, v1, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/qiniu/droid/shortvideo/d/b$b;->b:Lcom/qiniu/droid/shortvideo/d/b$b;

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/d/b;->c:Lcom/qiniu/droid/shortvideo/d/b$b;

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/d/b;->d:Lcom/qiniu/droid/shortvideo/j/e;

    iget v1, p0, Lcom/qiniu/droid/shortvideo/d/b;->f:I

    iget v2, p0, Lcom/qiniu/droid/shortvideo/d/b;->g:I

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/j/e;->a(II)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/d/b;->b:Landroid/os/Handler;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void
.end method

.method private i()V
    .locals 2

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/d/b;->c:Lcom/qiniu/droid/shortvideo/d/b$b;

    sget-object v1, Lcom/qiniu/droid/shortvideo/d/b$b;->a:Lcom/qiniu/droid/shortvideo/d/b$b;

    if-eq v0, v1, :cond_0

    iput-object v1, p0, Lcom/qiniu/droid/shortvideo/d/b;->c:Lcom/qiniu/droid/shortvideo/d/b$b;

    :cond_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/d/b;->b:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 2

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/d/b;->b:Landroid/os/Handler;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void
.end method

.method public a(II)V
    .locals 1

    iput p1, p0, Lcom/qiniu/droid/shortvideo/d/b;->f:I

    iput p2, p0, Lcom/qiniu/droid/shortvideo/d/b;->g:I

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/d/b;->d:Lcom/qiniu/droid/shortvideo/j/e;

    invoke-virtual {v0, p1, p2}, Lcom/qiniu/droid/shortvideo/j/e;->a(II)V

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/d/b;->e:Lcom/qiniu/droid/shortvideo/j/c;

    iget p2, p0, Lcom/qiniu/droid/shortvideo/d/b;->f:I

    iget v0, p0, Lcom/qiniu/droid/shortvideo/d/b;->g:I

    invoke-virtual {p1, p2, v0}, Lcom/qiniu/droid/shortvideo/j/c;->a(II)V

    return-void
.end method

.method public a(J)V
    .locals 2

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/d/b;->d:Lcom/qiniu/droid/shortvideo/j/e;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/j/e;->b()I

    move-result v0

    int-to-long v0, v0

    div-long/2addr p1, v0

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/d/b;->d:Lcom/qiniu/droid/shortvideo/j/e;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/j/e;->b()I

    move-result v0

    int-to-long v0, v0

    mul-long p1, p1, v0

    long-to-double p1, p1

    iput-wide p1, p0, Lcom/qiniu/droid/shortvideo/d/b;->j:D

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/d/b;->b:Landroid/os/Handler;

    const/4 p2, 0x3

    invoke-virtual {p1, p2}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void
.end method

.method public a(Landroid/graphics/SurfaceTexture;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/d/b;->e:Lcom/qiniu/droid/shortvideo/j/c;

    invoke-virtual {v0, p1}, Lcom/qiniu/droid/shortvideo/j/c;->a(Landroid/graphics/SurfaceTexture;)V

    return-void
.end method

.method public a(Landroid/view/Surface;Z)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/d/b;->e:Lcom/qiniu/droid/shortvideo/j/c;

    invoke-virtual {v0, p1, p2}, Lcom/qiniu/droid/shortvideo/j/c;->a(Landroid/view/Surface;Z)V

    return-void
.end method

.method public a(Lcom/qiniu/droid/shortvideo/j/e;)V
    .locals 2

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/d/b;->d:Lcom/qiniu/droid/shortvideo/j/e;

    new-instance p1, Lcom/qiniu/droid/shortvideo/j/c;

    invoke-direct {p1}, Lcom/qiniu/droid/shortvideo/j/c;-><init>()V

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/d/b;->e:Lcom/qiniu/droid/shortvideo/j/c;

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/d/b;->d:Lcom/qiniu/droid/shortvideo/j/e;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/j/e;->c()Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lcom/qiniu/droid/shortvideo/j/c;->a(Ljava/lang/Object;Z)Z

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/d/b;->b:Landroid/os/Handler;

    invoke-virtual {p1, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void
.end method

.method public a(Lcom/qiniu/pili/droid/shortvideo/PLPreviewListener;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/d/b;->i:Lcom/qiniu/pili/droid/shortvideo/PLPreviewListener;

    return-void
.end method

.method public a(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/qiniu/droid/shortvideo/d/b;->h:Z

    return-void
.end method

.method public b()V
    .locals 2

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/d/b;->e()V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/d/b;->b:Landroid/os/Handler;

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/d/b;->a:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->quitSafely()Z

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/d/b;->e:Lcom/qiniu/droid/shortvideo/j/c;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/j/c;->a()V

    return-void
.end method

.method public c()V
    .locals 2

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/d/b;->b:Landroid/os/Handler;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void
.end method

.method public d()V
    .locals 2

    const-wide/16 v0, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/qiniu/droid/shortvideo/d/b;->a(J)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/d/b;->b:Landroid/os/Handler;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void
.end method

.method public e()V
    .locals 2

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/d/b;->b:Landroid/os/Handler;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    const-wide/16 v0, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/qiniu/droid/shortvideo/d/b;->a(J)V

    return-void
.end method
