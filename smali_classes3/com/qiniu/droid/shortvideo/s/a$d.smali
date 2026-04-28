.class Lcom/qiniu/droid/shortvideo/s/a$d;
.super Ljava/lang/Object;
.source "MultiItemComposer.java"

# interfaces
.implements Lcom/qiniu/droid/shortvideo/o/a$b;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qiniu/droid/shortvideo/s/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field volatile a:Lcom/qiniu/droid/shortvideo/p/h;

.field volatile b:Lcom/qiniu/droid/shortvideo/s/a$i;

.field final synthetic c:Lcom/qiniu/droid/shortvideo/s/a;


# direct methods
.method constructor <init>(Lcom/qiniu/droid/shortvideo/s/a;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/s/a$d;->c:Lcom/qiniu/droid/shortvideo/s/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 0

    return-void
.end method

.method public a(Ljava/lang/Object;Landroid/view/Surface;)V
    .locals 3

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/a$d;->c:Lcom/qiniu/droid/shortvideo/s/a;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/s/a;->a(Lcom/qiniu/droid/shortvideo/s/a;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/a$d;->c:Lcom/qiniu/droid/shortvideo/s/a;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/s/a;->f(Lcom/qiniu/droid/shortvideo/s/a;)Lcom/qiniu/droid/shortvideo/q/b;

    move-result-object p1

    new-instance v0, Lcom/qiniu/droid/shortvideo/s/a$h;

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/a$d;->c:Lcom/qiniu/droid/shortvideo/s/a;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/s/a$h;-><init>(Lcom/qiniu/droid/shortvideo/s/a;Lcom/qiniu/droid/shortvideo/s/a$a;)V

    invoke-virtual {p1, v0}, Lcom/qiniu/droid/shortvideo/q/b;->a(Lcom/qiniu/droid/shortvideo/q/b$c;)V

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/a$d;->c:Lcom/qiniu/droid/shortvideo/s/a;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/s/a;->f(Lcom/qiniu/droid/shortvideo/s/a;)Lcom/qiniu/droid/shortvideo/q/b;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/qiniu/droid/shortvideo/q/b;->b(Landroid/view/Surface;)V

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/a$d;->c:Lcom/qiniu/droid/shortvideo/s/a;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/s/a;->f(Lcom/qiniu/droid/shortvideo/s/a;)Lcom/qiniu/droid/shortvideo/q/b;

    move-result-object p1

    invoke-virtual {p1}, Lcom/qiniu/droid/shortvideo/q/b;->d()Z

    :cond_0
    return-void
.end method

.method public onDrawFrame(IIIJ[F)I
    .locals 17

    move-object/from16 v1, p0

    move-wide/from16 v2, p4

    const-wide/16 v4, 0x3e8

    div-long v6, v2, v4

    iget-object v0, v1, Lcom/qiniu/droid/shortvideo/s/a$d;->c:Lcom/qiniu/droid/shortvideo/s/a;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/s/a;->g(Lcom/qiniu/droid/shortvideo/s/a;)J

    move-result-wide v8

    sub-long/2addr v6, v8

    iget-object v0, v1, Lcom/qiniu/droid/shortvideo/s/a$d;->c:Lcom/qiniu/droid/shortvideo/s/a;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/s/a;->h(Lcom/qiniu/droid/shortvideo/s/a;)Ljava/util/LinkedList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/LinkedList;->getFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;->getDurationMs()J

    move-result-wide v8

    mul-long v8, v8, v4

    sub-long/2addr v8, v6

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;->getTransitionTimeMs()J

    move-result-wide v6

    mul-long v6, v6, v4

    cmp-long v10, v8, v6

    if-gez v10, :cond_2

    iget-object v6, v1, Lcom/qiniu/droid/shortvideo/s/a$d;->a:Lcom/qiniu/droid/shortvideo/p/h;

    if-nez v6, :cond_0

    iget-object v6, v1, Lcom/qiniu/droid/shortvideo/s/a$d;->c:Lcom/qiniu/droid/shortvideo/s/a;

    move/from16 v7, p2

    move/from16 v14, p3

    invoke-static {v6, v7, v14}, Lcom/qiniu/droid/shortvideo/s/a;->a(Lcom/qiniu/droid/shortvideo/s/a;II)Lcom/qiniu/droid/shortvideo/s/a$i;

    move-result-object v6

    iput-object v6, v1, Lcom/qiniu/droid/shortvideo/s/a$d;->b:Lcom/qiniu/droid/shortvideo/s/a$i;

    iget-object v10, v1, Lcom/qiniu/droid/shortvideo/s/a$d;->c:Lcom/qiniu/droid/shortvideo/s/a;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;->getTransitionTimeMs()J

    move-result-wide v11

    iget-object v0, v1, Lcom/qiniu/droid/shortvideo/s/a$d;->b:Lcom/qiniu/droid/shortvideo/s/a$i;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/s/a$i;->c()I

    move-result v15

    iget-object v0, v1, Lcom/qiniu/droid/shortvideo/s/a$d;->b:Lcom/qiniu/droid/shortvideo/s/a$i;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/s/a$i;->a()I

    move-result v16

    move/from16 v13, p2

    invoke-static/range {v10 .. v16}, Lcom/qiniu/droid/shortvideo/s/a;->a(Lcom/qiniu/droid/shortvideo/s/a;JIIII)Lcom/qiniu/droid/shortvideo/p/h;

    move-result-object v0

    iput-object v0, v1, Lcom/qiniu/droid/shortvideo/s/a$d;->a:Lcom/qiniu/droid/shortvideo/p/h;

    iget-object v0, v1, Lcom/qiniu/droid/shortvideo/s/a$d;->c:Lcom/qiniu/droid/shortvideo/s/a;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/s/a;->i(Lcom/qiniu/droid/shortvideo/s/a;)Lcom/qiniu/droid/shortvideo/o/a;

    move-result-object v0

    iget-object v6, v1, Lcom/qiniu/droid/shortvideo/s/a$d;->c:Lcom/qiniu/droid/shortvideo/s/a;

    invoke-static {v6}, Lcom/qiniu/droid/shortvideo/s/a;->j(Lcom/qiniu/droid/shortvideo/s/a;)I

    move-result v6

    iget-object v7, v1, Lcom/qiniu/droid/shortvideo/s/a$d;->c:Lcom/qiniu/droid/shortvideo/s/a;

    invoke-static {v7}, Lcom/qiniu/droid/shortvideo/s/a;->k(Lcom/qiniu/droid/shortvideo/s/a;)I

    move-result v7

    invoke-virtual {v0, v6, v7}, Lcom/qiniu/droid/shortvideo/o/a;->a(II)V

    :cond_0
    iget-object v0, v1, Lcom/qiniu/droid/shortvideo/s/a$d;->c:Lcom/qiniu/droid/shortvideo/s/a;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/s/a;->l(Lcom/qiniu/droid/shortvideo/s/a;)V

    iget-object v0, v1, Lcom/qiniu/droid/shortvideo/s/a$d;->b:Lcom/qiniu/droid/shortvideo/s/a$i;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/s/a$i;->b()I

    move-result v0

    if-lez v0, :cond_1

    iget-object v0, v1, Lcom/qiniu/droid/shortvideo/s/a$d;->c:Lcom/qiniu/droid/shortvideo/s/a;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/s/a;->m(Lcom/qiniu/droid/shortvideo/s/a;)Lcom/qiniu/droid/shortvideo/p/l;

    move-result-object v0

    iget-object v6, v1, Lcom/qiniu/droid/shortvideo/s/a$d;->b:Lcom/qiniu/droid/shortvideo/s/a$i;

    invoke-virtual {v6}, Lcom/qiniu/droid/shortvideo/s/a$i;->b()I

    move-result v6

    invoke-virtual {v0, v6}, Lcom/qiniu/droid/shortvideo/p/k;->b(I)I

    move-result v0

    :cond_1
    iget-object v6, v1, Lcom/qiniu/droid/shortvideo/s/a$d;->a:Lcom/qiniu/droid/shortvideo/p/h;

    mul-long v8, v8, v4

    move/from16 v4, p1

    invoke-virtual {v6, v4, v0, v8, v9}, Lcom/qiniu/droid/shortvideo/p/h;->a(IIJ)I

    move-result v0

    goto :goto_0

    :cond_2
    move/from16 v4, p1

    move v0, v4

    :goto_0
    iget-object v4, v1, Lcom/qiniu/droid/shortvideo/s/a$d;->c:Lcom/qiniu/droid/shortvideo/s/a;

    invoke-static {v4}, Lcom/qiniu/droid/shortvideo/s/a;->n(Lcom/qiniu/droid/shortvideo/s/a;)Ljava/lang/Object;

    move-result-object v4

    monitor-enter v4

    :try_start_0
    iget-object v5, v1, Lcom/qiniu/droid/shortvideo/s/a$d;->c:Lcom/qiniu/droid/shortvideo/s/a;

    const/4 v6, 0x1

    invoke-static {v5, v6}, Lcom/qiniu/droid/shortvideo/s/a;->a(Lcom/qiniu/droid/shortvideo/s/a;Z)Z

    iget-object v5, v1, Lcom/qiniu/droid/shortvideo/s/a$d;->c:Lcom/qiniu/droid/shortvideo/s/a;

    invoke-static {v5}, Lcom/qiniu/droid/shortvideo/s/a;->n(Lcom/qiniu/droid/shortvideo/s/a;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->notify()V

    monitor-exit v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v4, v1, Lcom/qiniu/droid/shortvideo/s/a$d;->c:Lcom/qiniu/droid/shortvideo/s/a;

    invoke-static {v4}, Lcom/qiniu/droid/shortvideo/s/a;->p(Lcom/qiniu/droid/shortvideo/s/a;)Lcom/qiniu/pili/droid/shortvideo/encode/e;

    move-result-object v4

    invoke-virtual {v4, v2, v3}, Lcom/qiniu/pili/droid/shortvideo/encode/e;->a(J)Z

    return v0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public onSurfaceChanged(II)V
    .locals 0

    return-void
.end method

.method public onSurfaceDestroy()V
    .locals 2

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/a$d;->a:Lcom/qiniu/droid/shortvideo/p/h;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/a$d;->a:Lcom/qiniu/droid/shortvideo/p/h;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/p/h;->o()V

    iput-object v1, p0, Lcom/qiniu/droid/shortvideo/s/a$d;->a:Lcom/qiniu/droid/shortvideo/p/h;

    :cond_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/a$d;->b:Lcom/qiniu/droid/shortvideo/s/a$i;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/a$d;->b:Lcom/qiniu/droid/shortvideo/s/a$i;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/s/a$i;->b()I

    move-result v0

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/l/b;->a(I)V

    iput-object v1, p0, Lcom/qiniu/droid/shortvideo/s/a$d;->b:Lcom/qiniu/droid/shortvideo/s/a$i;

    :cond_1
    return-void
.end method
