.class Lcom/qiniu/pili/droid/shortvideo/core/q$i;
.super Ljava/lang/Object;
.source "ShortVideoTranscoderCore.java"

# interfaces
.implements Lcom/qiniu/droid/shortvideo/o/a$b;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qiniu/pili/droid/shortvideo/core/q;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/qiniu/pili/droid/shortvideo/core/q;


# direct methods
.method constructor <init>(Lcom/qiniu/pili/droid/shortvideo/core/q;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$i;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private b()V
    .locals 3

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$i;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->d0(Lcom/qiniu/pili/droid/shortvideo/core/q;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$i;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    const/4 v2, 0x1

    invoke-static {v1, v2}, Lcom/qiniu/pili/droid/shortvideo/core/q;->c(Lcom/qiniu/pili/droid/shortvideo/core/q;Z)Z

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$i;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->d0(Lcom/qiniu/pili/droid/shortvideo/core/q;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->notify()V

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private c()V
    .locals 4

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$i;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->Z(Lcom/qiniu/pili/droid/shortvideo/core/q;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    :goto_0
    :try_start_0
    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$i;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->b0(Lcom/qiniu/pili/droid/shortvideo/core/q;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    :try_start_1
    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$i;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->Z(Lcom/qiniu/pili/droid/shortvideo/core/q;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v1

    :try_start_2
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$i;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/qiniu/pili/droid/shortvideo/core/q;->b(Lcom/qiniu/pili/droid/shortvideo/core/q;Z)Z

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$i;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->c0(Lcom/qiniu/pili/droid/shortvideo/core/q;)I

    move-result v1

    if-lez v1, :cond_1

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$i;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->r(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/droid/shortvideo/o/a;

    move-result-object v1

    iget-object v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$i;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v3}, Lcom/qiniu/pili/droid/shortvideo/core/q;->c0(Lcom/qiniu/pili/droid/shortvideo/core/q;)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/qiniu/droid/shortvideo/o/a;->c(I)V

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$i;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v1, v2}, Lcom/qiniu/pili/droid/shortvideo/core/q;->b(Lcom/qiniu/pili/droid/shortvideo/core/q;I)I

    :cond_1
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_2

    :goto_1
    throw v1

    :goto_2
    goto :goto_1
.end method


# virtual methods
.method public a()V
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/q$i;->b()V

    return-void
.end method

.method public a(Ljava/lang/Object;Landroid/view/Surface;)V
    .locals 6

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$i;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->S(Lcom/qiniu/pili/droid/shortvideo/core/q;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$i;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    new-instance v0, Lcom/qiniu/droid/shortvideo/q/a;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(Lcom/qiniu/pili/droid/shortvideo/core/q;)Landroid/media/MediaExtractor;

    move-result-object v1

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$i;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v2}, Lcom/qiniu/pili/droid/shortvideo/core/q;->b(Lcom/qiniu/pili/droid/shortvideo/core/q;)Landroid/media/MediaFormat;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/q/a;-><init>(Landroid/media/MediaExtractor;Landroid/media/MediaFormat;)V

    invoke-static {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(Lcom/qiniu/pili/droid/shortvideo/core/q;Lcom/qiniu/droid/shortvideo/q/b;)Lcom/qiniu/droid/shortvideo/q/b;

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$i;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    new-instance v0, Lcom/qiniu/droid/shortvideo/q/b;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(Lcom/qiniu/pili/droid/shortvideo/core/q;)Landroid/media/MediaExtractor;

    move-result-object v1

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$i;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v2}, Lcom/qiniu/pili/droid/shortvideo/core/q;->b(Lcom/qiniu/pili/droid/shortvideo/core/q;)Landroid/media/MediaFormat;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/q/b;-><init>(Landroid/media/MediaExtractor;Landroid/media/MediaFormat;)V

    invoke-static {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(Lcom/qiniu/pili/droid/shortvideo/core/q;Lcom/qiniu/droid/shortvideo/q/b;)Lcom/qiniu/droid/shortvideo/q/b;

    :goto_0
    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$i;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->T(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/droid/shortvideo/q/b;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/qiniu/droid/shortvideo/q/b;->b(Landroid/view/Surface;)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$i;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->T(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/droid/shortvideo/q/b;

    move-result-object p1

    iget-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$i;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p2}, Lcom/qiniu/pili/droid/shortvideo/core/q;->U(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/droid/shortvideo/q/b$c;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/qiniu/droid/shortvideo/q/b;->a(Lcom/qiniu/droid/shortvideo/q/b$c;)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$i;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->T(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/droid/shortvideo/q/b;

    move-result-object p1

    iget-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$i;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p2}, Lcom/qiniu/pili/droid/shortvideo/core/q;->V(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/droid/shortvideo/q/b$a;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/qiniu/droid/shortvideo/q/b;->a(Lcom/qiniu/droid/shortvideo/q/b$a;)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$i;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->q(Lcom/qiniu/pili/droid/shortvideo/core/q;)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$i;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->T(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/droid/shortvideo/q/b;

    move-result-object p1

    iget-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$i;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p2}, Lcom/qiniu/pili/droid/shortvideo/core/q;->W(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/droid/shortvideo/q/b$e;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/qiniu/droid/shortvideo/q/b;->a(Lcom/qiniu/droid/shortvideo/q/b$e;)V

    :cond_1
    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$i;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->T(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/droid/shortvideo/q/b;

    move-result-object v0

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$i;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->i(Lcom/qiniu/pili/droid/shortvideo/core/q;)J

    move-result-wide v1

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$i;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->t(Lcom/qiniu/pili/droid/shortvideo/core/q;)J

    move-result-wide v3

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$i;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->q(Lcom/qiniu/pili/droid/shortvideo/core/q;)Z

    move-result v5

    invoke-virtual/range {v0 .. v5}, Lcom/qiniu/droid/shortvideo/q/b;->a(JJZ)Z

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$i;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->X(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;

    move-result-object p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$i;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->X(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;

    move-result-object p1

    invoke-interface {p1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;->onSurfaceCreated()V

    :cond_2
    return-void
.end method

.method public onDrawFrame(IIIJ[F)I
    .locals 8

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$i;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->q(Lcom/qiniu/pili/droid/shortvideo/core/q;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/q$i;->c()V

    :cond_0
    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/q$i;->b()V

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "rendered video frame count: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$i;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v2}, Lcom/qiniu/pili/droid/shortvideo/core/q;->f0(Lcom/qiniu/pili/droid/shortvideo/core/q;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " timestampNs "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p4, p5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ShortVideoTranscoderCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$i;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->g0(Lcom/qiniu/pili/droid/shortvideo/core/q;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$i;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->n(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/pili/droid/shortvideo/encode/e;

    move-result-object v0

    invoke-virtual {v0, p4, p5}, Lcom/qiniu/pili/droid/shortvideo/encode/e;->a(J)Z

    :cond_1
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$i;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->X(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$i;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->X(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;

    move-result-object v1

    move v2, p1

    move v3, p2

    move v4, p3

    move-wide v5, p4

    move-object v7, p6

    invoke-interface/range {v1 .. v7}, Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;->onDrawFrame(IIIJ[F)I

    move-result p4

    if-lez p4, :cond_2

    move p1, p4

    :cond_2
    iget-object p4, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$i;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p4}, Lcom/qiniu/pili/droid/shortvideo/core/q;->h0(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;

    move-result-object p4

    if-eqz p4, :cond_4

    iget-object p4, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$i;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p4}, Lcom/qiniu/pili/droid/shortvideo/core/q;->Y(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/droid/shortvideo/p/d;

    move-result-object p4

    if-nez p4, :cond_3

    iget-object p4, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$i;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p4}, Lcom/qiniu/pili/droid/shortvideo/core/q;->h0(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;

    move-result-object p5

    invoke-static {p4, p5, p2, p3}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(Lcom/qiniu/pili/droid/shortvideo/core/q;Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;II)Lcom/qiniu/droid/shortvideo/p/d;

    move-result-object p2

    invoke-static {p4, p2}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(Lcom/qiniu/pili/droid/shortvideo/core/q;Lcom/qiniu/droid/shortvideo/p/d;)Lcom/qiniu/droid/shortvideo/p/d;

    :cond_3
    iget-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$i;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p2}, Lcom/qiniu/pili/droid/shortvideo/core/q;->Y(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/droid/shortvideo/p/d;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/qiniu/droid/shortvideo/p/d;->b(I)I

    move-result p1

    :cond_4
    return p1
.end method

.method public onSurfaceChanged(II)V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "surface changed width: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " height: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ShortVideoTranscoderCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$i;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->X(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$i;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->X(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;->onSurfaceChanged(II)V

    :cond_0
    return-void
.end method

.method public onSurfaceDestroy()V
    .locals 2

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$i;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->X(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$i;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->X(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;

    move-result-object v0

    invoke-interface {v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;->onSurfaceDestroy()V

    :cond_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$i;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->Y(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/droid/shortvideo/p/d;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$i;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->Y(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/droid/shortvideo/p/d;

    move-result-object v0

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/p/d;->o()V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$i;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(Lcom/qiniu/pili/droid/shortvideo/core/q;Lcom/qiniu/droid/shortvideo/p/d;)Lcom/qiniu/droid/shortvideo/p/d;

    :cond_1
    return-void
.end method
