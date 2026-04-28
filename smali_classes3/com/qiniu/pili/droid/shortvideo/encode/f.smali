.class public abstract Lcom/qiniu/pili/droid/shortvideo/encode/f;
.super Lcom/qiniu/pili/droid/shortvideo/encode/a;
.source "SWEncoderBase.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/qiniu/pili/droid/shortvideo/encode/f$a;
    }
.end annotation


# static fields
.field private static final r:Z


# instance fields
.field private l:Ljava/util/concurrent/LinkedBlockingQueue;

.field private m:Ljava/util/concurrent/LinkedBlockingQueue;

.field protected n:Ljava/nio/ByteBuffer;

.field private o:I

.field private p:Ljava/lang/Object;

.field private q:Lcom/qiniu/droid/shortvideo/u/j;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    invoke-static {}, Lcom/qiniu/droid/shortvideo/u/i;->d()Lcom/qiniu/droid/shortvideo/u/i;

    move-result-object v0

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/u/i;->c()Z

    move-result v0

    sput-boolean v0, Lcom/qiniu/pili/droid/shortvideo/encode/f;->r:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/encode/a;-><init>()V

    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v0}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/f;->l:Ljava/util/concurrent/LinkedBlockingQueue;

    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v0}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/f;->m:Ljava/util/concurrent/LinkedBlockingQueue;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/f;->p:Ljava/lang/Object;

    new-instance v0, Lcom/qiniu/droid/shortvideo/u/j;

    invoke-direct {v0}, Lcom/qiniu/droid/shortvideo/u/j;-><init>()V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/f;->q:Lcom/qiniu/droid/shortvideo/u/j;

    return-void
.end method

