.class public Lcom/qiniu/pili/droid/shortvideo/core/r;
.super Ljava/lang/Object;
.source "ShortVideoTrimmerCore.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/qiniu/pili/droid/shortvideo/core/r$a;
    }
.end annotation


# instance fields
.field private a:Landroid/content/Context;

.field private b:Lcom/qiniu/pili/droid/shortvideo/core/q;

.field private c:Lcom/qiniu/pili/droid/shortvideo/PLShortVideoTrimmer$TRIM_MODE;

.field private volatile d:Z

.field private e:Ljava/lang/String;

.field private f:Ljava/lang/String;

.field private g:J

.field private h:D

.field private i:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    iput-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/r;->h:D

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->q:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "init +"

    const-string v2, "ShortVideoTrimmerCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/l;->a(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/r;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/r;->e:Ljava/lang/String;

    invoke-static {p1, p3}, Lcom/qiniu/pili/droid/shortvideo/core/l;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/r;->f:Ljava/lang/String;

    invoke-static {p2}, Lcom/qiniu/droid/shortvideo/u/g;->b(Ljava/lang/Object;)J

    move-result-wide p1

    iput-wide p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/r;->g:J

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->o:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string/jumbo p3, "src video duration in Ms: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/r;->g:J

    invoke-virtual {p2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, v2, p2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->q:Lcom/qiniu/droid/shortvideo/u/e;

    const-string p2, "init -"

    invoke-virtual {p1, v2, p2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private a(JJ)V
    .locals 4

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/core/q;

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/r;->a:Landroid/content/Context;

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/r;->e:Ljava/lang/String;

    iget-object v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/r;->f:Ljava/lang/String;

    invoke-direct {v0, v1, v2, v3}, Lcom/qiniu/pili/droid/shortvideo/core/q;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/r;->b:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(JJ)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/r;->b:Lcom/qiniu/pili/droid/shortvideo/core/q;

    iget-wide p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/r;->h:D

    invoke-virtual {p1, p2, p3}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(D)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/r;->b:Lcom/qiniu/pili/droid/shortvideo/core/q;

    iget-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/r;->i:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    invoke-virtual {p1, p2}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z

    return-void
.end method

.method static synthetic a(Lcom/qiniu/pili/droid/shortvideo/core/r;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/r;->d:Z

    return p0
.end method

.method static synthetic b(Lcom/qiniu/pili/droid/shortvideo/core/r;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/r;->f:Ljava/lang/String;

    return-object p0
.end method

.method private b(JJ)V
    .locals 10

    new-instance v2, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Muxer;

    invoke-direct {v2}, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Muxer;-><init>()V

    new-instance v3, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Demuxer;

    invoke-direct {v3}, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Demuxer;-><init>()V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/r;->e:Ljava/lang/String;

    invoke-virtual {v3, v0}, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Demuxer;->a(Ljava/lang/String;)Z

    move-result v0

    const-string v1, "ShortVideoTrimmerCore"

    const/4 v4, 0x0

    if-nez v0, :cond_1

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/r;->i:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    if-eqz p1, :cond_0

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->q:Lcom/qiniu/droid/shortvideo/u/e;

    const-string p2, "demuxer open file failed !"

    invoke-virtual {p1, v1, p2}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/r;->i:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    invoke-interface {p1, v4}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onSaveVideoFailed(I)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object p1

    invoke-virtual {p1, v4}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->b(I)V

    :cond_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/r;->f:Ljava/lang/String;

    invoke-virtual {v2, v0, v3}, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Muxer;->a(Ljava/lang/String;Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Demuxer;)Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {v3}, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Demuxer;->a()I

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/r;->i:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    if-eqz p1, :cond_2

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->q:Lcom/qiniu/droid/shortvideo/u/e;

    const-string p2, "muxer start failed !"

    invoke-virtual {p1, v1, p2}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/r;->i:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    invoke-interface {p1, v4}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onSaveVideoFailed(I)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object p1

    invoke-virtual {p1, v4}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->b(I)V

    :cond_2
    return-void

    :cond_3
    new-instance v8, Ljava/lang/Thread;

    new-instance v9, Lcom/qiniu/pili/droid/shortvideo/core/r$a;

    move-object v0, v9

    move-object v1, p0

    move-wide v4, p1

    move-wide v6, p3

    invoke-direct/range {v0 .. v7}, Lcom/qiniu/pili/droid/shortvideo/core/r$a;-><init>(Lcom/qiniu/pili/droid/shortvideo/core/r;Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Muxer;Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Demuxer;JJ)V

    invoke-direct {v8, v9}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v8}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method static synthetic c(Lcom/qiniu/pili/droid/shortvideo/core/r;)Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/r;->i:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    return-object p0
.end method


# virtual methods
.method public a()Lorg/json/JSONObject;
    .locals 3

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v1, "operation_trim_video"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v1, "data_type"

    :try_start_1
    sget-object v2, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$b;->c:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$b;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    return-object v0

    :catch_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public a(D)V
    .locals 4

    invoke-static {p1, p2}, Lcom/qiniu/droid/shortvideo/u/k;->a(D)Z

    move-result v0

    const-string v1, "ShortVideoTrimmerCore"

    if-eqz v0, :cond_0

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->q:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "set speed to: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1, p2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iput-wide p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/r;->h:D

    goto :goto_0

    :cond_0
    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->q:Lcom/qiniu/droid/shortvideo/u/e;

    const-string p2, "only support multiple of 2 !!!"

    invoke-virtual {p1, v1, p2}, Lcom/qiniu/droid/shortvideo/u/e;->e(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public declared-synchronized a(JJLcom/qiniu/pili/droid/shortvideo/PLShortVideoTrimmer$TRIM_MODE;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)V
    .locals 5

    const-string v0, "except trim from time Us: "

    monitor-enter p0

    :try_start_0
    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/u;->c()Lcom/qiniu/pili/droid/shortvideo/core/u;

    move-result-object v1

    sget-object v2, Lcom/qiniu/pili/droid/shortvideo/core/b;->a0:Lcom/qiniu/pili/droid/shortvideo/core/b;

    invoke-virtual {v1, v2, p6}, Lcom/qiniu/pili/droid/shortvideo/core/u;->a(Lcom/qiniu/pili/droid/shortvideo/core/b;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    monitor-exit p0

    return-void

    :cond_0
    :try_start_1
    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/r;->e:Ljava/lang/String;

    if-nez v1, :cond_1

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->q:Lcom/qiniu/droid/shortvideo/u/e;

    const-string p2, "ShortVideoTrimmerCore"

    const-string/jumbo p3, "src file path is null, return now."

    invoke-virtual {p1, p2, p3}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-void

    :cond_1
    :try_start_2
    iput-object p6, p0, Lcom/qiniu/pili/droid/shortvideo/core/r;->i:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    const-wide/16 v1, 0x0

    cmp-long p6, p1, v1

    if-gtz p6, :cond_3

    iget-wide v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/r;->g:J

    cmp-long p6, p3, v1

    if-ltz p6, :cond_3

    iget-wide v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/r;->h:D

    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    cmpl-double p6, v1, v3

    if-nez p6, :cond_3

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->q:Lcom/qiniu/droid/shortvideo/u/e;

    const-string p2, "ShortVideoTrimmerCore"

    const-string/jumbo p3, "trim range is the whole file, return the original file."

    invoke-virtual {p1, p2, p3}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/r;->i:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    if-eqz p1, :cond_2

    iget-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/r;->e:Ljava/lang/String;

    invoke-interface {p1, p2}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onSaveVideoSuccess(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :cond_2
    monitor-exit p0

    return-void

    :cond_3
    const-wide/16 v1, 0x3e8

    mul-long p1, p1, v1

    mul-long p3, p3, v1

    :try_start_3
    iput-object p5, p0, Lcom/qiniu/pili/droid/shortvideo/core/r;->c:Lcom/qiniu/pili/droid/shortvideo/PLShortVideoTrimmer$TRIM_MODE;

    sget-object p6, Lcom/qiniu/droid/shortvideo/u/e;->q:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, " - "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, " mode: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ShortVideoTrimmerCore"

    invoke-virtual {p6, v1, v0}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    sget-object p6, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoTrimmer$TRIM_MODE;->FAST:Lcom/qiniu/pili/droid/shortvideo/PLShortVideoTrimmer$TRIM_MODE;

    if-ne p5, p6, :cond_4

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/qiniu/pili/droid/shortvideo/core/r;->b(JJ)V

    goto :goto_0

    :cond_4
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/qiniu/pili/droid/shortvideo/core/r;->a(JJ)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized b()V
    .locals 2

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/r;->c:Lcom/qiniu/pili/droid/shortvideo/PLShortVideoTrimmer$TRIM_MODE;

    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoTrimmer$TRIM_MODE;->FAST:Lcom/qiniu/pili/droid/shortvideo/PLShortVideoTrimmer$TRIM_MODE;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/r;->d:Z

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/r;->b:Lcom/qiniu/pili/droid/shortvideo/core/q;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->b()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public c()V
    .locals 0

    return-void
.end method
