.class public Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;
.super Ljava/lang/Object;
.source "PLMixAudioFile.java"


# instance fields
.field private a:Ljava/lang/String;

.field private b:J

.field private c:J

.field private d:J

.field private e:F

.field private f:J

.field private g:D

.field private h:Z

.field private i:Z

.field private j:Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;

.field private k:Ljava/nio/ByteBuffer;

.field private l:Lcom/qiniu/droid/shortvideo/r/a;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;-><init>(Ljava/lang/String;Z)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Z)V
    .locals 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->b:J

    iput-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->c:J

    iput-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->d:J

    const/high16 v2, 0x3f800000    # 1.0f

    iput v2, p0, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->e:F

    iput-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->f:J

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    iput-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->g:D

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->h:Z

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->i:Z

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->a:Ljava/lang/String;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/u/g;->b(Ljava/lang/Object;)J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    mul-long v0, v0, v2

    iput-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->d:J

    iput-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->f:J

    if-eqz p2, :cond_0

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->g()V

    :cond_0
    return-void
.end method

.method private g()V
    .locals 2

    new-instance v0, Lcom/qiniu/droid/shortvideo/r/a;

    invoke-direct {v0}, Lcom/qiniu/droid/shortvideo/r/a;-><init>()V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->l:Lcom/qiniu/droid/shortvideo/r/a;

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/qiniu/droid/shortvideo/r/a;->a(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->l:Lcom/qiniu/droid/shortvideo/r/a;

    iget v1, p0, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->e:F

    invoke-virtual {v0, v1}, Lcom/qiniu/droid/shortvideo/r/a;->a(F)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->l:Lcom/qiniu/droid/shortvideo/r/a;

    iget-boolean v1, p0, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->h:Z

    invoke-virtual {v0, v1}, Lcom/qiniu/droid/shortvideo/r/a;->a(Z)V

    return-void
.end method

.method private h()V
    .locals 7

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/d;

    iget-wide v1, p0, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->c:J

    const-wide/16 v3, 0x3e8

    div-long/2addr v1, v3

    iget-wide v5, p0, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->d:J

    div-long/2addr v5, v3

    invoke-direct {v0, v1, v2, v5, v6}, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/d;-><init>(JJ)V

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->l:Lcom/qiniu/droid/shortvideo/r/a;

    if-eqz v1, :cond_0

    invoke-virtual {v1, v0}, Lcom/qiniu/droid/shortvideo/r/a;->a(Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/d;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public a(J)J
    .locals 9

    iget-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->b:J

    sub-long/2addr p1, v0

    const-wide/16 v0, 0x3e8

    div-long/2addr p1, v0

    iget-wide v2, p0, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->d:J

    iget-wide v4, p0, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->c:J

    sub-long/2addr v2, v4

    const-wide/16 v6, 0x0

    cmp-long v8, v2, v6

    if-lez v8, :cond_0

    div-long/2addr v2, v0

    rem-long v6, p1, v2

    :cond_0
    div-long/2addr v4, v0

    add-long/2addr v4, v6

    return-wide v4
.end method

.method public a()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->j:Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->a()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->j:Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;

    :cond_0
    return-void
.end method

.method public b()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->j:Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->b()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->j:Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;

    :cond_0
    return-void
.end method

.method public b(J)Z
    .locals 10

    iget-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->b:J

    const/4 v2, 0x1

    const/4 v3, 0x0

    cmp-long v4, p1, v0

    if-gez v4, :cond_0

    const/4 v4, 0x1

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    :goto_0
    iget-wide v5, p0, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->f:J

    const-wide/16 v7, 0x0

    cmp-long v9, v5, v7

    if-eqz v9, :cond_1

    add-long/2addr v0, v5

    cmp-long v5, p1, v0

    if-lez v5, :cond_1

    const/4 p1, 0x1

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    :goto_1
    if-nez v4, :cond_2

    if-nez p1, :cond_2

    goto :goto_2

    :cond_2
    const/4 v2, 0x0

    :goto_2
    return v2
.end method

.method public c()Lcom/qiniu/droid/shortvideo/r/a;
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->l:Lcom/qiniu/droid/shortvideo/r/a;

    return-object v0
.end method

.method public d()Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;
    .locals 3

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->j:Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;

    if-nez v0, :cond_0

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;

    invoke-direct {v0}, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;-><init>()V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->j:Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;

    iget-wide v1, p0, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->g:D

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->a(D)V

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->h:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->j:Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->a(Z)V

    :cond_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->j:Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;

    return-object v0
.end method

.method public e()Ljava/nio/ByteBuffer;
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->k:Ljava/nio/ByteBuffer;

    if-nez v0, :cond_0

    const/16 v0, 0x800

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->k:Ljava/nio/ByteBuffer;

    :cond_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->k:Ljava/nio/ByteBuffer;

    return-object v0
.end method

.method public f()Z
    .locals 1

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->i:Z

    return v0
.end method

.method public getEndTime()J
    .locals 2

    iget-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->d:J

    return-wide v0
.end method

.method public getFilepath()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->a:Ljava/lang/String;

    return-object v0
.end method

.method public getOffsetInVideo()J
    .locals 2

    iget-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->b:J

    return-wide v0
.end method

.method public getStartTime()J
    .locals 2

    iget-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->c:J

    return-wide v0
.end method

.method public getVolume()F
    .locals 1

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->e:F

    return v0
.end method

.method public isLooping()Z
    .locals 1

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->h:Z

    return v0
.end method

.method public setDurationInVideo(J)Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;
    .locals 0

    iput-wide p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->f:J

    return-object p0
.end method

.method public setEndTime(J)Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;
    .locals 3

    iget-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->c:J

    cmp-long v2, p1, v0

    if-gez v2, :cond_0

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->r:Lcom/qiniu/droid/shortvideo/u/e;

    const-string p2, "PLMixAudioFile"

    const-string v0, "end time must bigger than start time !"

    invoke-virtual {p1, p2, v0}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    iput-wide p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->d:J

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->h()V

    :goto_0
    return-object p0
.end method

.method public setLooping(Z)Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;
    .locals 1

    iput-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->h:Z

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->l:Lcom/qiniu/droid/shortvideo/r/a;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/qiniu/droid/shortvideo/r/a;->a(Z)V

    :cond_0
    return-object p0
.end method

.method public setNeedUpdatePosition(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->i:Z

    return-void
.end method

.method public setOffsetInVideo(J)Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;
    .locals 0

    iput-wide p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->b:J

    return-object p0
.end method

.method public setSpeed(D)Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;
    .locals 4

    invoke-static {p1, p2}, Lcom/qiniu/droid/shortvideo/u/k;->a(D)Z

    move-result v0

    const-string v1, "PLMixAudioFile"

    if-eqz v0, :cond_0

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->r:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "set speed to: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1, p2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iput-wide p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->g:D

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->j:Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p1, p2}, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->a(D)V

    goto :goto_0

    :cond_0
    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->r:Lcom/qiniu/droid/shortvideo/u/e;

    const-string p2, "only support multiple of 2 !!!"

    invoke-virtual {p1, v1, p2}, Lcom/qiniu/droid/shortvideo/u/e;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-object p0
.end method

.method public setStartTime(J)Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;
    .locals 0

    iput-wide p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->c:J

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->h()V

    return-object p0
.end method

.method public setVolume(F)Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;
    .locals 1

    const/4 v0, 0x0

    cmpg-float v0, p1, v0

    if-ltz v0, :cond_1

    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v0, p1, v0

    if-gtz v0, :cond_1

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->e:F

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->l:Lcom/qiniu/droid/shortvideo/r/a;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/qiniu/droid/shortvideo/r/a;->a(F)V

    :cond_0
    return-object p0

    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "The volume range is 0.0f~1.0f !"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
