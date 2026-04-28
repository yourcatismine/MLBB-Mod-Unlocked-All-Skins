.class public final Lcom/qiniu/pili/droid/shortvideo/core/f;
.super Lcom/qiniu/pili/droid/shortvideo/core/e;
.source "ImageRotateRecorderCore.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/qiniu/pili/droid/shortvideo/core/f$b;
    }
.end annotation


# instance fields
.field private final e0:Ljava/lang/Object;

.field private volatile f0:Z

.field private g0:F

.field private h0:Lcom/qiniu/pili/droid/shortvideo/PLImageRotateSetting;


# direct methods
.method public constructor <init>()V
    .locals 3

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/e;-><init>()V

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/f;->e0:Ljava/lang/Object;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/f;->f0:Z

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "ImageRotateRecorderCore"

    const-string v2, "init"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic a(Lcom/qiniu/pili/droid/shortvideo/core/f;F)F
    .locals 0

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/f;->g0:F

    return p1
.end method

.method private a(Landroid/graphics/Bitmap;II)Lcom/qiniu/droid/shortvideo/p/d;
    .locals 4

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    int-to-float v1, p2

    div-float/2addr v0, v1

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    int-to-float v1, v1

    int-to-float v2, p3

    div-float/2addr v1, v2

    new-instance v2, Lcom/qiniu/droid/shortvideo/p/d;

    invoke-direct {v2, p1}, Lcom/qiniu/droid/shortvideo/p/d;-><init>(Landroid/graphics/Bitmap;)V

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-virtual {v2, p1}, Lcom/qiniu/droid/shortvideo/p/d;->b(F)V

    const/high16 p1, 0x40000000    # 2.0f

    div-float/2addr v0, p1

    const/high16 v3, 0x3f000000    # 0.5f

    sub-float v0, v3, v0

    div-float/2addr v1, p1

    sub-float/2addr v3, v1

    invoke-virtual {v2, v0, v3}, Lcom/qiniu/droid/shortvideo/p/d;->b(FF)V

    invoke-virtual {v2, p2, p3}, Lcom/qiniu/droid/shortvideo/p/g;->a(II)Z

    invoke-virtual {v2}, Lcom/qiniu/droid/shortvideo/p/d;->p()Z

    return-object v2
.end method

.method static synthetic a(Lcom/qiniu/pili/droid/shortvideo/core/f;Landroid/graphics/Bitmap;II)Lcom/qiniu/droid/shortvideo/p/d;
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/qiniu/pili/droid/shortvideo/core/f;->a(Landroid/graphics/Bitmap;II)Lcom/qiniu/droid/shortvideo/p/d;

    move-result-object p0

    return-object p0
.end method

.method static synthetic a(Lcom/qiniu/pili/droid/shortvideo/core/f;)Lcom/qiniu/pili/droid/shortvideo/PLImageRotateSetting;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/f;->h0:Lcom/qiniu/pili/droid/shortvideo/PLImageRotateSetting;

    return-object p0
.end method

.method static synthetic a(Lcom/qiniu/pili/droid/shortvideo/core/f;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/f;->f0:Z

    return p1
.end method

.method static synthetic b(Lcom/qiniu/pili/droid/shortvideo/core/f;)F
    .locals 0

    iget p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/f;->g0:F

    return p0
.end method

.method static synthetic c(Lcom/qiniu/pili/droid/shortvideo/core/f;)F
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/f;->v()F

    move-result p0

    return p0
.end method

.method static synthetic d(Lcom/qiniu/pili/droid/shortvideo/core/f;)V
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/f;->u()V

    return-void
.end method

.method private u()V
    .locals 2

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/f;->e0:Ljava/lang/Object;

    monitor-enter v0

    :goto_0
    :try_start_0
    iget-boolean v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/f;->f0:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    :try_start_1
    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/f;->e0:Ljava/lang/Object;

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

    iput-boolean v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/f;->f0:Z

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

.method private v()F
    .locals 2

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/f;->h0:Lcom/qiniu/pili/droid/shortvideo/PLImageRotateSetting;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/PLImageRotateSetting;->getCircleTimeMs()J

    move-result-wide v0

    long-to-float v0, v0

    const/high16 v1, 0x447a0000    # 1000.0f

    div-float/2addr v0, v1

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/e;->a0:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->getVideoEncodingFps()I

    move-result v1

    int-to-float v1, v1

    mul-float v0, v0, v1

    const/high16 v1, 0x43b40000    # 360.0f

    div-float/2addr v1, v0

    return v1
.end method

.method private w()V
    .locals 2

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/f;->e0:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x1

    :try_start_0
    iput-boolean v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/f;->f0:Z

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/f;->e0:Ljava/lang/Object;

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
.method public a(Landroid/content/Context;Lcom/qiniu/pili/droid/shortvideo/PLImageRotateSetting;Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;)V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "prepare +"

    const-string v2, "ImageRotateRecorderCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/l;->a(Landroid/content/Context;)V

    invoke-super {p0, p1, p3, p5, p6}, Lcom/qiniu/pili/droid/shortvideo/core/j;->a(Landroid/content/Context;Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;)V

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->h:Landroid/content/Context;

    iput-object p4, p0, Lcom/qiniu/pili/droid/shortvideo/core/e;->a0:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    iput-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/f;->h0:Lcom/qiniu/pili/droid/shortvideo/PLImageRotateSetting;

    new-instance p1, Lcom/qiniu/pili/droid/shortvideo/encode/e;

    invoke-direct {p1, p4}, Lcom/qiniu/pili/droid/shortvideo/encode/e;-><init>(Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;)V

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/e;->Z:Lcom/qiniu/pili/droid/shortvideo/encode/a;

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
    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/core/b;->s:Lcom/qiniu/pili/droid/shortvideo/core/b;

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
    const-string v1, "operation_record_image_rotate"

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

.method public declared-synchronized h()Z
    .locals 3

    monitor-enter p0

    :try_start_0
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "ImageRotateRecorderCore"

    const-string v2, "endSection"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-super {p0}, Lcom/qiniu/pili/droid/shortvideo/core/e;->h()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/e;->b0:Z

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/e;->Z:Lcom/qiniu/pili/droid/shortvideo/encode/a;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->e()Z

    :cond_0
    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/f;->w()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public onAudioFrameAvailable([BJ)V
    .locals 0

    invoke-super {p0, p1, p2, p3}, Lcom/qiniu/pili/droid/shortvideo/core/j;->onAudioFrameAvailable([BJ)V

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/f;->w()V

    return-void
.end method

.method public s()Ljava/lang/String;
    .locals 1

    const-string v0, "ImageRotateRecorderCore"

    return-object v0
.end method

.method public t()V
    .locals 3

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/qiniu/pili/droid/shortvideo/core/f$b;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/qiniu/pili/droid/shortvideo/core/f$b;-><init>(Lcom/qiniu/pili/droid/shortvideo/core/f;Lcom/qiniu/pili/droid/shortvideo/core/f$a;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method
