.class final Lcom/bytedance/framwork/core/sdklog/f;
.super Ljava/lang/Thread;
.source "LogSender.java"


# static fields
.field static final a:Ljava/lang/String; = "magic_tag"

.field static final b:Ljava/lang/String; = "log_queue"

.field static final c:Ljava/lang/String; = "message"

.field static final d:Ljava/lang/String; = "success"

.field private static final e:Ljava/lang/String; = "LogSender"

.field private static final f:J = 0x1d4c0L

.field private static final g:J = 0x927c0L

.field private static final h:J = 0x337f9800L


# instance fields
.field private final i:Landroid/content/Context;

.field private final j:Ljava/lang/Object;

.field private final k:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final l:Lcom/bytedance/framwork/core/sdklog/e;

.field private m:J

.field private n:J

.field private o:J

.field private p:Lcom/bytedance/framwork/core/sdklog/d;

.field private final q:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lcom/bytedance/framwork/core/sdklog/b;",
            ">;"
        }
    .end annotation
.end field

.field private r:I


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/bytedance/framwork/core/sdklog/d;Ljava/util/LinkedList;Ljava/util/concurrent/atomic/AtomicBoolean;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/bytedance/framwork/core/sdklog/d;",
            "Ljava/util/LinkedList<",
            "Lcom/bytedance/framwork/core/sdklog/b;",
            ">;",
            "Ljava/util/concurrent/atomic/AtomicBoolean;",
            ")V"
        }
    .end annotation

    const-string v0, "LogSender"

    invoke-direct {p0, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/bytedance/framwork/core/sdklog/f;->j:Ljava/lang/Object;

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/bytedance/framwork/core/sdklog/f;->m:J

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/bytedance/framwork/core/sdklog/f;->n:J

    const-wide/32 v0, 0x1d4c0

    iput-wide v0, p0, Lcom/bytedance/framwork/core/sdklog/f;->o:J

    iput-object p2, p0, Lcom/bytedance/framwork/core/sdklog/f;->p:Lcom/bytedance/framwork/core/sdklog/d;

    iput-object p1, p0, Lcom/bytedance/framwork/core/sdklog/f;->i:Landroid/content/Context;

    iput-object p3, p0, Lcom/bytedance/framwork/core/sdklog/f;->q:Ljava/util/LinkedList;

    iput-object p4, p0, Lcom/bytedance/framwork/core/sdklog/f;->k:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-static {p1}, Lcom/bytedance/framwork/core/sdklog/e;->a(Landroid/content/Context;)Lcom/bytedance/framwork/core/sdklog/e;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/framwork/core/sdklog/f;->l:Lcom/bytedance/framwork/core/sdklog/e;

    return-void
.end method

.method private a(Lcom/bytedance/framwork/core/sdklog/a;Ljava/lang/String;[B)Z
    .locals 1

    if-eqz p3, :cond_1

    array-length v0, p3

    if-lez v0, :cond_1

    if-eqz p1, :cond_1

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1, p2, p3}, Lcom/bytedance/framwork/core/sdklog/a;->a(Ljava/lang/String;[B)Z

    move-result p1

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method private c()V
    .locals 8

    invoke-direct {p0}, Lcom/bytedance/framwork/core/sdklog/f;->f()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklog/f;->p:Lcom/bytedance/framwork/core/sdklog/d;

    invoke-virtual {v0}, Lcom/bytedance/framwork/core/sdklog/d;->a()Ljava/util/Map;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_4

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-direct {p0}, Lcom/bytedance/framwork/core/sdklog/f;->f()Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_1

    :cond_1
    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/bytedance/framwork/core/sdklog/a;

    if-nez v3, :cond_2

    goto :goto_0

    :cond_2
    invoke-virtual {v3}, Lcom/bytedance/framwork/core/sdklog/a;->b()Lcom/bytedance/framwork/core/sdklog/a$b;

    move-result-object v3

    if-nez v3, :cond_3

    goto :goto_0

    :cond_3
    iget-object v4, p0, Lcom/bytedance/framwork/core/sdklog/f;->l:Lcom/bytedance/framwork/core/sdklog/e;

    invoke-interface {v3}, Lcom/bytedance/framwork/core/sdklog/a$b;->getMaxRetryCount()I

    move-result v5

    invoke-interface {v3}, Lcom/bytedance/framwork/core/sdklog/a$b;->getLogExpireTime()J

    move-result-wide v6

    invoke-virtual {v4, v2, v5, v6, v7}, Lcom/bytedance/framwork/core/sdklog/e;->a(Ljava/lang/String;IJ)V

    goto :goto_0

    :cond_4
    :goto_1
    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklog/f;->l:Lcom/bytedance/framwork/core/sdklog/e;

    const/4 v1, -0x1

    const-wide/32 v2, 0x337f9800

    const/4 v4, 0x0

    invoke-virtual {v0, v4, v1, v2, v3}, Lcom/bytedance/framwork/core/sdklog/e;->a(Ljava/lang/String;IJ)V

    return-void
.end method

.method private d()Z
    .locals 6

    invoke-direct {p0}, Lcom/bytedance/framwork/core/sdklog/f;->f()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklog/f;->q:Ljava/util/LinkedList;

    monitor-enter v0

    :try_start_0
    invoke-direct {p0}, Lcom/bytedance/framwork/core/sdklog/f;->f()Z

    move-result v2

    if-eqz v2, :cond_1

    monitor-exit v0

    return v1

    :cond_1
    iget-object v2, p0, Lcom/bytedance/framwork/core/sdklog/f;->q:Ljava/util/LinkedList;

    invoke-virtual {v2}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    iget-object v2, p0, Lcom/bytedance/framwork/core/sdklog/f;->q:Ljava/util/LinkedList;

    invoke-virtual {v2}, Ljava/util/LinkedList;->poll()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bytedance/framwork/core/sdklog/b;

    goto :goto_0

    :cond_2
    const/4 v2, 0x0

    :goto_0
    iget-object v3, p0, Lcom/bytedance/framwork/core/sdklog/f;->q:Ljava/util/LinkedList;

    invoke-virtual {v3}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_3

    const/4 v1, 0x1

    :cond_3
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_4

    :try_start_1
    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklog/f;->l:Lcom/bytedance/framwork/core/sdklog/e;

    iget-object v3, v2, Lcom/bytedance/framwork/core/sdklog/b;->type:Ljava/lang/String;

    iget-object v2, v2, Lcom/bytedance/framwork/core/sdklog/b;->value:[B

    invoke-virtual {v0, v3, v2}, Lcom/bytedance/framwork/core/sdklog/e;->a(Ljava/lang/String;[B)J

    move-result-wide v2

    const-wide v4, 0x7fffffffffffffffL

    cmp-long v0, v2, v4

    if-ltz v0, :cond_4

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklog/f;->l:Lcom/bytedance/framwork/core/sdklog/e;

    invoke-virtual {v0}, Lcom/bytedance/framwork/core/sdklog/e;->c()V
    :try_end_1
    .catch Landroid/database/sqlite/SQLiteFullException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklog/f;->l:Lcom/bytedance/framwork/core/sdklog/e;

    invoke-virtual {v0}, Lcom/bytedance/framwork/core/sdklog/e;->c()V

    :cond_4
    :goto_1
    return v1

    :catchall_0
    move-exception v1

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method private e()Z
    .locals 24

    move-object/from16 v1, p0

    invoke-direct/range {p0 .. p0}, Lcom/bytedance/framwork/core/sdklog/f;->f()Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    return v2

    :cond_0
    iget-wide v3, v1, Lcom/bytedance/framwork/core/sdklog/f;->m:J

    const-wide/16 v5, 0x0

    cmp-long v0, v3, v5

    if-gez v0, :cond_1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iget-wide v7, v1, Lcom/bytedance/framwork/core/sdklog/f;->n:J

    sub-long/2addr v3, v7

    const-wide/32 v7, 0x927c0

    cmp-long v0, v3, v7

    if-lez v0, :cond_1

    iput-wide v5, v1, Lcom/bytedance/framwork/core/sdklog/f;->m:J

    invoke-direct/range {p0 .. p0}, Lcom/bytedance/framwork/core/sdklog/f;->c()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iput-wide v3, v1, Lcom/bytedance/framwork/core/sdklog/f;->n:J

    :cond_1
    iget-object v0, v1, Lcom/bytedance/framwork/core/sdklog/f;->i:Landroid/content/Context;

    invoke-static {v0}, Lcom/bytedance/framwork/core/sdklog/c;->a(Landroid/content/Context;)Z

    move-result v0

    const-wide/32 v3, 0x1d4c0

    if-nez v0, :cond_2

    iput-wide v3, v1, Lcom/bytedance/framwork/core/sdklog/f;->o:J

    return v2

    :cond_2
    iget-object v0, v1, Lcom/bytedance/framwork/core/sdklog/f;->l:Lcom/bytedance/framwork/core/sdklog/e;

    iget-wide v7, v1, Lcom/bytedance/framwork/core/sdklog/f;->m:J

    invoke-virtual {v0, v7, v8}, Lcom/bytedance/framwork/core/sdklog/e;->a(J)Lcom/bytedance/framwork/core/sdklog/b;

    move-result-object v7

    const/4 v0, 0x0

    if-nez v7, :cond_5

    iget-wide v7, v1, Lcom/bytedance/framwork/core/sdklog/f;->m:J

    cmp-long v9, v7, v5

    if-nez v9, :cond_3

    iget-object v7, v1, Lcom/bytedance/framwork/core/sdklog/f;->l:Lcom/bytedance/framwork/core/sdklog/e;

    invoke-virtual {v7, v0}, Lcom/bytedance/framwork/core/sdklog/e;->a(Ljava/lang/String;)J

    move-result-wide v7

    cmp-long v0, v7, v5

    if-nez v0, :cond_3

    iput-wide v5, v1, Lcom/bytedance/framwork/core/sdklog/f;->o:J

    return v2

    :cond_3
    iget-wide v5, v1, Lcom/bytedance/framwork/core/sdklog/f;->m:J

    const-wide/16 v7, -0x1

    cmp-long v0, v5, v7

    if-nez v0, :cond_4

    iput-wide v3, v1, Lcom/bytedance/framwork/core/sdklog/f;->o:J

    :cond_4
    iput-wide v7, v1, Lcom/bytedance/framwork/core/sdklog/f;->m:J

    return v2

    :cond_5
    iget-wide v8, v1, Lcom/bytedance/framwork/core/sdklog/f;->m:J

    iget-wide v10, v7, Lcom/bytedance/framwork/core/sdklog/b;->id:J

    cmp-long v12, v8, v10

    if-gez v12, :cond_6

    iget-wide v8, v7, Lcom/bytedance/framwork/core/sdklog/b;->id:J

    iput-wide v8, v1, Lcom/bytedance/framwork/core/sdklog/f;->m:J

    goto :goto_0

    :cond_6
    iget-wide v8, v1, Lcom/bytedance/framwork/core/sdklog/f;->m:J

    const-wide/16 v10, 0x1

    add-long/2addr v8, v10

    iput-wide v8, v1, Lcom/bytedance/framwork/core/sdklog/f;->m:J

    :goto_0
    iget-object v8, v7, Lcom/bytedance/framwork/core/sdklog/b;->value:[B

    const/4 v9, 0x1

    if-eqz v8, :cond_13

    iget-object v8, v7, Lcom/bytedance/framwork/core/sdklog/b;->value:[B

    array-length v8, v8

    if-gtz v8, :cond_7

    goto/16 :goto_6

    :cond_7
    iget-object v0, v1, Lcom/bytedance/framwork/core/sdklog/f;->p:Lcom/bytedance/framwork/core/sdklog/d;

    iget-object v8, v7, Lcom/bytedance/framwork/core/sdklog/b;->type:Ljava/lang/String;

    invoke-virtual {v0, v8}, Lcom/bytedance/framwork/core/sdklog/d;->b(Ljava/lang/String;)Lcom/bytedance/framwork/core/sdklog/a;

    move-result-object v8

    if-nez v8, :cond_8

    return v9

    :cond_8
    invoke-virtual {v8}, Lcom/bytedance/framwork/core/sdklog/a;->b()Lcom/bytedance/framwork/core/sdklog/a$b;

    move-result-object v10

    invoke-virtual {v8}, Lcom/bytedance/framwork/core/sdklog/a;->c()Lcom/bytedance/framwork/core/sdklog/a$c;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    invoke-interface {v10}, Lcom/bytedance/framwork/core/sdklog/a$b;->getRetryInterval()J

    move-result-wide v13

    if-eqz v0, :cond_b

    invoke-interface {v0}, Lcom/bytedance/framwork/core/sdklog/a$c;->getRemoveSwitch()Z

    move-result v15

    if-eqz v15, :cond_9

    move-object v0, v10

    const/4 v3, 0x1

    goto/16 :goto_7

    :cond_9
    invoke-interface {v0}, Lcom/bytedance/framwork/core/sdklog/a$c;->getStopInterval()J

    move-result-wide v15

    cmp-long v17, v15, v5

    if-lez v17, :cond_a

    invoke-virtual {v8}, Lcom/bytedance/framwork/core/sdklog/a;->getLastStopTime()J

    move-result-wide v17

    sub-long v17, v11, v17

    cmp-long v19, v17, v15

    if-gez v19, :cond_a

    return v9

    :cond_a
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v8, v3, v4}, Lcom/bytedance/framwork/core/sdklog/a;->setLastStopTime(J)V

    :cond_b
    cmp-long v3, v13, v5

    if-lez v3, :cond_c

    iget v3, v7, Lcom/bytedance/framwork/core/sdklog/b;->retryCount:I

    if-lez v3, :cond_c

    iget-wide v3, v7, Lcom/bytedance/framwork/core/sdklog/b;->retryTime:J

    sub-long/2addr v11, v3

    iget v3, v7, Lcom/bytedance/framwork/core/sdklog/b;->retryCount:I

    int-to-long v3, v3

    mul-long v13, v13, v3

    cmp-long v3, v11, v13

    if-gez v3, :cond_c

    return v9

    :cond_c
    invoke-virtual {v8}, Lcom/bytedance/framwork/core/sdklog/a;->d()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v10}, Lcom/bytedance/framwork/core/sdklog/a$b;->getChannels()Ljava/util/List;

    move-result-object v4

    if-nez v4, :cond_d

    return v9

    :cond_d
    :try_start_0
    invoke-interface {v10}, Lcom/bytedance/framwork/core/sdklog/a$b;->getRedirectUrl()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_e

    iget-object v0, v7, Lcom/bytedance/framwork/core/sdklog/b;->value:[B

    invoke-direct {v1, v8, v11, v0}, Lcom/bytedance/framwork/core/sdklog/f;->a(Lcom/bytedance/framwork/core/sdklog/a;Ljava/lang/String;[B)Z

    move-result v0

    goto :goto_3

    :cond_e
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_10

    iget-object v0, v7, Lcom/bytedance/framwork/core/sdklog/b;->value:[B

    invoke-direct {v1, v8, v3, v0}, Lcom/bytedance/framwork/core/sdklog/f;->a(Lcom/bytedance/framwork/core/sdklog/a;Ljava/lang/String;[B)Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v3, :cond_f

    :try_start_1
    const-string v0, ""

    invoke-virtual {v8, v0}, Lcom/bytedance/framwork/core/sdklog/a;->setLastSuccessChannel(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    goto :goto_4

    :cond_f
    :goto_1
    move v0, v3

    goto :goto_3

    :cond_10
    :try_start_2
    invoke-interface {v0}, Lcom/bytedance/framwork/core/sdklog/a$c;->getMoreChannelSwitch()Z

    move-result v0

    if-eqz v0, :cond_11

    iget v0, v1, Lcom/bytedance/framwork/core/sdklog/f;->r:I

    add-int/2addr v0, v9

    iput v0, v1, Lcom/bytedance/framwork/core/sdklog/f;->r:I

    :cond_11
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v0

    iget v3, v1, Lcom/bytedance/framwork/core/sdklog/f;->r:I

    if-le v0, v3, :cond_12

    if-ltz v3, :cond_12

    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    goto :goto_2

    :cond_12
    iput v2, v1, Lcom/bytedance/framwork/core/sdklog/f;->r:I

    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    :goto_2
    iget-object v3, v7, Lcom/bytedance/framwork/core/sdklog/b;->value:[B

    invoke-direct {v1, v8, v0, v3}, Lcom/bytedance/framwork/core/sdklog/f;->a(Lcom/bytedance/framwork/core/sdklog/a;Ljava/lang/String;[B)Z

    move-result v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-eqz v3, :cond_f

    :try_start_3
    invoke-virtual {v8, v0}, Lcom/bytedance/framwork/core/sdklog/a;->setLastSuccessChannel(Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_1

    :goto_3
    move v3, v0

    goto :goto_5

    :catchall_1
    move-exception v0

    const/4 v3, 0x0

    :goto_4
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v11, "send log exception: "

    invoke-direct {v4, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v4, "LogSender"

    invoke-static {v4, v0}, Lcom/bytedance/framwork/core/sdklog/d;->a(Ljava/lang/String;Ljava/lang/String;)V

    :goto_5
    move-object v0, v10

    goto :goto_7

    :cond_13
    :goto_6
    move-object v8, v0

    const/4 v2, 0x1

    const/4 v3, 0x0

    :goto_7
    invoke-direct/range {p0 .. p0}, Lcom/bytedance/framwork/core/sdklog/f;->f()Z

    move-result v4

    if-eqz v4, :cond_14

    return v9

    :cond_14
    if-eqz v2, :cond_15

    iget-object v0, v1, Lcom/bytedance/framwork/core/sdklog/f;->l:Lcom/bytedance/framwork/core/sdklog/e;

    iget-wide v2, v7, Lcom/bytedance/framwork/core/sdklog/b;->id:J

    const/16 v20, 0x1

    const-wide/16 v21, 0x0

    const/16 v23, 0x0

    move-object/from16 v17, v0

    move-wide/from16 v18, v2

    invoke-virtual/range {v17 .. v23}, Lcom/bytedance/framwork/core/sdklog/e;->a(JZJI)Z

    goto :goto_9

    :cond_15
    iget-object v2, v1, Lcom/bytedance/framwork/core/sdklog/f;->l:Lcom/bytedance/framwork/core/sdklog/e;

    iget-wide v10, v7, Lcom/bytedance/framwork/core/sdklog/b;->id:J

    invoke-interface {v0}, Lcom/bytedance/framwork/core/sdklog/a$b;->getLogExpireTime()J

    move-result-wide v21

    invoke-interface {v0}, Lcom/bytedance/framwork/core/sdklog/a$b;->getMaxRetryCount()I

    move-result v23

    move-object/from16 v17, v2

    move-wide/from16 v18, v10

    move/from16 v20, v3

    invoke-virtual/range {v17 .. v23}, Lcom/bytedance/framwork/core/sdklog/e;->a(JZJI)Z

    move-result v2

    if-eqz v2, :cond_17

    invoke-interface {v0}, Lcom/bytedance/framwork/core/sdklog/a$b;->getRetryInterval()J

    move-result-wide v10

    iget v0, v7, Lcom/bytedance/framwork/core/sdklog/b;->retryCount:I

    add-int/2addr v0, v9

    int-to-long v12, v0

    mul-long v10, v10, v12

    cmp-long v0, v10, v5

    if-lez v0, :cond_16

    iput-wide v10, v1, Lcom/bytedance/framwork/core/sdklog/f;->o:J

    :cond_16
    iget-wide v4, v1, Lcom/bytedance/framwork/core/sdklog/f;->o:J

    const-wide/32 v10, 0x1d4c0

    invoke-static {v10, v11, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    iput-wide v4, v1, Lcom/bytedance/framwork/core/sdklog/f;->o:J

    goto :goto_8

    :cond_17
    const-wide/32 v10, 0x1d4c0

    iput-wide v10, v1, Lcom/bytedance/framwork/core/sdklog/f;->o:J

    :goto_8
    iget-object v0, v7, Lcom/bytedance/framwork/core/sdklog/b;->value:[B

    invoke-virtual {v8, v0, v3}, Lcom/bytedance/framwork/core/sdklog/a;->a([BZ)V

    :goto_9
    return v9
.end method

.method private f()Z
    .locals 1

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklog/f;->k:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    return v0
.end method


# virtual methods
.method a()V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklog/f;->j:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/bytedance/framwork/core/sdklog/f;->j:Ljava/lang/Object;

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

.method b()V
    .locals 1

    invoke-virtual {p0}, Lcom/bytedance/framwork/core/sdklog/f;->a()V

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklog/f;->l:Lcom/bytedance/framwork/core/sdklog/e;

    invoke-virtual {v0}, Lcom/bytedance/framwork/core/sdklog/e;->b()V

    return-void
.end method

.method public run()V
    .locals 6

    const-string v0, "LogSender"

    const-string v1, "LogSender start"

    invoke-static {v0, v1}, Lcom/bytedance/framwork/core/sdklog/d;->a(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    invoke-direct {p0}, Lcom/bytedance/framwork/core/sdklog/f;->f()Z

    move-result v0

    if-nez v0, :cond_6

    invoke-direct {p0}, Lcom/bytedance/framwork/core/sdklog/f;->d()Z

    move-result v0

    invoke-direct {p0}, Lcom/bytedance/framwork/core/sdklog/f;->f()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_5

    :cond_0
    invoke-direct {p0}, Lcom/bytedance/framwork/core/sdklog/f;->e()Z

    move-result v1

    if-nez v1, :cond_2

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    goto :goto_2

    :cond_2
    :goto_1
    const/4 v0, 0x1

    :goto_2
    invoke-direct {p0}, Lcom/bytedance/framwork/core/sdklog/f;->f()Z

    move-result v1

    if-eqz v1, :cond_3

    goto :goto_5

    :cond_3
    if-eqz v0, :cond_4

    goto :goto_0

    :cond_4
    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklog/f;->j:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-wide v1, p0, Lcom/bytedance/framwork/core/sdklog/f;->o:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-nez v5, :cond_5

    iget-object v1, p0, Lcom/bytedance/framwork/core/sdklog/f;->j:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V

    goto :goto_3

    :cond_5
    iget-object v3, p0, Lcom/bytedance/framwork/core/sdklog/f;->j:Ljava/lang/Object;

    invoke-virtual {v3, v1, v2}, Ljava/lang/Object;->wait(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception v1

    goto :goto_4

    :catch_0
    :goto_3
    :try_start_1
    monitor-exit v0

    goto :goto_0

    :goto_4
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1

    :cond_6
    :goto_5
    const-string v0, "LogSender"

    const-string v1, "LogSender quit"

    invoke-static {v0, v1}, Lcom/bytedance/framwork/core/sdklog/d;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
