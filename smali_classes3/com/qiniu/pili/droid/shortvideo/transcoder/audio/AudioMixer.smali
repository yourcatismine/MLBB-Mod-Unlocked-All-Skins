.class public Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;
.super Ljava/lang/Object;
.source "AudioMixer.java"


# static fields
.field private static final g:Z


# instance fields
.field private a:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioTransformer;

.field private b:Ljava/nio/ByteBuffer;

.field private c:F

.field private d:F

.field private e:J

.field private f:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    invoke-static {}, Lcom/qiniu/droid/shortvideo/u/i;->d()Lcom/qiniu/droid/shortvideo/u/i;

    move-result-object v0

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/u/i;->a()Z

    move-result v0

    sput-boolean v0, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;->g:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;->c:F

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;->d:F

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;->e:J

    iput-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;->f:J

    return-void
.end method

.method private native destroy(J)V
.end method

.method private native init(I)J
.end method

.method private native mix(JLjava/nio/ByteBuffer;IFLjava/nio/ByteBuffer;IFLjava/nio/ByteBuffer;III)Z
.end method


# virtual methods
.method public a(FF)V
    .locals 0

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;->c:F

    iput p2, p0, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;->d:F

    return-void
.end method

.method public a()Z
    .locals 5

    sget-boolean v0, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;->g:Z

    if-nez v0, :cond_0

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->r:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "AudioMixer"

    const-string v2, "AudioMixer is not available"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    return v0

    :cond_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;->a:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioTransformer;

    iget-wide v1, p0, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;->f:J

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioTransformer;->destroy(J)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;->a:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioTransformer;

    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;->f:J

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;->b:Ljava/nio/ByteBuffer;

    iget-wide v3, p0, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;->e:J

    invoke-direct {p0, v3, v4}, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;->destroy(J)V

    iput-wide v1, p0, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;->e:J

    const/4 v0, 0x1

    return v0
.end method

.method public a(IIII)Z
    .locals 10

    sget-boolean v0, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;->g:Z

    const-string v1, "AudioMixer"

    if-nez v0, :cond_0

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->r:Lcom/qiniu/droid/shortvideo/u/e;

    const-string p2, "AudioMixer is not available"

    invoke-virtual {p1, v1, p2}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    return p1

    :cond_0
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->r:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "main parameters sampleRate:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " channels:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->r:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "music parameters sampleRate:"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v3, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioTransformer;

    invoke-direct {v3}, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioTransformer;-><init>()V

    iput-object v3, p0, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;->a:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioTransformer;

    const/16 v6, 0x10

    const/16 v9, 0x10

    move v4, p3

    move v5, p4

    move v7, p1

    move v8, p2

    invoke-virtual/range {v3 .. v9}, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioTransformer;->init(IIIIII)J

    move-result-wide p1

    iput-wide p1, p0, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;->f:J

    const/4 p1, 0x1

    return p1
.end method

.method public a(Ljava/nio/ByteBuffer;I)Z
    .locals 16

    move-object/from16 v13, p0

    move/from16 v14, p2

    sget-boolean v0, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;->g:Z

    const/4 v15, 0x1

    const-string v12, "AudioMixer"

    if-nez v0, :cond_0

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->r:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "AudioMixer is not available"

    invoke-virtual {v0, v12, v1}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    return v15

    :cond_0
    iget-wide v0, v13, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;->e:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_1

    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v0

    invoke-direct {v13, v0}, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;->init(I)J

    move-result-wide v0

    iput-wide v0, v13, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;->e:J

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->r:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "init AudioMixer with buffer size: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v12, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    iget-object v0, v13, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;->b:Ljava/nio/ByteBuffer;

    if-nez v0, :cond_2

    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v0

    mul-int/lit8 v0, v0, 0x4

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, v13, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;->b:Ljava/nio/ByteBuffer;

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->r:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "init mResampledMainFramesBuffer with size: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v13, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;->b:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v12, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    iget-object v0, v13, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;->b:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    if-lt v0, v14, :cond_3

    iget-wide v1, v13, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;->e:J

    iget v5, v13, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;->c:F

    iget-object v6, v13, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;->b:Ljava/nio/ByteBuffer;

    iget v8, v13, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;->d:F

    const/4 v4, 0x0

    const/4 v7, 0x0

    const/4 v10, 0x0

    const/16 v11, 0x10

    move-object/from16 v0, p0

    move-object/from16 v3, p1

    move-object/from16 v9, p1

    move-object v15, v12

    move/from16 v12, p2

    invoke-direct/range {v0 .. v12}, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;->mix(JLjava/nio/ByteBuffer;IFLjava/nio/ByteBuffer;IFLjava/nio/ByteBuffer;III)Z

    iget-object v0, v13, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;->b:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    sub-int v1, v0, v14

    iget-object v2, v13, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;->b:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    iget-object v2, v13, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;->b:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v3

    iget-object v4, v13, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;->b:Ljava/nio/ByteBuffer;

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result v4

    add-int/2addr v4, v14

    invoke-virtual {v2, v3, v4, v1}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    sget-object v2, Lcom/qiniu/droid/shortvideo/u/e;->r:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "mixed frames with buffer, origin: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " remaining: "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " consumed: "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v15, v0}, Lcom/qiniu/droid/shortvideo/u/e;->a(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    return v0

    :cond_3
    move-object v15, v12

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->r:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "not enough frames in buffer, remaining: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v13, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;->b:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " require: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v15, v1}, Lcom/qiniu/droid/shortvideo/u/e;->a(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    return v0
.end method

.method public b(Ljava/nio/ByteBuffer;I)V
    .locals 11

    sget-boolean v0, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;->g:Z

    const-string v1, "AudioMixer"

    if-nez v0, :cond_0

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->r:Lcom/qiniu/droid/shortvideo/u/e;

    const-string p2, "AudioMixer is not available"

    invoke-virtual {p1, v1, p2}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;->a:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioTransformer;

    iget-wide v3, p0, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;->f:J

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v6

    iget-object v8, p0, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;->b:Ljava/nio/ByteBuffer;

    invoke-virtual {v8}, Ljava/nio/ByteBuffer;->position()I

    move-result v9

    const/4 v10, 0x0

    move-object v5, p1

    move v7, p2

    invoke-virtual/range {v2 .. v10}, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioTransformer;->resample(JLjava/nio/ByteBuffer;IILjava/nio/ByteBuffer;II)I

    move-result p1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;->b:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    add-int/2addr v2, p1

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->r:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "resample music frames: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " to main frames: "

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " and saved"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lcom/qiniu/droid/shortvideo/u/e;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
