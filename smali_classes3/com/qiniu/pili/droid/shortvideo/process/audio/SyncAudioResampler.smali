.class public Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;
.super Ljava/lang/Object;
.source "SyncAudioResampler.java"


# static fields
.field private static final s:Z


# instance fields
.field private volatile a:Z

.field private volatile b:Z

.field private volatile c:Z

.field private volatile d:Z

.field private e:J

.field private f:J

.field private g:J

.field private h:I

.field private i:I

.field private j:Z

.field private k:D

.field private l:Lcom/qiniu/pili/droid/shortvideo/core/a;

.field private m:Lcom/qiniu/droid/shortvideo/q/b;

.field private mResamplerId:J

.field private n:Z

.field private o:Ljava/lang/Object;

.field private p:I

.field private q:I

.field private r:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    invoke-static {}, Lcom/qiniu/droid/shortvideo/u/i;->d()Lcom/qiniu/droid/shortvideo/u/i;

    move-result-object v0

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/u/i;->a()Z

    move-result v0

    sput-boolean v0, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->s:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->mResamplerId:J

    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->a:Z

    iput-boolean v2, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->b:Z

    iput-boolean v2, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->c:Z

    iput-boolean v2, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->d:Z

    iput-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->e:J

    iput-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->f:J

    iput-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->g:J

    iput v2, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->h:I

    iput v2, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->i:I

    iput-boolean v2, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->j:Z

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    iput-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->k:D

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/core/a;

    invoke-direct {v0}, Lcom/qiniu/pili/droid/shortvideo/core/a;-><init>()V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->l:Lcom/qiniu/pili/droid/shortvideo/core/a;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->o:Ljava/lang/Object;

    return-void
.end method

.method static synthetic a(Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;I)I
    .locals 0

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->p:I

    return p1
.end method