.method private n()V
    .locals 9

    const-string v0, "buffer use done, return back "

    sget-object v1, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/u/l;->c()Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "wait for frames"

    invoke-virtual {v1, v2, v3}, Lcom/qiniu/droid/shortvideo/u/e;->a(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_0
    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/f;->l:Ljava/util/concurrent/LinkedBlockingQueue;

    sget-object v2, Ljava/util/concurrent/TimeUnit;->MICROSECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0x3e8

    invoke-virtual {v1, v3, v4, v2}, Ljava/util/concurrent/LinkedBlockingQueue;->poll(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/qiniu/pili/droid/shortvideo/encode/f$a;
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_2

    iget-object v2, v1, Lcom/qiniu/pili/droid/shortvideo/encode/f$a;->a:Ljava/nio/ByteBuffer;

    if-eqz v2, :cond_2

    sget-object v2, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/u/l;->c()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "do encode frames, size = "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v5, v1, Lcom/qiniu/pili/droid/shortvideo/encode/f$a;->b:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ", ts = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v5, v1, Lcom/qiniu/pili/droid/shortvideo/encode/f$a;->c:J

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lcom/qiniu/droid/shortvideo/u/e;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/encode/f;->n:Ljava/nio/ByteBuffer;

    if-nez v2, :cond_0

    iget v2, v1, Lcom/qiniu/pili/droid/shortvideo/encode/f$a;->b:I

    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    iput-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/encode/f;->n:Ljava/nio/ByteBuffer;

    :cond_0
    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/encode/f;->n:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    iget-object v4, p0, Lcom/qiniu/pili/droid/shortvideo/encode/f;->n:Ljava/nio/ByteBuffer;

    iget-object v2, v1, Lcom/qiniu/pili/droid/shortvideo/encode/f$a;->a:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v5

    iget v6, v1, Lcom/qiniu/pili/droid/shortvideo/encode/f$a;->b:I

    iget-wide v7, v1, Lcom/qiniu/pili/droid/shortvideo/encode/f$a;->c:J

    move-object v3, p0

    invoke-virtual/range {v3 .. v8}, Lcom/qiniu/pili/droid/shortvideo/encode/f;->a(Ljava/nio/ByteBuffer;[BIJ)Z

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/f;->p:Ljava/lang/Object;

    monitor-enter v1

    :try_start_1
    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/encode/f;->m:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v2}, Ljava/util/concurrent/LinkedBlockingQueue;->poll()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-ltz v2, :cond_1

    iget-object v3, p0, Lcom/qiniu/pili/droid/shortvideo/encode/f;->q:Lcom/qiniu/droid/shortvideo/u/j;

    invoke-virtual {v3, v2}, Lcom/qiniu/droid/shortvideo/u/j;->b(I)V

    sget-object v3, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/u/l;->c()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v4, v0}, Lcom/qiniu/droid/shortvideo/u/e;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/u/l;->c()Ljava/lang/String;

    move-result-object v2

    const-string v3, "leave the tmp buffer to gc"

    invoke-virtual {v0, v2, v3}, Lcom/qiniu/droid/shortvideo/u/e;->e(Ljava/lang/String;Ljava/lang/String;)V

    :goto_1
    monitor-exit v1

    goto :goto_2

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    :cond_2
    :goto_2
    return-void
.end method


# virtual methods
.method public a(J)Z
    .locals 1

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/u/l;->c()Ljava/lang/String;

    move-result-object p2

    const-string/jumbo v0, "unimplemented !"

    invoke-virtual {p1, p2, v0}, Lcom/qiniu/droid/shortvideo/u/e;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    return p1
.end method

.method public a(Ljava/nio/ByteBuffer;IJ)Z
    .locals 10

    const-string v0, "found a buffer to reuse, index: "

    const-string v1, "buffer size changed from "

    sget-boolean v2, Lcom/qiniu/pili/droid/shortvideo/encode/f;->r:Z

    const/4 v3, 0x0

    if-eqz v2, :cond_5

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/u/l;->a()Z

    move-result v2

    if-eqz v2, :cond_0

    goto/16 :goto_2

    :cond_0
    invoke-virtual {p0, p3, p4}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->b(J)J

    move-result-wide v8

    const-wide/16 p3, 0x0

    cmp-long v2, v8, p3

    if-gez v2, :cond_1

    return v3

    :cond_1
    iget-object p3, p0, Lcom/qiniu/pili/droid/shortvideo/encode/f;->p:Ljava/lang/Object;

    monitor-enter p3

    :try_start_0
    iget p4, p0, Lcom/qiniu/pili/droid/shortvideo/encode/f;->o:I

    if-eq p4, p2, :cond_2

    sget-object p4, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/u/l;->c()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/f;->o:I

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " to "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", reallocate now."

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p4, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iput p2, p0, Lcom/qiniu/pili/droid/shortvideo/encode/f;->o:I

    iget-object p4, p0, Lcom/qiniu/pili/droid/shortvideo/encode/f;->q:Lcom/qiniu/droid/shortvideo/u/j;

    invoke-virtual {p4}, Lcom/qiniu/droid/shortvideo/u/j;->b()V

    iget-object p4, p0, Lcom/qiniu/pili/droid/shortvideo/encode/f;->q:Lcom/qiniu/droid/shortvideo/u/j;

    iget v1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/f;->o:I

    const/4 v2, 0x6

    invoke-virtual {p4, v1, v2}, Lcom/qiniu/droid/shortvideo/u/j;->a(II)V

    :cond_2
    iget-object p4, p0, Lcom/qiniu/pili/droid/shortvideo/encode/f;->q:Lcom/qiniu/droid/shortvideo/u/j;

    invoke-virtual {p4}, Lcom/qiniu/droid/shortvideo/u/j;->a()I

    move-result p4

    if-ltz p4, :cond_3

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/f;->q:Lcom/qiniu/droid/shortvideo/u/j;

    invoke-virtual {v1, p4}, Lcom/qiniu/droid/shortvideo/u/j;->a(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    sget-object v2, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/u/l;->c()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v3, v0}, Lcom/qiniu/droid/shortvideo/u/e;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_3
    const/4 v1, 0x0

    :goto_0
    monitor-exit p3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_4

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->capacity()I

    move-result p3

    invoke-static {p3}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/u/l;->c()Ljava/lang/String;

    move-result-object v1

    const-string v2, "cannot find a buffer to reuse, allocate a tmp one."

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->e(Ljava/lang/String;Ljava/lang/String;)V

    move-object v6, p3

    goto :goto_1

    :cond_4
    move-object v6, v1

    :goto_1
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p3

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result p1

    invoke-virtual {v6, p3, p1, p2}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/u/l;->c()Ljava/lang/String;

    move-result-object p3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "input frame, size =  "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", ts = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, p3, v0}, Lcom/qiniu/droid/shortvideo/u/e;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/f;->m:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/util/concurrent/LinkedBlockingQueue;->add(Ljava/lang/Object;)Z

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/f;->l:Ljava/util/concurrent/LinkedBlockingQueue;

    new-instance p3, Lcom/qiniu/pili/droid/shortvideo/encode/f$a;

    move-object v4, p3

    move-object v5, p0

    move v7, p2

    invoke-direct/range {v4 .. v9}, Lcom/qiniu/pili/droid/shortvideo/encode/f$a;-><init>(Lcom/qiniu/pili/droid/shortvideo/encode/f;Ljava/nio/ByteBuffer;IJ)V

    invoke-virtual {p1, p3}, Ljava/util/concurrent/LinkedBlockingQueue;->add(Ljava/lang/Object;)Z

    invoke-virtual {p0}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->g()V

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/u/l;->c()Ljava/lang/String;

    move-result-object p2

    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "input frame done, num = "

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p4, p0, Lcom/qiniu/pili/droid/shortvideo/encode/f;->l:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {p4}, Ljava/util/concurrent/LinkedBlockingQueue;->size()I

    move-result p4

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p2, p3}, Lcom/qiniu/droid/shortvideo/u/e;->a(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1

    :cond_5
    :goto_2
    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/u/l;->c()Ljava/lang/String;

    move-result-object p2

    const-string/jumbo p3, "stop is marked, not accepting anymore frames."

    invoke-virtual {p1, p2, p3}, Lcom/qiniu/droid/shortvideo/u/e;->e(Ljava/lang/String;Ljava/lang/String;)V

    return v3
.end method

.method abstract a(Ljava/nio/ByteBuffer;[BIJ)Z
.end method

.method public d()Z
    .locals 4

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/u/l;->c()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "start +"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    sget-boolean v0, Lcom/qiniu/pili/droid/shortvideo/encode/f;->r:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/u/l;->c()Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "start failed !"

    invoke-virtual {v0, v2, v3}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    :cond_0
    iput v1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/f;->o:I

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/u/l;->c()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "start -"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-super {p0}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->d()Z

    move-result v0

    return v0
.end method

.method public e()Z
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/u/l;->c()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "stop +"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    sget-boolean v0, Lcom/qiniu/pili/droid/shortvideo/encode/f;->r:Z

    if-nez v0, :cond_0

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/u/l;->c()Ljava/lang/String;

    move-result-object v1

    const-string v2, "encode thread not started !"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    return v0

    :cond_0
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/u/l;->c()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "stop -"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-super {p0}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->e()Z

    move-result v0

    return v0
.end method

.method abstract j()Z
.end method

.method abstract k()Z
.end method

.method abstract l()Z
.end method

.method abstract m()Z
.end method

.method public run()V
    .locals 4

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/u/l;->c()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "run +"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/qiniu/pili/droid/shortvideo/encode/f;->k()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_5

    invoke-virtual {p0}, Lcom/qiniu/pili/droid/shortvideo/encode/f;->l()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_2

    :cond_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/a;->k:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

    if-eqz v0, :cond_1

    const/4 v2, 0x1

    invoke-interface {v0, v2}, Lcom/qiniu/pili/droid/shortvideo/encode/a$a;->b(Z)V

    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/u/l;->a()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-virtual {p0}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->i()Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_1

    :cond_2
    invoke-virtual {p0}, Lcom/qiniu/pili/droid/shortvideo/encode/f;->j()Z

    invoke-virtual {p0}, Lcom/qiniu/pili/droid/shortvideo/encode/f;->m()Z

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/a;->k:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

    if-eqz v0, :cond_3

    invoke-interface {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/encode/a$a;->a(Z)V

    :cond_3
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/u/l;->c()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "run -"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_4
    :goto_1
    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/encode/f;->n()V

    goto :goto_0

    :cond_5
    :goto_2
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/u/l;->c()Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "start failed !"

    invoke-virtual {v0, v2, v3}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/a;->k:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

    if-eqz v0, :cond_6

    invoke-interface {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/encode/a$a;->b(Z)V

    :cond_6
    return-void
.end method
