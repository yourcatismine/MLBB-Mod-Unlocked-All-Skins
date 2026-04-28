.class public final Lcom/qiniu/pili/droid/shortvideo/core/t;
.super Lcom/qiniu/pili/droid/shortvideo/core/e;
.source "ViewRecorderCore.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/qiniu/pili/droid/shortvideo/core/t$b;
    }
.end annotation


# instance fields
.field private e0:Landroid/view/View;

.field private final f0:Ljava/lang/Object;

.field private volatile g0:Z


# direct methods
.method public constructor <init>()V
    .locals 3

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/e;-><init>()V

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/t;->f0:Ljava/lang/Object;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/t;->g0:Z

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "ViewRecorderCore"

    const-string v2, "init"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic a(Lcom/qiniu/pili/droid/shortvideo/core/t;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/t;->e0:Landroid/view/View;

    return-object p0
.end method

.method static synthetic a(Lcom/qiniu/pili/droid/shortvideo/core/t;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/t;->g0:Z

    return p1
.end method

.method static synthetic b(Lcom/qiniu/pili/droid/shortvideo/core/t;)V
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/t;->w()V

    return-void
.end method

.method static synthetic c(Lcom/qiniu/pili/droid/shortvideo/core/t;)V
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/t;->v()V

    return-void
.end method

.method private v()V
    .locals 2

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/t;->f0:Ljava/lang/Object;

    monitor-enter v0

    :goto_0
    :try_start_0
    iget-boolean v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/t;->g0:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    :try_start_1
    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/t;->f0:Ljava/lang/Object;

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
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/t;->g0:Z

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

.method private w()V
    .locals 2

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/t;->f0:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x1

    :try_start_0
    iput-boolean v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/t;->g0:Z

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/t;->f0:Ljava/lang/Object;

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


# virtual methods
.method public a(Landroid/view/View;Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;)V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "prepare +"

    const-string v2, "ViewRecorderCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/l;->a(Landroid/content/Context;)V

    invoke-super {p0, v0, p2, p4, p5}, Lcom/qiniu/pili/droid/shortvideo/core/j;->a(Landroid/content/Context;Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;)V

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/t;->e0:Landroid/view/View;

    iput-object p3, p0, Lcom/qiniu/pili/droid/shortvideo/core/e;->a0:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    invoke-virtual {p3}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->isHWCodecEnabled()Z

    move-result p1

    if-eqz p1, :cond_0

    new-instance p1, Lcom/qiniu/pili/droid/shortvideo/encode/e;

    invoke-direct {p1, p3}, Lcom/qiniu/pili/droid/shortvideo/encode/e;-><init>(Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;)V

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/e;->Z:Lcom/qiniu/pili/droid/shortvideo/encode/a;

    goto :goto_0

    :cond_0
    new-instance p1, Lcom/qiniu/pili/droid/shortvideo/encode/SWVideoEncoder;

    invoke-direct {p1, p3}, Lcom/qiniu/pili/droid/shortvideo/encode/SWVideoEncoder;-><init>(Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;)V

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/e;->Z:Lcom/qiniu/pili/droid/shortvideo/encode/a;

    :goto_0
    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/e;->Z:Lcom/qiniu/pili/droid/shortvideo/encode/a;

    iget-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/e;->d0:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

    invoke-virtual {p1, p2}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->a(Lcom/qiniu/pili/droid/shortvideo/encode/a$a;)V

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string p2, "prepare -"

    invoke-virtual {p1, v2, p2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public declared-synchronized a(Ljava/lang/String;)Z
    .locals 1

    monitor-enter p0

    :try_start_0
    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/core/b;->y:Lcom/qiniu/pili/droid/shortvideo/core/b;

    invoke-virtual {p0, v0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->a(Lcom/qiniu/pili/droid/shortvideo/core/b;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    monitor-exit p0

    const/4 p1, 0x0

    return p1

    :cond_0
    :try_start_1
    invoke-super {p0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/e;->a(Ljava/lang/String;)Z

    move-result p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public c()Lorg/json/JSONObject;
    .locals 3

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v1, "operation_record_view"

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

.method protected s()Ljava/lang/String;
    .locals 1

    const-string v0, "ViewRecorderCore"

    return-object v0
.end method

.method protected t()V
    .locals 3

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/qiniu/pili/droid/shortvideo/core/t$b;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/qiniu/pili/droid/shortvideo/core/t$b;-><init>(Lcom/qiniu/pili/droid/shortvideo/core/t;Lcom/qiniu/pili/droid/shortvideo/core/t$a;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public declared-synchronized u()J
    .locals 2

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->n:Lcom/qiniu/pili/droid/shortvideo/core/i;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/core/i;->e()J

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-wide v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