.method static synthetic a(Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->b:Z

    return p0
.end method

.method static synthetic a(Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;Ljava/nio/ByteBuffer;IJZ)Z
    .locals 0

    invoke-direct/range {p0 .. p5}, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->write(Ljava/nio/ByteBuffer;IJZ)Z

    move-result p0

    return p0
.end method

.method static synthetic a(Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->b:Z

    return p1
.end method

.method static synthetic b(Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;I)I
    .locals 0

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->q:I

    return p1
.end method

.method static synthetic b(Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->r:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic b(Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->c:Z

    return p1
.end method

.method static synthetic c(Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->c:Z

    return p0
.end method

.method static synthetic c(Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->n:Z

    return p1
.end method

.method static synthetic d(Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;)D
    .locals 2

    iget-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->k:D

    return-wide v0
.end method

.method static synthetic e(Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;)Lcom/qiniu/pili/droid/shortvideo/core/a;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->l:Lcom/qiniu/pili/droid/shortvideo/core/a;

    return-object p0
.end method

.method private e()V
    .locals 4

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->m:Lcom/qiniu/droid/shortvideo/q/b;

    const-string v1, "SyncAudioResampler"

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/u/l;->e()Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->s:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "stopExtractor : already stop, release native "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->r:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->release()Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->c:Z

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->b:Z

    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->m:Lcom/qiniu/droid/shortvideo/q/b;

    :cond_1
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->s:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "stopExtractor : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->r:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic f(Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;)Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->o:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic g(Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;)Z
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->release()Z

    move-result p0

    return p0
.end method

.method private native init(IIIII)Z
.end method

.method private native read(Ljava/nio/ByteBuffer;)I
.end method

.method private native release()Z
.end method

.method private native write(Ljava/nio/ByteBuffer;IJZ)Z
.end method


# virtual methods
.method public a(Ljava/nio/ByteBuffer;)I
    .locals 4

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->a:Z

    const/4 v1, -0x1

    if-nez v0, :cond_0

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->s:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v0, "resample not started or canceled !"

    invoke-virtual {p1, v0}, Lcom/qiniu/droid/shortvideo/u/e;->d(Ljava/lang/String;)V

    return v1

    :cond_0
    invoke-direct {p0, p1}, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->read(Ljava/nio/ByteBuffer;)I

    move-result p1

    if-gtz p1, :cond_1

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->d:Z

    return v1

    :cond_1
    iget-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->g:J

    int-to-long v2, p1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->g:J

    const-wide/32 v2, 0xf4240

    mul-long v0, v0, v2

    long-to-float v0, v0

    const/high16 v1, 0x41000000    # 8.0f

    mul-float v0, v0, v1

    const/high16 v1, 0x41800000    # 16.0f

    div-float/2addr v0, v1

    iget v1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->h:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    iget v1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->i:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    float-to-int v0, v0

    int-to-long v0, v0

    iget-wide v2, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->f:J

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->e:J

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->s:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "getSampleData, ts = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v2, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->e:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;)V

    return p1
.end method

.method public a()V
    .locals 4

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->s:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "cancel +"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->r:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "SyncAudioResampler"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->b:Z

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->e()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->a:Z

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->s:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "cancel - "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->r:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public a(D)V
    .locals 1

    iput-wide p1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->k:D

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->l:Lcom/qiniu/pili/droid/shortvideo/core/a;

    invoke-virtual {v0, p1, p2}, Lcom/qiniu/pili/droid/shortvideo/core/a;->a(D)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->l:Lcom/qiniu/pili/droid/shortvideo/core/a;

    new-instance p2, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler$a;

    invoke-direct {p2, p0}, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler$a;-><init>(Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;)V

    invoke-virtual {p1, p2}, Lcom/qiniu/pili/droid/shortvideo/core/a;->a(Lcom/qiniu/pili/droid/shortvideo/core/a$a;)V

    return-void
.end method

.method public a(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->j:Z

    return-void
.end method

.method public a(Ljava/lang/String;JJIII)Z
    .locals 13

    move-object v7, p0

    move-object v8, p1

    move-wide v0, p2

    move/from16 v4, p6

    move/from16 v5, p7

    sget-boolean v2, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->s:Z

    const/4 v9, 0x0

    if-nez v2, :cond_0

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->s:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "can\'t found pldroid_amix.so !"

    invoke-virtual {v0, v1}, Lcom/qiniu/droid/shortvideo/u/e;->d(Ljava/lang/String;)V

    return v9

    :cond_0
    iget-boolean v2, v7, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->a:Z

    if-eqz v2, :cond_1

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->s:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v1, "resample already started !"

    invoke-virtual {v0, v1}, Lcom/qiniu/droid/shortvideo/u/e;->d(Ljava/lang/String;)V

    return v9

    :cond_1
    if-lez v4, :cond_6

    if-lez v5, :cond_6

    if-gtz p8, :cond_2

    goto/16 :goto_2

    :cond_2
    iput-boolean v9, v7, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->b:Z

    iput-boolean v9, v7, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->c:Z

    iput-boolean v9, v7, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->d:Z

    const-wide/16 v2, 0x0

    cmp-long v6, v0, v2

    if-lez v6, :cond_3

    move-wide v10, v0

    goto :goto_0

    :cond_3
    move-wide v10, v2

    :goto_0
    iput-wide v10, v7, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->f:J

    iput-wide v2, v7, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->g:J

    iput v4, v7, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->h:I

    iput v5, v7, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->i:I

    iput-object v8, v7, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->r:Ljava/lang/String;

    new-instance v2, Lcom/qiniu/droid/shortvideo/u/f;

    const/4 v10, 0x1

    invoke-direct {v2, p1, v9, v10}, Lcom/qiniu/droid/shortvideo/u/f;-><init>(Ljava/lang/String;ZZ)V

    new-instance v3, Lcom/qiniu/droid/shortvideo/q/b;

    invoke-virtual {v2}, Lcom/qiniu/droid/shortvideo/u/f;->b()Landroid/media/MediaExtractor;

    move-result-object v6

    invoke-virtual {v2}, Lcom/qiniu/droid/shortvideo/u/f;->c()Landroid/media/MediaFormat;

    move-result-object v11

    invoke-direct {v3, v6, v11}, Lcom/qiniu/droid/shortvideo/q/b;-><init>(Landroid/media/MediaExtractor;Landroid/media/MediaFormat;)V

    iput-object v3, v7, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->m:Lcom/qiniu/droid/shortvideo/q/b;

    invoke-virtual {v3, p1}, Lcom/qiniu/droid/shortvideo/q/b;->a(Ljava/lang/String;)V

    iget-object v3, v7, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->m:Lcom/qiniu/droid/shortvideo/q/b;

    new-instance v6, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler$b;

    invoke-direct {v6, p0}, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler$b;-><init>(Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;)V

    invoke-virtual {v3, v6}, Lcom/qiniu/droid/shortvideo/q/b;->a(Lcom/qiniu/droid/shortvideo/q/b$c;)V

    iget-object v3, v7, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->m:Lcom/qiniu/droid/shortvideo/q/b;

    new-instance v6, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler$c;

    invoke-direct {v6, p0, v2}, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler$c;-><init>(Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;Lcom/qiniu/droid/shortvideo/u/f;)V

    invoke-virtual {v3, v6}, Lcom/qiniu/droid/shortvideo/q/b;->a(Lcom/qiniu/droid/shortvideo/q/b$d;)V

    iget-object v2, v7, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->m:Lcom/qiniu/droid/shortvideo/q/b;

    new-instance v3, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler$d;

    invoke-direct {v3, p0}, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler$d;-><init>(Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;)V

    invoke-virtual {v2, v3}, Lcom/qiniu/droid/shortvideo/q/b;->a(Lcom/qiniu/droid/shortvideo/q/b$b;)V

    iget-object v2, v7, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->m:Lcom/qiniu/droid/shortvideo/q/b;

    move-wide/from16 v11, p4

    invoke-virtual {v2, v0, v1, v11, v12}, Lcom/qiniu/droid/shortvideo/q/b;->a(JJ)Z

    iget-object v0, v7, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->m:Lcom/qiniu/droid/shortvideo/q/b;

    iget-boolean v1, v7, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->j:Z

    invoke-virtual {v0, v1}, Lcom/qiniu/droid/shortvideo/q/b;->d(Z)V

    iget-object v1, v7, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->o:Ljava/lang/Object;

    monitor-enter v1

    :goto_1
    :try_start_0
    iget-boolean v0, v7, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->n:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_4

    :try_start_1
    iget-object v0, v7, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->o:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catch_0
    move-exception v0

    :try_start_2
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_1

    :cond_4
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    iget v2, v7, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->p:I

    iget v3, v7, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->q:I

    move-object v1, p0

    move/from16 v4, p6

    move/from16 v5, p7

    move/from16 v6, p8

    invoke-direct/range {v1 .. v6}, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->init(IIIII)Z

    move-result v0

    if-nez v0, :cond_5

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->s:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "failed to init !"

    invoke-virtual {v0, v1}, Lcom/qiniu/droid/shortvideo/u/e;->a(Ljava/lang/String;)V

    return v9

    :cond_5
    iput-boolean v10, v7, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->a:Z

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->s:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "audio resample started: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;)V

    return v10

    :catchall_0
    move-exception v0

    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v0

    :cond_6
    :goto_2
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->s:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "invalid params !"

    invoke-virtual {v0, v1}, Lcom/qiniu/droid/shortvideo/u/e;->a(Ljava/lang/String;)V

    return v9
.end method

.method public b()V
    .locals 4

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->s:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "destroy +"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->r:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "SyncAudioResampler"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->c:Z

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->e()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->a:Z

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->s:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "destroy -"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->r:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public c()J
    .locals 2

    iget-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->e:J

    return-wide v0
.end method

.method public d()Z
    .locals 1

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->d:Z

    return v0
.end method
